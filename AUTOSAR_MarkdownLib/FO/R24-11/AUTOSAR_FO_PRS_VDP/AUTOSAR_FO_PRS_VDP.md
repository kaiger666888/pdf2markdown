<span id="page-0-0"></span>**Document Title** Vehicle Data Protocol

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1119

2024-11-27 R24-11

Specification

**Document Change History**

1 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

• Initial release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and overview](#page-4-0) 5

[2 Use Cases](#page-7-0) 8

[3 Related documentation](#page-8-0) 9

[4 Protocol Requirements](#page-9-0) 10

[5 Definition of terms and acronyms](#page-12-0) 13

[6 Protocol specification](#page-13-0) 14

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Requirements Traceability](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 Acronyms and abbreviations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2 Definition of terms](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[6.1 Message format](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [6.1.1 Header format](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [6.1.2 Payload format](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [6.1.3 Data types](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [6.1.3.1 VDP Slot ID and DCA Remote ID](#page-16-0) . . . . . . . . . . . . 17 [6.1.3.2 Error codes](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . 18

[6.2 Message Types](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [6.2.1 Protocol version](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [6.2.2 Control Messages](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [6.2.2.1 Control message sequence counter](#page-22-0) . . . . . . . . . . 23 [6.2.2.2 Acknowledge](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . 25 [6.2.2.3 NACK response payload](#page-24-1) . . . . . . . . . . . . . . . . . 25 [6.2.3 Data messages](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [6.2.3.1 Data point sampling information](#page-29-0) . . . . . . . . . . . . . 30 [6.2.3.2 Asynchronous error information](#page-30-0) . . . . . . . . . . . . . 31

[6.3 Services / Commands](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [6.3.1 Add dynamic configuration](#page-34-1) . . . . . . . . . . . . . . . . . . . . 35 [6.3.1.1 Request overview](#page-35-0) . . . . . . . . . . . . . . . . . . . . . 36

3 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

[6.3.1.2 DCA Remote dynamic configuration](#page-37-0)

[6.3.1.3 Data point dynamic configuration \(DP\\_DCFG\)](#page-37-1) . . . . . 38 [6.3.1.4 VDP settings](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . 39

[\(DCA\\_REM\\_DCFG\)](#page-37-0) . . . . . . . . . . . . . . . . . . . 38

[1.1 Protocol purpose and objectives](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Applicability of the protocol](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2.1 Constraints and assumptions](#page-5-1) . . . . . . . . . . . . . . . . . . . 6 [1.2.2 Limitations](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3 Dependencies](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.1 Dependencies to other protocol layers](#page-6-1) . . . . . . . . . . . . . . 7

**Contents**

[6.3.1.5 Collection settings](#page-41-0) . . . . . . . . . . . . . . . . . . . . 42 [6.3.2 Remove dynamic configuration](#page-44-0) . . . . . . . . . . . . . . . . . . 45 [6.3.2.1 Remove all](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . 47 [6.3.2.2 Remove per DCA](#page-47-0) . . . . . . . . . . . . . . . . . . . . . 48 [6.3.2.3 Remove per data point](#page-47-1) . . . . . . . . . . . . . . . . . . 48 [6.3.3 Add/remove dynamic configuration response](#page-48-0) . . . . . . . . . . 49 [6.3.4 Activation](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [6.3.5 Trigger](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [6.4 Sequences](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [6.4.1 Adding data point dynamic configurations to one DCA](#page-57-0) . . . . . 58 [6.4.2 Sampling mode cyclic](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . 59 [6.4.3 Sampling mode on request](#page-60-0) . . . . . . . . . . . . . . . . . . . . 61 [6.4.4 Transmission and sampling on request](#page-61-0) . . . . . . . . . . . . . 62 [6.4.5 Transmission on sampling](#page-63-0) . . . . . . . . . . . . . . . . . . . . . 64 [6.4.6 Transmission on request](#page-64-0) . . . . . . . . . . . . . . . . . . . . . 65 [6.5 Error messages](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66

[7 Configuration parameters](#page-68-0) 69

[8 Protocol usage and guidelines](#page-69-0) 70

[A Change history of AUTOSAR traceable items](#page-70-0) 71

4 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

[lease R24-11](#page-70-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [A.1.1 Added Specification Items in R24-11](#page-70-2) . . . . . . . . . . . . . . . 71 [A.1.2 Changed Specification Items in R24-11](#page-76-0) . . . . . . . . . . . . . 77 [A.1.3 Deleted Specification Items in R24-11](#page-76-1) . . . . . . . . . . . . . . 77 [A.1.4 Added Constraints in R24-11](#page-76-2) . . . . . . . . . . . . . . . . . . . 77 [A.1.5 Changed Constraints in R24-11](#page-77-0) . . . . . . . . . . . . . . . . . 78 [A.1.6 Deleted Constraints in R24-11](#page-77-1) . . . . . . . . . . . . . . . . . . 78

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-70-1)

<span id="page-4-0"></span>**1 Introduction and overview**

the AUTOSAR Protocol VDP.

**HPC and remote ECUs providing data.**

are listed below.

numerical range).

has changed.

<span id="page-4-1"></span>**1.1 Protocol purpose and objectives**

required data.

This protocol specification specifies the format, message sequences and semantics of

VDP aims at adressing the need for distributing data collection tasks from a central data collection unit on an HPC to remote ECUs (in particular Classic Platform ECUs) as depicted in figure [1.1.](#page-4-2) The remote ECUs are assumed to have local access to the

<span id="page-4-2"></span>**Figure 1.1: Representative vehicle architecture with the central data collection unit in an**

To achieve this, VDP introduces a technical realization of four different sampling modes in a remote ECU controlled from a central collection unit. The different sampling modes

• On-change: A data point is sampled only when the value has changed (a 'change' can defined per data point type, i.e. per DCA Remote, and is not limited by the protocol. Exemplarily, it could be either a "6=" or the entering or leaving of a

• Cyclic and on-change: A data point is sampled cyclically or additionally when it

5 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

• Cyclic: A data point is sampled cyclically at a remote ECU .

• On-request: A data point is sampled only when a specific request (the trigger

VDP also provides error reporting mechanisms for the cases when specific data points

One essential enabler for the practicability of the different sampling strategies is the systematic decoupling of sampling and transmission. For this, data point samples are buffered in a component in the remote ECU and potentially transmitted decoupled in time. Similarily to the sampling modes, VDP allows for the usage of three different

• Cyclic: The remote ECU transmits all buffered data point samples periodically.

• On-sampling: The remote ECU transmits all buffered data point samples when a

• On-request: The remote ECU transmits all buffered data point samples when a

• Default: The remote ECU transmits all buffered data point samples when a spe-

For both, sampling and transmission, VDP defines countermeasures that prevent the blocking of the remote ECU due to excessive sampling or the blocking the bus due to

VDP is relying on an underlying transport protocol in case VDP messages are longer

The protocol can be applied on bus systems (including TPs) with appropriate message size and it should especially not be used in case the messages are too small to encompass multiple data point dynamic configurations or multiple data point samples

6 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

the remote ECU receives a trigger request (c.f. subsection [6.3.5\)](#page-53-0).

request, c.f. subsection [6.3.5\)](#page-53-0) is received at the remote ECU.

do not support all modes.

transmission modes

specific data point was sampled.

cific buffer condition is fulfilled.

<span id="page-5-0"></span>**1.2 Applicability of the protocol**

than the frame size of the underlying bus protocol.

(see chapter [4](#page-9-0) for descriptions and definitions of these terms).

<span id="page-5-1"></span>**1.2.1 Constraints and assumptions**

<span id="page-5-2"></span>**1.2.2 Limitations**

too many transmitted data messages.

<span id="page-6-0"></span>**1.3 Dependencies**

<span id="page-6-1"></span>**1.3.1 Dependencies to other protocol layers**

quirements in chapter [4](#page-9-0) but are additionally listed here.

(c.f. [\[FO\\_PRS\\_VDP\\_00043\]](#page-39-0)-[\[FO\\_PRS\\_VDP\\_00046\]](#page-40-0))

VDP has two dependencies on other protocol layers, which are described in the re-

**Transport protocol IPDU length** VDP messages are limited in length by the maximum length of the underlying IPDUs (c.f. [\[FO\\_PRS\\_VDP\\_CONSTR\\_00001\]](#page-13-2))

**SecOC** VDP shall support dynamic use of SecOC depending on the data transmitted

7 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

The dynamic collection of data from ECUs in the vehicle. Therein it shall support both data following a push semantic (notifications, event-based)

as well as data following a pull semantic (get-APIs). The transmission may happen

immediately after sampling, but it may also be delayed until a transmission trigger condition is

fulfilled.

8 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

<span id="page-7-0"></span>**2 Use Cases**

*ID Name Description*

Data Collection

**UC\_VDP\_00001** Dynamic In-Vehicle

<span id="page-8-0"></span>**3 Related documentation**

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-8-4"></span>[2] Specification of Secure Onboard Communication Protocol

The protocol requirements covered in this PRS are addressing the requirements im-

9 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

• AUTOSAR Requirements Specification VDP (FO\_RS\_VDP.pdf)

<span id="page-8-3"></span>[1] Specification of Synchronized Time-Base Manager

AUTOSAR\_FO\_PRS\_SecOcProtocol

<span id="page-8-2"></span>**3.2 Related specification**

posed on this solution by the

<span id="page-9-0"></span>**4 Protocol Requirements**

<span id="page-9-1"></span>**4.1 Requirements Traceability**

<span id="page-9-2"></span>**[FO\_RS\_VDP\_00002]** VDP Dynamic Configuration of Data Points

<span id="page-9-3"></span>**[FO\_RS\_VDP\_00003]** VDP Different Modes for Data Sampling

**Requirement Description Satisfied by**

<span id="page-9-4"></span>**[FO\_RS\_VDP\_00001]** Multi-Version Support [\[FO\\_PRS\\_VDP\\_00020\]](#page-20-0) [\[FO\\_PRS\\_VDP\\_00021\]](#page-20-1)

[\[FO\\_PRS\\_VDP\\_00023\]](#page-21-1)

[\[FO\\_PRS\\_VDP\\_00144\]](#page-49-2)

[\[FO\\_PRS\\_VDP\\_CONSTR\\_00001\]](#page-13-2)

[\[FO\\_PRS\\_VDP\\_CONSTR\\_00001\]](#page-13-2)

5

10 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

[\[FO\\_PRS\\_VDP\\_00001\]](#page-13-3) [\[FO\\_PRS\\_VDP\\_00002\]](#page-14-3) [\[FO\\_PRS\\_VDP\\_00007\]](#page-19-2) [\[FO\\_PRS\\_VDP\\_00008\]](#page-21-2) [\[FO\\_PRS\\_VDP\\_00009\]](#page-22-1) [\[FO\\_PRS\\_VDP\\_00047\]](#page-22-2) [\[FO\\_PRS\\_VDP\\_00048\]](#page-34-2) [\[FO\\_PRS\\_VDP\\_00056\]](#page-41-3) [\[FO\\_PRS\\_VDP\\_00057\]](#page-41-4) [\[FO\\_PRS\\_VDP\\_00058\]](#page-41-5) [\[FO\\_PRS\\_VDP\\_00059\]](#page-42-0) [\[FO\\_PRS\\_VDP\\_00060\]](#page-42-1) [\[FO\\_PRS\\_VDP\\_00061\]](#page-42-2) [\[FO\\_PRS\\_VDP\\_00062\]](#page-42-3) [\[FO\\_PRS\\_VDP\\_00081\]](#page-53-1) [\[FO\\_PRS\\_VDP\\_00082\]](#page-54-0) [\[FO\\_PRS\\_VDP\\_00083\]](#page-54-1) [\[FO\\_PRS\\_VDP\\_00084\]](#page-54-2) [\[FO\\_PRS\\_VDP\\_00085\]](#page-54-3) [\[FO\\_PRS\\_VDP\\_00086\]](#page-55-0) [\[FO\\_PRS\\_VDP\\_00087\]](#page-55-1) [\[FO\\_PRS\\_VDP\\_00088\]](#page-55-2) [\[FO\\_PRS\\_VDP\\_00089\]](#page-55-3) [\[FO\\_PRS\\_VDP\\_00090\]](#page-56-1) [\[FO\\_PRS\\_VDP\\_00119\]](#page-55-4) [\[FO\\_PRS\\_VDP\\_00134\]](#page-56-2) [\[FO\\_PRS\\_VDP\\_00135\]](#page-25-1) [\[FO\\_PRS\\_VDP\\_00138\]](#page-13-4)

[\[FO\\_PRS\\_VDP\\_00001\]](#page-13-3) [\[FO\\_PRS\\_VDP\\_00002\]](#page-14-3) [\[FO\\_PRS\\_VDP\\_00007\]](#page-19-2) [\[FO\\_PRS\\_VDP\\_00008\]](#page-21-2) [\[FO\\_PRS\\_VDP\\_00009\]](#page-22-1) [\[FO\\_PRS\\_VDP\\_00024\]](#page-35-1) [\[FO\\_PRS\\_VDP\\_00026\]](#page-46-1) [\[FO\\_PRS\\_VDP\\_00030\]](#page-37-2) [\[FO\\_PRS\\_VDP\\_00031\]](#page-17-1) [\[FO\\_PRS\\_VDP\\_00032\]](#page-47-2) [\[FO\\_PRS\\_VDP\\_00035\]](#page-37-3) [\[FO\\_PRS\\_VDP\\_00036\]](#page-16-1) [\[FO\\_PRS\\_VDP\\_00037\]](#page-46-2) [\[FO\\_PRS\\_VDP\\_00038\]](#page-45-0) [\[FO\\_PRS\\_VDP\\_00039\]](#page-38-1) [\[FO\\_PRS\\_VDP\\_00041\]](#page-38-2) [\[FO\\_PRS\\_VDP\\_00042\]](#page-39-1) [\[FO\\_PRS\\_VDP\\_00043\]](#page-39-0) [\[FO\\_PRS\\_VDP\\_00044\]](#page-39-2) [\[FO\\_PRS\\_VDP\\_00045\]](#page-39-3) [\[FO\\_PRS\\_VDP\\_00046\]](#page-40-0) [\[FO\\_PRS\\_VDP\\_00047\]](#page-22-2) [\[FO\\_PRS\\_VDP\\_00048\]](#page-34-2) [\[FO\\_PRS\\_VDP\\_00051\]](#page-40-1) [\[FO\\_PRS\\_VDP\\_00052\]](#page-40-2) [\[FO\\_PRS\\_VDP\\_00053\]](#page-40-3) [\[FO\\_PRS\\_VDP\\_00054\]](#page-41-1) [\[FO\\_PRS\\_VDP\\_00055\]](#page-41-2) [\[FO\\_PRS\\_VDP\\_00056\]](#page-41-3) [\[FO\\_PRS\\_VDP\\_00057\]](#page-41-4) [\[FO\\_PRS\\_VDP\\_00058\]](#page-41-5) [\[FO\\_PRS\\_VDP\\_00059\]](#page-42-0) [\[FO\\_PRS\\_VDP\\_00060\]](#page-42-1) [\[FO\\_PRS\\_VDP\\_00061\]](#page-42-2) [\[FO\\_PRS\\_VDP\\_00062\]](#page-42-3) [\[FO\\_PRS\\_VDP\\_00063\]](#page-42-4) [\[FO\\_PRS\\_VDP\\_00064\]](#page-42-5) [\[FO\\_PRS\\_VDP\\_00065\]](#page-43-0) [\[FO\\_PRS\\_VDP\\_00066\]](#page-48-1) [\[FO\\_PRS\\_VDP\\_00069\]](#page-47-3) [\[FO\\_PRS\\_VDP\\_00100\]](#page-29-1) [\[FO\\_PRS\\_VDP\\_00127\]](#page-43-1) [\[FO\\_PRS\\_VDP\\_00128\]](#page-43-2) [\[FO\\_PRS\\_VDP\\_00129\]](#page-43-3) [\[FO\\_PRS\\_VDP\\_00130\]](#page-49-1) [\[FO\\_PRS\\_VDP\\_00131\]](#page-25-0) [\[FO\\_PRS\\_VDP\\_00132\]](#page-43-4) [\[FO\\_PRS\\_VDP\\_00137\]](#page-38-3) [\[FO\\_PRS\\_VDP\\_00138\]](#page-13-4) [\[FO\\_PRS\\_VDP\\_00139\]](#page-46-3) [\[FO\\_PRS\\_VDP\\_00140\]](#page-46-4) [\[FO\\_PRS\\_VDP\\_00141\]](#page-45-1) [\[FO\\_PRS\\_VDP\\_00142\]](#page-47-4) [\[FO\\_PRS\\_VDP\\_00143\]](#page-47-5)

[\[FO\\_PRS\\_VDP\\_00001\]](#page-13-3) [\[FO\\_PRS\\_VDP\\_00002\]](#page-14-3) [\[FO\\_PRS\\_VDP\\_00007\]](#page-19-2) [\[FO\\_PRS\\_VDP\\_00008\]](#page-21-2) [\[FO\\_PRS\\_VDP\\_00009\]](#page-22-1) [\[FO\\_PRS\\_VDP\\_00024\]](#page-35-1) [\[FO\\_PRS\\_VDP\\_00025\]](#page-36-0) [\[FO\\_PRS\\_VDP\\_00027\]](#page-36-1) [\[FO\\_PRS\\_VDP\\_00028\]](#page-36-2) [\[FO\\_PRS\\_VDP\\_00029\]](#page-36-3) [\[FO\\_PRS\\_VDP\\_00041\]](#page-38-2) [\[FO\\_PRS\\_VDP\\_00047\]](#page-22-2) [\[FO\\_PRS\\_VDP\\_00048\]](#page-34-2) [\[FO\\_PRS\\_VDP\\_00053\]](#page-40-3) [\[FO\\_PRS\\_VDP\\_00091\]](#page-27-0) [\[FO\\_PRS\\_VDP\\_00096\]](#page-28-0) [\[FO\\_PRS\\_VDP\\_00097\]](#page-28-1) [\[FO\\_PRS\\_VDP\\_00098\]](#page-28-2) [\[FO\\_PRS\\_VDP\\_00099\]](#page-29-2) [\[FO\\_PRS\\_VDP\\_00100\]](#page-29-1) [\[FO\\_PRS\\_VDP\\_00101\]](#page-29-3) [\[FO\\_PRS\\_VDP\\_00102\]](#page-29-4) [\[FO\\_PRS\\_VDP\\_00103\]](#page-29-5) [\[FO\\_PRS\\_VDP\\_00104\]](#page-30-1) [\[FO\\_PRS\\_VDP\\_00138\]](#page-13-4) [\[FO\\_PRS\\_VDP\\_00141\]](#page-45-1)

[\[FO\\_PRS\\_VDP\\_00145\]](#page-36-4)

[\[FO\\_PRS\\_VDP\\_00138\]](#page-13-4)

[\[FO\\_PRS\\_VDP\\_CONSTR\\_00001\]](#page-13-2)

[\[FO\\_PRS\\_VDP\\_CONSTR\\_00001\]](#page-13-2)

[\[FO\\_PRS\\_VDP\\_CONSTR\\_00001\]](#page-13-2)

[\[FO\\_PRS\\_VDP\\_CONSTR\\_00001\]](#page-13-2)

[\[FO\\_PRS\\_VDP\\_00138\]](#page-13-4)

<span id="page-10-4"></span>**[FO\_RS\_VDP\_00010]** VDP Error Handling [\[FO\\_PRS\\_VDP\\_00001\]](#page-13-3) [\[FO\\_PRS\\_VDP\\_00002\]](#page-14-3)

5

11 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

[\[FO\\_PRS\\_VDP\\_00001\]](#page-13-3) [\[FO\\_PRS\\_VDP\\_00002\]](#page-14-3) [\[FO\\_PRS\\_VDP\\_00092\]](#page-27-1) [\[FO\\_PRS\\_VDP\\_00093\]](#page-27-2) [\[FO\\_PRS\\_VDP\\_00094\]](#page-27-3) [\[FO\\_PRS\\_VDP\\_00095\]](#page-28-3)

[\[FO\\_PRS\\_VDP\\_00001\]](#page-13-3) [\[FO\\_PRS\\_VDP\\_00002\]](#page-14-3) [\[FO\\_PRS\\_VDP\\_00007\]](#page-19-2) [\[FO\\_PRS\\_VDP\\_00008\]](#page-21-2) [\[FO\\_PRS\\_VDP\\_00009\]](#page-22-1) [\[FO\\_PRS\\_VDP\\_00041\]](#page-38-2) [\[FO\\_PRS\\_VDP\\_00047\]](#page-22-2) [\[FO\\_PRS\\_VDP\\_00048\]](#page-34-2) [\[FO\\_PRS\\_VDP\\_00054\]](#page-41-1) [\[FO\\_PRS\\_VDP\\_00055\]](#page-41-2) [\[FO\\_PRS\\_VDP\\_00067\]](#page-50-0) [\[FO\\_PRS\\_VDP\\_00068\]](#page-50-1) [\[FO\\_PRS\\_VDP\\_00070\]](#page-51-0) [\[FO\\_PRS\\_VDP\\_00071\]](#page-51-1) [\[FO\\_PRS\\_VDP\\_00072\]](#page-51-2) [\[FO\\_PRS\\_VDP\\_00073\]](#page-51-3) [\[FO\\_PRS\\_VDP\\_00074\]](#page-51-4) [\[FO\\_PRS\\_VDP\\_00075\]](#page-52-0) [\[FO\\_PRS\\_VDP\\_00076\]](#page-52-1) [\[FO\\_PRS\\_VDP\\_00077\]](#page-52-2) [\[FO\\_PRS\\_VDP\\_00078\]](#page-52-3) [\[FO\\_PRS\\_VDP\\_00079\]](#page-52-4) [\[FO\\_PRS\\_VDP\\_00080\]](#page-52-5) [\[FO\\_PRS\\_VDP\\_00138\]](#page-13-4)

[\[FO\\_PRS\\_VDP\\_00001\]](#page-13-3) [\[FO\\_PRS\\_VDP\\_00002\]](#page-14-3) [\[FO\\_PRS\\_VDP\\_00003\]](#page-14-4) [\[FO\\_PRS\\_VDP\\_00004\]](#page-16-2) [\[FO\\_PRS\\_VDP\\_00039\]](#page-38-1) [\[FO\\_PRS\\_VDP\\_00099\]](#page-29-2) [\[FO\\_PRS\\_VDP\\_00101\]](#page-29-3) [\[FO\\_PRS\\_VDP\\_00102\]](#page-29-4)

[\[FO\\_PRS\\_VDP\\_00005\]](#page-17-2) [\[FO\\_PRS\\_VDP\\_00006\]](#page-18-0) [\[FO\\_PRS\\_VDP\\_00015\]](#page-23-0) [\[FO\\_PRS\\_VDP\\_00016\]](#page-24-2) [\[FO\\_PRS\\_VDP\\_00017\]](#page-24-3) [\[FO\\_PRS\\_VDP\\_00018\]](#page-25-2) [\[FO\\_PRS\\_VDP\\_00019\]](#page-25-3) [\[FO\\_PRS\\_VDP\\_00036\]](#page-16-1) [\[FO\\_PRS\\_VDP\\_00039\]](#page-38-1) [\[FO\\_PRS\\_VDP\\_00041\]](#page-38-2) [\[FO\\_PRS\\_VDP\\_00052\]](#page-40-2) [\[FO\\_PRS\\_VDP\\_00062\]](#page-42-3) [\[FO\\_PRS\\_VDP\\_00065\]](#page-43-0) [\[FO\\_PRS\\_VDP\\_00066\]](#page-48-1) [\[FO\\_PRS\\_VDP\\_00070\]](#page-51-0) [\[FO\\_PRS\\_VDP\\_00074\]](#page-51-4) [\[FO\\_PRS\\_VDP\\_00079\]](#page-52-4) [\[FO\\_PRS\\_VDP\\_00080\]](#page-52-5) [\[FO\\_PRS\\_VDP\\_00088\]](#page-55-2) [\[FO\\_PRS\\_VDP\\_00090\]](#page-56-1) [\[FO\\_PRS\\_VDP\\_00098\]](#page-28-2) [\[FO\\_PRS\\_VDP\\_00105\]](#page-30-2) [\[FO\\_PRS\\_VDP\\_00106\]](#page-30-3) [\[FO\\_PRS\\_VDP\\_00107\]](#page-30-4) [\[FO\\_PRS\\_VDP\\_00108\]](#page-30-5) [\[FO\\_PRS\\_VDP\\_00109\]](#page-31-0) [\[FO\\_PRS\\_VDP\\_00110\]](#page-31-1) [\[FO\\_PRS\\_VDP\\_00111\]](#page-31-2) [\[FO\\_PRS\\_VDP\\_00112\]](#page-32-0) [\[FO\\_PRS\\_VDP\\_00113\]](#page-32-1) [\[FO\\_PRS\\_VDP\\_00114\]](#page-32-2) [\[FO\\_PRS\\_VDP\\_00115\]](#page-32-3) [\[FO\\_PRS\\_VDP\\_00116\]](#page-33-0) [\[FO\\_PRS\\_VDP\\_00117\]](#page-33-1) [\[FO\\_PRS\\_VDP\\_00118\]](#page-33-2) [\[FO\\_PRS\\_VDP\\_00120\]](#page-66-0) [\[FO\\_PRS\\_VDP\\_00121\]](#page-66-1) [\[FO\\_PRS\\_VDP\\_00122\]](#page-67-0) [\[FO\\_PRS\\_VDP\\_00123\]](#page-67-1) [\[FO\\_PRS\\_VDP\\_00125\]](#page-67-2) [\[FO\\_PRS\\_VDP\\_00126\]](#page-67-3) [\[FO\\_PRS\\_VDP\\_00127\]](#page-43-1) 5

4

**Requirement Description Satisfied by**

<span id="page-10-0"></span>**[FO\_RS\_VDP\_00004]** VDP Different Modes for Data

<span id="page-10-1"></span>**[FO\_RS\_VDP\_00005]** Detection of Missing Data on the Central ECU

<span id="page-10-2"></span>**[FO\_RS\_VDP\_00006]** VDP Temporary Interruption of Data Sampling

<span id="page-10-3"></span>**[FO\_RS\_VDP\_00009]** VDP Efficient Representation of Meta Data

Transmission

4 [\[FO\\_PRS\\_VDP\\_00128\]](#page-43-2) [\[FO\\_PRS\\_VDP\\_00129\]](#page-43-3) [\[FO\\_PRS\\_VDP\\_00130\]](#page-49-1) [\[FO\\_PRS\\_VDP\\_00131\]](#page-25-0) [\[FO\\_PRS\\_VDP\\_00132\]](#page-43-4) [\[FO\\_PRS\\_VDP\\_00133\]](#page-25-4) [\[FO\\_PRS\\_VDP\\_00134\]](#page-56-2) [\[FO\\_PRS\\_VDP\\_00135\]](#page-25-1) [\[FO\\_PRS\\_VDP\\_00137\]](#page-38-3) [\[FO\\_PRS\\_VDP\\_00138\]](#page-13-4)

[\[FO\\_PRS\\_VDP\\_00012\]](#page-23-2) [\[FO\\_PRS\\_VDP\\_00013\]](#page-23-3)

[\[FO\\_PRS\\_VDP\\_00144\]](#page-49-2)

[\[FO\\_PRS\\_VDP\\_00014\]](#page-23-4)

[\[FO\\_PRS\\_VDP\\_CONSTR\\_00001\]](#page-13-2)

4

<span id="page-11-0"></span>**[FO\_RS\_VDP\_00011]** VDP Control Sequence Enforcement [\[FO\\_PRS\\_VDP\\_00010\]](#page-22-3) [\[FO\\_PRS\\_VDP\\_00011\]](#page-23-1)

**Table 4.1: Requirements Tracing**

12 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

**Requirement Description Satisfied by**

<span id="page-12-0"></span>**5 Definition of terms and acronyms**

**Table 5.1: Acronyms and abbreviations used in the scope of this Document**

Remote ECU A remote ECU is the owner of the data resource wherein a functional cluster can have local access for retrieving this data.

Data point sample A data point sample refers to the value of a data point acquired at a specific point in time (e.g. vehicle speed at 12 am). VDP-CM Proxy The VDP communication module proxy (VDP-CM Proxy) is the implementation of

DCA Remote A DCA Remote refers to a Data Class Adapter Remote. The Data Class Adapter

command (c.f. subsection [6.3.1\)](#page-34-1) **Table 5.2: Definition of terms in the scope of this Document**

13 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

Complex Device Drivers or a specific SWC. VDP Slot ID The VDP Slot ID refers to a dynamically associated ID to an abstract data point

aggregates all data from the remote ECUs provided with VDP.

VDP in the data requesting software component residing in an HPC. Most

implementation of the VDP in the ECU which either owns the data resources or

Remotes are directly connected to a CM Remote and can directly access data points on the other side. They can be realized e.g. by integrator code, AUTOSAR

during the lifetime of a data collection task. The dynamic association is part of the protocol VDP and is established using the add dynamic configuration

semantic that can be collected (e.g. vehicle speed).

probably it is directly attached to a vehicle data collector.

Central ECU A central ECU is the location of a vehicle central data collection unit, which

Data point A data point refers to a data resource inside the vehicle with a well-defined

VDP-CM Remote The VDP communication module remote (VDP-CM Remote) is the

has direct access to it.

<span id="page-12-1"></span>**5.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:** VDP Vehicle Data Protocol DCA Data Class Adapter CM Communication Module

DP Data point

**Terms: Description:**

<span id="page-12-2"></span>**5.2 Definition of terms**

<span id="page-13-0"></span>**6 Protocol specification**

<span id="page-13-3"></span>**[FO\_PRS\_VDP\_00001] Endianness**

<span id="page-13-4"></span>**[FO\_PRS\_VDP\_00138] Reserved bits**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

manner

VDP.maxMessageSize.

as long as the maximum frame length.c

dAll reserved bits shall be set to 0.c

sists of a header and a payload segment, c.f. figure [6.1.](#page-13-5)

[VDP\\_00010](#page-10-4)

[VDP\\_00010](#page-10-4)

[VDP\\_00010](#page-10-4)

IPDU size of the underlying transport protocols (T P<sup>i</sup>

dAll VDP specific fields shall be encoded in little-endian byte order.c

<span id="page-13-2"></span>**[FO\_PRS\_VDP\_CONSTR\_00001] VDP maximum message size**

V DP.maxMessageSize ≤ mini∈[0,...,n](T P<sup>i</sup>

For both, data and control information, the same VDP message format is used, it con-

<span id="page-13-5"></span>**Figure 6.1: VDP message format.**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002,](#page-9-2) [FO\\_RS\\_VDP\\_00003,](#page-9-3) [FO\\_RS\\_VDP\\_00004,](#page-10-0) [FO\\_-](#page-10-1)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002,](#page-9-2) [FO\\_RS\\_VDP\\_00003,](#page-9-3) [FO\\_RS\\_VDP\\_00004,](#page-10-0) [FO\\_-](#page-10-1)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002,](#page-9-2) [FO\\_RS\\_VDP\\_00004,](#page-10-0) [FO\\_RS\\_VDP\\_00005,](#page-10-1) [FO\\_-](#page-10-2)

dWhen transport protocols denoted by T P1, ...., T P<sup>n</sup> are used on which the VDP messages shall be routed, the maximally allowed VDP message size (VDP.maxMessageSize) shall fulfill the following condition dependent on the maximum

All transmitted VDP messages shall be shorter than or as long as

If no transport protocol is used all transmitted VDP messages shall be shorter than or

14 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

[RS\\_VDP\\_00005,](#page-10-1) [FO\\_RS\\_VDP\\_00006,](#page-10-2) [FO\\_RS\\_VDP\\_00009,](#page-10-3) [FO\\_RS\\_-](#page-10-4)

[RS\\_VDP\\_00005,](#page-10-1) [FO\\_RS\\_VDP\\_00006,](#page-10-2) [FO\\_RS\\_VDP\\_00009,](#page-10-3) [FO\\_RS\\_-](#page-10-4)

[RS\\_VDP\\_00006,](#page-10-2) [FO\\_RS\\_VDP\\_00003,](#page-9-3) [FO\\_RS\\_VDP\\_00009,](#page-10-3) [FO\\_RS\\_-](#page-10-4)

.maxIPDUSize) in the following

.maxIP DUSize)

<span id="page-13-1"></span>**6.1 Message format**

This means in particular, that VDP does not implement any additional segmentation or

The header format is specified in the following requirement and illustrated in figure [6.2.](#page-14-5)

<span id="page-14-5"></span>**Figure 6.2: Header format.**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002,](#page-9-2) [FO\\_RS\\_VDP\\_00003,](#page-9-3) [FO\\_RS\\_VDP\\_00004,](#page-10-0) [FO\\_-](#page-10-1)

The following introduces two VDP specific data types, the dynamic data length encoded

dVDP implementations shall support the encoding of unsigned integers of AUTOSAR type uint8\_least as dynamic data length encoding as described in the following for an

15 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

<span id="page-14-4"></span>**[FO\_PRS\_VDP\_00003] Dynamic data length encoded uint (DDLE[UINT])**

[RS\\_VDP\\_00005,](#page-10-1) [FO\\_RS\\_VDP\\_00006,](#page-10-2) [FO\\_RS\\_VDP\\_00009,](#page-10-3) [FO\\_RS\\_-](#page-10-4)

routing logic of either control or data messages.

<span id="page-14-3"></span>**[FO\_PRS\_VDP\_00002] Header format**

[VDP\\_00010](#page-10-4)

**Bit 4-0:** (ADD) message type specific additional information.

dThe VDP header shall contain the following fields

Please refer to section [6.2](#page-19-0) for further description.

UINT and the VDP relative timestamp.

*Upstream requirements:* [FO\\_RS\\_VDP\\_00009](#page-10-3)

*Status:* DRAFT

*Status:* DRAFT

**Bit 7-5:** (MT) message type, and

<span id="page-14-1"></span>**6.1.2 Payload format**

<span id="page-14-2"></span>**6.1.3 Data types**

uint8\_least VAL.

c

<span id="page-14-0"></span>**6.1.1 Header format**

The encoding reserves the most significant bit of each byte for the indication whether another byte encoding VAL follows. MSB = 1 indicates that another byte follows, MSB

The remaining 7 bit of each bytes contain the bits of VAL. The first byte contains the 7

In case the k·7 most significant bits of VAL are 0, the k first bytes are not transmitted.c

The dynamic data length encoding is illustrated in figure [6.3.](#page-15-0) In the bottom of the aforementioned figure, a uint16 with value '87' is encoded in DDLE[UINT]. The number '87' in uint16 is depicted there, highlighting that the most significant byte is 0 and the most significant bit of the lower byte as well. DDLE[UINT] then does not encode the byte with value 0. This is possible because the highest bit of the lower byte is as well 0

<span id="page-15-0"></span>**Figure 6.3: Uint8\_least encoded with dynamic data length encoding. The indicated "first,**

16 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

**second,.." seven bits are counted from the LSB of the to be encoded value.**

th 7 bit of VAL.

th byte then contains the n

and can be used to encode that there is no second byte following.

= 0 indicates that this is the last byte.

first bits of VAL. The n

(uint32).

δ<sup>a</sup> t˜<sup>2</sup>

<span id="page-16-2"></span>**[FO\_PRS\_VDP\_00004] VDP relative timestamp**

field and a (uint32) seconds field is computed as follows

with resolution a as described in the following steps.

**(iv)** Compute t˜2.seconds = t1.seconds + floor( <sup>δ</sup>˜ns

t1.**nanoseconds**

<span id="page-16-0"></span>**6.1.3.1 VDP Slot ID and DCA Remote ID**

<span id="page-16-1"></span>**[FO\_PRS\_VDP\_00036] VDP Slot ID**

*Status:* DRAFT

**(iii)** Compute t˜2.nanoseconds = t1.nanoseconds + ˜δns mod 10<sup>9</sup>

dA VDP implementation shall compute a relative timestamp as a DDLE encoded uint64 with fixed resolution a between two times (t1, t2) consisting of a (uint32) nanoseconds

**(i)** Compute δns = (t2.seconds − t1.seconds) · 10<sup>9</sup> + (t2.nanoseconds − t1.nanoseconds)

The VDP implementation shall reconstruct the seconds and nanoseconds of t˜<sup>2</sup> from t<sup>1</sup>

Here, the function floor() maps a floating point number to the largest integer smaller less or equal than the input and mod refers to the modulo operation, i.e. returning the

Exemplarily, the computation of the VDP relative timestamp of subsequent time points

ID = 1 µs 0 ID = 1 µs 458.132.689 458.132 458.132.000 ID = 1 µs 458.132.000 ID = 2 ms 458.426.129 0 458.132.000 ID = 2 ms 458.132.000 ID = 1 µs 458.793.492 661 458.793.000 **Table 6.1: Timestamp computation and reconstruction for datapoints with resolution a.**

dThe VDP Slot ID (VDP\_SLOT\_ID) shall be of type DDLE[uint] in any VDP message.c

17 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

**The reconstructed time of one row is used as** t<sup>1</sup> **in the following row.**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002,](#page-9-2) [FO\\_RS\\_VDP\\_00010](#page-10-4)

**Datapoint a Sample time**

t2**.nanoseconds**

<sup>10</sup><sup>9</sup> ) (uint32).

**(ii)** Compute the difference in the target resolution δ<sup>a</sup> = floor(δns · ns/a) (uint64),

[UINT](∆a) (uint64).

**(iii)** Serialize the difference in DDLE, i.e. ∆<sup>a</sup> = DDLE[UINT](δa).

*Upstream requirements:* [FO\\_RS\\_VDP\\_00009](#page-10-3)

*Status:* DRAFT

(uint64),

**(i)** Compute δ<sup>a</sup> = DDLE<sup>−</sup><sup>1</sup>

remainder of the division.

is illustrated in table [6.1.](#page-0-0)

**Datapoint a Sample time**

c

**(ii)** Compute ˜δns = δ<sup>a</sup> · a/ns (uint64).

<span id="page-17-1"></span>**[FO\_PRS\_VDP\_00031] DCA Remote ID**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002](#page-9-2)

<span id="page-17-2"></span>**[FO\_PRS\_VDP\_00005] Error codes**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

(async):[\[FO\\_PRS\\_VDP\\_00109\]](#page-31-0)

[\[FO\\_PRS\\_VDP\\_00134\]](#page-56-2)

[\[FO\\_PRS\\_VDP\\_00058\]](#page-41-5)

**0x09 - 0x3F: Reserved**

**0x01: Data source error** (async): [\[FO\\_PRS\\_VDP\\_00110\]](#page-31-1)

**0x03: Data loss error** (async): [\[FO\\_PRS\\_VDP\\_00112\]](#page-32-0)

**0x04: Invalid (DCA\_REM\_DP\_DCFG)** (sync): [\[FO\\_PRS\\_VDP\\_00127\]](#page-43-1)

**0x06: Data point limit reached** (sync): [\[FO\\_PRS\\_VDP\\_00129\]](#page-43-3)

**0x08: Sampling mode on-change is not supported** (sync):

**0x05: Duplicated (DCA\_REM\_DP\_DCFG)** (sync): [\[FO\\_PRS\\_VDP\\_00128\]](#page-43-2)

**0x07: Sampling mode cyclic is not supported** (sync): [\[FO\\_PRS\\_VDP\\_00062\]](#page-42-3)

18 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

*Status:* DRAFT

is the DCA Remote.

dThe DCA Remote ID (DCA\_REM\_ID) shall be of type DDLE[uint] in any VDP mes-

The error codes as listed in the following requirement can either occur synchronously in a control response or asynchronously in a data message. All error codes which can be sent from the VDP-CM Remote to the VDP-CM Proxy in either a control message response or in a data message are listed in [\[FO\\_PRS\\_VDP\\_00005\]](#page-17-2)[\[FO\\_PRS\\_VDP\\_00006\]](#page-18-0). The usage of these error codes re-

In case a control type independent description can be given for this error code, it is given here, in case it is specific for a control type, it is explained in the according

dThe error code (EC) shall be one of the following values in case the origin of the error

**0x00: Generic error (DCA Remote)** (sync): [\[FO\\_PRS\\_VDP\\_00018\]](#page-25-2);

**0x02: Data point sampling error** (async): [\[FO\\_PRS\\_VDP\\_00111\]](#page-31-2); (sync):

quire that the control message requests are in the correct format.

*Status:* DRAFT

<span id="page-17-0"></span>**6.1.3.2 Error codes**

sage.c

subsection.

**0x40 - 0x6F: Custom errors (DCA Remote)** (sync, async) Implementation specific.

In case the origin of the error is the VDP-CM Remote, the following error codes shall

**0x70: Generic error (VDP-CM Remote)** (sync): [\[FO\\_PRS\\_VDP\\_00019\]](#page-25-3); (async):

**0x71: Timestamp encoding error** (async): [\[FO\\_PRS\\_VDP\\_00115\]](#page-32-3)

**0x72: Timebase error** (async): [\[FO\\_PRS\\_VDP\\_00116\]](#page-33-0)

**0x73: Sample too long** (async): [\[FO\\_PRS\\_VDP\\_00117\]](#page-33-1)

**0x74: Data buffer full** (async): [\[FO\\_PRS\\_VDP\\_00118\]](#page-33-2)

**0x75: VDP Slot ID unknown** (sync): [\[FO\\_PRS\\_VDP\\_00135\]](#page-25-1)

**0x76: DCA Remote ID unknown** (sync): [\[FO\\_PRS\\_VDP\\_00130\]](#page-49-1)

**0x77: VDP Slot ID out of range** (sync): [\[FO\\_PRS\\_VDP\\_00131\]](#page-25-0)

**0x79: VDP Slot ID already in use** (sync): [\[FO\\_PRS\\_VDP\\_00132\]](#page-43-4)

**0x7C: Transmission mode cyclic already in use / not set** (sync):

**0x7B: SecOC not supported** (sync): [\[FO\\_PRS\\_VDP\\_00046\]](#page-40-0)

[\[FO\\_PRS\\_VDP\\_00145\]](#page-36-4) [\[FO\\_PRS\\_VDP\\_00038\]](#page-45-0)

<span id="page-18-0"></span>**[FO\_PRS\_VDP\_00006] Protocol error codes**

protocol error codes (PEC)s are encoded as follows.

**(PEC) = 0:** Control message sequence counter error

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

**(PEC) = 2:** Duplicated VDP Slot ID error

*Status:* DRAFT

**(PEC) = 1:** Invalid options

**0x78: Persistency storage limit reached** (sync): [\[FO\\_PRS\\_VDP\\_00052\]](#page-40-2)

**0x7A: DCA Remote inconsistency error** (sync): [\[FO\\_PRS\\_VDP\\_00133\]](#page-25-4)

**0xB0 - 0xFF: Custom error VDP-CM Remote** (sync, async) Implementation specific.

In case, the format is not correct, an error message (as defined in section [6.5](#page-65-0) ) is sent. The error types are encoded by protocol error codes as defined in the following

dThe protocol error supported by VDP are 5-bit unsigned integers. The numerical

19 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

be used.

[\[FO\\_PRS\\_VDP\\_00114\]](#page-32-2)

**0x7D - 0xAF: Reserved**

c

requirement.

**(PEC) = 3:** Incorrect number of bytes error

**(PEC) = 4:** Unknown message type error

VDP shall support data messages and control messages, they are differentiated using the (MT) field of the header (c.f. subsection [6.1.1\)](#page-14-0) which can be of the following values.

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002,](#page-9-2) [FO\\_RS\\_VDP\\_00004,](#page-10-0) [FO\\_RS\\_VDP\\_00006,](#page-10-2) [FO\\_-](#page-9-3)

Data and error message shall be sent from VDP-CM Remote to VDP-CM Proxy only. Control and Protocol version shall be split into a request sent from VDP-CM Proxy to VDP-CM Remote and a response sent from VDP-CM Remote to VDP-CM Proxy.c

The protocol version can be requested by the VDP-CM Proxy at the VDP-CM Remote

20 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

**(PEC) = 5 ... 31 :** Reserved and unused

<span id="page-19-2"></span>**[FO\_PRS\_VDP\_00007] Message types**

[RS\\_VDP\\_00003](#page-9-3) dThe message type (MT) in the header can be selected to be

*Status:* DRAFT

**(MT) = 0** Protocol version message

**(MT) = 1** Control message

**(MT) = 2** Data message

**(MT) = 3** Error message

**(MT) = 4 - 7** [Reserved]

<span id="page-19-1"></span>**6.2.1 Protocol version**

as depicted in fig. [6.4.](#page-20-2)

<span id="page-19-0"></span>**6.2 Message Types**

c

<span id="page-20-2"></span>**Figure 6.4: Protocol version request.**

<span id="page-20-3"></span>**Figure 6.5: Protocol version response.**

dFor a protocol version request, the message type specific additional information

21 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

<span id="page-20-0"></span>**[FO\_PRS\_VDP\_00020] Protocol version request header**

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_VDP\\_00001](#page-9-4)

(ADD) of the header shall be reserved.c

*Upstream requirements:* [FO\\_RS\\_VDP\\_00001](#page-9-4)

<span id="page-20-1"></span>**[FO\_PRS\_VDP\_00021] Protocol version request**

dA protocol version request shall not contain any payload.c

The VDP-CM Remote answers with a protocol version response as depicted in [6.5.](#page-20-3)

<span id="page-21-1"></span>**[FO\_PRS\_VDP\_00023] Protocol version response payload**

dThe payload of the protocol version response shall be of two byte length and shall

The following requirements describe the common features and requirements imposed on all control messages. The specific instantiations in form of services/commands can

Control message requests are sent from VDP-CM Proxy to VDP-CM Remote and control message responses are sent from VDP-CM Remote to VDP-CM Proxy as required previously and depicted in figure [6.6.](#page-21-3) In case the control message was not in the

<span id="page-21-3"></span>**Figure 6.6: VDP control message request and response directions.**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002,](#page-9-2) [FO\\_RS\\_VDP\\_00004,](#page-10-0) [FO\\_RS\\_VDP\\_00006,](#page-10-2) [FO\\_-](#page-9-3)

dFor a control message, i.e. (MT) = 1, the field (ADD) of the VDP header shall contain

<span id="page-21-4"></span>**Figure 6.7: Control message header.**

22 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

correct format, the control message response is not sent but an error message.

<span id="page-21-2"></span>**[FO\_PRS\_VDP\_00008] Control message request - header field (ADD)**

[RS\\_VDP\\_00003](#page-9-3)

the control message sequence counter (CON\_SQ\_CT).c

The header of a control message is depicted in figure [6.7.](#page-21-4)

*Status:* DRAFT

**Byte 0:** Main version (uint8), and

**Byte 1:** Minor version (uint8)

<span id="page-21-0"></span>**6.2.2 Control Messages**

be found in section [6.3.](#page-34-0)

*Status:* DRAFT

contain

c

*Upstream requirements:* [FO\\_RS\\_VDP\\_00001](#page-9-4)

<span id="page-22-1"></span>**[FO\_PRS\_VDP\_00009] Control message request - extended header**

[RS\\_VDP\\_00003](#page-9-3)

[RS\\_VDP\\_00003](#page-9-3)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002,](#page-9-2) [FO\\_RS\\_VDP\\_00004,](#page-10-0) [FO\\_RS\\_VDP\\_00006,](#page-10-2) [FO\\_-](#page-9-3)

dFor a control message request, which is sent from the VDP-CM Proxy to the VDP-CM Remote, the header shall be followed by an extended header of at least one byte

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002,](#page-9-2) [FO\\_RS\\_VDP\\_00004,](#page-10-0) [FO\\_RS\\_VDP\\_00006,](#page-10-2) [FO\\_-](#page-9-3)

dFor a control message response, which is sent from the VDP-CM Remote to the VDP-CM Proxy, the header shall be followed by an extended header of one byte length. The

For all control messages (control acting from the VDP-CM Proxy to the VDP-CM Remote), a control message sequence counter is used to detect message loss and map responses to requests. Since the protocol is not stateless, this is essential to assure validity of the control sequences per remote ECU. Consequentially, if one VDP-CM Proxy is connected to multiple VDP-CM Remotes, it needs to handle as many control

23 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

**Bit 4-0:** (ADD\_EXT) Additional command specific flags in the extended header.

<span id="page-22-2"></span>**[FO\_PRS\_VDP\_00047] Control message response - extended header**

*Status:* DRAFT

length. The mandatory byte shall contain

The conditional bytes are command specific.c

<span id="page-22-0"></span>**6.2.2.1 Control message sequence counter**

<span id="page-22-3"></span>**[FO\_PRS\_VDP\_00010] Control message sequence counter**

dThe field (CON\_SQ\_CT) shall be a 5-bit unsigned integer (0..31).c

**Bit 7-5:** (CT) Command type, and

*Status:* DRAFT

mandatory byte shall contain

**Bit 0:** (ACK) Acknowledge

**Bit 4-1:** Reserved

sequence counters.

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_VDP\\_00011](#page-11-0)

c

**Bit 7-5:** (CT) Command type, and

<span id="page-23-1"></span>**[FO\_PRS\_VDP\_00011] Control message sequence counter initialization**

dDuring initialization, the control message sequence counter (CON\_SQ\_CT) shall be

The previous requirement and the following incrementation and wrap around rules

dThe control message sequence counter (CON\_SQ\_CT) shall be incremented by one

dIf the control message sequence counter (CON\_SQ\_CT) reaches '31', it shall wrap around and start with the value '1' for the next VDP control message request to be

<span id="page-23-4"></span>**[FO\_PRS\_VDP\_00014] The control message sequence counter repeated in the**

dThe control message sequence counter (CON\_SQ\_CT) sent in the control message

<span id="page-23-0"></span>**[FO\_PRS\_VDP\_00015] Protocol error code - wrong control message sequence**

dIn case that the control message sequence counter (CON\_SQ\_CT) is not the expected next (CON\_SQ\_CT) according to [\[FO\\_PRS\\_VDP\\_00012\]](#page-23-2), an error message

shall be sent from the VDP-CM Remote to the VDP-CM Proxy with (PEC) = 0.

The VDP-CM Remote must not send a control message response in this case.c

The previous error case may occur as well when an unexpected restart happened.

24 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

request shall be mirrored in the corresponding control message response.c

<span id="page-23-2"></span>**[FO\_PRS\_VDP\_00012] Control message sequence counter incrementation**

<span id="page-23-3"></span>**[FO\_PRS\_VDP\_00013] Control message sequence counter wrap around**

*Status:* DRAFT

*Status:* DRAFT

for each VDP control request.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

set to '1'.c

**response**

**counter**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00011](#page-11-0)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00011](#page-11-0)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00011](#page-11-0)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00011](#page-11-0)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

transmitted from VDP-CM Proxy to VDP-CM Remote.c

need to be realized by both, VDP-CM Proxy and Remote.

Control message requests are sent from the VDP-CM Proxy to the VDP-CM Remote. The VDP-CM Remote indicates using an acknowledge bit whether the request was received and processed successfully. Requests which are partially erroneous are also responded to with (ACK) = 0, however the parts which can be successfully applied to the VDP-CM Remote are applied. The following subsections describe the specific

dThe acknowledge bit (ACK) of the control message response shall contain the follow-

The control message response contains information about the erroneous parts of the

dFor a control message response with (ACK) = 0 (not-acknowledge), the payload of

It is described for each error code whether the VDP Slot ID or the DCA Remote ID

25 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

<span id="page-24-3"></span>**[FO\_PRS\_VDP\_00017] Not-acknowledge control message response payload**

Beyond that, error messages can be sent asynchronously (c.f. section [6.5\)](#page-65-0).

<span id="page-24-0"></span>**6.2.2.2 Acknowledge**

realization per message type.

*Status:* DRAFT

• (ACK) = 1: Acknowledge

• (ACK) = 0: Not-acknowledge

<span id="page-24-1"></span>**6.2.2.3 NACK response payload**

control message requests.

*Status:* DRAFT

**Byte 0:** (EC) error code, and

• nothing.

follows.c

**Byte 1 - \*:** depending on (EC),

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

the control message response shall contain repeatedly

• (DCA\_REM\_ID) DCA Remote ID, or

• (VDP\_SLOT\_ID) VDP Slot ID,

ing encoding.

c

<span id="page-24-2"></span>**[FO\_PRS\_VDP\_00016] Acknowledge bit**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

Not all error codes are allowed for every request. The specific allowed error codes per request are listed in the corresponding subsections. The following requirements specify the usage of error codes which are common for more than one control message type.

dThe error code (EC) = 0x00 shall be used in a control message response with (ACK) = 0, if a generic error occurred in the DCA Remote corresponding to the

dThe error code (EC) = 0x7A shall be used in a control message response with (ACK) = 0, if an unrecoverable synchronization error between DCA Remote and VDP-CM

dThe error code (EC) = 0x70 shall be used in a control message response with (ACK) = 0, if a generic error occurred in the VDP-CM Remote while processing the control

dIn case the (VDP\_SLOT\_ID) for which triggering, activation or removal was requested is not known by the VDP-CM Remote, the trigger response shall contain this

dIn case a control request contains a (VDP\_SLOT\_ID) which is either 0, larger than 16382, or lies outside of a compile time configured range in the VDP-CM Remote, the control response shall contain in the payload the out of range (VDP\_SLOT\_ID) with

The previous requirement implies that the VDP Slot ID in DDLE[uint] encoding is max-

26 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

<sup>14</sup> − 2 is 0xFF 7E which allows the last

Remote occured. It is followed by the (VDP\_SLOT\_ID) which caused the error.c

<span id="page-25-2"></span>**[FO\_PRS\_VDP\_00018] Generic DCA Remote error**

<span id="page-25-4"></span>**[FO\_PRS\_VDP\_00133] DCA Remote inconsistency error**

<span id="page-25-3"></span>**[FO\_PRS\_VDP\_00019] Generic VDP-CM Remote error**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010,](#page-10-4) [FO\\_RS\\_VDP\\_00003](#page-9-3)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010,](#page-10-4) [FO\\_RS\\_VDP\\_00002](#page-9-2)

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

(EC) = 0x77.c

(VDP\_SLOT\_ID) with (EC) = 0x75.c

(VDP\_SLOT\_ID).c

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

request belonging to this (VDP\_SLOT\_ID).c

<span id="page-25-1"></span>**[FO\_PRS\_VDP\_00135] Unknown VDP Slot ID**

<span id="page-25-0"></span>**[FO\_PRS\_VDP\_00131] VDP Slot ID out of range**

imally 2 byte long. The DDLE encoding of 2

available number in a 2-byte DDLE[uint] given by 16383, encoded as 0xFF 7F, to be

<span id="page-26-1"></span>**Figure 6.8: Data message.**

Here, it is worth emphasizing, that the VDP-CM Remote responds (ideally) with one data message to all requests received. In this data message, all previously acquired data samples are aggregated and sent to the data consumer. An example with three different samples whereof one reported an asynchronous error for one sample is de-

27 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

used for the identification of asynchronous errors.

<span id="page-26-0"></span>**6.2.3 Data messages**

picted in figure [6.9.](#page-27-4)

The custom error codes are implementation specific.

An overview of the data message can be found in figure [6.8.](#page-26-1)

<span id="page-27-4"></span>**Figure 6.9: Example of a data message containing samples corresponding to multiple**

dThe data message header field ADD shall contain a sequence counter (SQ\_CT) which

dThe VDP-CM Remote shall initialize the sequence counter (SQ\_CT) with 1 on

dThe sequence counter (SQ\_CT) shall be increased by 1 with each data message sent

28 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

**VDP\_SLOT\_IDs.**

<span id="page-27-0"></span>**[FO\_PRS\_VDP\_00091] Data message**

dA data message shall have (MT) = 2.c

*Upstream requirements:* [FO\\_RS\\_VDP\\_00004](#page-10-0)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00005](#page-10-1)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00005](#page-10-1)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00005](#page-10-1)

is an unsigned integer of 5 bit length.c

<span id="page-27-1"></span>**[FO\_PRS\_VDP\_00092] Data message header**

<span id="page-27-2"></span>**[FO\_PRS\_VDP\_00093] Sequence counter initialization**

<span id="page-27-3"></span>**[FO\_PRS\_VDP\_00094] Sequence counter increment**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

by the VDP-CM Remote.c

startup.c

<span id="page-28-3"></span>**[FO\_PRS\_VDP\_00095] Sequence counter wrap around**

dWhen the sequence counter (SQ\_CT) reaches 31, it shall wrap around and be set to

The data message payload is illustrated in figure [6.8,](#page-26-1) wherein repeated Data Point

dThe data message payload shall contain a reference timestamp (REF\_TS) and re-

Hence, the reference timestamp can be set to be the seconds low field of a StbM

Due to the decoupling of sampling and transmission, there is the possibility of sampling errors occuring independent of the currently sent request, i.e. asynchronously. These errors are transmitted within the data frame as a specific type of the data point

29 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

<span id="page-28-1"></span>**[FO\_PRS\_VDP\_00097] Reference timestamp per data message**

dThe reference timestamp (REF\_TS) shall be a uint32 with the unit seconds.c

*Status:* DRAFT

1 for the next data message.c

Information (DPI) is contained.

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

timestamp (see [\[1\]](#page-8-3)).

information.

c

*Upstream requirements:* [FO\\_RS\\_VDP\\_00005](#page-10-1)

<span id="page-28-0"></span>**[FO\_PRS\_VDP\_00096] Data message payload**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00004](#page-10-0)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00004](#page-10-0)

<span id="page-28-2"></span>**[FO\_PRS\_VDP\_00098] Data point information**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010,](#page-10-4) [FO\\_RS\\_VDP\\_00004](#page-10-0)

**Byte 0** 6= **0xFF:** Data point sample information (DPSI).

dThe data point information (DPI) shall be one of the two following types

**Byte 0 = 0xFF:** Asynchronous error information (ASYNC\_ERR), or

peated data point information (DPI).c

<span id="page-29-0"></span>**6.2.3.1 Data point sampling information**

**Byte p+1 - k:** (REL\_TS) Relative timestamp

<span id="page-29-3"></span>**[FO\_PRS\_VDP\_00101] Relative timestamp**

<span id="page-29-4"></span>**[FO\_PRS\_VDP\_00102] Data length encoding**

*Status:* DRAFT

**Byte 0 - p:** (VDP\_SLOT\_ID)

**Byte l+1 - m:** (DATA) Data

*Status:* DRAFT

*Status:* DRAFT

[\[FO\\_PRS\\_VDP\\_00004\]](#page-16-2).

<sample acquisition time> ).c

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_VDP\\_00004](#page-10-0)

c

**Byte k+1 - l:** (DLEN) Data length

<span id="page-29-2"></span>**[FO\_PRS\_VDP\_00099] Data point sample information**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00004,](#page-10-0) [FO\\_RS\\_VDP\\_00009](#page-10-3)

dA data point sample information (DPSI) shall contain the following fields.

<span id="page-29-1"></span>**[FO\_PRS\_VDP\_00100] VDP Slot IDs are used in data messages**

dAll samples acquired using the information from one data point dynamic configuration in the add dynamic configuration request shall be reported in the data message with

dThe relative timestamp (REL\_TS) shall be encoded according to

If the (DPI) is the first one in the data message, the relative timestamp encodes VDP\_REL\_TS(REF\_TS, <sample acquisition time> ). Otherwise, it is VDP\_REL\_TS(reconstructed(<sample acquisition time of the previous sample>),

30 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

*Upstream requirements:* [FO\\_RS\\_VDP\\_00004,](#page-10-0) [FO\\_RS\\_VDP\\_00002](#page-9-2)

the (VDP\_SLOT\_ID) of the data point dynamic configuration.c

*Upstream requirements:* [FO\\_RS\\_VDP\\_00004,](#page-10-0) [FO\\_RS\\_VDP\\_00009](#page-10-3)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00004,](#page-10-0) [FO\\_RS\\_VDP\\_00009](#page-10-3)

dThe data length (DLEN) shall be of type DDLE[UINT].c

<span id="page-29-5"></span>**[FO\_PRS\_VDP\_00103] Data length maximum length**

dThe data length (DLEN) shall be at most 3 byte long.c

<span id="page-30-1"></span>**[FO\_PRS\_VDP\_00104] Length of data**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00004](#page-10-0)

<span id="page-30-0"></span>**6.2.3.2 Asynchronous error information**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

**Byte 3:** (ERR\_LEN) Error information length,

**Byte 4 - n:** (ERR\_INFO) Error information.

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

shall be allowed in [\[FO\\_PRS\\_VDP\\_00105\]](#page-30-2).

dThe data (DATA) shall be a byte string of length (DLEN).c

<span id="page-30-2"></span>**[FO\_PRS\_VDP\_00105] Asynchronous error information**

<span id="page-30-3"></span>**[FO\_PRS\_VDP\_00106] Error information length (ERR\_LEN)**

dThe error information length (ERR\_LEN) shall be a uint8.c

<span id="page-30-4"></span>**[FO\_PRS\_VDP\_00107] Error information (ERR\_INFO)**

The structure of the byte string (DATA) is not defined by the protocol VDP but is imple-

dThe asynchronous error information (ASYNC\_ERR) shall contain the following fields

dThe error information (ERR\_INFO) shall be of length (ERR\_LEN) and its content shall

dOnly the following error codes (EC) from the total list given in [\[FO\\_PRS\\_VDP\\_00005\]](#page-17-2)

31 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

<span id="page-30-5"></span>**[FO\_PRS\_VDP\_00108] Allowed error codes for asynchronous errors**

*Status:* DRAFT

*Status:* DRAFT

**Byte 0 - 1:** 0xFF 7F,

c

**Byte 2:** (EC) Error code ,

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

**0x00** [\[FO\\_PRS\\_VDP\\_00109\]](#page-31-0)

depend on (EC).c

mentation specific.

**0x01** [\[FO\\_PRS\\_VDP\\_00110\]](#page-31-1)

**0x02** [\[FO\\_PRS\\_VDP\\_00111\]](#page-31-2)

**0x03** [\[FO\\_PRS\\_VDP\\_00112\]](#page-32-0)

**0x70** [\[FO\\_PRS\\_VDP\\_00114\]](#page-32-2)

**0x71** [\[FO\\_PRS\\_VDP\\_00115\]](#page-32-3)

**0x72** [\[FO\\_PRS\\_VDP\\_00116\]](#page-33-0)

**0x73** [\[FO\\_PRS\\_VDP\\_00117\]](#page-33-1)

**0x74** [\[FO\\_PRS\\_VDP\\_00118\]](#page-33-2)

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

error occured while sampling a data point.

<span id="page-31-1"></span>**[FO\_PRS\_VDP\_00110] Data source error**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

(SCYCLIC) = 1 but the sampling failed once.

ID of the data point causing this error.

*Status:* DRAFT

*Status:* DRAFT

c

**0xB0-0xFF** [\[FO\\_PRS\\_VDP\\_00114\]](#page-32-2)

<span id="page-31-0"></span>**[FO\_PRS\_VDP\_00109] Generic DCA Remote error**

The remainder of the (ERR\_INFO) is implementation specific.c

points from this DCA Remote are affected and can not be sampled.

shall contain the (DCA\_REM\_ID) of the affected DCA Remote.c

<span id="page-31-2"></span>**[FO\_PRS\_VDP\_00111] Data point sampling error**

dThe error code (EC) = 0x00 *generic DCA Remote error* shall be used when a generic

If used, (ERR\_LEN) ≥ 1, and (ERR\_INFO) shall contain in the first byte the VDP Slot

dThe error code (EC) = 0x01 *data source error* shall be used in an asynchronous error information when the DCA Remote can not connect to the data source hence all data

For this error, (ERR\_LEN) = 4, (ERR\_INFO) shall be of type uint32, and (ERR\_INFO)

dThe error code (EC) = 0x02 *data point sampling error* shall be used in an asynchronous error information when a data point was dynamically configured with

32 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

**0x40-0x6F** [\[FO\\_PRS\\_VDP\\_00113\]](#page-32-1)

If this happened, the asynchronous error information (ASYNC\_ERR) replaces the (DPSI). For this error (ERR\_LEN) = 1, and (ERR\_INFO) contains the VDP Slot ID

dThe error code (EC) = 0x03 *data loss error* shall be used in an asynchronous error information when a data point sample was dropped. Exemplarily, it shall always be

If (EC) = 0x03 is set, (ERR\_LEN) = 1, and (ERR\_INFO) contains the VDP Slot ID of

The previously described error code shall not be used in case the internal error which caused the data loss was, that the buffer of the VDP-CM Remote was full. In this case, all data losses are reported in one asynchronous error code [\[FO\\_PRS\\_VDP\\_00118\]](#page-33-2).

dThe error codes (EC) = 0x40 - 0x6F *custom DCA Remote errors* are implementation specific. If used, (ERR\_LEN) ≥ 1, and (ERR\_INFO) shall contain in the first byte the

dIn case (EC) = 0x70 or (EC) = 0xB0 - 0xFF is used, the (ERR\_INFO) (and hence

dThe error code (EC) = 0x71 *timestamp encoding error* shall be used when the encoding of the relative timestamp of a data sample according to [\[FO\\_PRS\\_VDP\\_00004\]](#page-16-2)

33 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

used when the data point sample was dropped because of an internal error.

of the data point for which the sampling failed.c

<span id="page-32-0"></span>**[FO\_PRS\_VDP\_00112] Data loss error**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

the data point for which the sampling failed.c

It indicates that at least one sample was lost.

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

<span id="page-32-2"></span>**[FO\_PRS\_VDP\_00114] Error ID 0x70**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

(ERR\_LEN)) shall be implementation specific.c

<span id="page-32-3"></span>**[FO\_PRS\_VDP\_00115] Timestamp encoding error**

If (EC) = 0x71 is set, (ERR\_LEN) = 0, and (ERR\_INFO) is empty.c

*Status:* DRAFT

*Status:* DRAFT

failed.

<span id="page-32-1"></span>**[FO\_PRS\_VDP\_00113] Error Code 0x40-0x6F**

VDP Slot ID of the data point causing this error.

The remainder of the (ERR\_INFO) is implementation specific.c

*Status:* DRAFT

*Status:* DRAFT

When the error code (EC) = 0x71 is used in an asynchronous error information, the reconstructed timestamps of the following data point sample information may be fuzzy.

dThe error code (EC) = 0x72 *timebase error* shall be used in an asynchronous error

A potential cause for the previous error is, when the global time synchronization (GTS)

When the error code (EC) = 0x72 is used in an asynchronous error information, the reconstructed timestamps of the following data point sample information may be fuzzy.

dThe error code (EC) = 0x73 *sample too long* shall be used in an asynchronous error information, when a DCA Remote attempted to push a too long data point sample to

If (EC) = 0x73 is set, the (ERR\_INFO) contains the (VDP\_SLOT\_ID) of the data point for which the too long sample was acquired and the (ERR\_LEN) shall be set according

dThe error code (EC) = 0x74 *data buffer full* shall be used in an asynchronous error information, when the internal buffer of the VDP-CM Remote is full and at least one

34 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

If (EC) = 0x74 is set, (ERR\_LEN) = 0, and (ERR\_INFO) is empty.c

information when the timebase of the remote ECU is out of synchronization.

of the remote ECU runs out of synchronization with the global time master.

If (EC) = 0x72 is set, (ERR\_LEN) = 0, and (ERR\_INFO) is empty.c

<span id="page-33-0"></span>**[FO\_PRS\_VDP\_00116] Timebase error**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

<span id="page-33-1"></span>**[FO\_PRS\_VDP\_00117] Sample too long**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

to the length of the (VDP\_SLOT\_ID).c

*Status:* DRAFT

data point sample was lost.

<span id="page-33-2"></span>**[FO\_PRS\_VDP\_00118] Data buffer full**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

*Status:* DRAFT

the VDP-CM Remote.

*Status:* DRAFT

<span id="page-34-0"></span>**6.3 Services / Commands**

*Status:* DRAFT

**(CT) = 0** Add dynamic configuration

<span id="page-34-1"></span>**6.3.1 Add dynamic configuration**

**(CT) = 2** Activation

**(CT) = 4 - 7** [Reserved]

is depicted in fig. [6.10.](#page-34-3)

response, c.f fig. [6.11.](#page-35-2)

**(CT) = 3** Trigger

c

**(CT) = 1** Remove dynamic configuration

<span id="page-34-2"></span>**[FO\_PRS\_VDP\_00048] Message types**

[RS\\_VDP\\_00003](#page-9-3)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002,](#page-9-2) [FO\\_RS\\_VDP\\_00004,](#page-10-0) [FO\\_RS\\_VDP\\_00006,](#page-10-2) [FO\\_-](#page-9-3)

dThe command type (CT) in the extended header shall be selected from the following.

The full add dynamic configuration request as described in the following requirements

<span id="page-34-3"></span>**Figure 6.10: Add dynamic configuration request.**

The add dynamic configuration request is answered with a add dynamic configuration

35 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

<span id="page-35-2"></span>**Figure 6.11: Add dynamic configuration response.**

dThe control message extended header for an add dynamic configuration request shall

36 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

<span id="page-35-1"></span>**[FO\_PRS\_VDP\_00024] Add dynamic configuration request header**

**Byte 0, Bit 7-5:** (CT) = 0 Command type: add dynamic configuration,

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002,](#page-9-2) [FO\\_RS\\_VDP\\_00004](#page-10-0)

**Byte 0, Bit 0:** (TCYCLIC) Transmission mode cyclic, and

**Byte 1-2:** (conditional, TCT) Transmission cycle time.

<span id="page-35-0"></span>**6.3.1.1 Request overview**

*Status:* DRAFT

**Byte 0, Bit 4-1:** Reserved,

contain

c

<span id="page-36-0"></span>**[FO\_PRS\_VDP\_00025] Add dynamic configuration request**

<span id="page-36-1"></span>**[FO\_PRS\_VDP\_00027] Transmission mode cyclic flag**

set to '1', the transmission cycle time (TCT) shall be used.c

<span id="page-36-4"></span>**[FO\_PRS\_VDP\_00145] Transmission cycle time already in use**

edly DCA Remote dynamic configuration (DCA\_REM\_DCFG, m<sup>k</sup> byte).c

dThe add dynamic configuration request payload shall contain optionally and repeat-

dIn case the flag (TCYCLIC) in the header of the add dynamic configuration request is

dIn case the flag (TCYCLIC) in the header of the add dynamic configuration request is set to '1' but the VDP-CM Remote has a previously configured transmission cycle time (TCT), it shall respond with (EC) = 0x7C, transmission cycle time already in use.c

The error defined in [\[FO\\_PRS\\_VDP\\_00145\]](#page-36-4) can be mitigated by removing the previous transmission cycle time (TCT) using a remove dynamic configuration request and then sending an add dynamic configuration request with the new cyclic transmission

<span id="page-36-2"></span>**[FO\_PRS\_VDP\_00028] Extended dynamic configuration request header**

dThe transmission cycle time (TCT) shall be of type uint16 given in milliseconds.c

dIn case the flag (TCYCLIC) is set to '1', the VDP-CM Remote shall transmit data messages cyclically with the period set to a value which is at least the 'minimum transmission distance time' (MTDT) of the VDP-CM Remote. Furthermore, if (T CT) ≥ (MT DT), the VDP-CM Remote shall send the data messages with a period shorter or

For explanation of the configuration parameter (MTDT), please refer to chapter [7.](#page-68-0)

37 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_VDP\\_00004](#page-10-0)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00004](#page-10-0)

<span id="page-36-3"></span>**[FO\_PRS\_VDP\_00029] Transmission cycle time (TCT)**

equal than (TCT) but as close as possible to (TCT).c

configuration.

*Upstream requirements:* [FO\\_RS\\_VDP\\_00004](#page-10-0)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00004](#page-10-0)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00004](#page-10-0)

The main aim of the previous requirement is to enable flexible configuration while still being restrained to main function periods in AUTOSAR classic platform ECUs. Including this restriction, the remote ECU can compute the actual transmission period by

The add dynamic configuration of the specific data points which shall be sampled is done per DCA Remote. The requested dynamic configuration contains a unique iden-

tifier, the VDP Slot ID, and the precise parametrization the respective data point.

dThe DCA Remote dynamic configuration (DCA\_REM\_DCFG) shall contain

**Byte q + 1 - n:** (repeated) (DP\_DCFG) Data point dynamic configuration

**Byte q + 1:** (DCA\_REM\_DCFG\_CT) The number of DP\_DCFG following , and

The data point dynamic configurations encode the mapping of the DCA Remote specific parametrization (given by the DCA Remote data point dynamic configuration) and

**Byte p + 3 - p + 4:** (SCT) Sampling cycle time, conditional field depending on (COL),

**Byte l-k:** (DCA\_REM\_DP\_DCFG\_LEN) DCA Remote data point dynamic configura-

38 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

floor((TCT)/(VDP-CM Remote.MainFunctionPeriod)).

*Status:* DRAFT

*Status:* DRAFT

**Byte p + 1:** (SET) VDP settings,

tion length,

**Byte p + 2:** (COL) Collection settings ,

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002](#page-9-2)

c

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002](#page-9-2)

**Byte 0 - q:** (DCA\_REM\_ID) The DCA Remote ID ,

<span id="page-37-1"></span>**6.3.1.3 Data point dynamic configuration (DP\_DCFG)**

<span id="page-37-3"></span>**[FO\_PRS\_VDP\_00035] Data point dynamic configuration**

dThe data point dynamic configuration (DP\_DCFG) shall contain

**Byte 0 - p:** (VDP\_SLOT\_ID) VDP Slot ID, [\[FO\\_PRS\\_VDP\\_00036\]](#page-16-1)

the dynamically assigned identifier, the VDP Slot ID.

<span id="page-37-0"></span>**6.3.1.2 DCA Remote dynamic configuration (DCA\_REM\_DCFG)**

<span id="page-37-2"></span>**[FO\_PRS\_VDP\_00030] DCA Remote dynamic configuration**

**Byte k+1-r:** (DCA\_REM\_DP\_DCFG) DCA Remote data point dynamic configuration.

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002,](#page-9-2) [FO\\_RS\\_VDP\\_00009,](#page-10-3) [FO\\_RS\\_VDP\\_00010](#page-10-4)

dIf a VDP Slot ID is set multiple times in the same add dynamic configuration request or set even though it is already in use in the remote ECU, the VDP-CM Remote shall

dIf the field (DP\_DCFG) is less than 3 bytes long, the VDP-CM Remote shall respond

The previously described error condition can only be detected clearly for the last

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002,](#page-9-2) [FO\\_RS\\_VDP\\_00004,](#page-10-0) [FO\\_RS\\_VDP\\_00010,](#page-10-4) [FO\\_-](#page-10-2)

39 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

(l is either p + 3 or p + 5 depending on (SCT).)c

respond with a error message with (PEC) = 2.c

*Status:* DRAFT

*Status:* DRAFT

<span id="page-38-0"></span>**6.3.1.4 VDP settings**

**Bit 7:** Reserved

c

<span id="page-38-2"></span>**[FO\_PRS\_VDP\_00041] VDP settings**

dThe field VDP settings shall contain

**Bits 6-4:** (TRES) Timestamp resolution

**Bit 0:** (INIT\_ACT) Initial activation state

*Status:* DRAFT

**Bit 3:** (SECOC) SecOC usage

**Bit 2:** (PERSIST) Persistency

<span id="page-38-1"></span>**[FO\_PRS\_VDP\_00039] VDP Slot ID not unique error**

<span id="page-38-3"></span>**[FO\_PRS\_VDP\_00137] Invalid length of (DP\_DCFG)**

(DP\_DCFG) in the add dynamic configuration request.

[RS\\_VDP\\_00006](#page-10-2)

**Bit 1:** (TXMODE\_ON\_SAMPLING) Transmission mode 'on sampling'

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010,](#page-10-4) [FO\\_RS\\_VDP\\_00002](#page-9-2)

with a error message with (PEC) = 3, incorrect number of bytes.c

<span id="page-39-1"></span>**[FO\_PRS\_VDP\_00042] Timestamp resolution**

dThe field (TRES) shall encode the following timestamp resolutions for the dynamically

The following requirements refer to the Secure Onboard Communication Protocol as

dA data message containing at least one data point sample requiring with (SECOC) =

dA data message which contains no data points samples requiring (SECOC) = 1 shall

40 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

<span id="page-39-3"></span>**[FO\_PRS\_VDP\_00045] Data transmission without SecOC always supported**

1 shall be secured by Secure Onboard Communication Protocol.c

not be secured by the Secure Onboard Communication Protocol.c

<span id="page-39-2"></span>**[FO\_PRS\_VDP\_00044] Data transmission without SecOC**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002](#page-9-2)

*Status:* DRAFT

configured data point

**0:** 1 µs,

**1:** 10 µs,

**2:** 100 µs,

**3:** 1 ms,

**4:** 10 ms,

**5:** 100 ms,

specified in [\[2\]](#page-8-4).

**7:** Reserved and unused.

<span id="page-39-0"></span>**[FO\_PRS\_VDP\_00043] SecOC Flag**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002](#page-9-2)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002](#page-9-2)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002](#page-9-2)

dAll VDP-CM Remote shall support (SECOC) = 0.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

**6:** 1 s,

c

<span id="page-40-0"></span>**[FO\_PRS\_VDP\_00046] Data transmission with SecOC not supported error**

dIn case, the VDP-CM Remote can not transmit data messages with (SECOC) = 1 but receive (DP\_DCFG) with (SECOC) = 1, the VDP-CM Remote shall respond with (ACK)

Furthermore, the response shall contain the (VDP\_SLOT\_ID) of the (DP\_DCFG) and

dIf (PERSIST) = 1, the full (DP\_DCFG) shall be stored in NVM of the remote ECU. For

In consequence of the previous requirement, unless (PERSIST) = 1, the add dynamic

dIf (PERSIST) = 1, but the remote ECU either does not support persisting (DP\_DCFG)s or does not have sufficient memory to store the (DP\_DCFG), the VDP-CM Remote

Furthermore, the response payload shall contain the (VDP\_SLOT\_ID) of the

dWhen (TXMODE\_ON\_SAMPLING) = 1, the VDP-CM Remote shall transmit the data

As soon as possible is written in the previous requirement, because the minimum transmission distance time (c.f. chapter [7\)](#page-68-0) needs to be asserted by the VDP-CM Remote.

41 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

(DP\_DCFG) and the error code 0x78 as listed in [\[FO\\_PRS\\_VDP\\_00005\]](#page-17-2).c

<span id="page-40-1"></span>**[FO\_PRS\_VDP\_00051] Persistency of data point dynamic configurations**

(PERSIST) = 0, the (DP\_DCFG) is stored in volatile memory only.c

<span id="page-40-2"></span>**[FO\_PRS\_VDP\_00052] Persistency storage limit reached**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002,](#page-9-2) [FO\\_RS\\_VDP\\_00010](#page-10-4)

<span id="page-40-3"></span>**[FO\_PRS\_VDP\_00053] Transmission mode on sampling**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002,](#page-9-2) [FO\\_RS\\_VDP\\_00004](#page-10-0)

message as soon as possible when this data point is sampled.c

*Status:* DRAFT

*Status:* DRAFT

= 0.

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002](#page-9-2)

the error code 0x7B *SecOC not supported*.c

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002](#page-9-2)

configurations are lost on ECU restart.

*Status:* DRAFT

shall respond with (ACK) = 0.

*Status:* DRAFT

<span id="page-41-1"></span>**[FO\_PRS\_VDP\_00054] Initial acitvation state - active**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002,](#page-9-2) [FO\\_RS\\_VDP\\_00006](#page-10-2)

<span id="page-41-2"></span>**[FO\_PRS\_VDP\_00055] Initial activation state - inactive**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002,](#page-9-2) [FO\\_RS\\_VDP\\_00006](#page-10-2)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002,](#page-9-2) [FO\\_RS\\_VDP\\_00003](#page-9-3)

dThe field (COL) shall contain the following information

<span id="page-41-4"></span>**[FO\_PRS\_VDP\_00057] Sampling mode on.change**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002,](#page-9-2) [FO\\_RS\\_VDP\\_00003](#page-9-3)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002,](#page-9-2) [FO\\_RS\\_VDP\\_00003](#page-9-3)

dWhen (SCHANGE) = 1, the data point shall be sampled each time a change has been

dIn case, a DCA Remote does not support (SCHANGE) = 1 for a specific (DP\_DCFG), the add dynamic configuration response shall contain (ACK) = 0. The payload of the

42 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

The definition of change is implementation specific for the DCA Remote.c

<span id="page-41-5"></span>**[FO\_PRS\_VDP\_00058] Sampling mode on-change is not supported**

dWhen (INIT\_ACT) = 1, the data point which is dynamically configured with this (DP\_DCFG) shall be sampled according to (COL) as soon as possible after reception

dWhen (INIT\_ACT) = 0, the data point which is dynamically configured with this (DP\_DCFG) must not be sampled (except due to a trigger request) until an activation request with this (VDP\_SLOT\_ID) and (ACT) = 1 is received by the remote ECU.c

*Status:* DRAFT

*Status:* DRAFT

<span id="page-41-0"></span>**6.3.1.5 Collection settings**

*Status:* DRAFT

*Status:* DRAFT

identified by the DCA Remote.

*Status:* DRAFT

**Bits 7-2:** Reserved

c

of the add dynamic configuration request.c

<span id="page-41-3"></span>**[FO\_PRS\_VDP\_00056] Collection settings**

**Bit 1:** (SCHANGE) Sampling mode 'on change'

**Bit 0:** (SCYCLIC) Sampling mode 'cyclic'

response shall then contain the (VDP\_SLOT\_ID) of the (DP\_DCFG) and the error code

dWhen (SCYCLIC) = 1, the sampling cycle time (SCT) of 2 bytes shall be set. In case it is not set, an error message shall be responded with (PEC)=3, incorrect number of

dThe field (SCT) shall be of type uint16 and contains the sampling cycle time in mil-

dWhen (SCYCLIC) = 1 and (SCT) is given, the remote ECU shall sample the data cyclically with the period set to a value which is at least the 'minimum sampling distance time' (MSDT) of the DCA Remote. Furthermore, if (SCT) ≥ (MSDT), the DCA

Remote shall sample data points with a period shorter or equal than (SCT).c

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002,](#page-9-2) [FO\\_RS\\_VDP\\_00010,](#page-10-4) [FO\\_RS\\_VDP\\_00003](#page-9-3)

dIn case, a DCA Remote does not support (SCYCLIC) = 1 for a specific (DP\_DCFG), the add dynamic configuration response shall contain (ACK) = 0. The payload of the response shall then contain the (VDP\_SLOT\_ID) of the (DP\_DCFG) and the error code

43 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

<span id="page-42-3"></span>**[FO\_PRS\_VDP\_00062] Sampling mode cyclic is not supported**

<span id="page-42-4"></span>**[FO\_PRS\_VDP\_00063] Encoding of DCA\_REM\_DP\_DCFG\_LEN**

<span id="page-42-5"></span>**[FO\_PRS\_VDP\_00064] Length of DCA\_REM\_DP\_DCFG**

dThe field (DCA\_REM\_DP\_DCFG) shall be a byte array.c

dThe field (DCA\_REM\_DP\_DCFG\_LEN) shall be of type DDLE[UINT].c

<span id="page-42-0"></span>**[FO\_PRS\_VDP\_00059] Sampling mode cyclic and sampling cycle time**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002,](#page-9-2) [FO\\_RS\\_VDP\\_00003](#page-9-3)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002,](#page-9-2) [FO\\_RS\\_VDP\\_00003](#page-9-3)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002,](#page-9-2) [FO\\_RS\\_VDP\\_00003](#page-9-3)

<span id="page-42-1"></span>**[FO\_PRS\_VDP\_00060] Sampling cycle time**

<span id="page-42-2"></span>**[FO\_PRS\_VDP\_00061] Sampling mode cyclic**

0x08.c

bytes.c

liseconds.c

0x07.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002](#page-9-2)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002](#page-9-2)

<span id="page-43-0"></span>**[FO\_PRS\_VDP\_00065] Invalid length of DCA\_REM\_DP\_DCFG error**

dIf the field (DCA\_REM\_DP\_DCFG) does not have the length (DCA\_REM\_DP\_DCFG\_LEN), the VDP-CM Remote shall respond with an error

In this case, the VDP-CM Remote must not respond with a control message response.c

dIn case the (DCA\_REM\_DP\_DCFG) has the wrong length, the corresponding

dIn case the (DCA\_REM\_DP\_DCFG) belonging to (VDP\_SLOT\_ID) = n is a duplicate of another (DCA\_REM\_DP\_DCFG) with a different (VDP\_SLOT\_ID)6= n, the corre-

This holds as well for (DCA\_REM\_DP\_DCFG)s which have been added in a previous

dIn case the DCA Remote receives an additional (DCA\_REM\_DP\_DCFG) with an add dynamic configuration request but runs out of buffer for dynamic configurations of data points, the corresponding (VDP\_SLOT\_ID) with (EC) = 0x06 shall be responded.c

dIn case the add dynamic configuration request contains a (DP\_DCFG) with a (VDP\_SLOT\_ID) which has been used in either this add dynamic configuration request or is already in use in the VDP-CM Remote, the add dynamic configuration response

44 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

message with protocol error code (PEC) = 3, i.e. invalid number of bytes error.

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010,](#page-10-4) [FO\\_RS\\_VDP\\_00002](#page-9-2)

<span id="page-43-1"></span>**[FO\_PRS\_VDP\_00127] Invalid length DCA\_REM\_DP\_DCFG**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010,](#page-10-4) [FO\\_RS\\_VDP\\_00002](#page-9-2)

<span id="page-43-2"></span>**[FO\_PRS\_VDP\_00128] Duplicated DCA\_REM\_DP\_DCFG**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010,](#page-10-4) [FO\\_RS\\_VDP\\_00002](#page-9-2)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010,](#page-10-4) [FO\\_RS\\_VDP\\_00002](#page-9-2)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010,](#page-10-4) [FO\\_RS\\_VDP\\_00002](#page-9-2)

shall contain the affected (VDP\_SLOT\_ID) with (EC) = 0x79.c

sponding (VDP\_SLOT\_ID) = n with (EC) = 0x05 shall be responded.

(VDP\_SLOT\_ID) with (EC) = 0x04 shall be responded.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

add dynamic configuration requests.c

*Status:* DRAFT

*Status:* DRAFT

<span id="page-43-3"></span>**[FO\_PRS\_VDP\_00129] Data point limit reached**

<span id="page-43-4"></span>**[FO\_PRS\_VDP\_00132] VDP Slot ID already in use**

<span id="page-44-0"></span>**6.3.2 Remove dynamic configuration**

ments is depicted in fig. [6.12.](#page-44-1)

The full remove dynamic configuration request as described in the following require-

<span id="page-44-1"></span>**Figure 6.12: Remove dynamic configuration request.**

The remove dynamic configuration request is answered with the same response as the

45 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

add dynamic configuration request, c.f fig. [6.13.](#page-45-2)

<span id="page-45-2"></span>**Figure 6.13: Remove dynamic configuration response.**

dThe control message extended header for a remove dynamic configuration request

dWhen the flag (T\_CYCLIC) in a remove dynamic configuration request is set, the

46 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

<span id="page-45-1"></span>**[FO\_PRS\_VDP\_00141] Remove dynamic configuration request header**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002,](#page-9-2) [FO\\_RS\\_VDP\\_00004](#page-10-0)

**Bit 7-5:** (CT) = 1 Command type: remove dynamic configuration,

<span id="page-45-0"></span>**[FO\_PRS\_VDP\_00038] Remove cyclic transmission settings**

VDP-CM Remote shall stop the cyclic transmission of data messages.

*Status:* DRAFT

**Bit 4-3:** Reserved,

**Bit 2:** (DCA\_REM),

c

**Bit 1:** (GLOBAL), and

*Status:* DRAFT

shall have one byte length and contain

**Bit 0:** (T\_CYCLIC) Transmission mode cyclic.

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002](#page-9-2)

In case no cyclic transmission was set previously with an add dynamic configuration request, the VDP-CM Remote shall respond with error code (EC) = 0x7C, transmission

<span id="page-46-4"></span>**[FO\_PRS\_VDP\_00140] Remove dynamic configuration incorrect number of bytes**

dWhen neither (T\_CYCLIC), (GLOBAL), nor (DCA\_REM) are set to '1' and the payload of the remove dynamic configuration request is empty, the VDP-CM Remote shall

A remove dynamic configuration request can conveniently remove all dynamic configurations from the VDP-CM Remote and attached DCA Remotes. This is encoded in bit 1 of the VDP extended header for the remove dynamic configuration request, i.e. the

dWhen the flag (GLOBAL) is set to '1' the VDP-CM Remote shall remove all data point dynamic configurations and the transmission cyclic time (TCT) from the remote ECU.c

dWhen the flag (GLOBAL) is set to '1' the payload of the remove dynamic configuration

If the request contains a payload, the VDP-CM Remote shall respond with an error

dWhen the flag (GLOBAL) is set to '1', (TCYCLIC) and (DCA\_REM) of the extended header must be set to '0'. Otherwise, the VDP-CM Remote shall respond with an error

47 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

<span id="page-46-2"></span>**[FO\_PRS\_VDP\_00037] Global null configuration payload length**

<span id="page-46-3"></span>**[FO\_PRS\_VDP\_00139] Global null configuration invalid options**

respond with an error message with (PEC) = 3, incorrect number of bytes.c

cycle time not set.c

<span id="page-46-0"></span>**6.3.2.1 Remove all**

flag (GLOBAL).

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

request shall be empty.

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002](#page-9-2)

<span id="page-46-1"></span>**[FO\_PRS\_VDP\_00026] Global null configuration**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002](#page-9-2)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002](#page-9-2)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002](#page-9-2)

message with (PEC) = 5, invalid options.c

message with (PEC) = 3, incorrect number of bytes.c

<span id="page-47-0"></span>**6.3.2.2 Remove per DCA**

*Status:* DRAFT

*Status:* DRAFT

<span id="page-47-1"></span>**6.3.2.3 Remove per data point**

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002](#page-9-2)

<span id="page-47-4"></span>**[FO\_PRS\_VDP\_00142] Remove VDP Slot ID**

are identified by the (VDP\_SLOT\_ID)s in the payload.c

(TCT) to be removed independently of any data point.

<span id="page-47-5"></span>**[FO\_PRS\_VDP\_00143] Remove VDP Slot ID - no payload**

error message with (PEC) = 3, incorrect number of bytes.c

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002](#page-9-2)

request.c

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002](#page-9-2)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00002](#page-9-2)

payload must contain (DCA\_REM\_ID)s.

<span id="page-47-2"></span>**[FO\_PRS\_VDP\_00032] DCA Remote null configuration**

error message with (PEC) = 3, incorrect number of bytes.c

<span id="page-47-3"></span>**[FO\_PRS\_VDP\_00069] DCA Remote null configuration execution**

dWhen the flag (DCA\_REM) in a remove dynamic configuration request is set to '1' the

If the request does not contain a payload, the VDP-CM Remote shall respond with an

dWhen the flag (DCA\_REM) in a remove dynamic configuration request, the VDP-CM Remote shall remove all dynamic data point configurations for the DCA Remotes specified by the (DCA\_REM\_ID)s in the payload of the remove dynamic configuration

dWhen the flags (DCA\_REM) and (GLOBAL) are set to '0', the remove dynamic con-

The VDP-CM Remote shall then remove all data point dynamic configurations which

The requirements [\[FO\\_PRS\\_VDP\\_00142\]](#page-47-4) and [\[FO\\_PRS\\_VDP\\_00038\]](#page-45-0) allow explicitely for (VDP\_SLOT\_ID)s to be removed in the same request as a (TCT) and a

dWhen the flags (DCA\_REM) and (GLOBAL) are set to '0' and the remove dynamic configuration request payload is empty, the VDP-CM Remote shall respond with an

48 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

figuration request payload contains repeatedly (VDP\_SLOT\_ID)s in DDLE[uint].

In consequence of [\[FO\\_PRS\\_VDP\\_00135\]](#page-25-1) the VDP-CM Remote shall send a notacknoledge when (VDP\_SLOT\_ID)s which are not known in the Remote ECU are required to be removed. However, effectively, this does not require further error handling

<span id="page-48-1"></span>**[FO\_PRS\_VDP\_00066] Add dynamic configuration response error codes**

dThe following error codes from [\[FO\\_PRS\\_VDP\\_00005\]](#page-17-2) shall be used in the add dy-

<span id="page-48-0"></span>**6.3.3 Add/remove dynamic configuration response**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010,](#page-10-4) [FO\\_RS\\_VDP\\_00002](#page-9-2)

**0x00** [\[FO\\_PRS\\_VDP\\_00018\]](#page-25-2) Generic DCA Remote error

**0x06** [\[FO\\_PRS\\_VDP\\_00129\]](#page-43-3) Data point limit reached

namic configuration response. Other error codes must not be used.

**0x04** [\[FO\\_PRS\\_VDP\\_00127\]](#page-43-1) Invalid length DCA\_REM\_DP\_DCFG

**0x07** [\[FO\\_PRS\\_VDP\\_00062\]](#page-42-3) Sampling mode cyclic is not supported

**0x08** [\[FO\\_PRS\\_VDP\\_00058\]](#page-41-5) Sampling mode on-change is not supported

**0x05** [\[FO\\_PRS\\_VDP\\_00128\]](#page-43-2) Duplicated DCA\_REM\_DP\_DCFG

**0x70** [\[FO\\_PRS\\_VDP\\_00019\]](#page-25-3) Generic VDP-CM Remote error

**0x78** [\[FO\\_PRS\\_VDP\\_00052\]](#page-40-2) Persistency storage limit reached

**0x7A** [\[FO\\_PRS\\_VDP\\_00133\]](#page-25-4) DCA Remote inconsistency error

**0x7B** [\[FO\\_PRS\\_VDP\\_00046\]](#page-40-0) Data transmission with SecOC not supported error

**0x7C** [\[FO\\_PRS\\_VDP\\_00145\]](#page-36-4) [\[FO\\_PRS\\_VDP\\_00038\]](#page-45-0) Transmission cycle time al-

49 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

**0x76** [\[FO\\_PRS\\_VDP\\_00130\]](#page-49-1) DCA Remote ID unknown

**0x77** [\[FO\\_PRS\\_VDP\\_00131\]](#page-25-0) VDP Slot ID out of range

**0x79** [\[FO\\_PRS\\_VDP\\_00132\]](#page-43-4) VDP Slot ID already in use

at the requestors side.

*Status:* DRAFT

**0x40 - 0x6F** Implementation specific

ready in use/ not set

c

**0xB0 - 0xFF** Implementation specific

<span id="page-49-2"></span>**[FO\_PRS\_VDP\_00144] Remove dynamic configuration response error codes**

dThe following error codes from [\[FO\\_PRS\\_VDP\\_00005\]](#page-17-2) shall be used in the remove

dIn case the add dynamic configuration request contains a (DCA\_REM\_DCFG) with a (DCA\_REM\_ID) which is not known by the VDP-CM Remote, the add dynamic configuration response shall contain in the payload all affected (DCA\_REM\_ID)s with (EC) =

The activation request can activate or deactivate the sampling of data points. The message is designed in a way that it can either activate a set of data points or deactivate a set of data points but can not activate one set and deactivate another set. The request

50 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010,](#page-10-4) [FO\\_RS\\_VDP\\_00002](#page-9-2)

**0x00** [\[FO\\_PRS\\_VDP\\_00018\]](#page-25-2) Generic DCA Remote error

**0x75** [\[FO\\_PRS\\_VDP\\_00135\]](#page-25-1) VDP Slot ID unknown

**0x76** [\[FO\\_PRS\\_VDP\\_00130\]](#page-49-1) DCA Remote ID unknown

**0x77** [\[FO\\_PRS\\_VDP\\_00131\]](#page-25-0) VDP Slot ID out of range

<span id="page-49-1"></span>**[FO\_PRS\_VDP\_00130] DCA Remote ID unknown**

**0x70** [\[FO\\_PRS\\_VDP\\_00019\]](#page-25-3) Generic VDP-CM Remote error

**0x7A** [\[FO\\_PRS\\_VDP\\_00133\]](#page-25-4) DCA Remote inconsistency error

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010,](#page-10-4) [FO\\_RS\\_VDP\\_00002](#page-9-2)

dynamic configuration response. Other error codes must not be used.

*Status:* DRAFT

**0x40 - 0x6F** Implementation specific

**0xB0 - 0xFF** Implementation specific

*Status:* DRAFT

c

0x76 each.c

<span id="page-49-0"></span>**6.3.4 Activation**

is illustrated in fig. [6.14.](#page-50-2)

<span id="page-50-2"></span>**Figure 6.14: Activation request.**

The VDP-CM Remote answers to a valid activation request with an activation response

<span id="page-50-3"></span>**Figure 6.15: Activation response.**

dFor an activation request, i.e., (CT) = 1, the five command specific flags (ADD\_EXT)

51 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

<span id="page-50-0"></span>**[FO\_PRS\_VDP\_00067] Activation request service specific flags**

(c.f. fig. [6.15\)](#page-50-3).

*Status:* DRAFT

*Status:* DRAFT

**Bit 4-1:** Reserved

c

*Upstream requirements:* [FO\\_RS\\_VDP\\_00006](#page-10-2)

**Bit 0:** (ACT) Activation/Deactivation flag

*Upstream requirements:* [FO\\_RS\\_VDP\\_00006](#page-10-2)

of the extended header shall contain the following fields

<span id="page-50-1"></span>**[FO\_PRS\_VDP\_00068] Activation/deactivation flag**

dThe flag (ACT) from the activation request shall be set to

**0:** to indicate that it shall deactivate the sampling, or

*Upstream requirements:* [FO\\_RS\\_VDP\\_00006,](#page-10-2) [FO\\_RS\\_VDP\\_00010](#page-10-4)

<span id="page-51-1"></span>**[FO\_PRS\_VDP\_00071] Activation request handling - activation**

<span id="page-51-2"></span>**[FO\_PRS\_VDP\_00072] Activation request handling - deactivations**

<span id="page-51-0"></span>**[FO\_PRS\_VDP\_00070] No VDP Slot ID given in the activation request payload**

dIn case the payload of an activation request is empty, i.e. no VDP Slot ID appended, the VDP-CM Remote shall respond with an error message with (PEC) = 3, incorrect

dUpon reception of an activation request with (ACT) = 1, the VDP-CM Remote shall activate the sampling the data points corresponding to the VDP Slot IDs given in the

dUpon reception of an activation request with (ACT) = 0, the VDP-CM Remote shall deactivate the sampling the data points corresponding to the VDP Slot IDs given in the

<span id="page-51-3"></span>**[FO\_PRS\_VDP\_00073] Activation request handling - ignore duplicated VDP Slot**

dWhen an activation request with (ACT) = 0 or (ACT) = 1 is received with a payload which contains one VDP Slot ID multiply, the VDP-CM Remote shall ignore the dupli-

<span id="page-51-4"></span>**[FO\_PRS\_VDP\_00074] Activation request handling - partially erroneous request**

dWhen an activation request with (ACT) = 0 or (ACT) = 1 is received and the activation or deactivation of specific VDP Slot ID can not be executed, all other activations or deactivations of VDP Slot IDs shall be performed anyways by the VDP-CM Remote .c

52 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

*Upstream requirements:* [FO\\_RS\\_VDP\\_00006,](#page-10-2) [FO\\_RS\\_VDP\\_00010](#page-10-4)

**1:** to indicate that it shall activate the sampling.

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_VDP\\_00006](#page-10-2)

payload at the according DCA Remotes.c

*Upstream requirements:* [FO\\_RS\\_VDP\\_00006](#page-10-2)

payload at the according DCA Remotes.c

*Upstream requirements:* [FO\\_RS\\_VDP\\_00006](#page-10-2)

cated ID and may not send an error.c

number of bytes.c

c

**ID**

<span id="page-52-0"></span>**[FO\_PRS\_VDP\_00075] Activation response**

<span id="page-52-1"></span>**[FO\_PRS\_VDP\_00076] Activation response header**

<span id="page-52-2"></span>**[FO\_PRS\_VDP\_00077] Activation response acknowledge**

cessfully, the activation response shall contain (ACK) = 1.c

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010,](#page-10-4) [FO\\_RS\\_VDP\\_00006](#page-10-2)

<span id="page-52-5"></span>**[FO\_PRS\_VDP\_00080] Activation response error codes**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010,](#page-10-4) [FO\\_RS\\_VDP\\_00006](#page-10-2)

vation responses. Other error codes must not be used.

dThe service specific bit of the activation response header is reserved.c

<span id="page-52-3"></span>**[FO\_PRS\_VDP\_00078] Activation response acknowledge payload**

<span id="page-52-4"></span>**[FO\_PRS\_VDP\_00079] Activation response not-acknowledge payload**

(de)activated successfully, the activation response shall contain (ACK) = 0.c

dThe VDP-CM Remote shall respond with an activation response when receiving a

dIn case, the sampling of all VDP Slot IDs listed in the request was (de)activated suc-

dWhen the (ACK) bit of the activation response header is set to 1 (i.e. the request was

dIn case, the sampling of some VDP Slot IDs listed in the request could not be

dThe following error codes according to [\[FO\\_PRS\\_VDP\\_00005\]](#page-17-2) shall be used in acti-

53 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

*Upstream requirements:* [FO\\_RS\\_VDP\\_00006](#page-10-2)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00006](#page-10-2)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00006](#page-10-2)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00006](#page-10-2)

acknowledged) the payload shall be empty.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

**0x00** [\[FO\\_PRS\\_VDP\\_00018\]](#page-25-2)

**0x70** [\[FO\\_PRS\\_VDP\\_00019\]](#page-25-3)

**0x75** [\[FO\\_PRS\\_VDP\\_00135\]](#page-25-1)

**0x77** [\[FO\\_PRS\\_VDP\\_00131\]](#page-25-0)

**0x40 - 0x6F** Implementation specific

valid activation request.c

**0x7A** [\[FO\\_PRS\\_VDP\\_00133\]](#page-25-4)

c

<span id="page-53-0"></span>**6.3.5 Trigger**

response (c.f. fig. [6.15\)](#page-50-3).

**0xB0 - 0xFF** Implementation specific

The following requirements describe the trigger message. For a better understanding

<span id="page-53-2"></span>**Figure 6.16: Trigger request.**

The VDP-CM Remote answers to a correctly serialized trigger request with an trigger

**Figure 6.17: Trigger response.**

dThe command specific flags (ADD\_EXT) of the trigger request shall be set as follows

54 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

<span id="page-53-1"></span>**[FO\_PRS\_VDP\_00081] Trigger request header flags**

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_VDP\\_00003](#page-9-3)

of the following requirements the trigger request is depicted in figure [6.16.](#page-53-2)

**Bit 4-1:** Reserved

c

uint8.c

**Bit 0:** (TX\_TRIG) Transmission Trigger

*Status:* DRAFT

Classic Platform implementation.

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

<span id="page-54-0"></span>**[FO\_PRS\_VDP\_00082] Transmission trigger**

dIn case th field (TX\_TRIG) of the trigger request is set to 1, the VDP-CM Remote shall transmit the data point samples which have been buffered currently in a data message

As soon as possible refers to the next point in time where the VDP-CM Remote can and is allowed to transmit data, i.e.according to the configuration parameter (MTDT), c.f. chapter [7,](#page-68-0) and according to the involved main function periods in case of an AUTOSAR

dThe trigger request payload shall be conditional, i.e. mandatory when (TX\_TRIG) = 0 and optional when (TX\_TRIG) = 1, and shall contain repeated VDP Slot IDs of type

dIn case the trigger request payload contains the same VDP Slot ID multiple times, the

dThe VDP-CM Remote shall trigger the sampling of the VDP Slot IDs given in a trigger

In case, the flag (TX\_TRIG) is set to 1 and VDP Slot IDs are given in the payload, the data point samples acquired due to the sampling trigger must not necessarily be contained in the transmitted data message. It is valid behaviour of the VDP-CM Remote, if the new samples are then contained in the subsequent data messages. This

55 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

<span id="page-54-2"></span>**[FO\_PRS\_VDP\_00084] Trigger request - ignore duplicated VDP Slot IDs**

VDP-CM Remote shall ignore this and must not report an error.c

*Upstream requirements:* [FO\\_RS\\_VDP\\_00003](#page-9-3)

to the VDP-CM Proxy as soon as possible.c

<span id="page-54-1"></span>**[FO\_PRS\_VDP\_00083] Trigger request payload**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00003](#page-9-3)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00003](#page-9-3)

<span id="page-54-3"></span>**[FO\_PRS\_VDP\_00085] Trigger sampling**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00003](#page-9-3)

request at the corresponding DCA Remotes.c

is elucidated further in the sequences in subsection [6.4.4.](#page-61-0)

<span id="page-55-0"></span>**[FO\_PRS\_VDP\_00086] Trigger response**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00003](#page-9-3)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00003](#page-9-3)

an (ACK) may only be sent if either (or both)

Slot IDs was successfully triggered.

*Upstream requirements:* [FO\\_RS\\_VDP\\_00003](#page-9-3)

<span id="page-55-2"></span>**[FO\_PRS\_VDP\_00088] No trigger error**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00003](#page-9-3)

Otherwise, the request must be answered with (ACK) = 0.c

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010,](#page-10-4) [FO\\_RS\\_VDP\\_00003](#page-9-3)

<span id="page-55-3"></span>**[FO\_PRS\_VDP\_00089] Trigger response acknowledge payload**

<span id="page-55-4"></span>**[FO\_PRS\_VDP\_00119] Trigger response before data message**

<span id="page-55-1"></span>**[FO\_PRS\_VDP\_00087] Trigger response header**

dThe VDP-CM Remote shall respond to a correctly serialized trigger request with a

dThe VDP-CM Remote shall set the field (ACK) of the trigger response to 1 (Acknowledge) if all trigger actions were successfully executed. To be precise, this means that

• for the payload was not empty, it means that the sampling of all contained VDP

dIn case (TX\_TRIG) = 1 was set, the trigger response shall be sent before the data

dIn case (TX\_TRIG) = 0 and the trigger request payload was empty, the VDP-CM Remote shall send an error message with protocol error type (PEC) = 3 *(Incorrect*

dThe trigger response shall not contain any payload if in the trigger response header

56 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

• for (TX\_TRIG) = 1 the transmission was triggered successfully, or

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Number of Bytes Error)*.c

(ACK) = 1.c

message is sent.c

trigger reponse.c

<span id="page-56-1"></span>**[FO\_PRS\_VDP\_00090] Trigger response error codes**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010,](#page-10-4) [FO\\_RS\\_VDP\\_00003](#page-9-3)

dThe following error codes of the list provided in [\[FO\\_PRS\\_VDP\\_00005\]](#page-17-2) shall be used

dIn case the sampling of a data point, which was requested in the trigger request with a fixed (VDP\_SLOT\_ID), could not be triggered, the trigger response shall contain this

In the following subsections, the control messages are illustrated in different flows in-

57 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

*Status:* DRAFT

**0x00** [\[FO\\_PRS\\_VDP\\_00018\]](#page-25-2)

**0x02** [\[FO\\_PRS\\_VDP\\_00134\]](#page-56-2)

**0x70** [\[FO\\_PRS\\_VDP\\_00019\]](#page-25-3)

**0x75** [\[FO\\_PRS\\_VDP\\_00135\]](#page-25-1)

**0x77** [\[FO\\_PRS\\_VDP\\_00131\]](#page-25-0)

**0x7A** [\[FO\\_PRS\\_VDP\\_00133\]](#page-25-4)

*Status:* DRAFT

<span id="page-56-0"></span>**6.4 Sequences**

cluding the expected outcome.

(VDP\_SLOT\_ID) with (EC) = 0x02.c

**0xB0 - 0xFF** Implementation specific

Other error codes must not be used.c

<span id="page-56-2"></span>**[FO\_PRS\_VDP\_00134] Triggering failed**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010,](#page-10-4) [FO\\_RS\\_VDP\\_00003](#page-9-3)

**0x40 - 0x6F** Implementation specific

in the trigger response.

<span id="page-57-0"></span>**6.4.1 Adding data point dynamic configurations to one DCA**

**Figure 6.18: Adding additional data point configurations (blue) after issuing a data point dynamic configuration of a set of data point configurations (green). In the lower part,**

58 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

**(DP\_DCFG)s are removed from from the remote ECU.**

**Figure 6.19: Adding (DP\_DCFG)s to two DCAs and then removing the (DP\_DCFG)s from**

When (SCYCLIC) = 1 and (SCT) is set, the data points are sampled from the data resource by the DCA Remote independently of the incoming VDP control messages. In fig. [6.20,](#page-59-0) this is illustrated. Furthermore, in the same figure, the effect of the activation request with (ACT) = 0 is shown. After receiving this request, the automatic cyclic

59 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

**one DCA.**

<span id="page-58-0"></span>**6.4.2 Sampling mode cyclic**

sampling is not performed anymore by the DCA Remote.

<span id="page-59-0"></span>**Figure 6.20: Cyclic sampling mode in combination with the initial activation state being on. The automatic sampling is activated directly after reception of the add dynamic configuration request and deactivated after the reception of a (de)activation request.**

Vice versa, when the add dynamic configuration request has set (INIT\_ACT) = 0, then the cyclic sampling is deactivated in the beginning and the DCA Remote does not perform regular sampling until an activation request with (ACT) = 1 with the corresponding

60 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

VDP Slot ID is received (c.f. fig. [6.21\)](#page-60-1).

<span id="page-60-1"></span>**Figure 6.21: Cyclic sampling mode in combination with the initial activation state being off. The automatic sampling is started only after the reception of an activation request.**

In case both, (SCYCLIC) and (SCHANGE), are set to '0', no automatic sampling of the data point is performed by the DCA Remote independently of the activation state. The data point is sampled only when a trigger request with the corresponding VDP Slot ID

61 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

<span id="page-60-0"></span>**6.4.3 Sampling mode on request**

is received. See fig. [6.22](#page-61-1) for illustration.

<span id="page-61-1"></span>**Figure 6.22: Sampling mode on-request in terms of the VDP protocol.**

In case a trigger request contains both, a transmission trigger and a sampling trigger, VDP does not require to have the data point samples acquired due to the trigger request in the data message which was triggered to be transmitted. This would be infeasible especially in the case, when the data point samples which were collected on trigger exceed the available buffer size in the remote ECU. Hence, allowing the remote

62 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

ECU to split this in multiple data messages reduces the failure probability.

<span id="page-61-0"></span>**6.4.4 Transmission and sampling on request**

Exemplarily, two scenarios are depicted in fig. [6.23](#page-62-0) and fig. [6.24.](#page-63-1)

<span id="page-62-0"></span>**Figure 6.23: One allowed sequence of transmission trigger execution and sampling trigger execution. Here, transmission of the data message is executed before the sampling**

63 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

**of the data point.**

<span id="page-63-1"></span>**Figure 6.24: Another allowed sequence of transmission trigger execution and sampling trigger execution. Here, transmission of the data message is executed after the sampling**

In case a (DP\_DCFG) has configured (TX\_MODE\_ON\_SAMPLING), the data message shall be sent from the remote ECU as soon as possible after the corresponding

64 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

data point sample was acquired by the DCA remote as illustrated in fig. [6.25.](#page-64-1)

**of the data point.**

<span id="page-63-0"></span>**6.4.5 Transmission on sampling**

<span id="page-64-1"></span>**Figure 6.25: Transmission on sampling dynamic configuration and execution.**

In case a Trigger request with (TX\_TRIG) = 1 is given, the VDP-CM Remote shall send all previously acquired data point samples in a data message to the HPC, the remote

65 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

<span id="page-64-0"></span>**6.4.6 Transmission on request**

ECUs behavior is depicted in figure [6.26.](#page-65-1)

<span id="page-65-1"></span>**Figure 6.26: Transmission on request when no sampling is requested and five data point**

In case an incorrectly serialized control message request is sent, the remote ECU does not answer with a not-acknowledge but with an error message explicitely indicating the

66 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

**samples have been acquired previously.**

The error message is depiced in fig. [6.27.](#page-66-2)

<span id="page-65-0"></span>**6.5 Error messages**

error which occured.

<span id="page-66-2"></span>**Figure 6.27: Error message.**

dVDP shall support the error message with (MT) = 3. For this message, the field (ADD) shall contain the protocol error code (PEC) as specified in [\[FO\\_PRS\\_VDP\\_00006\]](#page-18-0).c

67 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

**Byte 2 - n:** (P\_ERR\_INFO) Additional protocol error information (optional)

<span id="page-66-0"></span>**[FO\_PRS\_VDP\_00120] Error message**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4) dThe error message payload shall contain

**Byte 0 - 1:** (OMH) Original message header

<span id="page-66-1"></span>**[FO\_PRS\_VDP\_00121] ErrorMessagePayload**

*Status:* DRAFT

*Status:* DRAFT

c

<span id="page-67-0"></span>**[FO\_PRS\_VDP\_00122] Original message header (OMH)**

<span id="page-67-2"></span>**[FO\_PRS\_VDP\_00125] Error info duplicated VDP Slot ID**

dIn case that (PEC)=1 or (PEC) > 2, (P\_ERR\_INFO) shall be empty.c

dWhen a control message request shall be responded to with a error message instead of a control message response, the header of this request shall be repeated in (OMH).c

<span id="page-67-1"></span>**[FO\_PRS\_VDP\_00123] Error info unexpected control sequence counter**

dThe field (P\_ERR\_INFO) for (PEC) = 0 shall be of 1 byte length and shall contain

dThe field (P\_ERR\_INFO) for (PEC) = 2 shall contain the duplicated VDP Slot ID in

68 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

**Bit 7-5:** Reserved , and

c

DDLE[uint].c

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

**Bit 4-0:** The expected (CON\_SQ\_CT) .

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

<span id="page-67-3"></span>**[FO\_PRS\_VDP\_00126] ErrorInfoOther**

*Upstream requirements:* [FO\\_RS\\_VDP\\_00010](#page-10-4)

<span id="page-68-0"></span>**7 Configuration parameters**

**Abbreviation**

**Description**

(MTDT) The minimum time which has to pass between two data messages transmitted by the VDP-CM Remote.

(MTST) The minimum time which has to pass between two data point samples

acquired by the DCA Remote.

**Table 7.1: Configuration parameters of the VDP-CM Remote and the DCA Remotes**

69 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

Aim: Prevent (accidental) bus-flooding by VDP data messages.

Aim: Prevent (accidental) blocking of the CPU due to data sampling.

**Parameter Name Parameter**

Minimum Transmission Distance Time

Minimum Sampling Distance Time

<span id="page-69-0"></span>**8 Protocol usage and guidelines**

ECU. This means in particular that

**sion modes**, and that

dependent of the VDP-CM Remote.

We refer the reader to section [6.4](#page-56-0) for control sequences of data collection tasks performed using VDP. Here, it is worth noting, that the assumption of implementation here is that the conceptual split between sampling and transmission is not only reflected in the protocol itself but also in the architectural split of the implementation on the remote

• the **VDP-CM Remote** is implementing the protocol and handling the **transmis-**

• the **DCA Remotes** are not implementing the protocol but only the **sampling modes**. This means in particular, as also illustrated in [6.4,](#page-56-0) that the DCA Remotes hold all sampling relevant information and execute the assignment of sampling in-

70 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

<span id="page-70-0"></span>**A Change history of AUTOSAR traceable items**

**TOSAR Release R24-11**

**Number Heading**

[\[FO\\_PRS\\_VDP\\_-](#page-13-3)

[\[FO\\_PRS\\_VDP\\_-](#page-14-3)

[\[FO\\_PRS\\_VDP\\_-](#page-14-4)

[\[FO\\_PRS\\_VDP\\_-](#page-16-2)

[\[FO\\_PRS\\_VDP\\_-](#page-17-2)

[\[FO\\_PRS\\_VDP\\_-](#page-18-0)

[\[FO\\_PRS\\_VDP\\_-](#page-19-2)

[\[FO\\_PRS\\_VDP\\_-](#page-21-2)

[\[FO\\_PRS\\_VDP\\_-](#page-22-1)

[\[FO\\_PRS\\_VDP\\_-](#page-22-3)

[\[FO\\_PRS\\_VDP\\_-](#page-23-1)

[\[FO\\_PRS\\_VDP\\_-](#page-23-2)

[\[FO\\_PRS\\_VDP\\_-](#page-23-3)

[\[FO\\_PRS\\_VDP\\_-](#page-23-4)

[\[FO\\_PRS\\_VDP\\_-](#page-23-0)

[\[FO\\_PRS\\_VDP\\_-](#page-24-2)

[\[FO\\_PRS\\_VDP\\_-](#page-24-3)

[\[FO\\_PRS\\_VDP\\_-](#page-25-2)

[00001\]](#page-13-3)

[00002\]](#page-14-3)

[00003\]](#page-14-4)

[00004\]](#page-16-2)

[00005\]](#page-17-2)

[00006\]](#page-18-0)

[00007\]](#page-19-2)

[00008\]](#page-21-2)

[00009\]](#page-22-1)

[00010\]](#page-22-3)

[00011\]](#page-23-1)

[00012\]](#page-23-2)

[00013\]](#page-23-3)

[00014\]](#page-23-4)

[00015\]](#page-23-0)

[00016\]](#page-24-2)

[00017\]](#page-24-3)

[00018\]](#page-25-2)

<span id="page-70-2"></span>**A.1.1 Added Specification Items in R24-11**

Endianness

Error codes

Header format

VDP relative timestamp

Protocol error codes

Message types

Acknowledge bit

Generic DCA Remote error

<span id="page-70-1"></span>**A.1 Traceable item history of this document according to AU-**

Dynamic data length encoded uint (DDLE[UINT])

Control message request - header field (ADD)

Control message request - extended header

Control message sequence counter initialization

Control message sequence counter incrementation

Control message sequence counter wrap around

Not-acknowledge control message response payload

5

71 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

The control message sequence counter repeated in the response

Protocol error code - wrong control message sequence counter

Control message sequence counter

4

Generic VDP-CM Remote error

Protocol version request header

Protocol version response payload

Add dynamic configuration request

Add dynamic configuration request header

Extended dynamic configuration request header

Protocol version request

Global null configuration

Transmission mode cyclic flag

Transmission cycle time (TCT)

DCA Remote null configuration

Data point dynamic configuration

Global null configuration payload length

Remove cyclic transmission settings

Data transmission without SecOC

5

72 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

VDP Slot ID not unique error

DCA Remote ID

VDP Slot ID

VDP settings

SecOC Flag

Timestamp resolution

DCA Remote dynamic configuration

**Number Heading**

[\[FO\\_PRS\\_VDP\\_-](#page-25-3)

[\[FO\\_PRS\\_VDP\\_-](#page-20-0)

[\[FO\\_PRS\\_VDP\\_-](#page-20-1)

[\[FO\\_PRS\\_VDP\\_-](#page-21-1)

[\[FO\\_PRS\\_VDP\\_-](#page-35-1)

[\[FO\\_PRS\\_VDP\\_-](#page-36-0)

[\[FO\\_PRS\\_VDP\\_-](#page-46-1)

[\[FO\\_PRS\\_VDP\\_-](#page-36-1)

[\[FO\\_PRS\\_VDP\\_-](#page-36-2)

[\[FO\\_PRS\\_VDP\\_-](#page-36-3)

[\[FO\\_PRS\\_VDP\\_-](#page-37-2)

[\[FO\\_PRS\\_VDP\\_-](#page-17-1)

[\[FO\\_PRS\\_VDP\\_-](#page-47-2)

[\[FO\\_PRS\\_VDP\\_-](#page-37-3)

[\[FO\\_PRS\\_VDP\\_-](#page-16-1)

[\[FO\\_PRS\\_VDP\\_-](#page-46-2)

[\[FO\\_PRS\\_VDP\\_-](#page-45-0)

[\[FO\\_PRS\\_VDP\\_-](#page-38-1)

[\[FO\\_PRS\\_VDP\\_-](#page-38-2)

[\[FO\\_PRS\\_VDP\\_-](#page-39-1)

[\[FO\\_PRS\\_VDP\\_-](#page-39-0)

[\[FO\\_PRS\\_VDP\\_-](#page-39-2)

[00019\]](#page-25-3)

[00020\]](#page-20-0)

[00021\]](#page-20-1)

[00023\]](#page-21-1)

[00024\]](#page-35-1)

[00025\]](#page-36-0)

[00026\]](#page-46-1)

[00027\]](#page-36-1)

[00028\]](#page-36-2)

[00029\]](#page-36-3)

[00030\]](#page-37-2)

[00031\]](#page-17-1)

[00032\]](#page-47-2)

[00035\]](#page-37-3)

[00036\]](#page-16-1)

[00037\]](#page-46-2)

[00038\]](#page-45-0)

[00039\]](#page-38-1)

[00041\]](#page-38-2)

[00042\]](#page-39-1)

[00043\]](#page-39-0)

[00044\]](#page-39-2)

4

Data transmission without SecOC always supported

Data transmission with SecOC not supported error

Control message response - extended header

Persistency of data point dynamic configurations

Persistency storage limit reached

Transmission mode on sampling

Initial acitvation state - active

Initial activation state - inactive

Sampling mode on.change

Sampling mode on-change is not supported

Sampling mode cyclic is not supported

Length of DCA\_REM\_DP\_DCFG

Encoding of DCA\_REM\_DP\_DCFG\_LEN

Invalid length of DCA\_REM\_DP\_DCFG error

Activation request service specific flags

Activation/deactivation flag

Add dynamic configuration response error codes

5

73 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

Sampling mode cyclic and sampling cycle time

Collection settings

Sampling cycle time

Sampling mode cyclic

Message types

**Number Heading**

[\[FO\\_PRS\\_VDP\\_-](#page-39-3)

[\[FO\\_PRS\\_VDP\\_-](#page-40-0)

[\[FO\\_PRS\\_VDP\\_-](#page-22-2)

[\[FO\\_PRS\\_VDP\\_-](#page-34-2)

[\[FO\\_PRS\\_VDP\\_-](#page-40-1)

[\[FO\\_PRS\\_VDP\\_-](#page-40-2)

[\[FO\\_PRS\\_VDP\\_-](#page-40-3)

[\[FO\\_PRS\\_VDP\\_-](#page-41-1)

[\[FO\\_PRS\\_VDP\\_-](#page-41-2)

[\[FO\\_PRS\\_VDP\\_-](#page-41-3)

[\[FO\\_PRS\\_VDP\\_-](#page-41-4)

[\[FO\\_PRS\\_VDP\\_-](#page-41-5)

[\[FO\\_PRS\\_VDP\\_-](#page-42-0)

[\[FO\\_PRS\\_VDP\\_-](#page-42-1)

[\[FO\\_PRS\\_VDP\\_-](#page-42-2)

[\[FO\\_PRS\\_VDP\\_-](#page-42-3)

[\[FO\\_PRS\\_VDP\\_-](#page-42-4)

[\[FO\\_PRS\\_VDP\\_-](#page-42-5)

[\[FO\\_PRS\\_VDP\\_-](#page-43-0)

[\[FO\\_PRS\\_VDP\\_-](#page-48-1)

[\[FO\\_PRS\\_VDP\\_-](#page-50-0)

[\[FO\\_PRS\\_VDP\\_-](#page-50-1)

[00045\]](#page-39-3)

[00046\]](#page-40-0)

[00047\]](#page-22-2)

[00048\]](#page-34-2)

[00051\]](#page-40-1)

[00052\]](#page-40-2)

[00053\]](#page-40-3)

[00054\]](#page-41-1)

[00055\]](#page-41-2)

[00056\]](#page-41-3)

[00057\]](#page-41-4)

[00058\]](#page-41-5)

[00059\]](#page-42-0)

[00060\]](#page-42-1)

[00061\]](#page-42-2)

[00062\]](#page-42-3)

[00063\]](#page-42-4)

[00064\]](#page-42-5)

[00065\]](#page-43-0)

[00066\]](#page-48-1)

[00067\]](#page-50-0)

[00068\]](#page-50-1)

4

No VDP Slot ID given in the activation request payload

Activation request handling - ignore duplicated VDP Slot ID

Activation request handling - partially erroneous request

DCA Remote null configuration execution

Activation request handling - activation

Activation response

Activation response header

Activation response acknowledge

Activation response error codes

Trigger request header flags

Transmission trigger

Trigger sampling

Trigger response

No trigger error

Trigger response header

Trigger response error codes

Trigger response acknowledge payload

5

74 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

Trigger request payload

Activation response acknowledge payload

Activation response not-acknowledge payload

Trigger request - ignore duplicated VDP Slot IDs

Activation request handling - deactivations

**Number Heading**

[\[FO\\_PRS\\_VDP\\_-](#page-47-3)

[\[FO\\_PRS\\_VDP\\_-](#page-51-0)

[\[FO\\_PRS\\_VDP\\_-](#page-51-1)

[\[FO\\_PRS\\_VDP\\_-](#page-51-2)

[\[FO\\_PRS\\_VDP\\_-](#page-51-3)

[\[FO\\_PRS\\_VDP\\_-](#page-51-4)

[\[FO\\_PRS\\_VDP\\_-](#page-52-0)

[\[FO\\_PRS\\_VDP\\_-](#page-52-1)

[\[FO\\_PRS\\_VDP\\_-](#page-52-2)

[\[FO\\_PRS\\_VDP\\_-](#page-52-3)

[\[FO\\_PRS\\_VDP\\_-](#page-52-4)

[\[FO\\_PRS\\_VDP\\_-](#page-52-5)

[\[FO\\_PRS\\_VDP\\_-](#page-53-1)

[\[FO\\_PRS\\_VDP\\_-](#page-54-0)

[\[FO\\_PRS\\_VDP\\_-](#page-54-1)

[\[FO\\_PRS\\_VDP\\_-](#page-54-2)

[\[FO\\_PRS\\_VDP\\_-](#page-54-3)

[\[FO\\_PRS\\_VDP\\_-](#page-55-0)

[\[FO\\_PRS\\_VDP\\_-](#page-55-1)

[\[FO\\_PRS\\_VDP\\_-](#page-55-2)

[\[FO\\_PRS\\_VDP\\_-](#page-55-3)

[\[FO\\_PRS\\_VDP\\_-](#page-56-1)

[00069\]](#page-47-3)

[00070\]](#page-51-0)

[00071\]](#page-51-1)

[00072\]](#page-51-2)

[00073\]](#page-51-3)

[00074\]](#page-51-4)

[00075\]](#page-52-0)

[00076\]](#page-52-1)

[00077\]](#page-52-2)

[00078\]](#page-52-3)

[00079\]](#page-52-4)

[00080\]](#page-52-5)

[00081\]](#page-53-1)

[00082\]](#page-54-0)

[00083\]](#page-54-1)

[00084\]](#page-54-2)

[00085\]](#page-54-3)

[00086\]](#page-55-0)

[00087\]](#page-55-1)

[00088\]](#page-55-2)

[00089\]](#page-55-3)

[00090\]](#page-56-1)

4

**Number Heading**

Data message

Data message header

Sequence counter initialization

Sequence counter increment

Data message payload

Data point information

Relative timestamp

Data length encoding

Length of data

Data length maximum length

Asynchronous error information

Error information (ERR\_INFO)

Generic DCA Remote error

Data point sampling error

Data source error

Data loss error

Error information length (ERR\_LEN)

Allowed error codes for asynchronous errors

5

75 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

Data point sample information

Sequence counter wrap around

Reference timestamp per data message

VDP Slot IDs are used in data messages

[\[FO\\_PRS\\_VDP\\_-](#page-27-0)

[\[FO\\_PRS\\_VDP\\_-](#page-27-1)

[\[FO\\_PRS\\_VDP\\_-](#page-27-2)

[\[FO\\_PRS\\_VDP\\_-](#page-27-3)

[\[FO\\_PRS\\_VDP\\_-](#page-28-3)

[\[FO\\_PRS\\_VDP\\_-](#page-28-0)

[\[FO\\_PRS\\_VDP\\_-](#page-28-1)

[\[FO\\_PRS\\_VDP\\_-](#page-28-2)

[\[FO\\_PRS\\_VDP\\_-](#page-29-2)

[\[FO\\_PRS\\_VDP\\_-](#page-29-1)

[\[FO\\_PRS\\_VDP\\_-](#page-29-3)

[\[FO\\_PRS\\_VDP\\_-](#page-29-4)

[\[FO\\_PRS\\_VDP\\_-](#page-29-5)

[\[FO\\_PRS\\_VDP\\_-](#page-30-1)

[\[FO\\_PRS\\_VDP\\_-](#page-30-2)

[\[FO\\_PRS\\_VDP\\_-](#page-30-3)

[\[FO\\_PRS\\_VDP\\_-](#page-30-4)

[\[FO\\_PRS\\_VDP\\_-](#page-30-5)

[\[FO\\_PRS\\_VDP\\_-](#page-31-0)

[\[FO\\_PRS\\_VDP\\_-](#page-31-1)

[\[FO\\_PRS\\_VDP\\_-](#page-31-2)

[\[FO\\_PRS\\_VDP\\_-](#page-32-0)

[00091\]](#page-27-0)

[00092\]](#page-27-1)

[00093\]](#page-27-2)

[00094\]](#page-27-3)

[00095\]](#page-28-3)

[00096\]](#page-28-0)

[00097\]](#page-28-1)

[00098\]](#page-28-2)

[00099\]](#page-29-2)

[00100\]](#page-29-1)

[00101\]](#page-29-3)

[00102\]](#page-29-4)

[00103\]](#page-29-5)

[00104\]](#page-30-1)

[00105\]](#page-30-2)

[00106\]](#page-30-3)

[00107\]](#page-30-4)

[00108\]](#page-30-5)

[00109\]](#page-31-0)

[00110\]](#page-31-1)

[00111\]](#page-31-2)

[00112\]](#page-32-0)

4

Error Code 0x40-0x6F

Timestamp encoding error

Trigger response before data message

Error ID 0x70

Timebase error

Sample too long

Data buffer full

Error message

ErrorInfoOther

ErrorMessagePayload

Original message header (OMH)

Error info duplicated VDP Slot ID

Invalid length DCA\_REM\_DP\_DCFG

Duplicated DCA\_REM\_DP\_DCFG

Data point limit reached

DCA Remote ID unknown

VDP Slot ID out of range

VDP Slot ID already in use

Triggering failed

Unknown VDP Slot ID

DCA Remote inconsistency error

5

76 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

Error info unexpected control sequence counter

**Number Heading**

[\[FO\\_PRS\\_VDP\\_-](#page-32-1)

[\[FO\\_PRS\\_VDP\\_-](#page-32-2)

[\[FO\\_PRS\\_VDP\\_-](#page-32-3)

[\[FO\\_PRS\\_VDP\\_-](#page-33-0)

[\[FO\\_PRS\\_VDP\\_-](#page-33-1)

[\[FO\\_PRS\\_VDP\\_-](#page-33-2)

[\[FO\\_PRS\\_VDP\\_-](#page-55-4)

[\[FO\\_PRS\\_VDP\\_-](#page-66-0)

[\[FO\\_PRS\\_VDP\\_-](#page-66-1)

[\[FO\\_PRS\\_VDP\\_-](#page-67-0)

[\[FO\\_PRS\\_VDP\\_-](#page-67-1)

[\[FO\\_PRS\\_VDP\\_-](#page-67-2)

[\[FO\\_PRS\\_VDP\\_-](#page-67-3)

[\[FO\\_PRS\\_VDP\\_-](#page-43-1)

[\[FO\\_PRS\\_VDP\\_-](#page-43-2)

[\[FO\\_PRS\\_VDP\\_-](#page-43-3)

[\[FO\\_PRS\\_VDP\\_-](#page-49-1)

[\[FO\\_PRS\\_VDP\\_-](#page-25-0)

[\[FO\\_PRS\\_VDP\\_-](#page-43-4)

[\[FO\\_PRS\\_VDP\\_-](#page-25-4)

[\[FO\\_PRS\\_VDP\\_-](#page-56-2)

[\[FO\\_PRS\\_VDP\\_-](#page-25-1)

[00113\]](#page-32-1)

[00114\]](#page-32-2)

[00115\]](#page-32-3)

[00116\]](#page-33-0)

[00117\]](#page-33-1)

[00118\]](#page-33-2)

[00119\]](#page-55-4)

[00120\]](#page-66-0)

[00121\]](#page-66-1)

[00122\]](#page-67-0)

[00123\]](#page-67-1)

[00125\]](#page-67-2)

[00126\]](#page-67-3)

[00127\]](#page-43-1)

[00128\]](#page-43-2)

[00129\]](#page-43-3)

[00130\]](#page-49-1)

[00131\]](#page-25-0)

[00132\]](#page-43-4)

[00133\]](#page-25-4)

[00134\]](#page-56-2)

[00135\]](#page-25-1)

4

Remove dynamic configuration incorrect number of bytes

Invalid length of (DP\_DCFG)

Global null configuration invalid options

Remove VDP Slot ID - no payload

Transmission cycle time already in use

Remove dynamic configuration request header

Remove dynamic configuration response error codes

**Table A.1: Added Specification Items in R24-11**

**Table A.2: Added Constraints in R24-11**

77 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

Reserved bits

Remove VDP Slot ID

<span id="page-76-0"></span>**A.1.2 Changed Specification Items in R24-11**

<span id="page-76-1"></span>**A.1.3 Deleted Specification Items in R24-11**

VDP maximum message size

<span id="page-76-2"></span>**A.1.4 Added Constraints in R24-11**

**Number Heading**

[\[FO\\_PRS\\_-](#page-13-2) [VDP\\_-](#page-13-2) [CONSTR\\_-](#page-13-2) [00001\]](#page-13-2)

**Number Heading**

[\[FO\\_PRS\\_VDP\\_-](#page-38-3)

[\[FO\\_PRS\\_VDP\\_-](#page-13-4)

[\[FO\\_PRS\\_VDP\\_-](#page-46-3)

[\[FO\\_PRS\\_VDP\\_-](#page-46-4)

[\[FO\\_PRS\\_VDP\\_-](#page-45-1)

[\[FO\\_PRS\\_VDP\\_-](#page-47-4)

[\[FO\\_PRS\\_VDP\\_-](#page-47-5)

[\[FO\\_PRS\\_VDP\\_-](#page-49-2)

[\[FO\\_PRS\\_VDP\\_-](#page-36-4)

[00137\]](#page-38-3)

[00138\]](#page-13-4)

[00139\]](#page-46-3)

[00140\]](#page-46-4)

[00141\]](#page-45-1)

[00142\]](#page-47-4)

[00143\]](#page-47-5)

[00144\]](#page-49-2)

[00145\]](#page-36-4)

none

none

<span id="page-77-0"></span>**A.1.5 Changed Constraints in R24-11**

<span id="page-77-1"></span>**A.1.6 Deleted Constraints in R24-11**

78 of 78 Document ID 1119: AUTOSAR\_FO\_PRS\_VDP

none

none