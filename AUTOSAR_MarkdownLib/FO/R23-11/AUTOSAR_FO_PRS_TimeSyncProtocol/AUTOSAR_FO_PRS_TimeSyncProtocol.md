• Integrated Support of PTP physical clock adjustment and Introduce IEEE 1722 related features handling of streams and tunneling legacy communication (CAN

• updates of ranges in domainNumber and

• Support for time synchronization on peer-to-peer and multidrop topologies

• AUTOSAR TLV processing enhanced

• Inconsistent handling of Sequence

• Added Sequence Counter handling

• New configuration parameters

• Clarified SGW value handling for

• Changed Document Status from Final to

**Document Title** Time Synchronization Protocol

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R23-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 897

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

Specification

**Document Change History**

and LIN)

added

OfsTimeDomain

• Support for "Secured Time Synchronization" added

• Use case table removed

Counter jumps resolved

• Trace IDs clean-up

missing Sub-TLVs

published

5

1 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

4

2 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

• Minor changes

• Initial release

AUTOSAR Release Management

AUTOSAR Release Management

2019-03-29 1.5.1

2018-10-31 1.5.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and overview](#page-5-0) 6

[2 Protocol Requirements](#page-8-0) 9

[3 Definition of terms and acronyms](#page-11-0) 12

[4 Protocol specification](#page-13-0) 14

[2.1 Requirements Traceability](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[3.1 Acronyms and abbreviations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . 12

[4.1 General](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 VLAN Support](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.3 Message format](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.3.1 Header format](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.3.1.1 Sync and Follow\\_Up acc. to IEEE 802.1AS](#page-14-1) . . . . . . 15 [4.3.1.2 Sync and Follow\\_Up acc. to AUTOSAR](#page-16-0) . . . . . . . . 17 [4.3.1.3 Follow\\_Up Message Header \[AUTOSAR\]](#page-22-0) . . . . . . . 23 [4.3.1.4 AUTOSAR](#page-22-1) *TLV* Header . . . . . . . . . . . . . . . . . 23 [4.3.1.5 AUTOSAR and OEM Sub-TLVs](#page-23-0) . . . . . . . . . . . . . 24 [4.3.1.6 AUTOSAR](#page-23-1) *Sub-TLV*:Time Secured . . . . . . . . . . . 24 4.3.1.7 AUTOSAR *Sub-TLV*[:Status Secured / Not Secured](#page-24-0) . . 25 4.3.1.8 AUTOSAR *Sub-TLV*[:UserData Secured / Not Secured](#page-24-1) 25 4.3.1.9 AUTOSAR *Sub-TLV*[:OFS Secured / Not Secured](#page-24-2) . . . 25 [4.3.1.10 AUTOSAR](#page-24-3) *Sub-TLV*:Time Authenticated . . . . . . . . 25 [4.3.2 Body/Payload format](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . 27 [4.3.3 Data Types](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [4.4 Message types](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [4.4.1 Data Messages](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [4.4.2 Control Messages](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [4.5 Services / Commands](#page-27-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [4.6 Sequences \(lower layer\)](#page-27-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 4.6.1 Pdelay [Protocol for Latency Calculation](#page-27-5) . . . . . . . . . . . . 28 [4.6.2 Rate Ratio Calculation](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . 31 [4.6.3 Acting as Time Master](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . 33 [4.6.3.1 Message Processing](#page-33-0) . . . . . . . . . . . . . . . . . . . 34

[4.6.3.1.1 Frame Debouncing](#page-33-1) . . . . . . . . . . . . . . . . 34

4 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

[1.1 Protocol purpose and objectives](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Applicability of the protocol](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2.1 Constraints and assumptions](#page-6-0) . . . . . . . . . . . . . . . . . . . 7 [1.2.2 Limitations](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2.3 Accuracy](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3 Dependencies](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.3.1 Dependencies to other protocol layers](#page-7-1) . . . . . . . . . . . . . . 8 [1.3.2 Dependencies to other standards and norms](#page-7-2) . . . . . . . . . . 8 [1.3.3 Dependencies to the Application Layer](#page-7-3) . . . . . . . . . . . . . 8

**Contents**

[4.6.3.2 Message Field Calculation and Assembling](#page-33-2) . . . . . . 34

[4.6.4 Acting as Time Slave](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . 40 [4.6.4.1 Message processing](#page-39-2) . . . . . . . . . . . . . . . . . . . 40

[4.7 Time measurement with Switches](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . 51 [4.8 Pdelay and Time Synchronization measurement point](#page-52-0) . . . . . . . . . . 53 [4.9 Time Aware Bridge with GTM as Management CPU](#page-53-0) . . . . . . . . . . . 54 [4.10 Time Aware Bridge with GTM not as Management CPU](#page-55-0) . . . . . . . . . 56 [4.11 Error messages](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [4.12 Security Events](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58

[5 Configuration parameters](#page-58-0) 59

[6 Protocol usage and guidelines](#page-62-0) 63

[7 References](#page-63-0) 64

[A Change history of AUTOSAR traceable items](#page-64-0) 65

5 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

[lease R23-11](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [A.1.1 Added Specification Items in R23-11](#page-64-2) . . . . . . . . . . . . . . . 65 [A.1.2 Changed Specification Items in R23-11](#page-64-3) . . . . . . . . . . . . . 65 [A.1.3 Deleted Specification Items in R23-11](#page-64-4) . . . . . . . . . . . . . . 65

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-64-1)

[4.6.4.2 Message Field Validation and Disassembling](#page-40-1) . . . . . 41

[4.6.3.2.1 SGW Calculation](#page-34-0) . . . . . . . . . . . . . . . . . 35 [4.6.3.2.2 OFS Calculation](#page-34-1) . . . . . . . . . . . . . . . . . . 35 [4.6.3.2.3 CRC Calculation](#page-34-2) . . . . . . . . . . . . . . . . . . 35 [4.6.3.2.3.1 AUTOSAR](#page-35-0) *Sub-TLV*:Time Secured . . . 36 [4.6.3.2.3.2 AUTOSAR Sub-TLV:Status secured](#page-37-0) . . . 38 [4.6.3.2.3.3 AUTOSAR Sub-TLV:UserData secured](#page-37-1) . 38 [4.6.3.2.3.4 AUTOSAR Sub-TLV:OFS secured](#page-37-2) . . . . 38 [4.6.3.2.4 Sequence Counter \(sequenceId\) Calculation](#page-37-3) . . 38 [4.6.3.2.5 ICV Generation](#page-38-0) . . . . . . . . . . . . . . . . . . 39 [4.6.3.2.6 Message Assembling](#page-39-0) . . . . . . . . . . . . . . . 40

[4.6.4.1.1 Frame Debouncing](#page-40-0) . . . . . . . . . . . . . . . . 41

[4.6.4.2.1 SGW Calculation](#page-42-0) . . . . . . . . . . . . . . . . . 43 [4.6.4.2.2 OFS Calculation](#page-43-0) . . . . . . . . . . . . . . . . . . 44 [4.6.4.2.3 UserData Processing](#page-43-1) . . . . . . . . . . . . . . . 44 [4.6.4.2.4 CRC Validation](#page-43-2) . . . . . . . . . . . . . . . . . . . 44 [4.6.4.2.4.1 AUTOSAR Sub-TLV:Time Secured](#page-44-0) . . . . 45 [4.6.4.2.4.2 AUTOSAR Sub-TLV:Status secured](#page-46-0) . . . 47 [4.6.4.2.4.3 AUTOSAR Sub-TLV:UserData secured](#page-46-1) . 47 [4.6.4.2.4.4 AUTOSAR Sub-TLV:OFS secured](#page-46-2) . . . . 47 [4.6.4.2.5 Sequence Counter \(sequenceId\) Validation](#page-46-3) . . . 47 [4.6.4.2.6 ICV Verification](#page-48-0) . . . . . . . . . . . . . . . . . . 49 [4.6.4.2.7 Message Disassembling](#page-49-0) . . . . . . . . . . . . . 50

<span id="page-5-0"></span>**1 Introduction and overview**

the AUTOSAR Time synchronization Protocol.

in terms of the following items:

service facility.

This protocol specification specifies the format, message sequences and semantics of

The Time synchronization Protocol handles the distribution of time information over Ethernet. The Ethernet mechanism is based on existing PTP (Precision Time Protocol) mechanisms that are described in standards like IEEE1588 (IEEE Standard for a Precision Clock Synchronization Protocol for Networked Measurement and Control Systems) and IEEE802.1AS (Timing and Synchronization for Time-Sensitive Applications in Bridged Local Area Networks). IEEE802.1AS, also known as gPTP (generalized Precision Time Protocol), can be seen as a profile (or subset) for using IEEE1588. However, neither IEEE1588 nor IEEE802.1AS have been developed considering automotive requirements. Therefore, the Time Synchronization over Ethernet uses the current mechanisms as defined in IEEE802.1AS with specific extensions and/or restrictions. Automotive Ethernet networks deviate from commercial Ethernet networks

• The network is static, i.e. components like ECUs, switches and characteristics like cable length, don't change during operation or even after switching off and switching on the vehicle. Components of course may be unavailable (due to failure situations or by purpose) but mostly only change when the vehicle is at a

Therefore, dynamic mechanisms like determining the Global Time Master (denoted as grandmaster in IEEE802.1AS) by the best master clock algorithm (BMCA) during operation are not required. It is also possible to omit the cyclic measurement of link delays on Ethernet links due to the static nature of the automotive network and restrict

• synchronize time bases and the corresponding Ethernet messages

The concept is targeted at supporting time-critical and safety-related automotive applications such as airbag systems and braking systems. This doesn't mean that the concept has all that is required by such systems though, but crucial timing-related fea-

6 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

• Role and functions of ECUs is known and defined a priori

mechanisms that belonging to dynamic network topology.

• measure time differences between Ethernet frames

tures that cannot be deferred to implementation are considered.

<span id="page-5-1"></span>**1.1 Protocol purpose and objectives**

The Time synchronization protocol is used to

<span id="page-5-2"></span>**1.2 Applicability of the protocol**

The concept is also targeted to secure the time bases to support security-critical usecases such as digital certificate validity check and secure logging. It is also important to secure the time bases used in time-critical and safety-related automotive applications.

This document specifies the AUTOSAR Time Synchronization Protocol. It was created during elaboration of the AUTOSAR Foundation Standard 1.5.0 which took place in parallel to the development of the AUTOSAR Classic Standard 4.4.0. It already reflects all changes implied to TimeSyncOverEthernet by the work which was done for

• No support of Announce and Signaling messages, like specified in [\[1,](#page-63-1) IEEE 802.1

• The reception of a Pdelay\_Req is not taken as a pre-condition to start with the

• While IEEE 802.1AS states, that IEEE 802.1AS message shall not have a VLAN tag nor a priority tag, the Time synchronization protocol would allow Time Synchronization on VLANs under the condition, that the switch HW supports forwarding of reserved multicast addresses using the range of 01:80:C2:00:00:00 .. 0F

• 'CRC secured' in the context of this document refers to CRC integrity protection mechanism and does not imply that CRC is used as a cybersecurity solution.

The accuracy of Time Synchronization depends on various factors (e.g., oscillator accuracy, number of bridges in the network path, configuration, ...). Refer to [\[2,](#page-63-2) EXP Time Sensitive Network Features], chapter "Accuracy of Time Synchronization", for recommendations on how to properly configure the overall system for highest possible

7 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

• No support of BMCA protocol, like specified in [\[1,](#page-63-1) IEEE 802.1 AS]

• No support of securing the messages of Pdelay protocol.

<span id="page-6-0"></span>**1.2.1 Constraints and assumptions**

transmission of Sync messages.

AUTOSAR Classic Platform.

<span id="page-6-1"></span>**1.2.2 Limitations**

AS].

<span id="page-6-2"></span>**1.2.3 Accuracy**

accuracy.

<span id="page-7-0"></span>**1.3 Dependencies**

<span id="page-7-1"></span>**1.3.1 Dependencies to other protocol layers**

There are no dependencies to other protocols.

VLAN characteristics refer to [\[3,](#page-63-3) IEEE 802.1Q].

<span id="page-7-3"></span>**1.3.3 Dependencies to the Application Layer**

There are no dependencies to the application layer.

<span id="page-7-2"></span>**1.3.2 Dependencies to other standards and norms**

The AUTOSAR Time Synchronization protocol is derived from [\[1,](#page-63-1) IEEE 802.1 AS]. For

8 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

[\[PRS\\_TS\\_00249\]](#page-48-1) [\[PRS\\_TS\\_00250\]](#page-48-2)

[\[PRS\\_TS\\_00016\]](#page-33-3) [\[PRS\\_TS\\_00050\]](#page-33-4) [\[PRS\\_TS\\_00186\]](#page-33-5) [\[PRS\\_TS\\_00242\]](#page-40-2)

[\[PRS\\_TS\\_00002\]](#page-13-4) [\[PRS\\_TS\\_00003\]](#page-29-0) [\[PRS\\_TS\\_00004\]](#page-28-0) [\[PRS\\_TS\\_00005\]](#page-13-5) [\[PRS\\_TS\\_00011\]](#page-30-1) [\[PRS\\_TS\\_00012\]](#page-30-2) [\[PRS\\_TS\\_00016\]](#page-33-3) [\[PRS\\_TS\\_00018\]](#page-33-6) [\[PRS\\_TS\\_00023\]](#page-39-3) [\[PRS\\_TS\\_00025\]](#page-39-4) [\[PRS\\_TS\\_00028\]](#page-14-2) [\[PRS\\_TS\\_00050\]](#page-33-4) [\[PRS\\_TS\\_00053\]](#page-50-1) [\[PRS\\_TS\\_00054\]](#page-51-0) [\[PRS\\_TS\\_00055\]](#page-52-1) [\[PRS\\_TS\\_00056\]](#page-52-2) [\[PRS\\_TS\\_00057\]](#page-53-1) [\[PRS\\_TS\\_00058\]](#page-54-0) [\[PRS\\_TS\\_00059\]](#page-55-1) [\[PRS\\_TS\\_00060\]](#page-56-0) [\[PRS\\_TS\\_00061\]](#page-14-3) [\[PRS\\_TS\\_00062\]](#page-16-1) [\[PRS\\_TS\\_00063\]](#page-16-2) [\[PRS\\_TS\\_00066\]](#page-22-2) [\[PRS\\_TS\\_00067\]](#page-22-3) [\[PRS\\_TS\\_00068\]](#page-22-4) [\[PRS\\_TS\\_00069\]](#page-23-2) [\[PRS\\_TS\\_00070\]](#page-23-3) [\[PRS\\_TS\\_00071\]](#page-23-4) [\[PRS\\_TS\\_00075\]](#page-23-5) [\[PRS\\_TS\\_00077\]](#page-24-4) [\[PRS\\_TS\\_00079\]](#page-24-5) [\[PRS\\_TS\\_00086\]](#page-24-6) [\[PRS\\_TS\\_00104\]](#page-39-5) [\[PRS\\_TS\\_00141\]](#page-30-3) [\[PRS\\_TS\\_00142\]](#page-30-4) [\[PRS\\_TS\\_00149\]](#page-30-5) [\[PRS\\_TS\\_00154\]](#page-28-1) [\[PRS\\_TS\\_00163\]](#page-13-6) [\[PRS\\_TS\\_00164\]](#page-28-2) [\[PRS\\_TS\\_00166\]](#page-54-1) [\[PRS\\_TS\\_00167\]](#page-54-2) [\[PRS\\_TS\\_00168\]](#page-57-2) [\[PRS\\_TS\\_00169\]](#page-57-3) [\[PRS\\_TS\\_00170\]](#page-57-4) [\[PRS\\_TS\\_00171\]](#page-57-5) [\[PRS\\_TS\\_00181\]](#page-14-4) [\[PRS\\_TS\\_00206\]](#page-13-7) [\[PRS\\_TS\\_00207\]](#page-56-1) [\[PRS\\_TS\\_00208\]](#page-56-2) [\[PRS\\_TS\\_00209\]](#page-56-3) [\[PRS\\_TS\\_00210\]](#page-29-1) [\[PRS\\_TS\\_00219\]](#page-28-3) [\[PRS\\_TS\\_00256\]](#page-23-6) [\[PRS\\_TS\\_00257\]](#page-23-7) [\[PRS\\_TS\\_00262\]](#page-32-1)

[\[PRS\\_TS\\_00264\]](#page-29-2)

[\[PRS\\_TS\\_00219\]](#page-28-3)

[\[PRS\\_TS\\_00094\]](#page-34-3)

[\[PRS\\_TS\\_00156\]](#page-42-1)

[\[PRS\\_TS\\_00213\]](#page-42-4)

[\[PRS\\_TS\\_00004\]](#page-28-0) [\[PRS\\_TS\\_00025\]](#page-39-4) [\[PRS\\_TS\\_00164\]](#page-28-2) [\[PRS\\_TS\\_00210\]](#page-29-1)

[\[PRS\\_TS\\_00094\]](#page-34-3) [\[PRS\\_TS\\_00156\]](#page-42-1) [\[PRS\\_TS\\_00211\]](#page-42-2) [\[PRS\\_TS\\_00212\]](#page-42-3)

<span id="page-8-0"></span>**2 Protocol Requirements**

<span id="page-8-1"></span>**2.1 Requirements Traceability**

<span id="page-8-8"></span>**[RS\_TS\_00039]** The implementation of Time

information

<span id="page-8-4"></span>**[RS\_TS\_20047]** The Timesync over Ethernet module

<span id="page-8-2"></span>**[RS\_TS\_20048]** The Timesync over Ethernet module

<span id="page-8-3"></span>**[RS\_TS\_20051]** The Timesync over Ethernet module

<span id="page-8-5"></span>**[RS\_TS\_20052]** The configuration of the Time

<span id="page-8-7"></span>**[RS\_TS\_20053]** The configuration of the Time

<span id="page-8-6"></span>**[RS\_TS\_20054]** The Implementation of the Time

information

communication

shall detect and handle errors in synchronization protocol /

Synchronization over Ethernet module shall allow the module to work as a Time Master

Synchronization over Ethernet module shall allow the module to

Synchronization shall evaluate and propagate Time Gateway relevant

5

9 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

work as a Time Slave

**Requirement Description Satisfied by**

shall trigger Time Base Synchronization transmission

as AUTOSAR extensions

Synchronization shall provide Freshness Value (FV) to TSP modules required to secure the time

shall support IEEE 802.1AS as well

[\[PRS\\_TS\\_00053\]](#page-50-1) [\[PRS\\_TS\\_00054\]](#page-51-0) [\[PRS\\_TS\\_00055\]](#page-52-1) [\[PRS\\_TS\\_00056\]](#page-52-2) [\[PRS\\_TS\\_00057\]](#page-53-1) [\[PRS\\_TS\\_00058\]](#page-54-0) [\[PRS\\_TS\\_00059\]](#page-55-1) [\[PRS\\_TS\\_00060\]](#page-56-0) [\[PRS\\_TS\\_00166\]](#page-54-1) [\[PRS\\_TS\\_00167\]](#page-54-2) [\[PRS\\_TS\\_00168\]](#page-57-2) [\[PRS\\_TS\\_00169\]](#page-57-3) [\[PRS\\_TS\\_00170\]](#page-57-4) [\[PRS\\_TS\\_00171\]](#page-57-5) [\[PRS\\_TS\\_00207\]](#page-56-1) [\[PRS\\_TS\\_00208\]](#page-56-2)

[\[PRS\\_TS\\_00028\]](#page-14-2) [\[PRS\\_TS\\_00062\]](#page-16-1) [\[PRS\\_TS\\_00063\]](#page-16-2) [\[PRS\\_TS\\_00066\]](#page-22-2) [\[PRS\\_TS\\_00067\]](#page-22-3) [\[PRS\\_TS\\_00068\]](#page-22-4) [\[PRS\\_TS\\_00069\]](#page-23-2) [\[PRS\\_TS\\_00070\]](#page-23-3) [\[PRS\\_TS\\_00071\]](#page-23-4) [\[PRS\\_TS\\_00074\]](#page-23-8) [\[PRS\\_TS\\_00075\]](#page-23-5) [\[PRS\\_TS\\_00076\]](#page-24-7) [\[PRS\\_TS\\_00077\]](#page-24-4) [\[PRS\\_TS\\_00078\]](#page-24-8) [\[PRS\\_TS\\_00079\]](#page-24-5) [\[PRS\\_TS\\_00084\]](#page-24-9) [\[PRS\\_TS\\_00085\]](#page-24-10) [\[PRS\\_TS\\_00086\]](#page-24-6) [\[PRS\\_TS\\_00091\]](#page-33-7) [\[PRS\\_TS\\_00092\]](#page-33-8) [\[PRS\\_TS\\_00093\]](#page-33-9) [\[PRS\\_TS\\_00097\]](#page-34-4) [\[PRS\\_TS\\_00098\]](#page-35-1) [\[PRS\\_TS\\_00099\]](#page-35-2) [\[PRS\\_TS\\_00100\]](#page-36-0) [\[PRS\\_TS\\_00101\]](#page-37-4) [\[PRS\\_TS\\_00102\]](#page-37-5) [\[PRS\\_TS\\_00103\]](#page-37-6) [\[PRS\\_TS\\_00104\]](#page-39-5) [\[PRS\\_TS\\_00105\]](#page-40-3) [\[PRS\\_TS\\_00106\]](#page-40-4) [\[PRS\\_TS\\_00107\]](#page-40-5) [\[PRS\\_TS\\_00108\]](#page-41-0) [\[PRS\\_TS\\_00109\]](#page-41-1) [\[PRS\\_TS\\_00110\]](#page-43-3) [\[PRS\\_TS\\_00112\]](#page-43-4) [\[PRS\\_TS\\_00113\]](#page-44-1) [\[PRS\\_TS\\_00114\]](#page-45-0) [\[PRS\\_TS\\_00115\]](#page-46-4) [\[PRS\\_TS\\_00116\]](#page-46-5) [\[PRS\\_TS\\_00117\]](#page-46-6) [\[PRS\\_TS\\_00118\]](#page-49-1) [\[PRS\\_TS\\_00119\]](#page-49-2) [\[PRS\\_TS\\_00120\]](#page-50-2) [\[PRS\\_TS\\_00157\]](#page-44-2) [\[PRS\\_TS\\_00181\]](#page-14-4) [\[PRS\\_TS\\_00182\]](#page-34-5) [\[PRS\\_TS\\_00183\]](#page-43-5) [\[PRS\\_TS\\_00184\]](#page-35-3) [\[PRS\\_TS\\_00185\]](#page-43-6) [\[PRS\\_TS\\_00187\]](#page-37-7) [\[PRS\\_TS\\_00188\]](#page-37-8) [\[PRS\\_TS\\_00189\]](#page-37-9) [\[PRS\\_TS\\_00190\]](#page-38-1) [\[PRS\\_TS\\_00191\]](#page-38-2) [\[PRS\\_TS\\_00192\]](#page-46-7) [\[PRS\\_TS\\_00193\]](#page-46-8) [\[PRS\\_TS\\_00194\]](#page-46-9) [\[PRS\\_TS\\_00195\]](#page-46-10) [\[PRS\\_TS\\_00196\]](#page-46-11) [\[PRS\\_TS\\_00197\]](#page-47-0) [\[PRS\\_TS\\_00198\]](#page-47-1) [\[PRS\\_TS\\_00199\]](#page-47-2) [\[PRS\\_TS\\_00200\]](#page-47-3) [\[PRS\\_TS\\_00214\]](#page-42-5) [\[PRS\\_TS\\_00215\]](#page-44-3) [\[PRS\\_TS\\_00216\]](#page-43-7) [\[PRS\\_TS\\_00217\]](#page-43-8)

[\[PRS\\_TS\\_00209\]](#page-56-3)

[\[PRS\\_TS\\_00257\]](#page-23-7)

[\[PRS\\_TS\\_00257\]](#page-23-7)

5

10 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

[\[PRS\\_TS\\_00028\]](#page-14-2) [\[PRS\\_TS\\_00062\]](#page-16-1) [\[PRS\\_TS\\_00063\]](#page-16-2) [\[PRS\\_TS\\_00066\]](#page-22-2) [\[PRS\\_TS\\_00067\]](#page-22-3) [\[PRS\\_TS\\_00068\]](#page-22-4) [\[PRS\\_TS\\_00069\]](#page-23-2) [\[PRS\\_TS\\_00070\]](#page-23-3) [\[PRS\\_TS\\_00071\]](#page-23-4) [\[PRS\\_TS\\_00074\]](#page-23-8) [\[PRS\\_TS\\_00075\]](#page-23-5) [\[PRS\\_TS\\_00076\]](#page-24-7) [\[PRS\\_TS\\_00077\]](#page-24-4) [\[PRS\\_TS\\_00078\]](#page-24-8) [\[PRS\\_TS\\_00079\]](#page-24-5) [\[PRS\\_TS\\_00084\]](#page-24-9) [\[PRS\\_TS\\_00085\]](#page-24-10) [\[PRS\\_TS\\_00086\]](#page-24-6) [\[PRS\\_TS\\_00092\]](#page-33-8) [\[PRS\\_TS\\_00103\]](#page-37-6) [\[PRS\\_TS\\_00104\]](#page-39-5) [\[PRS\\_TS\\_00105\]](#page-40-3) [\[PRS\\_TS\\_00106\]](#page-40-4) [\[PRS\\_TS\\_00118\]](#page-49-1) [\[PRS\\_TS\\_00119\]](#page-49-2) [\[PRS\\_TS\\_00120\]](#page-50-2) [\[PRS\\_TS\\_00181\]](#page-14-4) [\[PRS\\_TS\\_00217\]](#page-43-8) [\[PRS\\_TS\\_00218\]](#page-43-9) [\[PRS\\_TS\\_00256\]](#page-23-6)

4

**Requirement Description Satisfied by**

shall access all communication ports belonging to Time Synchronization

shall support means to protect the Time Synchronization protocol

<span id="page-9-2"></span>**[RS\_TS\_20059]** The Timesync over Ethernet module

<span id="page-9-0"></span>**[RS\_TS\_20061]** The Timesync over Ethernet module

<span id="page-9-1"></span>**[RS\_TS\_20062]** The Timesync over Ethernet module

shall support user specific data within

the time measurement and synchronization protocol

[\[PRS\\_TS\\_00092\]](#page-33-8) [\[PRS\\_TS\\_00095\]](#page-34-6) [\[PRS\\_TS\\_00103\]](#page-37-6) [\[PRS\\_TS\\_00104\]](#page-39-5) [\[PRS\\_TS\\_00105\]](#page-40-3) [\[PRS\\_TS\\_00106\]](#page-40-4) [\[PRS\\_TS\\_00110\]](#page-43-3) [\[PRS\\_TS\\_00117\]](#page-46-6) [\[PRS\\_TS\\_00118\]](#page-49-1) [\[PRS\\_TS\\_00119\]](#page-49-2) [\[PRS\\_TS\\_00120\]](#page-50-2) [\[PRS\\_TS\\_00216\]](#page-43-7)

[\[PRS\\_TS\\_00003\]](#page-29-0) [\[PRS\\_TS\\_00011\]](#page-30-1) [\[PRS\\_TS\\_00012\]](#page-30-2) [\[PRS\\_TS\\_00140\]](#page-29-3) [\[PRS\\_TS\\_00141\]](#page-30-3) [\[PRS\\_TS\\_00142\]](#page-30-4) [\[PRS\\_TS\\_00143\]](#page-30-6) [\[PRS\\_TS\\_00149\]](#page-30-5) [\[PRS\\_TS\\_00262\]](#page-32-1) [\[PRS\\_TS\\_00264\]](#page-29-2)

[\[PRS\\_TS\\_00063\]](#page-16-2) [\[PRS\\_TS\\_00071\]](#page-23-4) [\[PRS\\_TS\\_00093\]](#page-33-9) [\[PRS\\_TS\\_00104\]](#page-39-5) [\[PRS\\_TS\\_00105\]](#page-40-3) [\[PRS\\_TS\\_00107\]](#page-40-5) [\[PRS\\_TS\\_00108\]](#page-41-0) [\[PRS\\_TS\\_00109\]](#page-41-1) [\[PRS\\_TS\\_00220\]](#page-23-9) [\[PRS\\_TS\\_00221\]](#page-24-11) [\[PRS\\_TS\\_00222\]](#page-25-0) [\[PRS\\_TS\\_00223\]](#page-25-1) [\[PRS\\_TS\\_00224\]](#page-25-2) [\[PRS\\_TS\\_00225\]](#page-25-3) [\[PRS\\_TS\\_00226\]](#page-25-4) [\[PRS\\_TS\\_00227\]](#page-25-5) [\[PRS\\_TS\\_00228\]](#page-25-6) [\[PRS\\_TS\\_00229\]](#page-25-7) [\[PRS\\_TS\\_00230\]](#page-26-2) [\[PRS\\_TS\\_00231\]](#page-26-3) [\[PRS\\_TS\\_00232\]](#page-26-4) [\[PRS\\_TS\\_00233\]](#page-26-5) [\[PRS\\_TS\\_00234\]](#page-38-3) [\[PRS\\_TS\\_00235\]](#page-38-4) [\[PRS\\_TS\\_00236\]](#page-38-5) [\[PRS\\_TS\\_00237\]](#page-38-6) [\[PRS\\_TS\\_00238\]](#page-38-7) [\[PRS\\_TS\\_00239\]](#page-38-8) [\[PRS\\_TS\\_00240\]](#page-39-6) [\[PRS\\_TS\\_00241\]](#page-40-6) [\[PRS\\_TS\\_00242\]](#page-40-2) [\[PRS\\_TS\\_00243\]](#page-48-3) [\[PRS\\_TS\\_00244\]](#page-48-4) [\[PRS\\_TS\\_00245\]](#page-48-5) [\[PRS\\_TS\\_00246\]](#page-48-6) [\[PRS\\_TS\\_00247\]](#page-48-7) [\[PRS\\_TS\\_00248\]](#page-48-8) [\[PRS\\_TS\\_00249\]](#page-48-1) [\[PRS\\_TS\\_00250\]](#page-48-2) [\[PRS\\_TS\\_00251\]](#page-49-3) [\[PRS\\_TS\\_00252\]](#page-49-4) [\[PRS\\_TS\\_00253\]](#page-56-4) [\[PRS\\_TS\\_00254\]](#page-56-5) [\[PRS\\_TS\\_00255\]](#page-56-6) [\[PRS\\_TS\\_00257\]](#page-23-7) [\[PRS\\_TS\\_00258\]](#page-49-5)

[\[PRS\\_TS\\_00261\]](#page-31-2) [\[PRS\\_TS\\_00263\]](#page-32-2)

[\[PRS\\_TS\\_00219\]](#page-28-3)

4

**Requirement Description Satisfied by**

shall support measuring the peer-to-peer delay using the IEEE 802.1AS peer-to-peer delay

shall use the Time Synchronization protocol for Synchronized Time Bases to transmit and receive Offset

shall enable time synchronization on peer-to-peer and multidrop topologies

shall support means to secure the Time Synchronization protocol

<span id="page-10-3"></span>**[RS\_TS\_20075]** Rate Ratio Calculation [\[PRS\\_TS\\_00259\]](#page-31-0) [\[PRS\\_TS\\_00260\]](#page-31-1)

**Table 2.1: RequirementsTracing**

11 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

<span id="page-10-4"></span>**[RS\_TS\_20063]** The Timesync over Ethernet module

Time Bases

mechanism.

<span id="page-10-1"></span>**[RS\_TS\_20071]** The Timesync over Ethernet module

<span id="page-10-0"></span>**[RS\_TS\_20072]** The Timesync over Ethernet module

<span id="page-10-2"></span>**[RS\_TS\_20066]** The Timesync over Ethernet module

<span id="page-11-0"></span>**3 Definition of terms and acronyms**

<span id="page-11-1"></span>**3.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

(G)TD (Global) Time Domain (G)TM (Global) Time Master

AVB Audio Video Bridging

CID Company ID (IEEE)

GM(C) Grand Master (Clock) ICV Integrity Check Value IDS Intrusion Detection System OFS Offset synchronization

PDU Protocol Data Unit PTP Precision Time Protocol

Timesync Time Synchronization

TG Time Gateway

TS Time Slave

TSD Time Sub-domain

VLAN Virtual Local Area Network

ETH Ethernet

BMCA Best Master Clock Algorithm

CRC Cyclic Redundancy Checksum

Follow\_Up Time transport message (Follow-Up)

<Bus>TSyn A bus specific Time Synchronization module

Debounce Time Minimum gap between two Tx messages with the same PDU

EthTSyn Time Synchronization Provider module for Ethernet

Pdelay Propagation / path delay as given in IEEE 802.1AS

TLV Type/Tag-Length-Value encoding scheme used by various proto-

<span id="page-11-3"></span>neighborRateRatio Neighbor Rate Ratio between the local clocks of the Peer Delay

<span id="page-11-4"></span>cumulativeScaledRateOffset cumulativeScaledRateOffset as defined by [\[1,](#page-63-1) IEEE 802.1 AS] t1 Egress timestamp of the Pdelay\_Req message on Peer Delay Initiator side (refer to [Figure](#page-28-4) [4.1\)](#page-28-4) t2 Ingress timestamp of the Pdelay\_Req message on Peer Delay Responder side (refer to [Figure](#page-28-4) [4.1\)](#page-28-4)

12 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

<span id="page-11-2"></span>linkDelay neighborPropDelay as defined by [\[1,](#page-63-1) IEEE 802.1 AS]

cols (e.g. IEEE 802.1AS) to encode data elements

by [\[1,](#page-63-1) IEEE 802.1 AS] (refer to [\[PRS\\_TS\\_00259\]](#page-31-0))

Responder and the Peer Delay Initiator according to as defined

Pdelay\_Req Propagation / path delay request message Pdelay\_Resp Propagation / path delay response message Pdelay\_Resp\_Follow\_Up Propagation / path delay Follow-Up message

StbM Synchronized Time-Base Manager

Sync Time synchronization message (Sync)

**Abbreviation / Acronym: Description:**

<span id="page-12-0"></span>t3 Egress timestamp of the Pdelay\_Resp message on Peer Delay Responder side (refer to [Figure](#page-28-4) [4.1\)](#page-28-4)

<span id="page-12-1"></span>t4 Ingress timestamp of the Pdelay\_Resp message on Peer Delay

13 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

Initiator side (refer to [Figure](#page-28-4) [4.1\)](#page-28-4) to [\[PRS\\_TS\\_00259\]](#page-31-0)

<span id="page-13-4"></span>**[PRS\_TS\_00002]** dThe Time Master and Time Slave shall use the default configuration values as defined by [\[1,](#page-63-1) IEEE 802.1 AS] (e.g. MAC destination address or Ethernet

<span id="page-13-5"></span>**[PRS\_TS\_00005]** dThe Time Master and Time Slave shall start their protocol state

<span id="page-13-7"></span>**[PRS\_TS\_00206]** dThe Time Master and Time Slave shall ignore the Announce mes-

<span id="page-13-6"></span>**[PRS\_TS\_00163]** dIf [FramePrio](#page-58-1) exists, a frame format with priority and VLAN tags shall be used. Otherwise a frame format without priority and VLAN tags shall be used.c

Some message extensions to the [\[1,](#page-63-1) IEEE 802.1 AS] are required. This is accomplished by a new AUTOSAR specific *TLV*, which is using a new IEEE CID (0x1A75FB) belonging to AUTOSAR only. An IEEE 802.1AS *TLV* is only available for the messagetype Announce (not considered by this specification) and Follow\_Up (extended by this specification). The organizationId of the new *TLV* identifies the AUTOSAR

The AUTOSAR *TLV* contains *Sub-TLVs* which always consist of a Type, a Length and

The usage of the *CRC* is optional. To ensure a great variability between several time observing units, the configuration decides of how to handle the *CRC* of a secured *Sub-TLV*. If the receiver does not support the *CRC* calculation, it might be possible, that a

If the *CRC* option is used, one side effect must be considered. Due to the fact, that Pdelay messages do not contain any *TLV*, a *CRC* protection of the related timestamps is not possible. If applications using a *CRC* for Follow\_Up together with a non-static Pdelay, unprotected Pdelay time values have to be mixed with protected Follow\_Up

The usage of the *ICV* is optional. To ensure a great variability between several time observing units, the configuration decides on how to handle the *ICV* of a authenticated

14 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

receiver just uses the given values, without evaluating the *CRC* itself.

time values, while calculating the value of the corresponding Time Base.

frame type), if not otherwise specified within this specification.c*[\(RS\\_TS\\_20048\)](#page-8-2)*

machines without Announce message recognition.c*[\(RS\\_TS\\_20048\)](#page-8-2)*

<span id="page-13-0"></span>**4 Protocol specification**

sage on the receiver side.c*[\(RS\\_TS\\_20048\)](#page-8-2)*

*TLV*, which is succeeding the IEEE 802.1AS *TLV*.

<span id="page-13-2"></span>**4.2 VLAN Support**

<span id="page-13-3"></span>**4.3 Message format**

*[\(RS\\_TS\\_20048\)](#page-8-2)*

a data area.

<span id="page-13-1"></span>**4.1 General**

*Sub-TLV*. If the receiver does not support the *ICV* verification, it might be possible, that

If the *ICV* option is used, then one side effect must be considered. Due to the fact, that Pdelay messages do not contain any *TLV*, a *ICV* protection of the related timestamps is not possible. If applications using a *ICV* for Follow\_Up together with a non-static Pdelay, unprotected Pdelay time values have to be mixed with protected Follow\_Up

<span id="page-14-2"></span>**[PRS\_TS\_00028]** dThe message format, etc. shall be derived from [\[1,](#page-63-1) IEEE 802.1 AS] chapter 10. Media-independent layer specification and chapter 11. Media-dependent layer specification for full-duplex, point-to-point links, if not otherwise specified.c*[\(RS\\_-](#page-8-2)*

<span id="page-14-4"></span>**[PRS\_TS\_00181]** dThe byte order for multibyte values is Big Endian, which is equal to the byte order defined by [\[1,](#page-63-1) IEEE 802.1 AS].c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20061,](#page-9-0) [RS\\_-](#page-9-1)*

<span id="page-14-3"></span>**[PRS\_TS\_00061]** dIf [MessageCompliance](#page-59-0) is set to TRUE, Sync and Follow\_Up

The table below gives an overview, how an [\[1,](#page-63-1) IEEE 802.1 AS] conformant Sync looks

**flags** 2 6 Octet 0: 0x02, Octet

5

15 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

1 0 0x10

domainNumber = 0

correctionField

1: 0x08

format shall be supported acc. to [\[1,](#page-63-1) IEEE 802.1 AS].c*[\(RS\\_TS\\_20048\)](#page-8-2)*

**High Nibble Low Nibble Octets Offset Value**

**reserved versionPTP** 1 1 0x02 **messageLength** 2 2 44

**reserved** 1 5 0

**reserved** 4 16 0

**domainNumber** 1 4 (UInteger8)

**correctionField** 8 8 (Integer64)

a receiver just uses the given values, without verifying the *ICV* itself.

time values, while calculating the value of the corresponding Time Base.

*[TS\\_20048,](#page-8-2) [RS\\_TS\\_20061,](#page-9-0) [RS\\_TS\\_20062\)](#page-9-1)*

**Note:** This implies one Time Domain (0).

*Sync Message Header [IEEE 802.1AS]*

**type**

**transportSpecific message-**

<span id="page-14-1"></span>**4.3.1.1 Sync and Follow\_Up acc. to IEEE 802.1AS**

*[TS\\_20062\)](#page-9-1)*

like.

<span id="page-14-0"></span>**4.3.1 Header format**

10 20 (PortIdentity)

1 33 (Integer8) current-

Header]

34 0 [refer Sync Message

4

The table below gives an overview, how an [\[1,](#page-63-1) IEEE 802.1 AS] conformant Follow\_Up

**flags** 2 6 Octet 0: 0x00, Octet

5

16 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

**correctionField** 8 8 0..281474976710655ns

1 0 0x18

**sequenceId** 2 30 (UInteger16)

**control** 1 32 0

**High Nibble Low Nibble Octets Offset Value**

**High Nibble Low Nibble Octets Offset Value**

**reserved versionPTP** 1 1 0x02 **messageLength** 2 2 76

**reserved** 1 5 0

**reserved** 4 16 0

**control** 1 32 2

**domainNumber** 1 4 (UInteger8)

**sequenceId** 2 30 UInteger16)

**reserved** 10 34 0

**sourcePortIden-**

**logMessageInter-**

**PTP Message**

**Header**

looks like.

*Sync Message Fields [IEEE 802.1AS]*

**Follow\_Up Message Header [IEEE 802.1AS]**

*Follow\_Up Message Header [IEEE 802.1AS]*

**type**

**transportSpecific message-**

**sourcePortIden-**

**tity**

**tity**

**val**

AUTOSAR FO R23-11

portIdentity from origin Time Aware End Station

SyncSequenceId = (UInteger16) (prevSyncSequenceId+1)

LogSyncInterval

domainNumber = 0

(1ns = 2ˆ16 = 0x0000 0000

portIdentity from origin Time Aware End Station

SyncSequenceId

1: 0x08

0001 0000)

10 20 (PortIdentity)

LogSyncInterval

preciseOriginTimestamp

information TLV

1 33 (Integer8) current-

34 0 [refer Follow\_Up Message Header]

4 10 (Integer32)((RateRatio-1) \* 2 ˆ41)

10 34 (Timestamp)

3 7 1

2 14 0

12 16 0

4 28 0

<span id="page-16-1"></span>**[PRS\_TS\_00062]** dIf [MessageCompliance](#page-59-0) is set to FALSE, the Sync and Follow\_Up format shall be supported acc. to: [Follow\\_Up Message Header](#page-17-0) [\[AUTOSAR\]](#page-17-0)and [Sync Message Header \[AUTOSAR\]](#page-16-3)depending on configuration.c

<span id="page-16-2"></span>**[PRS\_TS\_00063]**{DRAFT} dIf [MessageCompliance](#page-59-0) is set to FALSE, the Follow\_Up shall contain an AUTOSAR *TLV*, depending on configuration.c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_-](#page-9-0)*

17 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

32 44 refer Follow\_Up

4

**logMessageInter-**

**PTP Message**

**preciseOrigin-Timestamp**

**organizationSub-**

**cumulativeScaledRateOffset**

**gmTimeBaseIndi-**

**PhaseChange**

**scaledLastGm-FreqChange**

**Type**

**cator**

**lastGm-**

**Follow\_Up information TLV**

**Header**

*Follow\_Up Message Fields [IEEE 802.1AS]*

*Follow\_Up information TLV [IEEE 802.1AS]*

<span id="page-16-0"></span>**4.3.1.2 Sync and Follow\_Up acc. to AUTOSAR**

*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20061,](#page-9-0) [RS\\_TS\\_20062\)](#page-9-1)*

*[TS\\_20061,](#page-9-0) [RS\\_TS\\_20062,](#page-9-1) [RS\\_TS\\_20072\)](#page-10-0)*

<span id="page-16-3"></span>**Message Header [AUTOSAR]**

**High Nibble Low Nibble Octets Offset Value**

**High Nibble Low Nibble Octets Offset Value**

**organizationId** 3 4 0x0080c2

**tlvType** 2 0 3 **lengthField** 2 2 28

**val**

1 0 0x10

*Sync Message Header [AUTOSAR]*

**type**

**transportSpecific message-**

**sourcePortIden-**

**logMessageInter-**

**PTP Message**

**Header**

**Sync Message Fields [AUTOSAR]**

*Follow\_Up Message Header [AUTOSAR]*

**type**

**transportSpecific message-**

**tity**

**val**

**High Nibble Low Nibble Octets Offset Value**

**reserved versionPTP** 1 1 0x02 **messageLength** 2 2 44

**reserved** 1 5 0

**reserved** 4 16 0

**control** 1 32 0

**High Nibble Low Nibble Octets Offset Value**

**High Nibble Low Nibble Octets Offset Value**

**reserved versionPTP** 1 1 0x02

**reserved** 1 5 0

**messageLength** 2 2 76+10+Sum(Sub-TLVs)

**flags** 2 6 Octet 0: 0x00, Octet

5

18 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

**domainNumber** 1 4 (UInteger8)

**reserved** 10 34 0

**domainNumber** 1 4 (UInteger8)

**correctionField** 8 8 (Integer64)

**sequenceId** 2 30 (UInteger16)

**flags** 2 6 Octet 0: 0x02,

AUTOSAR FO R23-11

domainNumber = 0..127

portIdentity from origin Time Aware End Station

Octet 1: 0x08

correctionField

SyncSequenceId = (UInteger16) (prevSyncSequenceId+1)

LogSyncInterval

domainNumber = 0..127

10 20 (PortIdentity)

1 33 (Integer8) current-

Header]

1: 0x08

34 0 [refer Sync Message

<span id="page-17-0"></span>1 0 0x18

0001 0000)

10 20 (PortIdentity)

1 33 (Integer8) current-

34 0 [referFollow\_Up Message Header]

44 [refer Follow\_Up

802.1AS]

4 10 (Integer32)((RateRatio-1) \* 2 ˆ41)

information TLV]

10 34 (Timestamp)

3 7 1

2 14 0

12 16 0

4 28 0

5

19 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

4

**correctionField** 8 8 0..281474976710655ns

**sequenceId** 2 30 (UInteger16)

32 + 10 + sum(Sub -TLVs)

**organizationId** 3 4 0x0080C2 [IEEE

**reserved** 4 16 0

**control** 1 32 2

**High Nibble Low Nibble Octets Offset Value**

**High Nibble Low Nibble Octets Offset Value**

**High Nibble Low Nibble Octets Offset Value**

**tlvType** 2 0 3

**tlvType** 2 0 3 **lengthField** 2 2 28

**sourcePortIden-**

**logMessageInter-**

**PTP Message**

**preciseOrigin-Timestamp**

**organizationSub-**

**cumulativeScaledRateOffset**

**gmTimeBaseIndi-**

**PhaseChange**

**scaledLastGm-FreqChange**

**AUTOSAR TLV Header**

**Type**

**cator**

**lastGm-**

**Follow\_Up information TLV**

**Header**

**Follow\_Up Message Fields [AUTOSAR]**

**Follow\_Up information TLV [IEEE 802.1AS]**

**Follow\_Up information TLV [AUTOSAR]**

**tity**

**val**

AUTOSAR FO R23-11

(1ns = 2ˆ16 = 0x0000 0000

portIdentity from origin Time Aware End Station

SyncSequenceId

LogSyncInterval

preciseOriginTimestamp

3 7 0x605676 [BCD coded

GlobalTimeEthTSyn]

messageLength] BitMask 0x02 [ domainNumber] BitMask 0x04 [ correctionField]

BitMask 0x08 [

BitMask 0x10 [ sequenceId]

riginTimestamp] BitMask 0x40 [reserved] BitMask 0x80 [reserved]

SyncToGTM = 0

SyncToSubDomain = 1] BitMask 0x02 [reserved] BitMask 0x04 [reserved] BitMask 0x08 [reserved] BitMask 0x10 [reserved] BitMask 0x20 [reserved] BitMask 0x40 [reserved] BitMask 0x80 [reserved]

sourcePortIdentity]

BitMask 0x20 [preciseO-

4

**lengthField** 2 0 6 + Sum(*Sub-TLVs*) **organizationId** 3 4 0x1A75FB [AUTOSAR]

**Type** 1 0 0x28 [Time secured]

**CRC\_Time\_Flags** 1 2 BitMask 0x01 [

**High Nibble Low Nibble Octets Offset Value**

**CRC\_Time\_0** 1 3 0..255 **CRC\_Time\_1** 1 4 0..255

**High Nibble Low Nibble Octets Offset Value**

**CRC\_Status** 1 3 0..255

**High Nibble Low Nibble Octets Offset Value**

**Length** 1 1 2

**Type** 1 0 0x50 [Status secured]

**Status** 1 2 BitMask 0x01 [SGW with

**Type** 1 0 0x51 [Status Not Secured] 5

20 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

**Length** 1 1 3

**organizationSub-**

**AUTOSAR Sub-TLV:Time Secured**

**AUTOSAR Sub-TLV:Status Secured**

**AUTOSAR Sub-TLV:Status Not Secured**

**Type**

SyncToGTM = 0

SyncToSubDomain = 1] BitMask 0x02 [reserved] BitMask 0x04 [reserved] BitMask 0x08 [reserved] BitMask 0x10 [reserved] BitMask 0x20 [reserved] BitMask 0x40 [reserved] BitMask 0x80 [reserved]

4

**Status** 1 2 BitMask 0x01 [SGW with

**Type** 1 0 0x60 [UserData secured]

**Type** 1 0 0x61 [UserData not secured]

**UserByte\_0** 1 3 0..255 (default: 0) **UserByte\_1** 1 4 0..255 (default: 0) **UserByte\_2** 1 5 0..255 (default: 0)

**UserByte\_0** 1 3 0..255 (default: 0) **UserByte\_1** 1 4 0..255 (default: 0) **UserByte\_2** 1 5 0..255 (default: 0)

**Type** 1 0 0x44 [OFS secured]

**OfsTimeSec** 6 3 0..281474976710655s

5

21 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

**OfsTimeNSec** 4 9 0..999999999ns

**Length** 1 1 2

**reserved** 1 3 0

**Length** 1 1 5 **UserDataLength** 1 2 1..3

**High Nibble Low Nibble Octets Offset Value**

**CRC\_UserData** 1 6 0..255

**High Nibble Low Nibble Octets Offset Value**

**Length** 1 1 5 **UserDataLength** 1 2 1..3

**reserved** 1 6 0

**High Nibble Low Nibble Octets Offset Value**

**Length** 1 1 17 **OfsTimeDomain** 1 2 0..127

**AUTOSAR Sub-TLV:UserData Secured**

**AUTOSAR Sub-TLV:UserData Not Secured**

**AUTOSAR Sub-TLV:OFS Secured**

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

**Type** 1 0 0x70 [Time Authenticated]

5

22 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

**reserved** 1 18 0

**High Nibble Low Nibble Octets Offset Value**

**Length** 1 1 2..216

**AUTOSAR Sub-TLV:Time Authenticated**

**CRC\_OFS** 1 18 0..255

**High Nibble Low Nibble Octets Offset Value**

**Length** 1 1 17 **OfsTimeDomain** 1 2 0..127

**AUTOSAR Sub-TLV:OFS Not Secured**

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

<span id="page-22-2"></span>**[PRS\_TS\_00066]** dThe messageLength of the Follow\_Up Message Header has to be adapted according to the length of all existing *TLVs*.c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_-](#page-9-0)*

<span id="page-22-3"></span>**[PRS\_TS\_00067]** dThe AUTOSAR *TLV* Header has a multiplicity of 1.c*[\(RS\\_TS\\_20048,](#page-8-2)*

<span id="page-22-4"></span>**[PRS\_TS\_00068]** dIf an AUTOSAR *TLV* Header exists, at least one AUTOSAR or OEM

23 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

*Sub-TLV* must exist as well.c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20061,](#page-9-0) [RS\\_TS\\_20062\)](#page-9-1)*

1 3 0..4

(in Bytes)

1 4 This field is optional.

0..64 Bits

5 This field is optional.

Number is 0)

octets.

**SequenceNum-**

**FreshnessValue-**

*[20061,](#page-9-0) [RS\\_TS\\_20062\)](#page-9-1)*

<span id="page-22-1"></span>**4.3.1.4 AUTOSAR** *TLV* **Header**

*[RS\\_TS\\_20061,](#page-9-0) [RS\\_TS\\_20062\)](#page-9-1)*

**FV** FVL (in

**ICV** I 4+1+FVL

<span id="page-22-0"></span>**4.3.1.3 Follow\_Up Message Header [AUTOSAR]**

**ber**

**Length**

<span id="page-23-2"></span>**[PRS\_TS\_00069]** dIf an *AUTOSAR TLV* Header exists, the lengthField shall be adapted according to the accumulated size of the subsequent *AUTOSAR and OEM*

In addition to *Sub-TLVs* defined by AUTOSAR it is allowed to also use OEM specific

<span id="page-23-6"></span>**[PRS\_TS\_00256]**{DRAFT} dOEM *Sub-TLVs* shall have a Type field in the range of 0xA0 to 0xFF. The AUTOSAR Time Synchronization protocol shall reserve this range

<span id="page-23-3"></span>**[PRS\_TS\_00070]** dIf an AUTOSAR or *Sub-TLV* exists, it shall be placed after the

<span id="page-23-4"></span>**[PRS\_TS\_00071]**{DRAFT} dIf more than one AUTOSAR or OEM *Sub-TLV* exists, each *Sub-TLV* shall be placed after the preceding *Sub-TLV* without gaps.c*[\(RS\\_TS\\_20048,](#page-8-2)*

**Note:** If more than one *Sub-TLV* exists, the position of each *Sub-TLV* is arbitrary except *Sub-TLV*:Time Authenticated. It is assumed that the order of the *Sub-TLVs*

<span id="page-23-7"></span>**[PRS\_TS\_00257]**{DRAFT} dIf a *Sub-TLV*:Time Authenticated exists, a Time Master shall place it after the last AUTOSAR *Sub-TLV*.c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20061,](#page-9-0) [RS\\_-](#page-9-1)*

**Note:** OEM *Sub-TLVs* can be placed before or after a *Sub-TLV*:Time Authenticated. If being placed after *Sub-TLV*:Time Authenticated the OEM *Sub-TLVs* are not crypto-

<span id="page-23-9"></span>**[PRS\_TS\_00220]**{DRAFT} dAll AUTOSAR and OEM *Sub-TLVs* shall have a Type field

<span id="page-23-8"></span>**[PRS\_TS\_00074]** dThe AUTOSAR *Sub-TLV*:Time Secured has a multiplicity of 1 and

<span id="page-23-5"></span>**[PRS\_TS\_00075]** dIf [MessageCompliance](#page-59-0) is FALSE and [TxSubTLVTime](#page-59-1) is set to TRUE, the Time Master shall send a Follow\_Up, which contains an AUTOSAR *Sub-*

24 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

is only available, if *CRC* protection is required.c*[\(RS\\_TS\\_20061,](#page-9-0) [RS\\_TS\\_20062\)](#page-9-1)*

*TLV*:Time Secured.c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20061,](#page-9-0) [RS\\_TS\\_20062\)](#page-9-1)*

of length 1 (byte) and a Length field of length 1 (byte).c*[\(RS\\_TS\\_20072\)](#page-10-0)*

Length field has been limited to 1 byte for resource efficiency.

AUTOSAR *TLV* Header.c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20061,](#page-9-0) [RS\\_TS\\_20062\)](#page-9-1)*

*Sub-TLVs*.c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20061,](#page-9-0) [RS\\_TS\\_20062\)](#page-9-1)*

for OEM specific *Sub-TLVs*.c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20062\)](#page-9-1)*

*[RS\\_TS\\_20061,](#page-9-0) [RS\\_TS\\_20062,](#page-9-1) [RS\\_TS\\_20072\)](#page-10-0)*

graphically protected (refer to [\[PRS\\_TS\\_00238\]](#page-38-7)).

<span id="page-23-1"></span>**4.3.1.6 AUTOSAR** *Sub-TLV***:Time Secured**

*[TS\\_20062,](#page-9-1) [RS\\_TS\\_20072\)](#page-10-0)*

**Rationale:**

does not change during runtime for a given configuration.

<span id="page-23-0"></span>**4.3.1.5 AUTOSAR and OEM Sub-TLVs**

*Sub-TLVs*.

<span id="page-24-0"></span>**4.3.1.7 AUTOSAR** *Sub-TLV***:Status Secured / Not Secured**

<span id="page-24-1"></span>**4.3.1.8 AUTOSAR** *Sub-TLV***:UserData Secured / Not Secured**

cured.c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20061,](#page-9-0) [RS\\_TS\\_20062\)](#page-9-1)*

<span id="page-24-2"></span>**4.3.1.9 AUTOSAR** *Sub-TLV***:OFS Secured / Not Secured**

*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20061,](#page-9-0) [RS\\_TS\\_20062\)](#page-9-1)*

*[RS\\_TS\\_20062\)](#page-9-1)*

*[TS\\_20061,](#page-9-0) [RS\\_TS\\_20062\)](#page-9-1)*

127.c*[\(RS\\_TS\\_20061,](#page-9-0) [RS\\_TS\\_20062\)](#page-9-1)*

*[TS\\_20048,](#page-8-2) [RS\\_TS\\_20061,](#page-9-0) [RS\\_TS\\_20062\)](#page-9-1)*

multiplicity of 5.c*[\(RS\\_TS\\_20072\)](#page-10-0)*

<span id="page-24-3"></span>**4.3.1.10 AUTOSAR** *Sub-TLV***:Time Authenticated**

*[TS\\_20062\)](#page-9-1)*

load bytes on bit-level.

<span id="page-24-7"></span>**[PRS\_TS\_00076]** dThe AUTOSAR *Sub-TLV*:Status has a multiplicity of 1 and can either be *CRC* protected (Status Secured) or not (Status Not Secured).c*[\(RS\\_TS\\_20061,](#page-9-0)*

<span id="page-24-4"></span>**[PRS\_TS\_00077]** dIf [MessageCompliance](#page-59-0) is set to FALSE and [TxSubTLVSta](#page-60-0)[tus](#page-60-0) is set to TRUE, the Time Master shall send a Follow\_Up, which contains an AUTOSAR Sub-TLV:Status Secured or Sub-TLV:Status Not Secured.c

<span id="page-24-8"></span>**[PRS\_TS\_00078]** dThe AUTOSAR *Sub-TLV*:UserData has a multiplicity of 1 and can either be *CRC* protected (UserData Secured) or not (UserData Not Secured).c*[\(RS\\_-](#page-9-0)*

<span id="page-24-5"></span>**[PRS\_TS\_00079]** dIf [MessageCompliance](#page-59-0) is set to FALSE and [TxSubTLVUser-](#page-60-1)[Data](#page-60-1) is set to TRUE, the Time Master shall send a Follow\_Up, which contains an AUTOSAR Sub-TLV:UserData Secured or Sub-TLV:UserData Not Se-

<span id="page-24-9"></span>**[PRS\_TS\_00084]** dThe AUTOSAR *Sub-TLV*:OFS has a multiplicity of 16 and can either be *CRC* protected (OFS Secured) or not (OFS Not Secured).c*[\(RS\\_TS\\_20061,](#page-9-0) [RS\\_-](#page-9-1)*

<span id="page-24-10"></span>**[PRS\_TS\_00085]** dThe element OfsTimeDomain of the AUTOSAR *Sub-TLV*:OFS shall contain the Offset Time Domain identifier, which is in a range between 0 and

**Note:** Compared to CAN and FlexRay, Ethernet does need any optimization on pay-

<span id="page-24-6"></span>**[PRS\_TS\_00086]** dIf [MessageCompliance](#page-59-0) is set to FALSE and [TxSubTLVOFS](#page-60-2) is set to TRUE, the Time Master shall send a Follow\_Up, which contains at least one AUTOSAR Sub-TLV:OFS Secured or Sub-TLV:OFS Not Secured.c*[\(RS\\_-](#page-8-2)*

<span id="page-24-11"></span>**[PRS\_TS\_00221]**{DRAFT} dThe AUTOSAR *Sub-TLV*:Time Authenticated shall have a

25 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

<span id="page-25-0"></span>**[PRS\_TS\_00222]**{DRAFT} dThe AUTOSAR *Sub-TLV*:Time Authenticated shall not be

<span id="page-25-1"></span>**[PRS\_TS\_00223]**{DRAFT} dIf [MessageCompliance](#page-59-0) is set to FALSE and [TLVFol](#page-60-3)[lowUpICVSubTLV](#page-60-3) is set to TRUE, the Time Master shall send a Follow\_Up, which

<span id="page-25-2"></span>**[PRS\_TS\_00224]**{DRAFT} dThe length of the FV field of AUTOSAR *Sub-TLV*:Time Authenticated shall be configurable ([GlobalTimeIcvFvLength](#page-61-0)).c*[\(RS\\_TS\\_20072\)](#page-10-0)*

<span id="page-25-3"></span>**[PRS\_TS\_00225]**{DRAFT} dThe length of the ICV field of AUTOSAR *Sub-TLV*:Time Authenticated shall be configurable ([GlobalTimeIcvLength](#page-61-1)).c*[\(RS\\_TS\\_20072\)](#page-10-0)*

<span id="page-25-4"></span>**[PRS\_TS\_00226]**{DRAFT} dWhen ICV value does not fit within one AUTOSAR *Sub-TLV*:Time Authenticated, the Follow\_Up message shall contain multiple AUTOSAR *Sub-TLV*:Time Authenticated with fragmented ICV value in each AUTOSAR *Sub-*

Fragmentation of the ICV allows for bigger ICV value, because the length of the value field of a single AUTOSAR *Sub-TLV* is limited to 255 bytes (refer to [\[PRS\\_TS\\_00220\]](#page-23-9)).

<span id="page-25-5"></span>**[PRS\_TS\_00227]**{DRAFT} dWhen Follow\_Up message contains multiple AUTOSAR *Sub-TLV*:Time Authenticated, the Time Master shall fragment the ICV value into n (n

• The length of first fragment shall not exceed (MAXLEN\_SUBTLV\_TIMEAUTH -

• The length of the following fragments shall not exceed (MAXLEN\_SUBTLV\_TIMEAUTH - LEN\_SUBTLV\_TIMEAUTH\_PCI) bytes.

**MAXLEN\_SUBTLV\_TIMEAUTH** = 216 (refer to the 'length' field of AUTOSAR *Sub-*

**LEN\_SUBTLV\_TIMEAUTH\_PCI** = 2 (length of 'ICV\_Flags' field + length of 'Sequen-

**LEN\_FVL** (length of the optional 'FVL' field) = 1, if bit [ICV with FV] of ICV\_Flags is set.

**Note:** Follow\_Up message (with 1500 bytes of payload) would allow for an ICV length

<span id="page-25-6"></span>**[PRS\_TS\_00228]**{DRAFT} dWhen Follow\_Up message contains multiple AUTOSAR *Sub-TLV*:Time Authenticated, the Time Master shall put the ICV fragments according to their significance in ascending order into the AUTOSAR *Sub-TLV*:Time Authenticated, i.e., the most significant fragment is contained in AUTOSAR *Sub-TLV*:Time

<span id="page-25-7"></span>**[PRS\_TS\_00229]**{DRAFT} dThe Time Master shall set the sequence number of the first AUTOSAR *Sub-TLV*:Time Authenticated in Follow\_Up message to 0. When Follow\_Up message contains multiple AUTOSAR *Sub-TLV*:Time Authenticated, the

26 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

LEN\_SUBTLV\_TIMEAUTH\_PCI - LEN\_FVL - FVL) bytes.

contains the AUTOSAR *Sub-TLV*:Time Authenticated.c*[\(RS\\_TS\\_20072\)](#page-10-0)*

*CRC* protected.c*[\(RS\\_TS\\_20072\)](#page-10-0)*

*TLV*:Time Authenticated.c*[\(RS\\_TS\\_20072\)](#page-10-0)*

is less than or equal to 5) fragments.

*TLV*:Time Authenticated in [\[PRS\\_TS\\_00063\]](#page-16-2))

Authenticated with sequence number 0.c*[\(RS\\_TS\\_20072\)](#page-10-0)*

**Rationale:**

With

ceNumber' field)

Otherwise set to 0. c*[\(RS\\_TS\\_20072\)](#page-10-0)*

of up to 1061 bytes.

Time Master shall increment the sequence number by 1 in the consecutive AUTOSAR

<span id="page-26-2"></span>**[PRS\_TS\_00230]**{DRAFT} dWhen Follow\_Up message contains multiple AUTOSAR *Sub-TLV*:Time Authenticated, the Time Master shall reset the bit 'ICV in multiple Sub-TLV' in ICV\_Flags in AUTOSAR *Sub-TLV*:Time Authenticated with the last fragmented ICV value. All other AUTOSAR *Sub-TLV*:Time Authenticated in thatFollow\_Up message shall have the bit 'ICV in multiple Sub-TLV' in ICV\_Flags set.c*[\(RS\\_TS\\_20072\)](#page-10-0)*

<span id="page-26-3"></span>**[PRS\_TS\_00231]**{DRAFT} dWhenFollow\_Up message contains multiple AUTOSAR

shall have the FV field included and the FVL field accordingly filled

• AUTOSAR *Sub-TLV*:Time Authenticated with the sequence number equal to 0

• AUTOSAR *Sub-TLV*:Time Authenticated with the sequence number not equal to

• Time Aware Bridge with switch device running a firmware which provides the

the Time Master shall add the AUTOSAR *Sub-TLV*:Time Authenticated with correction-Field having value '0'. And the Time Aware Bridge shall update the AUTOSAR *Sub-TLV*:Time Authenticated with the updated value of correctionField.c*[\(RS\\_TS\\_20072\)](#page-10-0)*

<span id="page-26-5"></span>**[PRS\_TS\_00233]**{DRAFT} dIn the case of cascaded Time Aware Bridges, each bridge shall verify the ICV in the received AUTOSAR *Sub-TLV*:Time Authenticated. If ICV verification is successful, the bridge shall update the AUTOSAR *Sub-TLV*:Time Authenticated after updating the correctionField and CrcCorrectionField in receivedFollow\_Up message. If ICV verification fails, the bridge shall discard the received Follow\_Up

27 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

*Sub-TLV*:Time Authenticated.c*[\(RS\\_TS\\_20072\)](#page-10-0)*

0 shall not include the FV and FVL field

<span id="page-26-4"></span>**[PRS\_TS\_00232]**{DRAFT} dIn the below cases,

• Time Aware Bridge with GTM not as Management CPU

Switch Management and Global Time support

*Sub-TLV*:Time Authenticated,

c*[\(RS\\_TS\\_20072\)](#page-10-0)*

message.

c*[\(RS\\_TS\\_20072\)](#page-10-0)*

<span id="page-26-1"></span>**4.3.3 Data Types**

<span id="page-26-0"></span>**4.3.2 Body/Payload format**

Refer to [\[1,](#page-63-1) IEEE 802.1 AS].

Placeholder for upcoming AUTOSAR releases.

<span id="page-27-0"></span>**4.4 Message types**

<span id="page-27-1"></span>**4.4.1 Data Messages**

Refer to [\[1,](#page-63-1) IEEE 802.1 AS].

Refer to [\[1,](#page-63-1) IEEE 802.1 AS].

<span id="page-27-2"></span>**4.4.2 Control Messages**

Refer to [\[1,](#page-63-1) IEEE 802.1 AS].

<span id="page-27-3"></span>**4.5 Services / Commands**

<span id="page-27-4"></span>**4.6 Sequences (lower layer)**

initiates the Pdelay measurement.

Placeholder for upcoming AUTOSAR releases.

<span id="page-27-5"></span>**4.6.1 Pdelay Protocol for Latency Calculation**

[Figure](#page-28-4) [4.1](#page-28-4) illustrates the Propagation Delay Measurement (Pdelay) sequence using Pdelay\_Req, Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up messages as defined in [\[1,](#page-63-1) IEEE802.1 AS] chapter 11.1.2 "Propagation delay measurement". Due to the limitation given in chapter [1.2.2](#page-6-1) ["Limitations"](#page-6-1), it is sufficient that only the Time Slave

28 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

<span id="page-28-4"></span>**Figure 4.1: Propagation Delay Measurement (Pdelay)**

<span id="page-28-1"></span>**[PRS\_TS\_00154]** dIf [GlobalTimeTxPdelayReqPeriod](#page-58-2) is not equal to 0 and if the Pdelay latency calculation result exceeds [PdelayLatencyThreshold](#page-58-3), the measured value shall be discarded and the previous value shall be kept.c*[\(RS\\_TS\\_20048\)](#page-8-2)*

• a Pdelay\_Resp message or a Pdelay\_Resp\_Follow\_Up message is received

• and the requestingPortIdentity of the message does not match the sour-

the Peer Delay Initiator shall ignore the received messages.c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_-](#page-8-3)*

**Rationale:** In multidrop topologies (like 10BASE-T1S) a node may receive more than one Pdelay\_Resp message and thus even Pdelay\_Resp messages for "foreign" Pdelay\_Req messages responding to requests from other nodes. To prevent system

<span id="page-28-0"></span>**[PRS\_TS\_00004]** dA Pdelay\_Resp timeout or incomplete Pdelay protocol with the exception of [\[PRS\\_TS\\_00219\]](#page-28-3) shall stop the latency calculation algorithm. In such cases, the device shall use the latest successful calculated latency value.c*[\(RS\\_TS\\_-](#page-8-2)*

**Note:** A timeout is detected, when sending the next subsequent Pdelay\_Req before receiving the Pdelay\_Resp resp. Pdelay\_Resp\_Follow\_Up belonging to the

<span id="page-28-2"></span>**[PRS\_TS\_00164]** dTime Master and Time Slave shall observe the Pdelay timeout as given by PdelayRespAndRespFollowUpTimeout, if a Pdelay\_Req has been

29 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

<span id="page-28-3"></span>**[PRS\_TS\_00219]** dIf

*[20051,](#page-8-3) [RS\\_TS\\_20071\)](#page-10-1)*

*[20048,](#page-8-2) [RS\\_TS\\_20051\)](#page-8-3)*

Pdelay\_Req before.

by a Peer Delay Initiator

cePortIdentity of the Peer Delay Requester,

degradation foreign Pdelay\_Resp messages shall be ignored.

transmitted (waiting for Pdelay\_Resp) or if a Pdelay\_Resp has been received (waiting for Pdelay\_Resp\_Follow\_Up). A value of 0 deactivates this timeout observa-

<span id="page-29-1"></span>**[PRS\_TS\_00210]** dIf a reception timeout occurs (refer to [\[PRS\\_TS\\_00164\]](#page-28-2)), any received Pdelay\_Resp resp. Pdelay\_Resp\_Follow\_Up shall be ignored, until a new

<span id="page-29-3"></span>**[PRS\_TS\_00140]** dIf [GlobalTimeTxPdelayReqPeriod](#page-58-2) equals 0, Time Master and Time Slave shall not measure the propagation delay. The Time Slave shall use a static value [GlobalTimePropagationDelay](#page-58-4) as propagation delay instead.c*[\(RS\\_-](#page-10-2)*

**Note:** Since [GlobalTimeTxPdelayReqPeriod](#page-58-2) is ECU specific, neither a Time Master nor all Time Slaves have to measure the propagation delay. Global Time Synchronization in AUTOSAR does yet not define dynamic reconfiguration or backup strategies that will reassign the role as Time Master, therefore propagation delay measurements make currently no sense for a Time Master (although a Time Master shall be able to

the Peer Delay Initiator shall set the value [linkDelay](#page-11-2) to the static value [Global-](#page-58-4)

else the Peer Delay Initiator shall calculate the value of the value [linkDelay](#page-11-2) according

**Note:** If [GlobalTimeTxPdelayReqPeriod](#page-58-2) is not 0, the Time Sync module does a Propagation Delay (Pdelay) Measurement according to [\[1,](#page-63-1) IEEE802.1 AS] chapter

<span id="page-29-2"></span>**[PRS\_TS\_00264]**{DRAFT} dWhen a valid Pdelay\_Resp\_Follow\_Up message is re-

then a Peer Delay Initiator shall calculate the link delay for the link according to the

• rateRatioPdelayResponder as calculated according to [\[PRS\\_TS\\_00262\]](#page-32-1)

• and [neighborRateRatio](#page-11-3) as calculated according to [\[PRS\\_TS\\_00259\]](#page-31-0)

**Note:** The [linkDelay](#page-11-2) is calculated relative to the time base of the Global Time Mas-

neighborRateRatio ∗ (t4 − t1) − (t3 − t2) 2

30 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

neighborRateRatio ∗ (t4 − t1) − (t3 − t2) 2

(4.1)

(4.2)

11.1.2 "Propagation delay measurement" (refer also to [\[PRS\\_TS\\_00141\]](#page-30-3)).

ceived and a new [neighborRateRatio](#page-11-3) has been calculated,

Pdelay\_Req has been sent.c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20051\)](#page-8-3)*

<span id="page-29-0"></span>**[PRS\_TS\_00003]** dIf [GlobalTimeTxPdelayReqPeriod](#page-58-2) is set to 0,

tion.c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20051\)](#page-8-3)*

handle Pdelay\_Req initiated by a Time Slave).

to [\[PRS\\_TS\\_00264\]](#page-29-2).c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20066\)](#page-10-2)*

[TimePropagationDelay](#page-58-4),

following formula:

With

<span id="page-29-4"></span>linkDelay = rateRatioP delayResponder ∗

c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20066\)](#page-10-2)*

ter. The mean propagation delay, i.e.,

*[TS\\_20066\)](#page-10-2)*

which is defined by [\[1,](#page-63-1) IEEE 802.1 AS], chapter 10.2.4.7 "neighborPropDelay" and 11.2.15.2.4 "computePropTime" is the link delay measured based on local clock of the Peer Delay Responder. Multiplication by rateRatioPdelayResponder as in [Equation](#page-29-4) [4.1](#page-29-4)

<span id="page-30-5"></span>**[PRS\_TS\_00149]** dIf [GlobalTimeTxPdelayReqPeriod](#page-58-2) is greater than 0, Time Master and Time Slave shall cyclically measure the propagation delay only on that Time Domain with the lowest Time Domain ID and shall use this value to adjust all

**Note:** There is no need to measure the propagation delay for all Time Domains, because the same value is expected. This requirement ensures also the usage of Time

<span id="page-30-4"></span>**[PRS\_TS\_00142]** dIf [GlobalTimeTxPdelayReqPeriod](#page-58-2) is greater than 0,Global-TimePropagationDelay shall be used as default value for the propagation delay, until first valid propagation delay has been measured.c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20066\)](#page-10-2)*

<span id="page-30-1"></span>**[PRS\_TS\_00011]** dIf [GlobalTimeTxPdelayReqPeriod](#page-58-2) is greater than 0, Time Master and Time Slave shall periodically transmit Pdelay\_Req for latency calculation with the cycle [GlobalTimeTxPdelayReqPeriod](#page-58-2) as defined in [\[1,](#page-63-1) IEEE 802.1 AS] chapter 11.1.2 "Propagation delay measurement".c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20066\)](#page-10-2)*

**Note:** [GlobalTimePdelayRespEnable](#page-58-5) allows disabling of Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up, if no Pdelay\_Req is expected to be received, i.e. for the Time Master, if all Time Slaves have set [GlobalTimeTxPdelayReqPeriod](#page-58-2) to 0 or for any Time Slave if the Time Master has set [GlobalTimeTxPdelayReqPeriod](#page-58-2) to

<span id="page-30-2"></span>**[PRS\_TS\_00012]** dIf [GlobalTimePdelayRespEnable](#page-58-5) is set to TRUE, Time Master and Time Slave shall react to Pdelay\_Req by transmitting Pdelay\_Resp for latency calculation as defined in [\[1,](#page-63-1) IEEE 802.1 AS] chapter 11.1.2 "Propagation delay mea-

<span id="page-30-6"></span>**[PRS\_TS\_00143]** dIf [GlobalTimePdelayRespEnable](#page-58-5) is set to FALSE, Pdelay\_-

<span id="page-30-3"></span>**[PRS\_TS\_00141]** dIf [GlobalTimeTxPdelayReqPeriod](#page-58-2) is greater than 0, Time Master and Time Slave shall cyclically measure the propagation delay using Pdelay\_- Req, Pdelay\_Resp, Pdelay\_Resp\_Follow\_Up as defined in [\[1,](#page-63-1) IEEE802.1 AS] chapter 11.1.2 "Propagation delay measurement".c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20066\)](#page-10-2)*

Based on the ingress and egress timestamps t3 and t4 as given in [Figure](#page-28-4) [4.1](#page-28-4) a Peer Delay Initiator is able to calculate the [neighborRateRatio](#page-11-3). [neighborRateRatio](#page-11-3) is the ratio of the frequency of the local clock of the Peer Delay Responder to the

31 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

Resp and Pdelay\_Resp\_Follow\_Up shall be omitted.c*[\(RS\\_TS\\_20066\)](#page-10-2)*

above converts it to the time base of the Global Time Master.

corresponding Time Bases.c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20066\)](#page-10-2)*

Domain 0 for Pdelay, to be compatible to [\[1,](#page-63-1) IEEE 802.1 AS].

surement".c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20066\)](#page-10-2)*

frequency of the local clock of the Peer Delay Initiator.

<span id="page-30-0"></span>**4.6.2 Rate Ratio Calculation**

0.

<span id="page-31-0"></span>**[PRS\_TS\_00259]**{DRAFT} dIf RateRatioEnable is set to TRUE

neighborRateRatio =

measurement, respectively (see figure referenced in Note below)

ration parameter RateRatioMeasurementCount

respectively (see figure referenced in Note below)

a Peer Delay Initiator shall set the [neighborRateRatio](#page-11-3) to 1

**Note:** [Figure](#page-28-4) [4.1](#page-28-4) ["Propagation Delay Measurement \(Pdelay\)"](#page-28-4)

• and no [neighborRateRatio](#page-11-3) has yet been calculated

frequency of the local clock of the Time Slave/Time Gateway

<span id="page-31-2"></span>**[PRS\_TS\_00261]**{DRAFT} dIf RateRatioEnable is set to TRUE,

then a Peer Delay Initiator shall set the [neighborRateRatio](#page-11-3) value to 1.c*[\(RS\\_TS\\_-](#page-10-3)*

Based on the calculated [neighborRateRatio](#page-11-3) and the [cumulativeScaledRate-](#page-11-4)[Offset](#page-11-4) value as received in the Follow-Up message a Time Slave/Time Gateway can derive the rateRatio, which is the ratio of the frequency of Global Time Master to the

when a valid Follow-Up message is received and a new [neighborRateRatio](#page-11-3) has

32 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

If RateRatioEnable is set to FALSE

• RateRatioEnable is set to TRUE

<span id="page-31-1"></span>**[PRS\_TS\_00260]**{DRAFT} dIf

a Peer Delay Initiator shall calculate the current value of the [neighborRateRatio](#page-11-3) across previous N successive, successful Pdelay measurements according to [\[1,](#page-63-1) IEEE 802.1 AS], chapter 11.2.15.2.3 computePdelayRateRatio(), using the following for-

• N: number of Pdelay measurements used for calculation as given by the configu-

, [t3](#page-12-0)i-N: egress timestamps of the Pdelay\_Resp messages on Peer Delay Responder side as received in the Pdelay\_Resp\_Follow\_Up messages by the Peer Delay Initiator belonging to the current, i.e., ith and the (i-N)th Pdelay

, [t4](#page-12-1)i-N: ingress timestamps of the Pdelay\_Resp messages on Peer Delay Initiator side belonging to the current, i.e., ith and the (i-N)th Pdelay measurement,

t3<sup>i</sup> − t3(i−N) t4<sup>i</sup> − t4(i−N)

when a Pdelay\_Resp\_Follow\_Up message is received,

mula:

With

• [t3](#page-12-0)<sup>i</sup>

• [t4](#page-12-1)<sup>i</sup>

c*[\(RS\\_TS\\_20075\)](#page-10-3)*

*[20075\)](#page-10-3)*

been calculated,

AUTOSAR FO R23-11

(4.3)

a Time Slave and a Time Gateway shall calculate the rateRatio as

<span id="page-32-1"></span>**[PRS\_TS\_00262]**{DRAFT} dIf RateRatioEnable is set to TRUE,

when a valid Pdelay\_Resp\_Follow\_Up message is received,

rateRatioP delayResponder =

If RateRatioEnable is set to FALSE,

<span id="page-32-0"></span>**4.6.3 Acting as Time Master**

• rateRatioPdelayResponder as calculated according to [\[PRS\\_TS\\_00262\]](#page-32-1)

• and [neighborRateRatio](#page-11-3) as calculated according to [\[PRS\\_TS\\_00259\]](#page-31-0)

then a Peer Delay Initiator shall calculate the value that represents the rateRatio of the

then a Peer Delay Initiator shall set rateRatioPdelayResponder to 1.c*[\(RS\\_TS\\_20048,](#page-8-2)*

<span id="page-32-2"></span>**[PRS\_TS\_00263]**{DRAFT} dIf RateRatioEnable is set to TRUE, a Time Gateway and a Time-aware Bridge shall calculate the value [cumulativeScaledRateOffset](#page-11-4) according to [\[1,](#page-63-1) IEEE 802.1 AS], chapter 11.4.4.3.6 "cumulativeScaledRateOffset (In-

cumulativeScaledRateOffset = (rateRatio − 1.0) ∗ 2

A Time Gateway and a Time-aware Bridge shall forward the truncated [cumula-](#page-11-4)

A Time Master is an entity which is the master for a certain Time Base and which propagates this Time Base to a set of Time Slaves within a certain segment of a com-

If a Time Master is also the owner of the Time Base then he is the Global Time master. A Time Gateway typically consists of one Time Slave and one or more Time Masters. When mapping time entities to real ECUs, an ECU could be Time Master (or even

33 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

Global Time Master) for one Time Base and Time Slave for another Time Base.

[tiveScaledRateOffset](#page-11-4) value in the Follow-Up message.c*[\(RS\\_TS\\_20075\)](#page-10-3)*

cumulativeScaledRateOffset/2

Peer Delay Responder to the Global Time Master rateRatioPdelayResponder as

and shall truncate the calculated value to the next smaller integer.

• rateRatio as calculated according to [\[PRS\\_TS\\_00261\]](#page-31-2)

munication network, being a source for this Time Base.

With

c*[\(RS\\_TS\\_20075\)](#page-10-3)*

*[RS\\_TS\\_20066\)](#page-10-2)*

teger32)" as

With

rateRatio = rateRatioP delayResponder + (neighborRateRatio − 1.0) (4.4)

AUTOSAR FO R23-11

<sup>41</sup> + 1.0

<sup>41</sup> (4.6)

(4.5)

<span id="page-33-4"></span>**[PRS\_TS\_00050]** dThe Time Master shall support the transmission of Sync and Follow\_Up according as well as the transmission and reception of Pdelay\_Req, Pde-

<span id="page-33-3"></span>**[PRS\_TS\_00016]** dThe Time Master shall periodically transmit Sync with the cycle [GlobalTimeTxPeriod](#page-58-6) as defined in [\[1,](#page-63-1) IEEE 802.1 AS] chapter 11.1.3 "Transport of time-synchronization information", if the GLOBAL\_TIME\_BASE bit within the time-BaseStatus, which is read from the corresponding Time Base, is set and [Global-](#page-58-6)

<span id="page-33-6"></span>**[PRS\_TS\_00018]** dThe preciseOriginTimestamp as calculated above, shall be used in the transmission of the Follow\_Up as defined in [\[1,](#page-63-1) IEEE 802.1 AS] chapter

<span id="page-33-5"></span>**[PRS\_TS\_00186]** dIf multiple frames are triggered at the same time, the frames shall

<span id="page-33-8"></span>**[PRS\_TS\_00092]** dIf [MessageCompliance](#page-59-0) is set to FALSE, a Time Master shall add an *AUTOSAR TLV* to the Follow\_Up frame.c*[\(RS\\_TS\\_20061,](#page-9-0) [RS\\_TS\\_20062,](#page-9-1) [RS\\_-](#page-10-4)*

<span id="page-33-7"></span>**[PRS\_TS\_00091]** dIf [MessageCompliance](#page-59-0) is set to FALSE, CRC\_SUPPORT shall be

<span id="page-33-9"></span>**[PRS\_TS\_00093]**{DRAFT} dDepending on CRC\_SUPPORT the Follow\_Up.TLV

34 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

[AUTOSAR].Sub-TLV.Type shall be:c*[\(RS\\_TS\\_20061,](#page-9-0) [RS\\_TS\\_20072\)](#page-10-0)*

11.1.3 "Transport of time-synchronization information".c*[\(RS\\_TS\\_20048\)](#page-8-2)*

lay\_Resp and Pdelay\_Resp\_Follow\_Up.c*[\(RS\\_TS\\_20047,](#page-8-4) [RS\\_TS\\_20048\)](#page-8-2)*

[TimeTxPeriod](#page-58-6) is not 0.c*[\(RS\\_TS\\_20047,](#page-8-4) [RS\\_TS\\_20048\)](#page-8-2)*

4. Pdelay\_Resp, Pdelay\_Resp\_Follow\_Up

<span id="page-33-2"></span>**4.6.3.2 Message Field Calculation and Assembling**

Follow\_Up Message Header [IEEE 802.1AS]

<span id="page-33-0"></span>**4.6.3.1 Message Processing**

<span id="page-33-1"></span>**4.6.3.1.1 Frame Debouncing**

be sent in the following order:

considered.c*[\(RS\\_TS\\_20061\)](#page-9-0)*

1. Sync

2. Follow\_Up

3. Pdelay\_Req

c*[\(RS\\_TS\\_20047\)](#page-8-4)*

*[TS\\_20063\)](#page-10-4)*

Sub-TLV.Type

0x28 *Sub-TLV*:Time Secured is *CRC* secured

0x50 *Sub-TLV*:Status is *CRC* secured

0x60 *Sub-TLV*:UserData is *CRC* secured

0x44 *Sub-TLV*:OFS is *CRC* secured

0x70 *Sub-TLV*:Time Authenticated is not *CRC* secured

<span id="page-34-3"></span>**[PRS\_TS\_00094]** dThe *SGW* value (Time Gateway synchronization status) shall be mapped to the Status element of the *AUTOSAR Sub-TLV*:Status resp. the *AUTOSAR Sub-TLV*:OFS. If the SYNC\_TO\_GATEWAY is set, the *SGW* value shall be *SyncToSub-*

<span id="page-34-6"></span>**[PRS\_TS\_00095]** dThe Time Master of an Offset Time Base shall send the "second" part of the Offset Time Base value via the OfsTimeSec element of the corresponding AUTOSAR *Sub-TLV*:OFS and the "nanosecond" part of the Offset Time Base value via the OfsTimeNSec element of the corresponding AUTOSAR *Sub-TLV*:OFSc*[\(RS\\_TS\\_-](#page-10-4)*

<span id="page-34-4"></span>**[PRS\_TS\_00097]** dThe DataID shall be calculated as: DataID = DataIDList [Follow\_Up.sequenceId mod 16], where DataIDList is given by configuration

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

<span id="page-34-5"></span>**[PRS\_TS\_00182]** dIf applying the *CRC* calculation on multibyte values, the byte order shall be such, that the byte containing the most significant bit of the value shall be used

35 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

*Domain*. Otherwise, it shall be *SyncToGTM*.c*[\(RS\\_TS\\_20052,](#page-8-5) [RS\\_TS\\_20054\)](#page-8-6)*

CRC\_SUPPORTED CRC\_NOT\_SUPPORTED

[GlobalTimeTxCrcSe](#page-60-4)[cured](#page-60-4)

<span id="page-34-0"></span>**4.6.3.2.1 SGW Calculation**

<span id="page-34-1"></span>**4.6.3.2.2 OFS Calculation**

<span id="page-34-2"></span>**4.6.3.2.3 CRC Calculation**

first.c*[\(RS\\_TS\\_20061\)](#page-9-0)*

for the Follow\_Up.c*[\(RS\\_TS\\_20061\)](#page-9-0)*

of data elements of Time Synchronization messages.

*[20063\)](#page-10-4)*

AUTOSAR FO R23-11

n.a.

0x51 *Sub-TLV*:Status is not *CRC* secured

0x61 *Sub-TLV*:UserData is not *CRC* secured

0x34 *Sub-TLV*:OFS is not *CRC* secured

0x70 *Sub-TLV*:Time Authenticated is not *CRC* secured

[CrcTimeFlagsTxSecured](#page-60-5) contents:

<span id="page-35-3"></span>**[PRS\_TS\_00184]** dIf applying the *CRC* calculation on multibyte message data, the byte order shall be in ascending order of the octets, i.e., the octet with the lowest offset

<span id="page-35-1"></span>**[PRS\_TS\_00098]** dIf [GlobalTimeTxCrcSecured](#page-60-4) is CRC\_SUPPORTED, the Time Master shall write the contents of [CrcTimeFlagsTxSecured](#page-60-5) to CRC\_Time\_Flags

Header

BitMask 0x20 n.a. CRCPrecise -

<span id="page-35-2"></span>**[PRS\_TS\_00099]** dIf [GlobalTimeTxCrcSecured](#page-60-4) is CRC\_SUPPORTED, the Time Master shall calculate the *CRC* for CRC\_Time\_0 by considering the contents of CRC\_- Time\_Flags itself, the contents of the dependent fields as defined in [CrcTime-](#page-60-5)[FlagsTxSecured](#page-60-5) acc. to the rule in the table below and the DataID. The data

2. the domainNumber inside the Follow\_Up Message Header, if CRC\_Time\_-

3. the sourcePortIdentity inside the Follow\_Up Message Header, if CRC\_-

4. the preciseOriginTimestamp inside the Follow\_Up Message Field, if

36 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

BitMask 0x40 n.a. n.a. BitMask 0x80 n.a. n.a.

elements used for the calculation of the CRC shall apply the following order:

BitMask 0x01 CRCMessageLength n.a. BitMask 0x02 CRCDomainNumber n.a. BitMask 0x04 [CrcCorrectionField](#page-59-2) n.a. BitMask 0x08 CRCSourcePortIdentity n.a. BitMask 0x10 CRCSequenceIdentity n.a.

shall be used first.c*[\(RS\\_TS\\_20061\)](#page-9-0)*

<span id="page-35-0"></span>**4.6.3.2.3.1 AUTOSAR** *Sub-TLV***:Time Secured**

CRC\_Time\_Flags Follow\_Up Message

acc. to the following rule.c*[\(RS\\_TS\\_20061\)](#page-9-0)*

1. the value of CRC\_Time\_Flags

Flags contains BitMask *0x02*

5. the DataID

c*[\(RS\\_TS\\_20061\)](#page-9-0)*

Time\_Flags contains BitMask *0x08*

CRC\_Time\_Flags contains BitMask *0x20*

AUTOSAR FO R23-11

Follow\_Up Message Field

OriginTimestamp

For CRC\_Time\_0 calculation considered contents:

Follow\_Up Message Header

BitMask 0x20 n.a. preciseOriginTimes-

BitMask 0x01 n.a. n.a. BitMask 0x02 domainNumber n.a. BitMask 0x04 n.a. n.a. BitMask 0x08 sourcePortIdentity n.a. BitMask 0x10 n.a. n.a.

BitMask 0x40 n.a. n.a. BitMask 0x80 n.a. n.a.

**Note:** CRC\_Time\_Flags is having the same value like the configuration item [Crc-](#page-60-5)[TimeFlagsTxSecured](#page-60-5), whereas the resulting *CRC* of the dependent items remains

<span id="page-36-0"></span>**[PRS\_TS\_00100]** dIf [GlobalTimeTxCrcSecured](#page-60-4) is set to CRC\_SUPPORTED, the Time Master shall calculate the *CRC* for CRC\_Time\_1 by considering the contents of CRC\_Time\_Flags itself, the contents of the dependent fields as defined in [Crc-](#page-60-5)[TimeFlagsTxSecured](#page-60-5) acc. to the rule in the table below and the DataID. The data

2. the messageLength inside the Follow\_Up Message Header, if CRC\_-

3. the correctionField inside the Follow\_Up Message Header, if CRC\_-

4. the sequenceId inside the Follow\_Up Message Header, if CRC\_Time\_-

Follow\_Up Message Header

37 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

BitMask 0x01 messageLength n.a. BitMask 0x02 n.a. n.a. BitMask 0x04 correctionField n.a. BitMask 0x08 n.a. n.a. BitMask 0x10 sequenceId n.a. 5

For CRC\_Time\_1 calculation considered contents:

Follow\_Up Message Field

elements used for the calculation of the *CRC* shall apply the following order:

If CRC\_Time\_Flags is set to 1

network wide unchanged.

1. the value of CRC\_Time\_Flags

Time\_Flags contains BitMask 0x01

Time\_Flags contains BitMask 0x04

Flags contains BitMask 0x10

5. the DataID

If CRC\_Time\_Flags is set to 1

c*[\(RS\\_TS\\_20061\)](#page-9-0)*

AUTOSAR FO R23-11

Follow\_Up Message Field

tamp

4

**Note:** CRC\_Time\_Flags has the same value as the configuration item [CrcTime-](#page-60-5)

<span id="page-37-4"></span>**[PRS\_TS\_00101]** dIf [GlobalTimeTxCrcSecured](#page-60-4) is set to CRC\_SUPPORTED, the Time Master shall calculate the *CRC* for CRC\_Status by considering the contents

<span id="page-37-5"></span>**[PRS\_TS\_00102]** dIf [GlobalTimeTxCrcSecured](#page-60-4) is set to CRC\_SUPPORTED, the Time Master shall calculate the *CRC* for CRC\_UserData by considering the contents of UserDataLength, UserByte\_0, UserByte\_1, UserByte\_2 and DataID

<span id="page-37-6"></span>**[PRS\_TS\_00103]** dIf [GlobalTimeTxCrcSecured](#page-60-4) is set to CRC\_SUPPORTED, the Time Master shall calculate the *CRC* for CRC\_OFS by considering the contents of OfsTimeDomain, OfsTimeSec, OfsTimeNSec, Status, UserDataLength, UserByte\_0, UserByte\_1, UserByte\_2 and DataID (in this order).c

<span id="page-37-7"></span>**[PRS\_TS\_00187]** dThe Sequence Counter (sequenceId) of a Sync and Pdelay\_-

<span id="page-37-8"></span>**[PRS\_TS\_00188]** dThe Peer Delay Initiator shall increment the Sequence Counter of a Pdelay\_Req message by 1 on each transmission request for a Pdelay\_Req message. The Sequence Counter shall wrap around at 65535 to 0 again.c*[\(RS\\_TS\\_20061\)](#page-9-0)*

<span id="page-37-9"></span>**[PRS\_TS\_00189]** dThe Time Master shall increment the Sequence Counter of aSync message by 1 on each transmission request for a Sync message of a given Time Domain. The Sequence Counter shall wrap around at 65535 to 0 again.c*[\(RS\\_TS\\_-](#page-9-0)*

38 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

[FlagsTxSecured](#page-60-5).

<span id="page-37-0"></span>**4.6.3.2.3.2 AUTOSAR Sub-TLV:Status secured**

of Status and DataID (in this order).c*[\(RS\\_TS\\_20061\)](#page-9-0)*

<span id="page-37-1"></span>**4.6.3.2.3.3 AUTOSAR Sub-TLV:UserData secured**

<span id="page-37-2"></span>**4.6.3.2.3.4 AUTOSAR Sub-TLV:OFS secured**

*[\(RS\\_TS\\_20061,](#page-9-0) [RS\\_TS\\_20062,](#page-9-1) [RS\\_TS\\_20063\)](#page-10-4)*

<span id="page-37-3"></span>**4.6.3.2.4 Sequence Counter (sequenceId) Calculation**

Req message shall be initialized with 0.c*[\(RS\\_TS\\_20061\)](#page-9-0)*

(in this order).c*[\(RS\\_TS\\_20061\)](#page-9-0)*

*[20061\)](#page-9-0)*

BitMask 0x20 n.a. n.a. BitMask 0x40 n.a. n.a. BitMask 0x80 n.a. n.a.

<span id="page-38-1"></span>**[PRS\_TS\_00190]** dThe Time Master shall set the Sequence Counter (sequenceId) value for a Follow\_Up message to the Sequence Counter (sequenceId) value of the

<span id="page-38-2"></span>**[PRS\_TS\_00191]** dThe Peer Delay Responder shall set the Sequence Counter (sequenceId) value for a Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up message to the Sequence Counter (sequenceId) value of the corresponding Pdelay\_Req mes-

Each timebase is configured with at least one Freshness Value (FV). The FV refers to a monotonic counter that is used to ensure freshness of the timebase. Such a monotonic counter could be realized by means of individual message counters, called Freshness

The ICV refers to the result of a cryptographic function, that are used to ensure that unauthorized modifications of a message are detected. A cryptographic function can

<span id="page-38-3"></span>**[PRS\_TS\_00234]**{DRAFT} dWhen ([GlobalTimeIcvFvLength](#page-61-0)) is configured greater than 0, then the Time Master shall derive the FV and include the FV in the ICV gener-

<span id="page-38-4"></span>**[PRS\_TS\_00235]**{DRAFT} dWhen ([GlobalTimeIcvFvLength](#page-61-0)) is configured greater than 0, then the Time Master shall add the FV, the length of FV (FVL) and set the 'FV in ICV' flag of ICV\_Flags in AUTOSAR *Sub-TLV*:Time Authenticated.c*[\(RS\\_TS\\_20072\)](#page-10-0)*

<span id="page-38-5"></span>**[PRS\_TS\_00236]**{DRAFT} dWhen ([GlobalTimeIcvFvLength](#page-61-0)) is configured to 0, then the Time Master shall not add the FV, set the length of FV (FVL) to 0 and reset the 'FV in ICV' flag of ICV\_Flags in AUTOSAR *Sub-TLV*:Time Authenticated.c*[\(RS\\_-](#page-10-0)*

<span id="page-38-6"></span>**[PRS\_TS\_00237]**{DRAFT} dWhen ([GlobalTimeIcvFvLength](#page-61-0)) is configured greater than 0 and the Time Master fails to derive the FV, then the ICV generation shall be considered as failed. In this case, the Time Master shall reset the 'FV in ICV' and set the 'ICV generation failed' flags of ICV\_Flags in AUTOSAR *Sub-TLV*:Time Authenticated.c

<span id="page-38-7"></span>**[PRS\_TS\_00238]**{DRAFT} dIf [TLVFollowUpICVSubTLV](#page-60-3) is set to TRUE, the Time Master shall generate the ICV value by applying the cryptographic primitive ([Glob](#page-61-2)[alTimeIcvCryptoPrimitive](#page-61-2)) to the content of the Follow\_Up message (i.e., the header, the message fields and all TLVs - except for the ICV value itself in the AUTOSAR *Sub-TLV*:Time Authenticated and any OEM *Sub-TLVs* following the

<span id="page-38-8"></span>**[PRS\_TS\_00239]**{DRAFT} dIf the ICV generation (including deriving the FV) fails or takes longer than the timeout [IcvGenerationTimeout](#page-60-6), the Time Master shall set

39 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

Counter, or by a time stamp value called Freshness Timestamp.

be of any primitive with the associated cryptographic key.

AUTOSAR *Sub-TLV*:Time Authenticated).c*[\(RS\\_TS\\_20072\)](#page-10-0)*

corresponding Sync message.c*[\(RS\\_TS\\_20061\)](#page-9-0)*

sage.c*[\(RS\\_TS\\_20061\)](#page-9-0)*

ation.c*[\(RS\\_TS\\_20072\)](#page-10-0)*

*[TS\\_20072\)](#page-10-0)*

*[\(RS\\_TS\\_20072\)](#page-10-0)*

<span id="page-38-0"></span>**4.6.3.2.5 ICV Generation**

flag 'ICV Generation Failed' in the ICV\_Flags field of AUTOSAR *Sub-TLV*:Time Au-

<span id="page-39-6"></span>**[PRS\_TS\_00240]**{DRAFT} dWhen ICV value does not fit within one AUTOSAR *Sub-TLV*:Time Authenticated, the Time Master shall fragment the ICV value correctly into multiple AUTOSAR *Sub-TLV*:Time Authenticated (refer to [\[PRS\\_TS\\_00227\]](#page-25-5), [\[PRS\\_TS\\_00228\]](#page-25-6), [\[PRS\\_TS\\_00229\]](#page-25-7), [\[PRS\\_TS\\_00230\]](#page-26-2), [\[PRS\\_TS\\_00231\]](#page-26-3)).c*[\(RS\\_-](#page-10-0)*

<span id="page-39-5"></span>**[PRS\_TS\_00104]**{DRAFT} dFor each transmission of a Time Synchronization mes-

4. If Follow\_Up: Assemble AUTOSAR TLV (configuration dependent) except the

5. If Follow\_Up: Assemble AUTOSAR *Sub-TLV*:Time Authenticated (configuration

c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20061,](#page-9-0) [RS\\_TS\\_20062,](#page-9-1) [RS\\_TS\\_20063,](#page-10-4) [RS\\_TS\\_20072\)](#page-10-0)*

**Note:** Section [4.6.3.2.5](#page-38-0) provides more details how the Follow\_Up message shall

A Time Slave is an entity, which is the recipient for a certain Time Base within a certain

<span id="page-39-3"></span>**[PRS\_TS\_00023]** dThe Time Slave shall support the reception of Sync and Follow\_Up according [\[1,](#page-63-1) IEEE 802.1 AS] as well as the transmission and reception of Pdelay\_Req, Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up,

<span id="page-39-4"></span>**[PRS\_TS\_00025]**{DRAFT} dFor each configured Time Slave the Ethernet module shall observe the reception timeout [GlobalTimeFollowUpTimeout](#page-58-7) between the Sync

If no Follow\_Up received before the reception timeout expires, the Time Slave shall

40 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

segment of a communication network, being a consumer for this Time Base .

[\[PRS\\_TS\\_00140\]](#page-29-3), [\[PRS\\_TS\\_00141\]](#page-30-3),[\[PRS\\_TS\\_00004\]](#page-28-0).c*[\(RS\\_TS\\_20048\)](#page-8-2)*

sage, the Time Synchronization module shall set-up the message as follows:

2. If Follow\_Up: Calculate Follow\_Up.preciseOriginTimestamp

thenticatedc*[\(RS\\_TS\\_20072\)](#page-10-0)*

<span id="page-39-0"></span>**4.6.3.2.6 Message Assembling**

1. Assemble Message Header

dependent).

<span id="page-39-1"></span>**4.6.4 Acting as Time Slave**

<span id="page-39-2"></span>**4.6.4.1 Message processing**

and its Follow\_Up.

3. If Follow\_Up: Assemble IEEE TLV

AUTOSAR *Sub-TLV*:Time Authenticated.

assemble the AUTOSAR *Sub-TLV*:Time Authenticated.

*[TS\\_20072\)](#page-10-0)*

reset the sequence (i.e. waiting for a new Sync).

<span id="page-40-0"></span>**4.6.4.1.1 Frame Debouncing**

sequence (i.e. waiting for a new Sync).c*[\(RS\\_TS\\_20072\)](#page-10-0)*

for a new Sync).c*[\(RS\\_TS\\_20047,](#page-8-4) [RS\\_TS\\_20072\)](#page-10-0)*

<span id="page-40-1"></span>**4.6.4.2 Message Field Validation and Disassembling**

filter out all possible fake Sync scenarios.

*[20062,](#page-9-1) [RS\\_TS\\_20063,](#page-10-4) [RS\\_TS\\_20072\)](#page-10-0)*

Type acc. to:c*[\(RS\\_TS\\_20061,](#page-9-0) [RS\\_TS\\_20072\)](#page-10-0)*

*[20062,](#page-9-1) [RS\\_TS\\_20063\)](#page-10-4)*

A value of 0 deactivates this timeout observation.c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20051\)](#page-8-3)*

<span id="page-40-6"></span>**[PRS\_TS\_00241]**{DRAFT} dWhile [GlobalTimeFollowUpTimeout](#page-58-7) is running, if the Sync message is received, the Time Slave shall discard the Sync and shall reset the

**Note:** The general timeout monitoring for the Time Base update is located in the Im-

<span id="page-40-2"></span>**[PRS\_TS\_00242]**{DRAFT} dDuring [rx\\_debounce\\_time](#page-61-3) anySync or Follow\_Up message received shall be discarded and the sequence shall be reset (i.e., waiting

**Rationale:** Intention of [\[PRS\\_TS\\_00241\]](#page-40-6) and [\[PRS\\_TS\\_00242\]](#page-40-2) is to improve robustness of the Time Synchronization protocol against message sequence errors, specifically injection of fake Sync messages by an attacker. Note that this will not allow to

<span id="page-40-3"></span>**[PRS\_TS\_00105]**{DRAFT} dIf [MessageCompliance](#page-59-0) is set to FALSE, RxCrcValidated, RxIcvVerification shall be considered.c*[\(RS\\_TS\\_20061,](#page-9-0) [RS\\_TS\\_-](#page-9-1)*

<span id="page-40-4"></span>**[PRS\_TS\_00106]** dIf [MessageCompliance](#page-59-0) is set to FALSE, a Time Slave shall check if an AUTOSAR *TLV* in the Follow\_Up message exists.c*[\(RS\\_TS\\_20061,](#page-9-0) [RS\\_TS\\_-](#page-9-1)*

<span id="page-40-5"></span>**[PRS\_TS\_00107]**{DRAFT} dThe *CRCs* inside the *AUTOSAR TLV* shall be validated, depending on [RxCrcValidated](#page-59-3) and the Follow\_Up.TLV[AUTOSAR].Sub-TLV.-

[RxCrcValidated](#page-59-3) CRC\_VALIDATED CRC\_NOT\_VALIDATED 0x28 Sub-TLV:Time Secured is CRC secured

> 0x50 Sub-TLV:Status is CRC secured

0x60 Sub-TLV:UserData is CRC secured

5

41 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

Sub-TLV.Type

n.a.

0x51 Sub-TLV:Status is not CRC secured

0x61 Sub-TLV:UserData is not CRC secured

plementation of Time Synchronization and not in the provider modules.

Sub-TLV.Type

Sub-TLV.Type

CRC shall be validated CRC shall not be validated

4 0x44 Sub-TLV:OFS is CRC secured

0x70 Sub-TLV:Time Authenticated is not CRC secured

<span id="page-41-0"></span>**[PRS\_TS\_00108]**{DRAFT} dThe *CRCs* inside the *AUTOSAR TLV* shall be ignored, if [RxCrcValidated](#page-59-3) is set to CRC\_IGNORED and the Follow\_Up.TLV[AUTOSAR] .Sub-TLV.Type contains any of the following defined values:c*[\(RS\\_TS\\_20061,](#page-9-0) [RS\\_-](#page-10-0)*

> 0x28 Sub-TLV:Time Secured is CRC secured

0x50 Sub-TLV:Status is CRC secured

0x60 Sub-TLV:UserData is CRC secured

0x44 Sub-TLV:OFS is CRC secured

0x70 Sub-TLV:Time Authenticated is not CRC secured

<span id="page-41-1"></span>**[PRS\_TS\_00109]**{DRAFT} dThe *CRCs* inside the *AUTOSAR TLV* shall be either validated or not validated, if [RxCrcValidated](#page-59-3) is set to CRC\_OPTIONAL and the Follow\_Up.TLV[AUTOSAR].Sub-TLV.Type contains any of the following defined val-

> 0x28 Sub-TLV:Time Secured is CRC secured

0x50 Sub-TLV:Status is CRC secured

0x60 Sub-TLV:UserData is CRC secured

0x44 Sub-TLV:OFS is CRC secured

5

42 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

[RxCrcValidated](#page-59-3) CRC\_IGNORED

[RxCrcValidated](#page-59-3) CRC\_OPTIONAL

*[TS\\_20072\)](#page-10-0)*

ues:c*[\(RS\\_TS\\_20061,](#page-9-0) [RS\\_TS\\_20072\)](#page-10-0)*

AUTOSAR FO R23-11

0x34 Sub-TLV:OFS is not CRC secured

0x70 Sub-TLV:Time Authenticated is not CRC secured

n.a.

0x51 Sub-TLV:Status is not CRC secured

0x61 Sub-TLV:UserData is not CRC secured

0x34 Sub-TLV:OFS is not CRC secured

0x70 Sub-TLV:Time Authenticated is not CRC secured

n.a.

0x51 Sub-TLV:Status is not CRC secured

0x61 Sub-TLV:UserData is not CRC secured

0x34 Sub-TLV:OFS is not CRC secured

4 0x70 Sub-TLV:Time Authenticated is not CRC secured

Note: The *ICV* of the Follow\_Up *TLV* shall be verified, depending on [RxIcvVeri-](#page-61-4)

<span id="page-42-2"></span>**[PRS\_TS\_00211]** dIf [MessageCompliance](#page-59-0) is set to TRUE the SYNC\_TO\_GATEWAY bit

<span id="page-42-1"></span>**[PRS\_TS\_00156]** dFor a Synchronized Time Base and if [MessageCompliance](#page-59-0) is set to FALSE and if [RxSubTLVStatus](#page-60-7) is set to TRUE the *SGW* value (Time Gateway synchronization status) shall be retrieved from the Status element of the AUTOSAR Sub-TLV:Status Secured or Sub-TLV:Status Not Secured if the *AUTOSAR TLV* in the Follow\_Up message exists and if this *Sub-TLV* is part of the *AUTOSAR TLV*. If the SGW value is set to SyncToSubDomain, the SYNC\_TO\_GATEWAY bit within timeBaseStatus shall be set to one. Otherwise, it shall be set to zero.c*[\(RS\\_TS\\_-](#page-8-7)*

**Note**: Since a Global Time Master will not set the Time Gateway synchronization status to SYNC\_TO\_GATEWAY it is superfluous to transmit an *AUTOSAR Sub-TLV*:Status in

<span id="page-42-3"></span>**[PRS\_TS\_00212]** dIf [MessageCompliance](#page-59-0) is set to FALSE and if an *AUTOSAR Sub-TLV:* Status in the Follow\_Up message does not exist, the SYNC\_TO\_GATEWAY bit

<span id="page-42-5"></span>**[PRS\_TS\_00214]** dIf [MessageCompliance](#page-59-0) is set to FALSE and if [RxSubTLVSta](#page-60-7)[tus](#page-60-7) is set to TRUE: if either the *AUTOSAR TLV* in the Follow\_Up message does not exist or if the AUTOSAR Sub-TLV:Status Secured or Sub-TLV:Status Not Secured is not part of the *AUTOSAR TLV* a Time Slave shall discard the received

<span id="page-42-4"></span>**[PRS\_TS\_00213]** dIf [MessageCompliance](#page-59-0) is set to FALSE and if an *AUTOSAR TLV* in the Follow\_Up message exists the *SGW* value (Time Gateway synchronization status) shall be retrieved from the Status element of each *AUTOSAR Sub-TLV*:OFS that is part of the *AUTOSAR TLV*. If the *SGW* value is set to SyncToSubDomain, the SYNC\_TO\_GATEWAY bit within timeBaseStatus shall be set to one. Otherwise, it

43 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

within timeBaseStatus shall be set to zero.c*[\(RS\\_TS\\_20054\)](#page-8-6)*

within timeBaseStatus shall be set to zero.c*[\(RS\\_TS\\_20054\)](#page-8-6)*

Follow\_Up messagec*[\(RS\\_TS\\_20061\)](#page-9-0)*

shall be set to zero.c*[\(RS\\_TS\\_20054\)](#page-8-6)*

[fication](#page-61-4). Refer to section [4.6.4.2.6.](#page-48-0)

<span id="page-42-0"></span>**4.6.4.2.1 SGW Calculation**

*[20053,](#page-8-7) [RS\\_TS\\_20054\)](#page-8-6)*

this case.

AUTOSAR FO R23-11

0x70 Sub-TLV:Time Authenticated is not CRC secured

<span id="page-43-3"></span>**[PRS\_TS\_00110]** dThe Time Slave of an Offset Time Base shall calculate the Offset Time Base from the OfsTimeSec and OfsTimeNSec elements of the corresponding *AUTOSAR* Sub-TLV:OFS Secured or Sub-TLV:OFS Not Secured. If the Ofs-TimeNSec element is greater than 999999999 a Time Slave shall discard the received

<span id="page-43-7"></span>**[PRS\_TS\_00216]** dIf [MessageCompliance](#page-59-0) is set to FALSE and if [RxSubTLVOFS](#page-60-8) is set to TRUE: if either the *AUTOSAR TLV* in the Follow\_Up message does not exist or if the *AUTOSAR* Sub-TLV:OFS Secured or Sub-TLV:OFS Not Secured is not part of the *AUTOSAR TLV* a Time Slave shall discard the received Follow\_Up message.c

<span id="page-43-8"></span>**[PRS\_TS\_00217]** dIf [MessageCompliance](#page-59-0) is set to FALSE and if [RxSubTLVUser-](#page-60-9)[Data](#page-60-9) is set to TRUE: if either the *AUTOSAR TLV* in the Follow\_Up message does not exist or if the *AUTOSAR* Sub-TLV:UserData Secured or Sub-TLV:UserData Not Secured is not part of the *AUTOSAR TLV* a Time Slave shall discard the re-

<span id="page-43-9"></span>**[PRS\_TS\_00218]** dIf [MessageCompliance](#page-59-0) is either set to TRUE or if [RxSub-](#page-60-9)[TLVUserData](#page-60-9) is set to FALSE, a Time Slave shall discard User Data.c*[\(RS\\_TS\\_20062\)](#page-9-1)*

<span id="page-43-4"></span>**[PRS\_TS\_00112]** dThe DataID shall be calculated as: DataID = DataIDList [Follow\_Up.sequenceId mod 16], where DataIDList is given by configuration

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

<span id="page-43-5"></span>**[PRS\_TS\_00183]** dIf applying the *CRC* calculation on multibyte values, the byte order shall be such that the byte containing the most significant bit of the value shall be used

<span id="page-43-6"></span>**[PRS\_TS\_00185]** dIf applying the *CRC* calculation on multibyte message data, the byte order shall be in ascending order of the octets, i.e., the octet with the lowest offset

44 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

<span id="page-43-0"></span>**4.6.4.2.2 OFS Calculation**

*[\(RS\\_TS\\_20061,](#page-9-0) [RS\\_TS\\_20063\)](#page-10-4)*

<span id="page-43-1"></span>**4.6.4.2.3 UserData Processing**

<span id="page-43-2"></span>**4.6.4.2.4 CRC Validation**

first.c*[\(RS\\_TS\\_20061\)](#page-9-0)*

for the Follow\_Up.c*[\(RS\\_TS\\_20061\)](#page-9-0)*

shall be used first.c*[\(RS\\_TS\\_20061\)](#page-9-0)*

of data elements of Time Synchronization messages.

Follow\_Up message.c*[\(RS\\_TS\\_20061,](#page-9-0) [RS\\_TS\\_20063\)](#page-10-4)*

ceived Follow\_Up message.c*[\(RS\\_TS\\_20061,](#page-9-0) [RS\\_TS\\_20062\)](#page-9-1)*

Validate if [CrcFlagsRxValidated](#page-59-4) element is set to TRUE:

n.a. preciseOriginTimes-

<span id="page-44-0"></span>**4.6.4.2.4.1 AUTOSAR Sub-TLV:Time Secured**

[CrcPreciseOrigin-](#page-59-9)[Timestamp](#page-59-9)

<span id="page-44-3"></span>**[PRS\_TS\_00215]** dIf [MessageCompliance](#page-59-0) is set to FALSE and if [RxSubTLVTime](#page-60-10) is set to TRUE: if either the *AUTOSAR TLV* in the Follow\_Up message does not exist or if the *AUTOSAR* Sub-TLV:Time Secured is not part of the *AUTOSAR TLV* a Time

<span id="page-44-2"></span>**[PRS\_TS\_00157]** dIf [RxSubTLVTime](#page-60-10) is set to TRUE and if [RxCrcValidated](#page-59-3) is set to CRC\_VALIDATED or CRC\_OPTIONAL, the Time Slave shall validate the *CRC* as

Header

defined in [CrcFlagsRxValidated](#page-59-4) acc. to the following rule.c*[\(RS\\_TS\\_20061\)](#page-9-0)*

[CrcMessageLength](#page-59-5) messageLength n.a. [CrcDomainNumber](#page-59-6) domainNumber n.a. [CrcCorrectionField](#page-59-2) correctionField n.a. [CrcSourcePortIdentity](#page-59-7) sourcePortIdentity n.a.

[CrcSequenceId](#page-59-8) sequenceId n.a.

<span id="page-44-1"></span>**[PRS\_TS\_00113]** dIf [RxSubTLVTime](#page-60-10) is set to TRUE and if [RxCrcValidated](#page-59-3) is set to CRC\_VALIDATED or CRC\_OPTIONAL, , the Time Slave shall validate the *CRC* for CRC\_Time\_0 by considering the contents of CRC\_Time\_Flags itself, the contents of the dependent fields as defined in [CrcFlagsRxValidated](#page-59-4) acc. to the rule in the table below and the DataID. The data elements used for the calculation and thus

2. the domainNumber inside the Follow\_Up Message Header, if [CrcDomain-](#page-59-6)

3. the preciseOriginTimestamp inside the Follow\_Up Message Field, if [Crc-](#page-59-9)

4. the sourcePortIdentity inside the Follow\_Up Message Header, if [Crc-](#page-59-7)

45 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

Slave shall discard the received Follow\_Up message.c*[\(RS\\_TS\\_20061\)](#page-9-0)*

Element Follow\_Up Message

validation of the *CRC* shall apply the following order:

[PreciseOriginTimestamp](#page-59-9) is set to TRUE

[SourcePortIdentity](#page-59-7) is set to TRUE

5. the DataID (refer to [\[PRS\\_TS\\_00112\]](#page-43-4))

1. the value of CRC\_Time\_Flags

[Number](#page-59-6) is set to TRUE

c*[\(RS\\_TS\\_20061\)](#page-9-0)*

AUTOSAR FO R23-11

Follow\_Up Message Field

tamp

n.a. preciseOriginTimes-

For CRC\_Time\_0 verification required contents:

Follow\_Up Message Header

[CrcMessageLength](#page-59-5) n.a. n.a. [CrcDomainNumber](#page-59-6) domainNumber n.a. [CrcCorrectionField](#page-59-2) n.a. n.a. [CrcSourcePortIdentity](#page-59-7) sourcePortIdentity n.a.

[CrcSequenceId](#page-59-8) n.a. n.a.

<span id="page-45-0"></span>**[PRS\_TS\_00114]** dIf [RxSubTLVTime](#page-60-10) is set to TRUE and if [RxCrcValidated](#page-59-3) is set to CRC\_VALIDATED or CRC\_OPTIONAL, the Time Slave shall validate the *CRC* for CRC\_Time\_1 by considering the contents of CRC\_Time\_Flags itself, the contents of the dependent fields as defined in [CrcFlagsRxValidated](#page-59-4) acc. to the rule in the table below and the DataID. The data elements used for the calculation and thus

2. the messageLength inside the Follow\_Up Message Header, if [CrcMessage-](#page-59-5)

3. the [CrcCorrectionField](#page-59-2) inside the Follow\_Up Message Header, if [Crc-](#page-59-2)

4. the sequenceId inside the Follow\_Up Message Field, if [CrcSequenceId](#page-59-8) is

Follow\_Up Message Header

[CrcMessageLength](#page-59-5) messageLength n.a. [CrcDomainNumber](#page-59-6) n.a. n.a. [CrcCorrectionField](#page-59-2) correctionField n.a. [CrcSourcePortIdentity](#page-59-7) n.a. n.a.

[CrcSequenceId](#page-59-8) sequenceId n.a.

46 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

For CRC\_Time\_1 verification required contents:

n.a. n.a.

If [CrcFlagsRxValidated](#page-59-4) element is set to TRUE:

[CrcPreciseOrigin-](#page-59-9)[Timestamp](#page-59-9)

validation of the *CRC* shall apply the following order:

1. the value of CRC\_Time\_Flags

[CorrectionField](#page-59-2) is set to TRUE

5. the DataID (refer to [\[PRS\\_TS\\_00112\]](#page-43-4))

[Length](#page-59-5) is set to TRUE

set to TRUE

If [CrcFlagsRxValidated](#page-59-4) element is set to TRUE:

[CrcPreciseOrigin-](#page-59-9)[Timestamp](#page-59-9)

c*[\(RS\\_TS\\_20061\)](#page-9-0)*

AUTOSAR FO R23-11

Follow\_Up Message Field

tamp

Follow\_Up Message Field

<span id="page-46-0"></span>**4.6.4.2.4.2 AUTOSAR Sub-TLV:Status secured**

<span id="page-46-1"></span>**4.6.4.2.4.3 AUTOSAR Sub-TLV:UserData secured**

DataID (in this order).c*[\(RS\\_TS\\_20061\)](#page-9-0)*

order).c*[\(RS\\_TS\\_20061,](#page-9-0) [RS\\_TS\\_20063\)](#page-10-4)*

Resp message.c*[\(RS\\_TS\\_20061\)](#page-9-0)*

<span id="page-46-2"></span>**4.6.4.2.4.4 AUTOSAR Sub-TLV:OFS secured**

<span id="page-46-3"></span>**4.6.4.2.5 Sequence Counter (sequenceId) Validation**

contents of Status and DataID (in this order).c*[\(RS\\_TS\\_20061\)](#page-9-0)*

<span id="page-46-4"></span>**[PRS\_TS\_00115]** dIf [RxCrcValidated](#page-59-3) is set to CRC\_VALIDATED or CRC\_OP-TIONAL, the Time Slave shall validate the *CRC* for CRC\_Status by considering the

<span id="page-46-5"></span>**[PRS\_TS\_00116]** dIf [RxCrcValidated](#page-59-3) is set to CRC\_VALIDATED or CRC\_OP-TIONAL, the Time Slave shall validate the *CRC* for CRC\_UserData by considering the contents of UserDataLength, UserByte\_0, UserByte\_1, UserByte\_2 and

<span id="page-46-6"></span>**[PRS\_TS\_00117]** dIf [RxCrcValidated](#page-59-3) is set to CRC\_VALIDATED or CRC\_OP-TIONAL, the Time Slave shall validate the *CRC* for CRC\_OFS by considering the contents of OfsTimeDomain, OfsTimeSec, OfsTimeNSec, Status, User-DataLength, UserByte\_0, UserByte\_1, UserByte\_2 and DataID (in this

<span id="page-46-7"></span>**[PRS\_TS\_00192]** dIf the Sequence Counter (sequenceId) of a received Pdelay\_- Resp message does not match the Sequence Counter (sequenceId) of the corresponding Pdelay\_Req message, the Peer Delay Initiator shall ignore the Pdelay\_-

<span id="page-46-8"></span>**[PRS\_TS\_00193]** dThe Peer Delay Initiator shall ignore a Pdelay\_Resp message, if the Pdelay\_Resp message has not been received within the timeout interval [Glob-](#page-60-11)

<span id="page-46-9"></span>**[PRS\_TS\_00194]** dIf the Sequence Counter (sequenceId) of a received Pdelay\_- Resp\_Follow\_Up message does not match the Sequence Counter (sequenceId) of the transmitted Pdelay\_Req message, the Peer Delay Initiator shall ignore the re-

<span id="page-46-10"></span>**[PRS\_TS\_00195]** dThe Peer Delay Initiator shall discard the content of a Pdelay\_- Resp message, if no Pdelay\_Resp\_Follow\_Up message with a matching Sequence Counter (sequenceId) has been received within the timeout interval [Glob-](#page-60-11)

<span id="page-46-11"></span>**[PRS\_TS\_00196]** d If the Sequence Counter (sequenceId) of a received Follow\_Up message does not match the Sequence Counter (sequenceId) of the previously re-

47 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

[alTimePdelayRespAndRespFollowUpTimeout](#page-60-11).c*[\(RS\\_TS\\_20061\)](#page-9-0)*

[alTimePdelayRespAndRespFollowUpTimeout](#page-60-11).c*[\(RS\\_TS\\_20061\)](#page-9-0)*

ceived Pdelay\_Resp\_Follow\_Up message.c*[\(RS\\_TS\\_20061\)](#page-9-0)*

ceived Sync message of the same Time Domain (domainNumber), the Time Slave

<span id="page-47-0"></span>**[PRS\_TS\_00197]** dIf no Follow\_Up message with a matching Sequence Counter ( sequenceId) and Time Domain (domainNumber) has been received within the timeout interval [GlobalTimeFollowUpTimeout](#page-58-7), the Time Slave shall discard the con-

<span id="page-47-1"></span>**[PRS\_TS\_00198]** dThe Sequence Counter Jump Width between two consecutive Sync messages of the same Time Domain (domainNumber) shall be greater than

If [GlobalTimeSequenceCounterJumpWidth](#page-60-12) is set to 0, the Time Slave shall not

<span id="page-47-2"></span>**[PRS\_TS\_00199]** dA Time Slave shall check the Sequence Counter (sequenceId) of a received Sync message per Time Domain (domainNumber) against the configured

**Note:** A Synchronization Timeout means, that a Time Slave could not (re-)synchronize within a given timeout interval due to missing or invalid Sync or Follow\_Up messages

**Note:** There are scenarios when it makes sense to skip the check of the Sequence Counter Jump Width, e.g. at startup (Time Slaves start asynchronously to the Time Master) or after a message timeout to allow for Sequence Counter (re- )synchronization. In case of a timeout the error has been detected already by the timeout monitoring, there is no benefit in generating a subsequent error by the jump

**Note:** During Time Base update timeout the Sequence Counter validation will still discard messages with a Sequence Counter Jump Width being zero (i.e., stuck Sequence

<span id="page-47-3"></span>**[PRS\_TS\_00200]** dWhile a Time Base Timeout is present (TIMEOUT bit set in Time Base synchronization status timeBaseStatus), Sync/Follow\_Up messages shall be discarded unless they are successfully validated (refer to [\[PRS\\_TS\\_00198\]](#page-47-1)) in n consecutive Sync/Follow\_Up message pairs (n is given by the parameter Global-TimeSequenceCounterHysteresis). In such a scenario any valid message pair would cause the Time Slave to leave the Timeout state (refer to [\[PRS\\_TS\\_00199\]](#page-47-2))

48 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

(TIMEOUT bit is set in Time Base synchronization status timeBaseStatus).

0 and smaller than or equal to [GlobalTimeSequenceCounterJumpWidth](#page-60-12).

shall ignore the Follow\_Up message.c*[\(RS\\_TS\\_20061\)](#page-9-0)*

tents of the already received Sync message.c*[\(RS\\_TS\\_20061\)](#page-9-0)*

Otherwise the Time Slave shall discard the Sync message.

value of [GlobalTimeSequenceCounterJumpWidth](#page-60-12), unless

• or it is the first Sync message after Initialization

• [GlobalTimeSequenceCounterJumpWidth](#page-60-12) is configured to 0

• or it is the first Sync message after a Synchronization Timeout.

check the Sequence Counter Jump Width.

c*[\(RS\\_TS\\_20061\)](#page-9-0)*

c*[\(RS\\_TS\\_20061\)](#page-9-0)*

width check.

Counter).

although the sequence counter is not incremented correctly. An additional hysteresis

**Note:** [\[PRS\\_TS\\_00200\]](#page-47-3) improves robustness against a scenario with a buggy master implementation or injection of invalid Time Master messages (Sequence Counter

<span id="page-48-3"></span>**[PRS\_TS\_00243]**{DRAFT} dIf [RxIcvVerification](#page-61-4) is set to ICV\_IGNORED, the Time Slave shall not perform the ICV verification. If the received Follow\_Up message contains the AUTOSAR *Sub-TLV*:Time Authenticated, then the Time Slave shall

<span id="page-48-4"></span>**[PRS\_TS\_00244]**{DRAFT} dIf [RxIcvVerification](#page-61-4) is set to ICV\_OPTIONAL, the Time Slave shall not perform the ICV verification, when the received Follow\_Up message does not contain the AUTOSAR *Sub-TLV*:Time Authenticated.c*[\(RS\\_TS\\_20072\)](#page-10-0)*

<span id="page-48-5"></span>**[PRS\_TS\_00245]**{DRAFT} dIf [RxIcvVerification](#page-61-4) is set to ICV\_OPTIONAL, the Time Slave shall perform the ICV verification, when the received Follow\_Up message

<span id="page-48-6"></span>**[PRS\_TS\_00246]**{DRAFT} dIf [RxIcvVerification](#page-61-4) is set to ICV\_VERIFIED, the Time Slave shall perform the ICV verification. If the received Follow\_Up message does not contain the AUTOSAR *Sub-TLV*:Time Authenticated, then the ICV verification

<span id="page-48-7"></span>**[PRS\_TS\_00247]**{DRAFT} dIf [RxIcvVerification](#page-61-4) is set to ICV\_NOT\_VERIFIED, the Time Slave shall not perform the ICV verification and the received Follow\_Up message shall not contain the AUTOSAR *Sub-TLV*:Time Authenticated. If the received Follow\_Up message contains the AUTOSAR *Sub-TLV*:Time Authenticated, then the Time Slave shall not perform the ICV verification and ICV verification shall be assessed

<span id="page-48-8"></span>**[PRS\_TS\_00248]**{DRAFT} dAs initial step of ICV verification process, if FVL is greater than 0 and 'ICV with FV' bit is set in ICV\_Flags of the received Follow\_Up message, then the Time Slave shall derive the FV and perform the FV verification. If the Time Slave fails to derive the FV and FV verification is unsuccessful, then the ICV verification

<span id="page-48-1"></span>**[PRS\_TS\_00249]**{DRAFT} dDuring the ICV verification process if 'ICV with FV' bit is not set in ICV\_Flags of received Follow\_Up message, the Time Slave shall not include

<span id="page-48-2"></span>**[PRS\_TS\_00250]**{DRAFT} dDuring the ICV verification process if FVL is equal to 0 and 'ICV with FV' bit is set in ICV\_Flags of received Follow\_Up message, the Time Slave shall not derive the FV and the ICV verification is unsuccessful.c*[\(RS\\_TS\\_00039,](#page-8-8)*

49 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

the FV in the ICV verification.c*[\(RS\\_TS\\_00039,](#page-8-8) [RS\\_TS\\_20072\)](#page-10-0)*

contains the AUTOSAR *Sub-TLV*:Time Authenticated.c*[\(RS\\_TS\\_20072\)](#page-10-0)*

shall be assessed as unsuccessful.c*[\(RS\\_TS\\_20072\)](#page-10-0)*

as unsuccessful.c*[\(RS\\_TS\\_20072\)](#page-10-0)*

is unsuccessful.c*[\(RS\\_TS\\_20072\)](#page-10-0)*

*[RS\\_TS\\_20072\)](#page-10-0)*

increments greater than [GlobalTimeSequenceCounterJumpWidth](#page-60-12)).

avoids this.c*[\(RS\\_TS\\_20061\)](#page-9-0)*

<span id="page-48-0"></span>**4.6.4.2.6 ICV Verification**

ignore it.c*[\(RS\\_TS\\_20072\)](#page-10-0)*

<span id="page-49-3"></span>**[PRS\_TS\_00251]**{DRAFT} dWhen the received Follow\_Up message contains multiple AUTOSAR *Sub-TLV*:Time Authenticated, the Time Slave shall aggregate the ICV value correctly (refer to [\[PRS\\_TS\\_00227\]](#page-25-5), [\[PRS\\_TS\\_00228\]](#page-25-6), [\[PRS\\_TS\\_00229\]](#page-25-7), [\[PRS\\_TS\\_00230\]](#page-26-2), [\[PRS\\_TS\\_00231\]](#page-26-3)). If the Time Slave cannot aggregate the ICV value correctly (e.g., incorrect sequence numbers, length), then ICV verification is un-

<span id="page-49-4"></span>**[PRS\_TS\_00252]**{DRAFT} dIf the ICV verification (Inclusive of FV verification time) takes longer than the timeout [IcvVerificationTimeout](#page-60-13), then ICV verification is

<span id="page-49-5"></span>**[PRS\_TS\_00258]**{DRAFT} dDuring the ICV verification process, if the 'ICV generation failed' bit is set in ICV\_Flags, the ICV verification is considered unsuccessful.c*[\(RS\\_-](#page-10-0)*

<span id="page-49-1"></span>**[PRS\_TS\_00118]** dIf the Type of a *Sub-TLV* cannot be recognized at the receiver side, it shall be ignored and the next subsequent *Sub-TLV* shall be evaluated.c*[\(RS\\_TS\\_-](#page-9-0)*

**Note:** The Length field of each *Sub-TLV* is always at the same position within each *Sub-TLV*. It will be used to jump over the unknown *Sub-TLV* to the next Type field.

<span id="page-49-2"></span>**[PRS\_TS\_00119]**{DRAFT} dIf any of the following conditions is not met, a Time Slave shall consider the validation of received Sync or Follow\_Up message is not successful, discard a received Sync or Follow\_Up message and reset the sequence (ie.,

1. Validation of Sequence Counter (sequenceId) is successful (refer to: [\[PRS\\_TS\\_00196\]](#page-46-11), [\[PRS\\_TS\\_00197\]](#page-47-0), [\[PRS\\_TS\\_00198\]](#page-47-1), [\[PRS\\_TS\\_00199\]](#page-47-2)).

2. If Follow\_Up: Follow\_Up.TLV[AUTOSAR].Sub-TLV.Type matches de-

3. The Time Domain matches to the defined Time Domain range for each domain-Number resp. to the element *OfsTimeDomain* of the AUTOSAR *Sub-TLV*:OFS

5. If Follow\_Up: All *CRCs* are successfully validated depending on the configura-

6. If Follow\_Up: The Length field for every "known", i.e., *Sub-TLV* that is contained in the AUTOSAR TLV matches the specified value for this *Sub-TLV*.

7. If Follow\_Up: The AUTOSAR TLV Header's lengthField is equal to the ac-

50 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

4. The Time Domain matches to one of the configured Time Domains

tion of [RxCrcValidated](#page-59-3) and [CrcFlagsRxValidated](#page-59-4).

successful.c*[\(RS\\_TS\\_20072\)](#page-10-0)*

unsuccessful.c*[\(RS\\_TS\\_20072\)](#page-10-0)*

<span id="page-49-0"></span>**4.6.4.2.7 Message Disassembling**

*[20061,](#page-9-0) [RS\\_TS\\_20062,](#page-9-1) [RS\\_TS\\_20063\)](#page-10-4)*

waiting for next Sync message):

(configuration dependent).

pending on configuration of [RxCrcValidated](#page-59-3)

cumulated length of all Sub-TLVs plus 6.

*[TS\\_20072\)](#page-10-0)*

8. If Follow\_Up: The *ICV* is successfully verified depending on the configuration

**Note:** Section [4.6.3.2.5](#page-38-0) provides more details on the Length field of every *Sub-TLV*.

In a time aware Ethernet network, two basic HW types of control units exists:

1. Endpoints directly working on a local Ethernet-Controller

<span id="page-50-2"></span>**[PRS\_TS\_00120]** dFor each received Time Synchronization message, the Time synchronization protocol shall disassemble the message after successful validation.c*[\(RS\\_-](#page-9-0)*

2. Time Gateways, resp. Time Aware Bridges, where the local Ethernet-Controller

The extension "Time measurement with Switches" focusses on 2. A Switch device leads to additional delays, which have to be considered for the calculation of the corresponding Time Base. Additionally, the support of time stamping in HW is a Switch-Port specific feature, which leads to an extension of the used function APIs. These APIs enabling a Switch port specific detection of ingress and egress messages together with

If the Switch Management and Global Time support is implemented as a part of the program running on the Switch HW, this will not be considered by 2. For this case, the

<span id="page-50-1"></span>**[PRS\_TS\_00053]** dTime measurement with Switches supports the use case "Time Aware Bridge with GTM as Management CPU"

51 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

of [RxIcvVerification](#page-61-4).

c*[\(RS\\_TS\\_20061,](#page-9-0) [RS\\_TS\\_20062,](#page-9-1) [RS\\_TS\\_20063\)](#page-10-4)*

<span id="page-50-0"></span>**4.7 Time measurement with Switches**

connects to an external Switch device.

a given timestamp, if enabled.

behavior can be seen as described in 1.

*[TS\\_20061,](#page-9-0) [RS\\_TS\\_20062,](#page-9-1) [RS\\_TS\\_20063\)](#page-10-4)*

like shown in Figure [Figure 5.2](#page-51-1).c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20059\)](#page-9-2)*

<span id="page-51-1"></span>**Figure 4.2: Time Aware Bridge with GTM as Management CPU**

<span id="page-51-0"></span>**[PRS\_TS\_00054]** dTime measurement with Switches supports the use case "Time Aware Bridge with GTM not as Management

52 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

CPU" like shown in [Figure 5.3](#page-52-3).c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20059\)](#page-9-2)*

<span id="page-52-3"></span>**Figure 4.3: Time Aware Bridge with GTM not as Management CPU**

<span id="page-52-1"></span>**[PRS\_TS\_00055]** dThe path delay measurement will be done always as Port-to-Port measurement like specified in in [\[1,](#page-63-1) IEEE 802.1 AS] chapter 11.1.2 Propagation delay measurement for the device external Ethernet path.c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20059\)](#page-9-2)*

<span id="page-52-2"></span>**[PRS\_TS\_00056]** dThe inner delay of the Ethernet path (Residence Time) is determined at the time where Sync is received and transmitted, by using the message

**Note:** This belongs to the fact, that the Residence Time might be discontinuous, depending on the current busload, while Sync messages are transmitted / received, the Switch HW architecture and the message forwarding method. A static delay measurement method for this part of the communication path might lead to an unprecise time measurement. Nevertheless, static Residence Time parameters are considered by this specification, to increase the performance while calculating the Global Time resp. the correctionField and the flexibility to support different Switch devices, such as

53 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

<span id="page-52-0"></span>**4.8 Pdelay and Time Synchronization measurement point**

specific ingress and egress timestamps.c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20059\)](#page-9-2)*

Switches, which do not support time stamping on each ingress or egress port.

<span id="page-53-0"></span>**4.9 Time Aware Bridge with GTM as Management CPU**

like shown in [Figure 5.4](#page-53-2)c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20059\)](#page-9-2)*

**Aware Bridge with GTM as Management CPU**

**GTM as Management CPU**

<span id="page-53-1"></span>**[PRS\_TS\_00057]** dTime measurement with Switches supporting the use case "Time Aware Bridge with GTM as Management CPU" following the given timestamping points

<span id="page-53-2"></span>**Figure 4.4: Sync/Follow\_Up message flow with Timestamping points for Sync for Time**

<span id="page-53-3"></span>**Figure 4.5: Pdelay message flow with Timestamping points for Time Aware Bridge with**

54 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

**Note:** The picture [Figure 5.4](#page-53-2) and Figure [Figure 5.5](#page-53-3) shows an example Port

<span id="page-54-0"></span>**[PRS\_TS\_00058]** dTime measurement with Switches supporting the use case "Time Aware Bridge with GTM as Management CPU" considers the inner Switch delay by a modification of the correctionField as well as Pdelay timestamping for requestReceiptTimestamp and responseOriginTimestamp like shown in [Figure 5.6](#page-54-3).c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20059\)](#page-9-2)*

**Figure 4.6: Timestamping sequence for Time Aware Bridge with GTM as Management**

**Note:** The calculation in [Figure 5.6](#page-54-3) shows an example Port selection as simplifica-

<span id="page-54-1"></span>**[PRS\_TS\_00166]** dIf [GlobalTimeUplinkToTxSwitchResidenceTime](#page-59-10) is set to 0, the Ethernet module shall ignore this parameter and measure the inner delay of the Switch egress Ethernet path (Uplink to Tx Residence Time (**T3 - T2**)) by using always the ingress (**T2**) and egress (**T3**) timestamp as given in [Figure 5.6](#page-54-3).c*[\(RS\\_TS\\_20048,](#page-8-2)*

<span id="page-54-2"></span>**[PRS\_TS\_00167]** dIf [GlobalTimeUplinkToTxSwitchResidenceTime](#page-59-10) is greater than 0, the Ethernet module shall use this parameter as value for the inner delay of the Switch egress Ethernet path (Uplink to Tx Residence Time (**T3 - T2**)) instead of using the measurement method described in [\[PRS\\_TS\\_00166\]](#page-54-1).c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_-](#page-9-2)*

55 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

selection as simplification.

<span id="page-54-3"></span>**CPU**

tion.

*[RS\\_TS\\_20059\)](#page-9-2)*

*[20059\)](#page-9-2)*

<span id="page-55-0"></span>**4.10 Time Aware Bridge with GTM not as Management CPU**

<span id="page-55-1"></span>**[PRS\_TS\_00059]** dTime measurement with Switches supporting the use case Time Aware Bridge with GTM not as Management CPU following the given timestamping points like shown in [Figure 5.7](#page-55-2) and [Figure 5.8](#page-55-3).c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20059\)](#page-9-2)*

<span id="page-55-2"></span>**Figure 4.7: Sync/Follow\_Up message flow with Timestamping points for Sync for Time**

<span id="page-55-3"></span>**Figure 4.8: Pdelay message flow with Timestamping points for Time Aware Bridge with**

56 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

**Aware Bridge with GTM not as Management CPU**

**GTM not as Management CPU**

<span id="page-56-0"></span>**[PRS\_TS\_00060]** dTime measurement with Switches supporting the use case Time Aware Bridge with GTM not as Management CPU considers the inner Switch delay by a modification of the correctionField as well as Pdelay timestamping for requestReceiptTimestamp and responseOriginTimestamp.c*[\(RS\\_TS\\_20048,](#page-8-2)*

<span id="page-56-1"></span>**[PRS\_TS\_00207]** dIf the Follow\_Up message contains an AUTOSAR *TLV*, which contains a *Sub-TLV*:Time Secured it shall be checked, if the element CRC\_Time\_- Flags contains BitMask 0x04 (i.e., the content of correctionField is *CRC* protected). If this bit is set then the validation of the CRC\_Time\_1 element shall be done. The data elements used for the calculation and thus validation of the CRC shall be

2. the length of the message inside the Follow\_Up Message Header, if the

4. the sequenceId inside the Follow\_Up Message Header, if the element CRC\_-

<span id="page-56-2"></span>**[PRS\_TS\_00208]** dIf the CRC validation of an *AUTOSAR TLV* fails, the Follow\_Up message shall be dropped instead of being forwarded.c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_-](#page-9-2)*

<span id="page-56-3"></span>**[PRS\_TS\_00209]** dIf the CRC validation of an *AUTOSAR TLV* is successful, the correctionField shall be modified and the element CRC\_Time\_1 inside the *Sub-TLV*:Time Secured shall be calculated according to the content of the CRC\_Time\_-

<span id="page-56-4"></span>**[PRS\_TS\_00253]**{DRAFT} dIf the Follow\_Up message contains an AUTOSAR *TLV*, which contains AUTOSAR *Sub-TLV*:Time Authenticated, then the Time Aware Bridge

<span id="page-56-5"></span>**[PRS\_TS\_00254]**{DRAFT} dIf the *ICV* verification of the Follow\_Up message fails, then the Follow\_Up message shall be dropped instead of being forwarded.c*[\(RS\\_-](#page-10-0)*

<span id="page-56-6"></span>**[PRS\_TS\_00255]**{DRAFT} dIf the *ICV* verification of the Follow\_Up message is suc-

1. [CrcCorrectionField](#page-59-2) shall be modified inside the *Sub-TLV*:Time Secured

2. the new AUTOSAR *Sub-TLV*:Time Authenticated is constructed for the updated

57 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

*[RS\\_TS\\_20059\)](#page-9-2)*

5. the *DataID*

*[20059\)](#page-9-2)*

*[TS\\_20072\)](#page-10-0)*

Follow\_Up

applied with the following order:

c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20059\)](#page-9-2)*

1. the value of CRC\_Time\_Flags

Time\_Flags contains BitMask 0x10

Flags element.c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20059\)](#page-9-2)*

shall verify the ICV.c*[\(RS\\_TS\\_20072\)](#page-10-0)*

cessful, then the following shall be done:

element CRC\_Time\_Flags contains BitMask 0x01

3. the correctionField inside the Follow\_Up Message Header

**Note:** The *CRC* Validation shall be done as specified in section [4.6.4.2.4.](#page-43-2)

3. the old AUTOSAR *Sub-TLV*:Time Authenticated is replaced with the new

<span id="page-57-2"></span>**[PRS\_TS\_00168]** dIf [rx\\_residence\\_time](#page-58-8) is set to 0, the Time Synchronization over Ethernet shall ignore this parameter and measure the inner delay of the Switch ingress Ethernet path (Rx to Uplink Residence Time (T5 - T4)) by using always the ingress

<span id="page-57-5"></span>**[PRS\_TS\_00171]** dIf [rx\\_residence\\_time](#page-58-8) is greater than 0, the Time Synchronization over Ethernet shall use this parameter as value for the inner delay of the Switch ingress Ethernet path (Rx to Uplink Residence Time (T5 - T4)) instead of using the

<span id="page-57-3"></span>**[PRS\_TS\_00169]** dIf [rx\\_residence\\_time](#page-58-8) and [tx\\_residence\\_time](#page-58-9) are set to 0, the Ethernet module shall ignore both parameter and measure the inner delay of the Switch ingress and egress Ethernet path (Rx to Uplink and Uplink to Tx Residence Time (T7 to T4)) by using always the ingress (T4) and egress (T7) timestamp.c*[\(RS\\_-](#page-8-2)*

<span id="page-57-4"></span>**[PRS\_TS\_00170]** dIf [rx\\_residence\\_time](#page-58-8) and [tx\\_residence\\_time](#page-58-9) are greater than 0, the Ethernet module shall use the sum of both parameter for the value of the inner delay of the Switch ingress and egress Ethernet path (Rx to Uplink and Uplink to Tx Residence Time (T7 to T4)) instead of using the measurement methodc*[\(RS\\_TS\\_-](#page-8-2)*

**Note:** A separate Uplink to Tx Residence Time (T7 to TUplinkMmCpu) replacement by using [tx\\_residence\\_time](#page-58-9) might be also possible, but is not considered by the sce-

There are no dedicated error messages defined in IEEE Standard 802.1AS-30 [\[1,](#page-63-1) IEEE

Security Events handling is specified in the corresponding classic and adaptive plat-

58 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

AUTOSAR *Sub-TLV*:Time Authenticated in the Follow\_Up message

(T4) and egress (T5) timestamp.c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20059\)](#page-9-2)*

measurement method.c*[\(RS\\_TS\\_20048,](#page-8-2) [RS\\_TS\\_20059\)](#page-9-2)*

c*[\(RS\\_TS\\_20072\)](#page-10-0)*

*[TS\\_20048,](#page-8-2) [RS\\_TS\\_20059\)](#page-9-2)*

*[20048,](#page-8-2) [RS\\_TS\\_20059\)](#page-9-2)*

<span id="page-57-0"></span>**4.11 Error messages**

<span id="page-57-1"></span>**4.12 Security Events**

nario.

802.1 AS].

form documents.

<span id="page-58-0"></span>**5 Configuration parameters**

**Name Description**

PdelayRespAndResp-

The Following chapter summarizes all the configuration parameters that are used.

RateRatioEnable This parameter enables/disables the calculation of the

RateRatioMeasurementCount This parameter gives the number of successive, success-

CRC\_Support represents whether the CRC configuration is supported

<span id="page-58-9"></span><span id="page-58-8"></span><span id="page-58-1"></span>rx\_residence\_time This parameter is specifying the default value used for the residence time tx\_residence\_time This parameter is specifying the default value used for the residence time FramePrio This optional parameter, if present, indicates the priority

<span id="page-58-2"></span>GlobalTimeTxPdelayReqPeriod This parameter represents configuration of the TX pe-

<span id="page-58-3"></span>PdelayLatencyThreshold Threshold for calculated Pdelay. If a measured Pde-

FollowUpTimeout Timeout value for Pdelay\_Resp and Pde-

<span id="page-58-4"></span>GlobalTimePropagationDelay If cyclic propagation delay measurement is enabled, this

<span id="page-58-5"></span>GlobalTimePdelayRespEnable This parameter allows disabling Pdelay\_Resp, Pde-

<span id="page-58-7"></span><span id="page-58-6"></span>GlobalTimeTxPeriod This parameter represents configuration of the TX period. GlobalTimeFollowUpTimeout Timeout value of the Follow\_Up message (of the subse-

out observation.

59 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

enabled.

tion delay by a fixed value.

the cyclic Pdelay measurement.

or not

field.

carded.

rate ratio based on the neighbor rate ratio.

[RateRatio](#page-11-3) according to [\[1,](#page-63-1) IEEE 802.1 AS].

ful pDelay measurements used to calculate [neighbor-](#page-11-3)

of outgoing messages, if sent via VLAN (used for the 3-bit PCP field of the VLAN tag). If this optional parameter is not present, frames are sent without a priority and VLAN

riod for Pdelay\_Req messages. A value of 0 disables

lay exceeds PdelayLatencyThreshold, this value is dis-

lay\_Resp\_Follow\_Up after a Pdelay\_Req has been transmitted resp. a Pdelay\_Resp has been received. A

parameter represents the default value of the propagation delay until the first actually measured propagation delay is available. If cyclic propagation delay measurement is disabled, this parameter replaces a measured propaga-

lay\_Resp\_Follow\_Up transmission, if no Pdelay\_Req messages are expected. FALSE: No Pdelay requests expected. Pdelay\_Resp / Pdelay\_Resp\_Follow\_Up transmission is disabled. TRUE: Pdelay requests expected. Pdelay\_Resp, Pdelay\_Resp\_Follow\_Up transmission is

quent Sync message). A value of 0 deactivates this time-

value of 0 deactivates this timeout observation.

true: detection and notification is enabled. false: detec-

be used. false: IEEE 802.1AS message format with

• CRC\_IGNORED (ignores any CRC inside the

• CRC\_NOT\_VALIDATED (If MessageCompliance is set to FALSE: Ethernet discards Follow\_Up messages with Sub-TLVs of Type 0x28, 0x44,

• CRC\_OPTIONAL ( If MessageCompliance is set to FALSE: Ethernet discards Follow\_Up messages with Sub-TLVs of Type 0x28, 0x44, 0x50 or 0x60,

• CRC\_VALIDATED (If MessageCompliance is set to FALSE: Ethernet discards Follow\_Up messages with Sub-TLVs of Type 0x28, 0x44, 0x50 or 0x60, that contain an incorrect CRC value. Ethernet rejects Follow\_Up messages with Sub-TLVs of Type

low\_Up message elements shall be included in the CRC

that contain an incorrect CRC value.)

MasterSlaveConflictDetection Enables master / slave conflict detection and notification.

<span id="page-59-0"></span>MessageCompliance true: IEEE 802.1AS compliant message format will

Sub-TLVs)

0x50 or 0x60)

0x34, 0x51 or 0x61)

shall be included in CRC calculation.

shall be included in CRC calculation.

shall be included in CRC calculation.

shall be included in CRC calculation.

Field shall be included in CRC calculation.

residence time of the Ethernet Switch [Uplink to Egress]. This value is used by the Ethernet module if the calcula-

TLV:Time Secured shall be sent by the Time Master

be included in CRC calculation.

tion of the residence time failed.

within the AUTOSAR TLV.

<span id="page-59-4"></span>CrcFlagsRxValidated This container collects definitions which parts of the Fol-

<span id="page-59-5"></span>CrcMessageLength messageLength from the Follow\_Up Message Header

<span id="page-59-6"></span>CrcDomainNumber domainNumber from the Follow\_Up Message Header

<span id="page-59-2"></span>CrcCorrectionField correctionField from the Follow\_Up Message Header

<span id="page-59-7"></span>CrcSourcePortIdentity sourcePortIdentity from the Follow\_Up Message Header

<span id="page-59-8"></span>CrcSequenceId sequenceId from the Follow\_Up Message Header shall

<span id="page-59-9"></span>CrcPreciseOriginTimestamp preciseOriginTimestamp from the Follow\_Up Message

TxSwitchResidenceTime This parameter is specifying the default value used for the

<span id="page-59-1"></span>TxSubTLVTime This represents the configuration whether a Sub-

60 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

validation.

<span id="page-59-3"></span>RxCrcValidated

<span id="page-59-10"></span>GlobalTimeUplinkTo-

tion and notification is disabled.

AUTOSAR extension will be used.

TLV:Status Secured or Sub-TLV:Status Not Secured shall be sent by the Time Master within the

TLV:UserData Secured or Sub-TLV:UserData Not Secured shall be sent by the Time Master within

TLV:OFS Secured or Sub-TLV:OFS Not Secured shall be sent by the Time Master within the AUTOSAR

TLV:Time Secured within the AUTOSAR TLV shall be

TLV:Status Secured or Sub-TLV:Status Not Secured within the AUTOSAR TLV shall be processed

TLV:UserData Secured or Sub-TLV:UserData Not Secured within the AUTOSAR TLV shall be

TLV:OFS Secured or Sub-TLV:OFS Not Secured within the AUTOSAR TLV shall be processed by the Time

AUTOSAR Follow\_Up TLV Time Authenticated Sub-TLV

message elements shall be used for CRC calculation.

GlobalTimeSequenceCounterJumpWidth specifies the maximum allowed jump of the Sequence Counter be-

Timeout value for Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up after a Pdelay\_Req has been transmitted resp. a Pdelay\_Resp has been received.

tween consecutive two Sync messages.

processed by the Time Slave or Time Gateway.

processed by the Time Slave or Time Gateway.

by the Time Slave or Time Gateway.

<span id="page-60-0"></span>TxSubTLVStatus This represents the configuration whether a Sub-

<span id="page-60-1"></span>AUTOSAR TLV. TxSubTLVUserData This represents the configuration whether a Sub-

<span id="page-60-2"></span>the AUTOSAR TLV. TxSubTLVOFS This represents the configuration whether a Sub-

<span id="page-60-10"></span>RxSubTLVTime This represents the configuration whether a Sub-

<span id="page-60-7"></span>RxSubTLVStatus This represents the configuration whether a Sub-

<span id="page-60-9"></span>RxSubTLVUserData This represents the configuration whether a Sub-

<span id="page-60-8"></span>RxSubTLVOFS This represents the configuration whether a Sub-

<span id="page-60-3"></span>TLVFollowUpICVSubTLV This represents the configuration of whether an

<span id="page-60-4"></span>GlobalTimeTxCrcSecured This represents the configuration of whether or not CRC is supported.

<span id="page-60-13"></span><span id="page-60-6"></span>IcvGenerationTimeout This represents the configuration of timeout value for the ICV calculation. IcvVerificationTimeout This represents the configuration of timeout value for the ICV verification.

61 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

<span id="page-60-12"></span>GlobalTimeSequenceCounterJump-

<span id="page-60-11"></span>GlobalTimePdelayRespAndResp-

Width

FollowUpTimeout

<span id="page-60-5"></span>is used or not. CrcTimeFlagsTxSecured This item collects definitions which parts of the Follow\_Up

Slave or Time Gateway.

TLV.

• ICV\_IGNORED (the ICV verification of received Follow\_Up messages is ignored. If AUTOSAR *Sub-TLV*:Time Authenticated is present, then ICV

• ICV\_OPTIONAL (the ICV verification of received Follow\_Up messages is performed when it contains the AUTOSAR *Sub-TLV*:Time Authenti-

• ICV\_VERIFIED (the ICV verification of received Follow\_Up messages is performed, i.e., the received Follow\_Up messages shall contain the

• ICV\_NOT\_VERIFIED (the ICV verification of received Follow\_Up messages is not performed, i.e., the received Follow\_Up messages shall not contain the AUTOSAR *Sub-TLV*:Time Authenticated.)

AUTOSAR *Sub-TLV*:Time Authenticated.)

receiving the Follow\_Up message after Sync is received.

AUTOSAR Sub-TLV:Time Authenticated.

AUTOSAR Sub-TLV:Time Authenticated.

tive used for ICV generation and ICV verification.

verification will not be performed.)

cated.)

tx\_debounce\_time This represents the configuration of timeout value for the

<span id="page-61-3"></span>rx\_debounce\_time This represents the configuration of timeout value for not

<span id="page-61-0"></span>GlobalTimeIcvFvLength This represents the configuration of length of FV in the

<span id="page-61-1"></span>GlobalTimeIcvLength This represents the configuration of length of ICV in the

<span id="page-61-2"></span>GlobalTimeIcvCryptoPrimitive This represents the configuration of cryptographic primi-

**Table 5.1: Configuration Parameters**

62 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

transmission of ptp frames.

<span id="page-61-4"></span>RxIcvVerification

<span id="page-62-0"></span>**6 Protocol usage and guidelines**

Please note that chapter 5 provides several requirements on usage.

63 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

<span id="page-63-0"></span>**7 References**

<span id="page-63-2"></span><span id="page-63-1"></span>[1] IEEE Standard 802.1AS-2011

[2] Explanation of Time Sensitive Network features

AUTOSAR\_FO\_EXP\_TimeSensitiveNetworkFeatures

<span id="page-63-3"></span>[3] IEEE 802.1Q-2011 - IEEE Standard for Local and metropolitan area networks - Media Access Control (MAC) Bridges and Virtual Bridged Local Area Networks

64 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

<span id="page-64-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

[\[PRS\\_TS\\_00238\]](#page-38-7)

none

**AUTOSAR Release R23-11**

<span id="page-64-2"></span>**A.1.1 Added Specification Items in R23-11**

<span id="page-64-3"></span>**A.1.2 Changed Specification Items in R23-11**

<span id="page-64-4"></span>**A.1.3 Deleted Specification Items in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-64-1"></span>**A.1 Traceable item history of this document according to**

[\[PRS\\_TS\\_00256\]](#page-23-6) [\[PRS\\_TS\\_00257\]](#page-23-7) [\[PRS\\_TS\\_00258\]](#page-49-5) [\[PRS\\_TS\\_00259\]](#page-31-0) [\[PRS\\_TS\\_-](#page-31-1)

[\[PRS\\_TS\\_00003\]](#page-29-0) [\[PRS\\_TS\\_00070\]](#page-23-3) [\[PRS\\_TS\\_00071\]](#page-23-4) [\[PRS\\_TS\\_00085\]](#page-24-10) [\[PRS\\_-](#page-39-5) [TS\\_00104\]](#page-39-5) [\[PRS\\_TS\\_00119\]](#page-49-2) [\[PRS\\_TS\\_00206\]](#page-13-7) [\[PRS\\_TS\\_00207\]](#page-56-1) [\[PRS\\_TS\\_00220\]](#page-23-9)

65 of 65 Document ID 897: AUTOSAR\_FO\_PRS\_TimeSyncProtocol

[00260\]](#page-31-1) [\[PRS\\_TS\\_00261\]](#page-31-2) [\[PRS\\_TS\\_00262\]](#page-32-1) [\[PRS\\_TS\\_00263\]](#page-32-2) [\[PRS\\_TS\\_00264\]](#page-29-2)