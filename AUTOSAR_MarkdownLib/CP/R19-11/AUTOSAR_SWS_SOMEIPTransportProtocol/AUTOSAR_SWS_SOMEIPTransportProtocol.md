**Document Title** Specification on SOME/IP

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 809

Transport Protocol

Editorial changes

 Minor corrections Editorial changes

Editorial changes

Initial Release

Final to published

successful reception

Changed Document Status from

Clarification of timeout to monitor

1 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

2 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module SOME/IP TP.

SOME/IP segments.

This specification specifies the functionality, API and the configuration of the

The task of the SOME/IP TP module is to segment SOME/IP packets, which do not fit into one single UDP packet. On the reception side, it re-assembles the received

5 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

<span id="page-5-0"></span>**2 Acronyms and abbreviations**

*Description:*

SOME/IP Scalable service-Oriented MiddlewarE over IP

*Abbreviation / Acronym:*

6 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

<span id="page-6-1"></span><span id="page-6-0"></span>**3 Related documentation**

[1] AUTOSAR Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_RS\_SOMEIPProtocol.pdf

AUTOSAR\_SWS\_PDURouter.pdf

**3.3 Related specification**

[5] AUTOSAR SOME/IP Protocol Specification AUTOSAR\_PRS\_SOMEIPProtocol.pdf

<span id="page-6-2"></span>**3.2 Related standards and norms**

<span id="page-6-3"></span>[7] IEC 7498-1 The Basic Model, IEC Norm, 1994

required specification for SOME/IP TP module.

General[\)\[3\]](#page-6-4) which is also valid for the SOME/IP TP module.

[4] AUTOSAR Requirements on SOME/IP Protocol

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] AUTOSAR General Requirements on Basic Software Modules

<span id="page-6-4"></span>[3] AUTOSAR General Specification for Basic Software Modules

**3.1 Input documents**

[6] AUTOSAR PDU Router

7 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software (SWS BSW

Thus, the specification SWS BSW General [\[3\]s](#page-6-4)hall be considered as additional and

<span id="page-7-1"></span><span id="page-7-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

This module is applicable for SOME/IP communication.

The SOME/IP TP is a simple protocol to segment SOME/IP messages. It does not implement retry mechanism nor does it reordering of received SOME/IP segments.

These limitations are intended to spare runtime and memory resources on receiver

The rational for these limitations is the typical use-case which is "streaming" of large

side. Nonetheless, this is a deviation from the AUTOSAR SOME/IP Protocol

Specification (PRS\_SOMEIP\_00747 to PRS\_SOMEIP\_00754).

**4.1 Limitations**

<span id="page-7-2"></span>SOME/IP messages.

8 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

<span id="page-8-0"></span>**5 Dependencies to other modules**

**5.2 AUTOSAR Default Error Tracer**

access to the error hook of the Default Error Tracer.

The SOME/IP TP module uses the PduR for both directions, the transmission path,

In order to be able to report development errors, the SOME/IP TP module has to have

<span id="page-8-1"></span>**5.1 AUTOSAR PDU Router**

<span id="page-8-2"></span>and the reception path.

9 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

SWS\_SomeIpTp\_00001, SWS\_SomeIpTp\_00002, SWS\_SomeIpTp\_00004, SWS\_SomeIpTp\_00005, SWS\_SomeIpTp\_00006, SWS\_SomeIpTp\_00008, SWS\_SomeIpTp\_00010, SWS\_SomeIpTp\_00011, SWS\_SomeIpTp\_00012, SWS\_SomeIpTp\_00013, SWS\_SomeIpTp\_00014, SWS\_SomeIpTp\_00015, SWS\_SomeIpTp\_00016, SWS\_SomeIpTp\_00017, SWS\_SomeIpTp\_00018, SWS\_SomeIpTp\_00019, SWS\_SomeIpTp\_00020, SWS\_SomeIpTp\_00021, SWS\_SomeIpTp\_00022, SWS\_SomeIpTp\_00023, SWS\_SomeIpTp\_00024, SWS\_SomeIpTp\_00025, SWS\_SomeIpTp\_00026, SWS\_SomeIpTp\_00027, SWS\_SomeIpTp\_00028, SWS\_SomeIpTp\_00029, SWS\_SomeIpTp\_00032, SWS\_SomeIpTp\_00033, SWS\_SomeIpTp\_00034, SWS\_SomeIpTp\_00035, SWS\_SomeIpTp\_00036, SWS\_SomeIpTp\_00037, SWS\_SomeIpTp\_00038, SWS\_SomeIpTp\_00039, SWS\_SomeIpTp\_00040, SWS\_SomeIpTp\_00041, SWS\_SomeIpTp\_00042, SWS\_SomeIpTp\_00045, SWS\_SomeIpTp\_00048, SWS\_SomeIpTp\_00049, SWS\_SomeIpTp\_00050, SWS\_SomeIpTp\_00051, SWS\_SomeIpTp\_00054, SWS\_SomeIpTp\_00062, SWS\_SomeIpTp\_00063, SWS\_SomeIpTp\_00064

SWS\_SomeIpTp\_00001, SWS\_SomeIpTp\_00002, SWS\_SomeIpTp\_00003, SWS\_SomeIpTp\_00004, SWS\_SomeIpTp\_00005, SWS\_SomeIpTp\_00006

SWS\_SomeIpTp\_00006, SWS\_SomeIpTp\_00009, SWS\_SomeIpTp\_00010, SWS\_SomeIpTp\_00011, SWS\_SomeIpTp\_00012, SWS\_SomeIpTp\_00013, SWS\_SomeIpTp\_00014, SWS\_SomeIpTp\_00015,

SWS\_SomeIpTp\_00002, SWS\_SomeIpTp\_00004, SWS\_SomeIpTp\_00005, SWS\_SomeIpTp\_00009, SWS\_SomeIpTp\_00012, SWS\_SomeIpTp\_00035, SWS\_SomeIpTp\_00042, SWS\_SomeIpTp\_00048, SWS\_SomeIpTp\_00063, SWS\_SomeIpTp\_00064

SWS\_SomeIpTp\_00024, SWS\_SomeIpTp\_00025, SWS\_SomeIpTp\_00041, SWS\_SomeIpTp\_00050,

SWS\_SomeIpTp\_00058, SWS\_SomeIpTp\_00069

SWS\_SomeIpTp\_00026

SWS\_SomeIpTp\_00051

SWS\_SomeIpTp\_00043

<span id="page-9-0"></span>**6 Requirements traceability**

RS\_SOMEIP\_00010 SOME/IP protocol shall

RS\_SOMEIP\_00011 SOME/IP protocol shall

RS\_SOMEIP\_00027 SOME/IP protocol shall

RS\_SOMEIP\_00051 SOME/IP protocol shall

SRS\_BSW\_00301 All AUTOSAR Basic

SRS\_BSW\_00373 The main processing

of messages

of large data

information

convention

function of each

support messages of different lengths

define the header layout

provide support for segmented transmission

Software Modules shall only import the necessary

AUTOSAR Basic Software Module shall be named according the defined

**Requirement Description Satisfied by**

support different transport protocols underneath

10 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

SRS\_BSW\_00384 The Basic Software SWS\_SomeIpTp\_00060, SWS\_SomeIpTp\_00061

RS\_SOMEIP\_00738 - SWS\_SomeIpTp\_00019, SWS\_SomeIpTp\_00023,

SWS\_SomeIpTp\_00044, SWS\_SomeIpTp\_00046

SWS\_SomeIpTp\_00044, SWS\_SomeIpTp\_00046

SWS\_SomeIpTp\_00058, SWS\_SomeIpTp\_00059, SWS\_SomeIpTp\_00069, SWS\_SomeIpTp\_00070

Module specifications shall specify at least in the description which other modules they require

provide a function to read out the version information of a dedicated module

Software Modules shall apply a naming rule for enabling/disabling the existence of the API

description template shall provide means to model the defined trigger conditions of schedulable

implementation

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00411 All AUTOSAR Basic

SRS\_BSW\_00425 The BSW module

objects

11 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

<span id="page-11-0"></span>**7 Functional specification**

transmission and the reception path.

SOME/IP segments.

The task of the SOME/IP TP module is to segment SOME/IP packets, which do not fit into one single UDP packet. On the reception side, it assembles the received

The SOME/IP TP module interacts with the PDU Router for both directions, the

**Figure 2 – Location of the SOME/IP TP module**

12 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

<span id="page-12-0"></span>**7.1 Overview of the SOME/IP header**

of SOME/IP messages.

<span id="page-12-1"></span>present if the TP-Flag is set to '1'.

Name

**7.1.1 Message Type Field**

chapters.

This chapter describe the relevant parts of the SOME/IP header for the segmentation

The Message Type field of the SOME/IP header contains a bit, which marks the SOME/IP PDU as a segment of an original SOME/IP message. Every segmented SOME/IP message adds SOME/IP TP specific fields to the SOME/IP header.

These fields contain control information for the segmentation and the reassembly of original, large SOME/IP messages. How they are used is described in the following

13 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

**Figure 4 – Location of the TP-Flag**

*ignore*

**Figure 3 –SOME/IP TP header**

The Message Type Field contains the TP-Flag, which marks this SOME/IP message

bit offset 16 17 18 19 20 21 22 23 Value x x **0/1** x x x x x

TP-Flag

Message Type [8 bit]

*ignore*

*ignore*

*ignore*

*ignore*

as a SOME/IP segment of an original SOME/IP message.

*ignore*

*ignore*

**Note:** The Offset Field, the Reserved bits and the More Segment Flag are only

The Offset Field [28 bits] is located right after the Return Code field. It starts at bit offset 0, and ends at bit offset 27. The contained value increases after every transmitted/received segment according to the payload length of the previous

The **Offset Field** contains the **Offset Value** in units of 16 bytes. (E.g.: If the Offset Field is set to 92, 1472 Payload bytes have been transmitted so far.) These two

**Note:** The payload length provided in the Offset Field does not include the bytes

The Reserved Field [3 bits] follows the Offset Field. It starts at bit offset 28 and ends

The More Segments Flag [1 bit] indicates whether another segmented SOME/IP

<span id="page-13-0"></span>**7.1.2 Offset Field**

<span id="page-13-1"></span>**7.1.3 Reserved Field**

<span id="page-13-2"></span>**7.1.4 More Segments Flag**

PDU will follow.

transmitted/received SOME/IP segment.

which are needed for the SOME/IP header.

different terms are used in the remainder of this document.

at bit offset 30. These three bits are reserved and set to 0.

14 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

An original SOME/IP message of 5571 bytes payload has to be transmitted. The Length field of this original SOME/IP message is set to 8 + 5571 bytes.

**Figure 5 – Example: Header of Original SOME/IP message**

This original SOME/IP message will now be segmented into 5 consecutive SOME/IP

segments. Every payload of these segments carries at most 1392 bytes in this

For these segments, the SOME/IP TP module adds additional TP fields (marked red). The Length field of the SOME/IP carries the overall length of the SOME/IP segment including 8 bytes for the Request ID, Protocol Version, Interface Version, Message Type and Return Code. Because of the added TP fields (4 bytes), this

The following figure provides an overview of the relevant SOME/IP header settings

Length (Bytes) Message Type [TP-Flag] Offset Value More Segment Flag

Length information is extended by 4 additional SOME/IP TP bytes.

st segment 8 + 4 + 1392 = 1404 TP-Flag = '1' 0 1

nd segment 8 + 4 + 1392 = 1404 TP-Flag = '1' 87 1

rd segment 8 + 4 + 1392 = 1404 TP-Flag = '1' 174 1

th segment 8 + 4 + 1392 = 1404 TP-Flag = '1' 261 1

th segment 8 + 4 + 312 = 324 TP-Flag = '1' 348 0

<span id="page-14-0"></span>**7.1.5 Example**

example.

1

2

3

4

5

for every SOME/IP segment:

15 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

**Figure 6 – Example: Overview of relevant SOME/IP TP headers**

**Note:**Please be aware that the value provided within the Offset Field is given in units

of 16 bytes, i.e.: The Offset Value of 87 correspond to 1392 bytes Payload.

The complete SOME/IP headers of the SOME/IP segments message will look like

The first 4 segments contain 1392 Payload bytes each with "More Segments

**Figure 7 – Example: Header of the SOME/IP segments**

 The last segment (i.e. #5) contains the remaining 312 Payload bytes of the original 5880 bytes payload. This last segment is marked with "More

this in detail:

Flag" set to '1':

Segments flag" set to '0'.

16 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

**Figure 8 – Example: Header of the last SOME/IP segment**

<span id="page-16-0"></span>**7.2 Segmentation of SOME/IP messages (TX Path)**

<span id="page-16-1"></span>segment SOME/IP messages.

**[SWS\_SomeIpTp\_00001]**⌈

going to be transmitted.

**[SWS\_SomeIpTp\_00002]**⌈

allowed segmentation size.

**[SWS\_SomeIpTp\_00003]**⌈

**[SWS\_SomeIpTp\_00004]**⌈

**[SWS\_SomeIpTp\_00005]**⌈

**[SWS\_SomeIpTp\_00006]**⌈

multiple of 16 bytes.

⌋ (RS\_SOMEIP\_00011)

call.

**Note:**

**7.2.1 Size of SOME/IP segments**

⌋ (RS\_SOMEIP\_00010, RS\_SOMEIP\_00011)

The following chapter describe the necessary activities of the SOME/IP TP module to

The SOME/IP TP module shall remember the PDU length separately for every PDU ID which is passed by the PduInfoPtr parameter of the SomeIpTp\_Transmit()

The SOME/IP TP module needs this information to calculate the payload size, the Offset Value, and the More Segments Flag for the SOME/IP segments which are

**Note:** This means that the SOME/IP TP module shall try to always use the maximum

The size of every segmented SOME/IP message shall consist of the sum of 12 bytes

The SOME/IP TP module shall derive the maximum possible size of the segmented

The SOME/IP TP module shall generate segmented SOME/IP PDUs not larger than

Every payload of a segmented SOME/IP message except the last one has to be a

The amount of generated SOME/IP segments shall be as little as possible.

⌋ (RS\_SOMEIP\_00011, RS\_SOMEIP\_00010, RS\_SOMEIP\_00051)

SOME/IP PDUs using the parameter SomeIpTpTxNPduRef.

the size derived from the parameter SomeIpTpTxNPduRef.

⌋ (RS\_SOMEIP\_00011, RS\_SOMEIP\_00010, RS\_SOMEIP\_00051)

⌋ (RS\_SOMEIP\_00011, RS\_SOMEIP\_00010, RS\_SOMEIP\_00051)

⌋ (RS\_SOMEIP\_00011, RS\_SOMEIP\_00010, RS\_SOMEIP\_00027)

of SOME/IP header, and the Payload bytes itself.

17 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

The last segment may consist of an odd payload or a payload which is not dividable by 16. The amount of the contained payload bytes are written into the Length field of

The SOME/IP TP module shall buffer the pointer to the Meta-data for every PDU ID

separately which is passed by the PduInfoPtr parameter of the API

SomeIpTp\_Transmit(), and forward this information when PduR\_SomeIpTpTransmit() is called for each segment.

**Note:**

⌋ ()

the SOME/IP header.

**[SWS\_SomeIpTp\_00007]**⌈

18 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

Every generated SOME/IP header for each SOME/IP segment is set to the following

 Request ID [32 bit] –derived value, see SWS\_SomeIpTp\_00007 Protocol Version [8 bit] – derived value, see SWS\_SomeIpTp\_00007 Interface Version [8 bit] – derived value, see SWS\_SomeIpTp\_00007 Message Type [8 bit] – calculated value, see SWS\_SomeIpTp\_00008 Return Code [8 bit] – derived value, see SWS\_SomeIpTp\_00007

 Offset [28 bit] – calculated value, see SWS\_SomeIpTp\_00011 Reserved bits [3 bit] – statically set to '000', see SWS\_SomeIpTp\_00012 More Segment Flag [1 bit] – calculated value, see SWS\_SomeIpTp\_00013

The SOME/IP TP module shall store the Request ID, Protocol Version, Interface Version, Message Type, and the Return Code of the SOME/IP header for every PDU ID separately which is returned by the first call of PduR\_SomeIpTpCopyTxData()

The SOME/IP header is contained in the first 8 bytes of the total length of the original

If the provided SDU fits into one single PDU, the provided SOME/IP header shall be

If the provided SDU does not fit into one single SOME/IP PDU, the SOME/IP TP module shall set the TP-Flag of the Message Type to '1' for every SOME/IP segment

All the other bits contained in the Message Type field shall stay untouched.

<span id="page-18-0"></span>**7.2.2 Header of SOME/IP segments**

**[SWS\_SomeIpTp\_00008]**⌈

⌋ (RS\_SOMEIP\_00010)

SomeIpTp\_Transmit().

**[SWS\_SomeIpTp\_00009]**⌈

used with no modification.

**[SWS\_SomeIpTp\_00010]**⌈

the bus.

**Note:**

The following fields are received by the upper layer:

The following fields are added by the SOME/IP TP module:

triggered by the API call SomeIpTp\_Transmit().

which is going to be sent on the bus via the PduR.

⌋ (RS\_SOMEIP\_00027, RS\_SOMEIP\_00051)

⌋ (RS\_SOMEIP\_00010, RS\_SOMEIP\_00027)

SOME/IP PDU. The total length is provided via the API call

values:

19 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

The SOME/IP TP module shall create and attach the Offset Field, the Reserved bits, and the More Segment Flag to every SOME/IP segment which is going to be sent on

**[SWS\_SomeIpTp\_00011]**⌈

**[SWS\_SomeIpTp\_00012]**⌈

**[SWS\_SomeIpTp\_00013]**⌈

**[SWS\_SomeIpTp\_00014]**⌈

**[SWS\_SomeIpTp\_00015]**⌈

SOME/IP segment.

segment.

and shall be ignored by the receiver. ⌋ (RS\_SOMEIP\_00010, RS\_SOMEIP\_00027)

⌋ (RS\_SOMEIP\_00010, RS\_SOMEIP\_00027)

⌋ (RS\_SOMEIP\_00010, RS\_SOMEIP\_00027)

⌋ (RS\_SOMEIP\_00010, RS\_SOMEIP\_00027)

The Offset Field of the first SOME/IP segment shall be set to '0'.

transmitted by the previous SOME/IP segment divided by 16. ⌋ (RS\_SOMEIP\_00010, RS\_SOMEIP\_00027, RS\_SOMEIP\_00051)

The SOME/IP TP module shall increase the value of the Offset Field for every

successfully transmitted SOME/IP segment by the amount of bytes which have been

The SOME/IP TP module shall set the Reserved bits statically to '000' by the sender

The SOME/IP TP module shall set the More Segment Flag to '1' except for the last

The SOME/IP TP module shall set the More Segment Flag to '0' for the last SOME/IP

20 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

<span id="page-20-0"></span>**7.2.3 Sending of SOME/IP segments**

(see SomeIpTpTxNPduRef).

for an ongoing segmentation for the provided PDU ID.

Remember the provided PDU length (provided PduInfoPtr).

calculated PDU size and set the SduDataPtr to NULL\_PTR.

evaluating the availableDataPtr, provided by the API

If the API SomeIpTp\_Transmit() is called, the SOME/IP TP module shall check

If the API SomeIpTp\_Transmit()is called while no segmentation is ongoing for this PDU ID, the SOME/IP TP module shall perform the following steps in the following

Derive the PDU ID which shall be used for every segmented SOME/IP PDU

Calculate the size of the SOME/IP for the first segment (considering header and

Call the API PduR\_SomeIpTpTransmit() using the derived PDU ID and the

When the API SomeIpTp\_TriggerTransmit() is called, create the header for the

To calculate the possible maximum size for all consecutive SOME/IP TP segments, the SOME/IP TP module shall consider the available buffer size of the upper layer by

I.e.:The payload size of the next SOME/IP TP segment needs to be smaller or equal

to the available buffer, AND dividable by 16 for all segments but for the last.

The SOME/IP TP module shall debounce subsequent calls of the API PduR\_SomeIpTpTransmit()for the same PDU ID,using the parameter

the subsequent call of the API PduR\_SomeIpTpTransmit().

SOME/IP segment and call the API PduR\_SomeIpTpCopyTxData()using the calculated payload for this segment, and set the parameter retry to NULL\_PTR.

**[SWS\_SomeIpTp\_00016]**⌈

**[SWS\_SomeIpTp\_00017]**⌈

⌋ (RS\_SOMEIP\_00010)

payload)

⌋ (RS\_SOMEIP\_00010)

⌋ (RS\_SOMEIP\_00010)

**[SWS\_SomeIpTp\_00019]**⌈

**[SWS\_SomeIpTp\_00020]**⌈

⌋ (RS\_SOMEIP\_00010)

PduR\_SomeIpTpCopyTxData().

SomeIpTpNPduSeparationTime.

⌋ (RS\_SOMEIP\_00010, RS\_SOMEIP\_00738)

**[SWS\_SomeIpTp\_00018]**⌈

order:

21 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

It defines the time span between the call of SomeIpTp\_TxConfirmation(), and

If the last SOME/IP segment of the original SOME/IP PDU has been transmitted successfully (i.e. the call of SomeIpTp\_TxConfirmation()with parameter success equals TRUE occurred for the last call of PduR\_SomeIpTpCopyTxData()), the

With the call of PduR\_SomeIpTpTxConfirmation(), the segmentation process is

Call the API PduR\_SomeIpTpTxConfirmation().

**[SWS\_SomeIpTp\_00021]**⌈

SOME/IP TP module shall

⌋ (RS\_SOMEIP\_00010)

**Note:**

finished.

22 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

<span id="page-22-0"></span>**7.2.4 Interruption of the disassembly process**

If the API SomeIpTp\_Transmit() is called with a PDU ID which is currently used

The API PduR\_SomeIpTpTxConfirmation()with result set to E\_NOT\_OK

The API Det\_ReportRuntimeError() shall be called with the runtime error

If the API SomeIpTp\_TxConfirmation() is called with parameter success set to

The API Det\_ReportRuntimeError() shall be called with the runtime error

If the availableDataPtr, provided by the API PduR\_SomeIpTpCopyTxData() is smaller than 16 bytes, or smaller than required for the last SOME/IP TP segment,

The API Det\_ReportRuntimeError() shall be called with the runtime error

The API PduR\_SomeIpTpTxConfirmation()with result set to

The ongoing disassembly process for this PDU ID shall be canceled.

code SOMEIPTP\_E\_DISASSEMBLY\_INTERRUPT.

The disassembly process for this PDU ID shall be canceled.

code SOMEIPTP\_E\_DISASSEMBLY\_INTERRUPT.

The disassembly process for this PDU ID shall be canceled.

code SOMEIPTP\_E\_DISASSEMBLY\_INTERRUPT.

If an API PduR\_SomeIpTpCopyTxData()returns something else than

The disassembly process for this PDU ID shall be canceled.

code SOMEIPTP\_E\_DISASSEMBLY\_INTERRUPT.

The API PduR\_SomeIpTpTxConfirmation()with result set to

The API PduR\_SomeIpTpTxConfirmation()with result set to

**[SWS\_SomeIpTp\_00022]**⌈

for an ongoing segmentation,

shall be called.

⌋ (RS\_SOMEIP\_00010)

FALSE,

**[SWS\_SomeIpTp\_00023]**⌈

**[SWS\_SomeIpTp\_00024]**⌈

**[SWS\_SomeIpTp\_00025]**⌈

BUFREQ\_OK,

E\_NOT\_OK shall be returned.

E\_NOT\_OK shall be called.

E\_NOT\_OK shall be called.

E\_NOT\_OK shall be called.

⌋ (RS\_SOMEIP\_00010, RS\_SOMEIP\_00738)

⌋ (RS\_SOMEIP\_00010, RS\_SOMEIP\_00738)

⌋ (RS\_SOMEIP\_00010, RS\_SOMEIP\_00738)

23 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

The API Det\_ReportRuntimeError() shall be called with the runtime error

<span id="page-23-0"></span>**7.3 Assembly of received SOME/IP messages (RX path)**

If the API SomeIpTp\_RxIndication() is called, the SOME/IP TP module shall derive the following SOME/IP header information from the first 12 bytes of the

The SOME/IP TP module shall be able to store the value of the Offset Field for every

The SOME/IP TP module shall be able to store the number of Payload bytes for

The SOME/IP TP module shall store the status of the More Segment Flag for every PDU ID separately which is passed by a call of SomeIpTP\_RxIndication().

The SOME/IP TP module shall buffer the pointer to the Meta-data for every PDU ID

separately which is passed by the PduInfoPtr parameter of the API SomeIpTp\_RxIndication(), and forward this information when

PduR\_SomeIpTpStartOfReception is called.

⌋ (RS\_SOMEIP\_00010, RS\_SOMEIP\_00010, RS\_SOMEIP\_00027)

every PDU ID separately which has been passed by a call of

**[SWS\_SomeIpTp\_00026]**⌈

 Request ID [32 bit] Protocol Version [8 bit] Interface Version [8 bit] Message Type [8 bit] Return Code [8 bit]

Reserved bits [3 bit]

More Segment Flag [1 bit]

**[SWS\_SomeIpTp\_00027]**⌈

**[SWS\_SomeIpTp\_00028]**⌈

⌋ (RS\_SOMEIP\_00010)

⌋ (RS\_SOMEIP\_00010)

⌋ ()

**[SWS\_SomeIpTp\_00029]**⌈

**[SWS\_SomeIpTp\_00030]**⌈

SomeIpTp\_RxIndication().

PDU ID separately. ⌋ (RS\_SOMEIP\_00010)

received PDU:

Offset [28 bit]

24 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

If SomeIpTp\_RxIndication() is called with TP Flag set to '0', SOME/IP TP shall call PduR\_SomeIpTpStartOfReception, PduR\_SomeIpTpCopyRxData(), and PduR\_SomeIpTpRxIndication(), directly after each other providing the

PduR\_SomeIpTpCopyRxData(), and SomeIpTp\_RxIndication(), directly after

**[SWS\_SomeIpTp\_00031]**⌈

**[SWS\_SomeIpTp\_00071]**⌈

TP Flag set to '1',

 Offset Field set to '0', and More Segment Flag set to '0',

If SomeIpTp\_RxIndication() is called with

each other providing the received indication.

SOME/IP TP shall call PduR\_SomeIpTpStartOfReception(),

received indication.

⌋ ()

⌋ ()

25 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

<span id="page-25-0"></span>**7.3.1 SOME/IP segment received with Offset 0**

If a SOME/IP segment is successfully received with Offset Field set to 0, the

PDU ID separately.These values shall be used as reference values for the

If a SOME/IP segment is successfully received with Offset Field set to 0, the

Start the Rx timeout time defined by SomeIpTpRxTimeoutTime.

Call the API PduR\_SomeIpTpStartOfReception() with the PDU ID

TpSduLength set to '0' indicates "unknown message length" to the upper layers.

the SOME/IP TP module shall check the returned bufferSizePtr.

the added SOME/IP header, the SOME/IP TP module shall call the API

message. This PDU shall contain the following content:

Message Type [8 bit] - see SWS\_SomeIpTp\_00028

PduR\_SomeIpTpCopyRxData() to pass the following assembled SOME/IP

If a SOME/IP segment is successfully received with Offset Field set to 0 and after the SOME/IP TP module has called the API PduR\_SomeIpTpStartOfReception(),

If the bufferSizePtr is greater or equal to the sum of the received payload and

derived from the parameter SomeIpTpRxSduRef and the TpSduLength

SOME/IP TP module shall store the values of the received SOME/IP header for each

(expected) following consecutive receiving SOME/IP segments (i.e. with Offset Field

**[SWS\_SomeIpTp\_00032]**⌈

⌋ (RS\_SOMEIP\_00010)

**[SWS\_SomeIpTp\_00033]**⌈

SOME/IP TP module shall

set to '0'. ⌋ (RS\_SOMEIP\_00010)

**[SWS\_SomeIpTp\_00034]**⌈

 Request ID [32 bit] Protocol Version [8 bit] Interface Version [8 bit]

Return Code [8 bit]

⌋ (RS\_SOMEIP\_00010)

**[SWS\_SomeIpTp\_00035]**⌈

⌋ (RS\_SOMEIP\_00010, RS\_SOMEIP\_00051)

*[Payload]*

set to > 0).

**Note:**

26 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

The SOME/IP TP module shall set the TP-Flag contained in the Message Type back

to '0' before the assembled SOME/IP header is passed to the upper layer.

The SOME/IP TP module shall store the number of Payload bytes for every PDU ID

This information will be used to verify the Offset Value of the consecutive SOME/IP

**[SWS\_SomeIpTp\_00036]**⌈

⌋ (RS\_SOMEIP\_00010)

**Note:**

segments.

separately which has been passed to the upper layer.

27 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

<span id="page-27-0"></span>**7.3.2 SOME/IP segment received with Offset> 0**

separately which has been passed to the upper layer.

bufferSizePtr provided by the previous call of the API

If a SOME/IP segment is successfully received with Offset Field> 0, the SOME/IP TP module shall compare the received SOME/IP header fields with the values of the stored SOME/IP header fields which has been received with the first segment (i.e.

If these values match restart the SomeIpTpRxTimeoutTime and continue with the

The SOME/IP TP module shall store the number of Payload bytes for every PDU ID

The SOME/IP TP module shall compare the value of the Offset Field with the sum divided by 16 of copied Payload bytes since the first received SOME/IP segment (i.e.

PduR\_SomeIpTpCopyRxData()is greater or equal to the received payload, call the API PduR\_SomeIpTpCopyRxData()with SduLength set to the received Payload

In case of Offset Field value > 0, only the Payload bytes are provided to the upper

If this sum divided by 16 matches with the current Offset Value and if the

**[SWS\_SomeIpTp\_00037]**⌈

Offset was set to 0): Request ID [32 bit] Protocol Version [8 bit] Interface Version [8 bit] Message Type [8 bit] Return Code [8 bit]

assembly process. ⌋ (RS\_SOMEIP\_00010)

**[SWS\_SomeIpTp\_00038]**⌈

**[SWS\_SomeIpTp\_00039]**⌈

with Offset Field set to '0').

⌋ (RS\_SOMEIP\_00010)

**[SWS\_SomeIpTp\_00040]**⌈

⌋ (RS\_SOMEIP\_00010)

the SOME/IP TP module shall

layer (without any SOME/IP header fields)

SWS\_SomeIpTp\_00033).

bytes.

**Note:**

⌋ (RS\_SOMEIP\_00010)

28 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

If a SOME/IP segment is successfully received with the More Segment Flag set to '0',

 Cancel the Rx timeout time defined by SomeIpTpRxTimeoutTime. Call the API PduR\_SomeIpTpRxIndication() after it has copied the remaining received Payload bytes to the upper layer(as defined in

<span id="page-28-0"></span>**7.3.3 Interruption of the assembly process**

⌋ (RS\_SOMEIP\_00010, RS\_SOMEIP\_00738)

The received PDU shall be ignored

⌋ (RS\_SOMEIP\_00010, RS\_SOMEIP\_00051)

SWS\_SomeIpTp\_00054.

If the Rx timeout time defined by SomeIpTpRxTimeoutTime expires, The current assembly process shall be interrupted as defined by

code SOMEIPTP\_E\_ASSEMBLY\_INTERRUPT.

code SOMEIPTP\_E\_INCONSISTENT\_SEQUENCE.

The API Det\_ReportRuntimeError() shall be called with the runtime error

If the API SomeIpTp\_RxIndication() is called with the Offset Value is > 0 but no

**Note:** This check identifies that at least the first segment has not been received.

If the SOME/IP TP module interrupts the assembly process because of a detected

Call the API PduR\_SomeIpTpRxIndication()for this PDU ID with

If the SOME/IP TP module detects an inconsistency of the received SOME/IP TP headers (i.e.: Request ID, Protocol Version, Interface Version, Message Type or

The current assembly process shall be interrupted as defined by

The API Det\_ReportRuntimeError() shall be called with the runtime error

The Rx timeout time defined by SomeIpTpRxTimeoutTime shall be canceled

The API Det\_ReportRuntimeError() shall be called with the runtime error

**[SWS\_SomeIpTp\_00041]**⌈

**[SWS\_SomeIpTp\_00042]**⌈

session is currently running,

**[SWS\_SomeIpTp\_00054]**⌈

E\_NOT\_OK.

⌋ (RS\_SOMEIP\_00010)

**[SWS\_SomeIpTp\_00062]**⌈

⌋ (RS\_SOMEIP\_00010)

SWS\_SomeIpTp\_00054.

error, the SOME/IP TP module shall

(if still running) for this PDU ID.

**Note:** The possible reasons for interruptions are listed below.

code SOMEIPTP\_E\_INCONSISTENT\_HEADER.

Return Code are not equal for all received segments),

29 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

If the API SomeIpTp\_RxIndication() is called and a session is currently active, the SOME/IP TP module shall check if the TP-Flag of the Message Type is set to '1'.

If the API SomeIpTp\_RxIndication() is called, the SOME/IP TP module shall check whether the received payload bytes are dividable by16 in case the More

If the API SomeIpTp\_RxIndication() is called, the SOME/IP TP module shall check the value of the Offset Field. If the Offset Value in units of 16 bytes does not match to the sum of the received Payload bytes of the previous SOME/IP segments, The current assembly process shall be interrupted as defined by

If the API SomeIpTp\_RxIndication() is called, the SOME/IP TP module shall check the value of the Offset Field. If the received Offset Value equals '0' while the received Payload bytes of the previous SOME/IP segments is greater than '0', the

SOME/IP TP module shall perform the following steps in the following order:

code SOMEIPTP\_E\_INCONSISTENT\_SEQUENCE.

The current assembly process shall be interrupted as defined by

The API Det\_ReportRuntimeError() shall be called with the runtime error

The current assembly process shall be interrupted as defined by

The API Det\_ReportRuntimeError() shall be called with the runtime error

The API Det\_ReportRuntimeError() shall be called with the runtime error

The current assembly process shall be interrupted as defined by

The API Det\_ReportRuntimeError() shall be called with the runtime error

Start the assembly process according to chapter 7.3.1 SOME/IP segment

**[SWS\_SomeIpTp\_00045]**⌈

If the TP-Flag is not set to '1',

⌋ (RS\_SOMEIP\_00010)

**[SWS\_SomeIpTp\_00063]**⌈

Segment Flag is set to '1'.

**[SWS\_SomeIpTp\_00064]**⌈

**[SWS\_SomeIpTp\_00048]**⌈

SWS\_SomeIpTp\_00054.

SWS\_SomeIpTp\_00054.

SWS\_SomeIpTp\_00054.

SWS\_SomeIpTp\_00054.

received with Offset 0

⌋ (RS\_SOMEIP\_00010, RS\_SOMEIP\_00051)

⌋ (RS\_SOMEIP\_00010, RS\_SOMEIP\_00051)

⌋ (RS\_SOMEIP\_00010, RS\_SOMEIP\_00051)

code SOMEIPTP\_E\_MESSAGE\_TYPE.

If the received payload bytes are not dividable by 16 in this case,

code SOMEIPTP\_E\_ASSEMBLY\_INTERRUPT.

code SOMEIPTP\_E\_INCONSISTENT\_SEQUENCE.

30 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

If the bufferSizePtr provided by the API PduR\_SomeIpTpStartOfReception()or PduR\_SomeIpTpCopyRxData()is smaller than the sum of the received and the added SOME/IP header (in case of the first segment) or the received payload (in

The current assembly process shall be interrupted as defined by

The API Det\_ReportRuntimeError()shall be called with the runtime error

The assembly process for this PDU ID shall be interrupted as defined by

The API Det\_ReportRuntimeError() shall be called with the runtime error

The API Det\_ReportRuntimeError() shall be called with the runtime error

If the API PduR\_SomeIpTpStartOfReception() returns something else than

**[SWS\_SomeIpTp\_00049]**⌈

⌋ (RS\_SOMEIP\_00010)

BUFREQ\_OK,

BUFREQ\_OK,

.

**[SWS\_SomeIpTp\_00050]**⌈

**[SWS\_SomeIpTp\_00051]**⌈

case of any subsequent segment),

SWS\_SomeIpTp\_00054.

SWS\_SomeIpTp\_00054.

⌋ (RS\_SOMEIP\_00010, RS\_SOMEIP\_00738)

⌋ (RS\_SOMEIP\_00010, RS\_SOMEIP\_00738)

code SOMEIPTP\_E\_ASSEMBLY\_INTERRUPT.

code SOMEIPTP\_E\_ASSEMBLY\_INTERRUPT.

The assembly process for this PDU ID shall be stopped.

code SOMEIPTP\_E\_ASSEMBLY\_INTERRUPT.

If the API PduR\_SomeIpTpCopyRxData()returns something else than

31 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

<span id="page-31-0"></span>**7.4 Error classification**

**[SWS\_SomeIpTp\_00052]**⌈Development Error Types

**[SWS\_SomeIpTp\_00065]** Runtime Error Types

The following Development Errors can be detected by the SOME/IP TP module

*Type of error Related error code Value* 

*Type of error Related error code Value* 

The TP-Flag (of Message Type) was set to '0' SOMEIPTP\_E\_MESSAGE\_TYPE 0x04 Inconsistent subsequent segment received SOMEIPTP\_E\_INCONSISTENT\_SEQUENCE 0x05 Inconsistent header received SOMEIPTP\_E\_INCONSISTENT\_HEADER 0x06 Disassembly Interrupt due to the upper layer SOMEIPTP\_E\_DISASSEMBLY\_INTERRUPT 0x07 Assembly Interrupt due to the upper layer SOMEIPTP\_E\_ASSEMBLY\_INTERRUPT 0x08

SOME/IP TP module not initialized SOMEIPTP\_E\_UNINIT 0x01 Null pointer has been passed as an argument SOMEIPTP\_E\_PARAM\_POINTER 0x02 Unknown parameter has been passed SOMEIPTP\_E\_PARAM 0x03

<span id="page-31-1"></span>**7.4.1 Development Errors**

**7.4.2 Runtime Errors**

**7.4.3 Transient Faults**

**7.4.4 Production Errors**

<span id="page-31-5"></span>There are no production errors.

**7.4.5 Extended Production Errors**

There are no extended production errors.

<span id="page-31-4"></span>There are no extended production errors.

<span id="page-31-2"></span>⌋ ( )

<span id="page-31-3"></span>⌋ ( )

32 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

AUTOSAR CP R19-11

*[hex]*

*[hex]*

<span id="page-32-1"></span><span id="page-32-0"></span>**8 API specification**

**8.1 Imported types**

**[SWS\_SomeIpTp\_00043]**⌈

ComStack\_Types

⌋(SRS\_BSW\_00301)

<span id="page-32-2"></span>**8.2 Type definitions**

*Name* SomeIpTp\_ConfigType

chapter 10.

implementation specific

**[SWS\_SomeIpTp\_91002]**⌈

*Kind* Structure

*via* SomeIpTp.h

*Elements*

*Available* 

⌋()

Std

In this chapter all types included from the following modules are listed:

*Module Header File Imported Type*

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h PduIdType

ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

ComStack\_Types.h RetryInfoType

ComStack\_Types.h TpDataStateType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

33 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

*Type* --

*Comment* --

*Description* This type shall contain at least all parameters that are post-build able according to

34 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

<span id="page-34-0"></span>**8.3 Function definitions**

<span id="page-34-1"></span>**8.3.1 SomeIpTp\_GetVersionInfo**

*Service Name* SomeIpTp\_GetVersionInfo

)

void SomeIpTp\_GetVersionInfo (

Std\_VersionInfoType\* VersionInfo

*Parameters (out)* VersionInfo Pointer to where to store the version information of this module.

SomeIpTp\_GetVersionInfo() equals NULL\_PTR and if development error

detection is enabled (i.e. SomeIpTpDevErrorDetect is set to TRUE), the function SomeIpTp\_GetVersionInfo, the API Det\_ReportError()shall be called with

*Description* Returns the version information of this module.

If the parameter SomeIpTp\_VersionInfoPtr of the API

the development error code SOMEIPTP\_E\_PARAM\_POINTER.

**[SWS\_SomeIpTp\_00044]**⌈

*Service ID [hex]* 0x01

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* SomeIpTp.h

**[SWS\_SomeIpTp\_00066]** ⌈

⌋ ()

⌋(SRS\_BSW\_00407, SRS\_BSW\_00411)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

35 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

<span id="page-35-0"></span>**8.3.2 SomeIpTp\_Init**

*Syntax*

**Note:**

*Syntax*

**[SWS\_SomeIpTp\_00046]**⌈

*Service ID [hex]* 0x02

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

SomeIpTp\_ConfigPtr.

<span id="page-35-1"></span>**8.3.3 SomeIpTp\_Transmit**

**[SWS\_SomeIpTp\_00047]**⌈

*Service ID [hex]* 0x49

*Sync/Async* Synchronous

*Service Name* SomeIpTp\_Transmit

)

*Available via* SomeIpTp.h

*Service Name* SomeIpTp\_Init

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

*Description* Initializes the SOME/IP TP module.

⌋(SRS\_BSW\_00407, SRS\_BSW\_00411)

void SomeIpTp\_Init (

const SomeIpTp\_ConfigType\* config

*Parameters (in)* config Base pointer to the configuration structure of the SOME/IP TP module.

The AUTOSAR ECU StateManager calls this SOME/IP TP API service with the

Std\_ReturnType SomeIpTp\_Transmit (

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

PduIdType TxPduId,

address of the static configuration structure of the module in parameter

36 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

TxPduId Identifier of the PDU to be transmitted

Data.

If SomeIpTp\_Transmit()is called before the SOME/IP TP module has been

initialized with a call of SomeIpTp\_Init(), the AP shall return with E\_NOT\_OK and

If development error detection is enabled: SomeIpTp\_Transmit() shall check that

SomeIpTp\_Transmit()shall raise the development error SOMEIPTP\_E\_UNINIT.

If parameter TxPduId of SomeIpTp\_Transmit() has an invalid value and if development error detection is enabled (i.e. SomeIpTpDevErrorDetect is set to TRUE), the API Det\_ReportError() shall be called with the development error

If parameter PduInfoPtr of SomeIpTp\_Transmit() equals NULL\_PTR and if

development error detection is enabled (i.e. SomeIpTpDevErrorDetect is set to TRUE), the API Det\_ReportError() shall be called with the development error

the service SomeIpTp\_Init() was previously called. If the check fails,

PduInfoPtr Length of and pointer to the PDU data and pointer to Meta

E\_OK: Transmit request has been accepted.

E\_NOT\_OK: Transmit request has not been accepted.

*Parameters (in)*

*Parameters* 

⌋()

⌋()

⌋ ( )

⌋()

⌋ ()

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* SomeIpTp.h

**[SWS\_SomeIpTp\_00076]** ⌈

**[SWS\_SomeIpTp\_00073]**⌈

**[SWS\_SomeIpTp\_00074]** ⌈

code SOMEIPTP\_E\_PARAM.

**[SWS\_SomeIpTp\_00075]**⌈

code SOMEIPTP\_E\_PARAM\_POINTER.

stop the new session.

Type

*Description* Requests transmission of a PDU.

37 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

38 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

Contains a pointer to a buffer (SduDataPtr) to where the SDU data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU data in SduLength.

E\_OK: SDU has been copied and SduLength indicates the number of

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid data.

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_

<span id="page-38-0"></span>**8.4 Call-back notifications**

<span id="page-38-1"></span>**8.4.1 SomeIpTp\_TriggerTransmit**

*Name* SomeIpTp\_TriggerTransmit

PduIdType TxPduId, PduInfoType\* PduInfoPtr

Std\_ReturnType SomeIpTp\_TriggerTransmit (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*(in)* TxPduId ID of the SDU that is requested to be transmitted.

copied bytes.

NOT\_OK without changing PduInfoPtr.

**[SWS\_SomeIpTp\_00053]**⌈

)

*Sync/Async* Synchronous

*(inout)* PduInfoPtr

*Available via* SomeIpTp.h

**[SWS\_SomeIpTp\_00072]**⌈

SOMEIPTP\_E\_UNINIT.

Std\_- Return-Type

*(out)* None

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

⌋()

⌋ ( )

*[hex]* 0x41

39 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

If development error detection is enabled: SomeIpTp\_TriggerTransmit() shall check that the service SomeIpTp\_Init() was previously called. If the check fails,

SomeIpTp\_TriggerTransmit()shall raise the development error

**[SWS\_SomeIpTp\_00055]**⌈In case the given PduInfoPtr->SduLength is smaller than the actual PDU-length, SomeIpTp\_TriggerTransmit() shall not copy any

data and return E\_NOT\_OK.

<span id="page-39-0"></span>**8.4.2 SomeIpTp\_RxIndication**

)

RxPdu

Pdu InfoPtr

*Service Name* SomeIpTp\_RxIndication

void SomeIpTp\_RxIndication (

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Contains the length (SduLength) of the received PDU, a pointer to a buffer (SduDataPtr) containing the PDU, and the MetaData related to this

PduIdType RxPduId,

Id ID of the received PDU.

PDU.

**[SWS\_SomeIpTp\_00056]**⌈

⌋()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* SomeIpTp.h

**[SWS\_SomeIpTp\_00057]**⌈

SOMEIPTP\_E\_UNINIT.

*(in)*

⌋()

⌋ ( )

*[hex]* 0x42

*Sync/Async* Synchronous

40 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

If development error detection is enabled: SomeIpTp\_RxIndication() shall check

that the service SomeIpTp\_Init() was previously called. If the check fails,

SomeIpTp\_RxIndication()shall raise the development error

*Description* Indication of a received PDU from a lower layer communication interface module.

<span id="page-40-0"></span>**8.4.3 SomeIpTp\_TxConfirmation**

*Service Name* SomeIpTp\_TxConfirmation

)

void SomeIpTp\_TxConfirmation (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU failed.

PDU, or the failure to transmit a PDU.

SomeIpTp\_TxConfirmation()shall raise the development error

TxPduId ID of the PDU that has been transmitted.

*Description* The lower layer communication interface module confirms the transmission of a

If development error detection is enabled: SomeIpTp\_TxConfirmation() shall check that the service SomeIpTp\_Init() was previously called. If the check fails,

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

PduIdType TxPduId, Std\_ReturnType result

**[SWS\_SomeIpTp\_91001]**⌈

*Service ID [hex]* 0x40

*(inout)* None

*(out)* None

*Return value* None

*Available via* SomeIpTp.h

**[SWS\_SomeIpTp\_00067]**⌈

SOMEIPTP\_E\_UNINIT.

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

⌋ ( )

*Sync/Async* Synchronous

*Syntax*

41 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

<span id="page-41-0"></span>**8.5 Scheduled functions**

<span id="page-41-1"></span>**8.5.1 SomeIpTp\_MainFunctionTx**

*Service Name* SomeIpTp\_MainFunctionTx

void

⌋(SRS\_BSW\_00373, SRS\_BSW\_00425)

to SomeIpTp\_Init().⌋(SRS\_BSW\_00425)

<span id="page-41-2"></span>**8.5.2 SomeIpTp\_MainFunctionRx**

*Service Name* SomeIpTp\_MainFunctionRx

void

reception activities.

)

*Available via* SchM\_SomeIpTp.h

⌋(SRS\_BSW\_00373, SRS\_BSW\_00425)

**[SWS\_SomeIpTp\_00069]**⌈

*Syntax*

*Service ID* 

*[hex]* 0x04

transmission activities.

)

*Available via* SchM\_SomeIpTp.h

void SomeIpTp\_MainFunctionTx (

void SomeIpTp\_MainFunctionRx (

*Description* This function performs the processing of the AUTOSAR SOME/IP TP module's

**[SWS\_SomeIpTp\_00059]**⌈A call to SomeIpTp\_MainFunctionTx() shall simply return if the AUTOSAR SOME/IP TP module was not previously initialized with a call

**[SWS\_SomeIpTp\_00058]**⌈

*Syntax*

*Service ID* 

*[hex]* 0x03

42 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

*Description* This function performs the processing of the AUTOSAR SOME/IP TP module's

**[SWS\_SomeIpTp\_00070]**⌈A call to SomeIpTp\_MainFunctionRx() shall simply return if the AUTOSAR SOME/IP TP module was not previously initialized with a call

to SomeIpTp\_Init().⌋(SRS\_BSW\_00425)

43 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

<span id="page-43-0"></span>**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

functionality of the module.

**[SWS\_SomeIpTp\_00060]**⌈

PduR\_ SomeIp Tp.h

PduR\_ SomeIp Tp.h

PduR\_ SomeIp Tp.h

PduR\_ SomeIp Tp.h

PduR\_ SomeIp Tp.h

PduR\_ SomeIp Tp.h

or not.

*File Description*

*API Function Header* 

Det\_Report-

PduR\_SomeIp-TpCopyRxData

PduR\_SomeIp-TpCopyTxData

PduR\_SomeIp-TpRxIndication

PduR\_SomeIp-TpStartOf-Reception

PduR\_SomeIp-TpTransmit

PduR\_SomeIp-

<span id="page-43-2"></span>⌋(SRS\_BSW\_00384)

**8.6.2 Optional Interfaces**

functionality of the module.

TpTx-Confirmation

<span id="page-43-1"></span>In this chapter all external interfaces required from other modules are listed.

This chapter defines all external interfaces which are required to fulfill the core

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then

invoked with TpSduLength equal to 0.

Requests transmission of a PDU.

This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining

This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by availableDataPtr.

Called after an I-PDU has been received via the TP API, the result

This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when

This function is called after the I-PDU has been transmitted on its network, the result indicates whether the transmission was successful

indicates whether the transmission was successful or not.

buffer is written to the position indicated by bufferSizePtr.

this callout shall be called.

44 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

This chapter defines all external interfaces which are required to fulfill an optional

**[SWS\_SomeIpTp\_00061]**⌈

**8.6.3 Configurable interfaces**

<span id="page-44-0"></span>⌋(SRS\_BSW\_00384)

N/A

*API Function Header File Description*

Det\_ReportError Det.h Service to report development errors.

45 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

<span id="page-45-1"></span><span id="page-45-0"></span>**9 Sequence diagrams**

**9.1 Reception**

46 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

PduR\_SomeIpTpStartOfReception()

PduR\_SomeIpTpCopyRxData()

Create header()

PduR\_SomeIpTpRxIndication()

PduR\_SomeIpTpRxIndication(E\_NOT\_OK)

SomeIpTp\_RxIndication()

PduR\_SoAdIfRxIndicaton()

SWC RTE Transformer LdCom PduR SomeIpTp SoAd

alt receive chunk

[first chunk received]

[remaining chunks]

seq last chunk received

Rte\_Read()

[unexpected chunk received or errors in API calls]

Rte\_LdComCbkRxStartOfReception\_<sn>()

Rte\_LdComCbkTpRxIndication\_<sn>(E\_NOT\_OK)

Rte\_LdComCbkCopyRxData\_<sn>()

Rte\_LdComCbkTpRxIndication\_<sn>()

deserialize()

47 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

**Sequence 9-1 Reception of SOME/IP segments**

LdCom\_RxIndication()

LdCom\_CopyRxData()

LdCom\_StartOfReception()

LdCom\_RxIndication(E\_NOT\_OK)

AUTOSAR CP R19-11

Complete sequence is looped

<span id="page-47-0"></span>**9.2 Transmission**

48 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

**Note:**

SoAd\_Transmit() PduR\_SoAdIfTriggerTransmit()

PduR\_SomeIpTpTransmit()

PduR\_SomeIpTpCopyTxData()

PduR\_SoAdIfTxConfirmation()

SomeIpTp\_TxConfirmation()

PduR\_SomeIpTpTxConfirmation()

SomeIpTp\_TriggerTransmit()

SomeIpTp\_Transmit()

SoAd calls PduR\_SoAdIfTriggerTransmit in the context of its main function

Create Header()

SW-C RTE Transformer LdCom PduR SomeIpTp SoAd

PduR\_LdComTransmit()

LdCom\_CopyTxData()

loop for each segment (in SOME/IP TP Main Function)

LdCom\_Transmit()

transform()

Rte\_LdComCbkCopyTxData()

Rte\_LdComCbkTpTxConfirmation\_<sn>()

Rte\_Send()

loop for all segments

49 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

**Sequence 9-2 Transmission of SOME/IP segments**

LdCom\_TxConfirmation()

<span id="page-49-0"></span>**10 Configuration specification**

**10.1Containers and configuration parameters**

*SWS Item* **ECUC\_SomeIpTp\_00001 :** 

*Module Description* Configuration of the SomeIpTp module.

*Container Name Multiplicity Scope / Dependency* 

*Module Name SomeIpTp*

*Post-Build Variant Support* true

meanings of the parameters describe Chapters [7](#page-11-0) and Chapter [8.](#page-32-0)

SOME/IP TP.

<span id="page-49-2"></span>**10.1.1 SomeIpTp**

*Included Containers* 

Chapter 10.1 specifies the structure (containers) and the parameters of the module

<span id="page-49-1"></span>Chapter 10.2 specifies additionally published information of the module SOME/IP TP.

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

SomeIpTpChannel 1..\* This container contains the configuration parameters of the SomeIpTp channel. SomeIpTpGeneral 1 This container contains the general configuration parameters of the SomeIpTp module.

The following chapters summarize all configuration parameters. The detailed

50 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

SomeIpTpGeneral: EcucParamConfContainerDef

SomeIpTpChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

+container

SomeIpTp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSARParameterDefinition: EcucDefinitionCollection

<span id="page-50-0"></span>**10.1.2 SomeIpTpGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Parent Container* SomeIpTpGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_SomeIpTp\_00002 :** 

*SWS Item* **ECUC\_SomeIpTp\_00004 :**  *Name* SomeIpTpDevErrorDetect

*Container Name* SomeIpTpGeneral

*Parent Container* SomeIpTpGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SomeIpTp\_00021 :**  *Name* SomeIpTpRxMainFunctionPeriod

*Parent Container* SomeIpTp

+module

51 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

*Description* This parameter defines the cycle time in seconds of the periodic call of the

*Description* This container contains the general configuration parameters of the

*Description* Switches the Development Error Detection and Notification ON or OFF.

*Link time* -- *Post-build time* --

SomeIpTp\_MainFunctionRx.

SomeIpTp module.

*Value Configuration Class Pre-compile time* X All Variants

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* SomeIpTpGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_SomeIpTp\_00005 :**  *Name* SomeIpTpTxMainFunctionPeriod

*SWS Item* **ECUC\_SomeIpTp\_00019 :**  *Name* SomeIpTpVersionInfoApi *Parent Container* SomeIpTpGeneral

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Activates the SomeIpTp\_GetVersionInfo() API.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

SomeIpTp\_MainFunctionTx.

*Link time* -- *Post-build time* --

*Description* This parameter defines the cycle time in seconds of the periodic call of the

TRUE: Enables the SomeIpTp\_GetVersionInfo() API. FALSE: SomeIpTp\_GetVersionInfo() API is not included.

52 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

EcucBooleanParamDef

min = 0 max = INF

min = 0 max = INF

*Description* This container contains the configuration parameters of the SomeIpTp

+parameter

+parameter

SomeIpTpTxMainFunctionPeriod: EcucFloatParamDef

SomeIpTpRxMainFunctionPeriod: EcucFloatParamDef

SomeIpTpVersionInfoApi: EcucBooleanParamDef defaultValue = false

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

SomeIpTpGeneral:

<span id="page-52-0"></span>**10.1.3 SomeIpTpChannel**

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_SomeIpTp\_00003 :** 

*SWS Item* **ECUC\_SomeIpTp\_00006 :**  *Name* SomeIpTpNPduSeparationTime

*Parent Container* SomeIpTpChannel

*Type* EcucFloatParamDef

channel.

*Container Name* SomeIpTpChannel

*Parent Container* SomeIpTp

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

EcucParamConfContainerDef SomeIpTpDevErrorDetect:

+parameter

+parameter

53 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Sets the duration of the minimum time in seconds the SomeIpTp module shall wait between the transmissions of N-PDUs.

is received, restarted after reception of intermediate NPdus, and is stopped when the last NPdu has been received. The value shall be calculated as follows: (SomeIpTpRxTimeoutTime = SomeIpTpNPduSeparationTime + budget), where the time budget compensates intermediary hops and jitters

> The following parameters needs to be configured for each N-SDU which has to be passed as one assembled RxPdu to the

The following parameters needs to be configured for each N-

SDU that the SomeIpTp module transmits via the

*SWS Item* **ECUC\_SomeIpTp\_00023 :**  *Name* SomeIpTpRxTimeoutTime

*Description* Timer to monitor the successful reception. It is started when the first NPdu

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

within the ECU implementation.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

upper layer.

SomeIpTpChannel.

*Description* The following parameters needs to be configured for each N-SDU which

has to be passed as one assembled RxPdu to the upper layer.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

RxPdu which is passed via the PduR to the upper layer.

*Link time* X VARIANT-LINK-TIME

*Parent Container* SomeIpTpChannel

*Type* EcucFloatParamDef

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_SomeIpTp\_00008 :** 

*SWS Item* **ECUC\_SomeIpTp\_00010 :** 

*Name* SomeIpTpRxSduRef *Parent Container* SomeIpTpRxNSdu

*Type* Reference to [ Pdu ]

*Container Name* SomeIpTpRxNSdu *Parent Container* SomeIpTpChannel

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Included Containers* 

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

SomeIpTpRxNSdu 0..\*

SomeIpTpTxNSdu 0..\*

<span id="page-53-0"></span>**10.1.4 SomeIpTpRxNSdu**

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* true

*Post-Build Variant* 

*Class* 

54 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to a Pdu in the COM-Stack that represents the assembled

*Post-build time* X VARIANT-POST-BUILD

NPdu that is received from a lower layer

SomeIpTpRxNPdu 1 This container contains the configuration parameters of the

*Description* This container contains the configuration parameters of the NPdu that is

*Description* This parameter defines the handle ID that is used by the PduR when

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Reference to a global Pdu that is used to harmonize HandleIDs in the

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

calling SomeIpTp\_RxIndication.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X All Variants

COM-Stack.

received from a lower layer

*Scope / Dependency* 

*Included Containers* 

<span id="page-54-0"></span>**10.1.5 SomeIpTpRxNPdu**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Scope / Dependency* 

*No Included Containers* 

*Post-Build Variant Value* true

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_SomeIpTp\_00011 :** 

*SWS Item* **ECUC\_SomeIpTp\_00013 :**  *Name* SomeIpTpRxNPduHandleId

*SWS Item* **ECUC\_SomeIpTp\_00012 :**  *Name* SomeIpTpRxNPduRef *Parent Container* SomeIpTpRxNPdu

*Type* Reference to [ Pdu ]

*Container Name* SomeIpTpRxNPdu *Parent Container* SomeIpTpRxNSdu

*Parent Container* SomeIpTpRxNPdu

55 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

<span id="page-55-0"></span>**10.1.6 SomeIpTpTxNSdu**

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Scope / Dependency* 

*Included Containers* 

<span id="page-55-1"></span>**10.1.7 SomeIpTpTxNPdu**

*Post-Build Variant Value* true

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_SomeIpTp\_00009 :** 

*SWS Item* **ECUC\_SomeIpTp\_00020 :**  *Name* SomeIpTpTxNSduHandleId

*SWS Item* **ECUC\_SomeIpTp\_00015 :**  *Name* SomeIpTpTxNSduRef *Parent Container* SomeIpTpTxNSdu

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_SomeIpTp\_00016 :** 

*Type* Reference to [ Pdu ]

*Parent Container* SomeIpTpTxNSdu

*Description* The following parameters needs to be configured for each N-SDU that the

*Description* This parameter defines the handle ID of the NSdu that represents the

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Reference to a global Pdu in the COM-Stack that represents the original

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X All Variants

SomeIpTp module transmits via the SomeIpTpChannel.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

original TxSdu which is segmented and passed via the PduR to the lower layer. This handle ID is used by PduR when calling SomeIpTp\_Transmit.

TxSdu which is segmented and passed via the PduR to the lower layer.

segmented Tx NPdus that are transmitted to a lower layer.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Container Name* SomeIpTpTxNSdu *Parent Container* SomeIpTpChannel

56 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

SomeIpTpTxNPdu 1 This container contains the configuration parameters of the

*Description* This container contains the configuration parameters of the segmented Tx NPdus that are transmitted to a lower layer.

*Description* This parameter defines the handle ID that is used by PduR when calling

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Reference to a global Pdu that is used to harmonize HandleIDs in the

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

SomeIpTp\_TriggerTransmit.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X All Variants

COM-Stack.

*Container Name* SomeIpTpTxNPdu *Parent Container* SomeIpTpTxNSdu

*Parent Container* SomeIpTpTxNPdu

*SWS Item* **ECUC\_SomeIpTp\_00017 :**  *Name* SomeIpTpTxNPduHandleId

*SWS Item* **ECUC\_SomeIpTp\_00018 :**  *Name* SomeIpTpTxNPduRef *Parent Container* SomeIpTpTxNPdu

*Type* Reference to [ Pdu ]

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Scope / Dependency* 

*No Included Containers* 

*Post-Build Variant Value* true

*Range* 0 .. 65535

*Scope / Dependency* scope: local

57 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -

<span id="page-57-0"></span>**11 Not applicable requirements**

none

58 of 58 Document ID 809:AUTOSAR\_SWS\_SOMEIPTransportProtocol - AUTOSAR confidential -