1 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**Document Change History**

**Document Title** Specification of SW-C End-to-

Library

New profiles 4m,7m,08,44

End Communication Protection

Extension of E2E State Machine

Incorporated E2E\_PxxForward

Errors on outgoing messages E2E\_P0xSTATUS\_ERROR values are now the same for all profiles Fixed minor inconsistencies and

Updated Tracing from SRS\_E2E to

assumptions on failure modes and detection capabilities in annex A.

length in E2E header for P04, P05,

CounterOffset and CRCOffset in

Changed Document Status from

Added clarification regarding

Fixed inconsistent definition of

Clarification of parameters

E2E\_P01ConfigType

methods to replicate detected E2E-

E2E for methods

typos

RS\_E2E

and P06

Final to published

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

2020-11-30 R20-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 428

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

 Updated traceability to SRS E2E. Fixed enumeration literals for

E2E\_PxxCheckStatusType for

E2E\_SMClearProfileStatus to E2E\_SMClearStatus in Routine

profiles 1 and 2.

Corrected name of step

E2E\_SM\_checkinit Various clarifications in

profiles 4, 5, and 6.

profile status

machine.

range.

7.

configuration and routine

parameters, mainly of profile 2 and

Counter state variable and bit/byte conversion in configuration data in

 Removed chapter 8.3.7 elementary protocol functions that were marked obsolete since several releases.

Introduced new E2E state machine

E2E\_P\_NONEWDATA. Adapted figures, API tables and mapping functions. This solves an issue with deterministic startup of the state

 Updated Figure 7-7, added behavior in case ReceivedCounter is out of

over Data ID and Data", which was already fixed in R4.1.2 but falsely

 Assigned new specification ID SWS\_E2E\_00478 to duplicate specification SWS\_E2E\_00324

(specification of profile 4). Fixed figure 7-6 "Calculate CRC

included as of R4.1.1.

 Added new Profiles 7, 11 and 22. Fixed initialization of profile 1 and 2 in the init function. Now properly sets WaitForFirstData to TRUE. Corrected/unified initialization of

2 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

 Introduction of E2E profiles 4, 5, 6 Introduction of E2E state machine Introduction of init functions and

Overview of wrapper, by means of

several new diagrams.

 Correction in E2E variant 1C Various minor corrections

Full support for E2E protection at

Changed recommendations about

Addition of initialization functions to

Reworked according to the new

Extension of E2E Profile 1 to

communication faults) Quality ameliorations (due to

document review)

E2E parameters

support 12-bit Data IDs (variant 1C)

Alignment with ISO 26262 (terms,

Clarification in the configuration of

the maximum data lengths

the redundant wrapper Corrections in code examples

SWS\_BSWGeneral New indexing scheme for

requirements

Editorial changes

Editorial changes

signal group level

Rte\_IsUpdated

Removed dependency to

status mapping functions for profiles

3 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**Document Change History**

1, 2

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Administration

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

 E2E Profile 3 removed (not backward compatible) Several bugfixes in of E2E

backward compatible)

backward compatible)

Protection Wrapper

Wrapper

independent

descriptions

traceability

Initial Release

configuration.

Corrected the wrapper

usage of the wrapper.

Protection Wrapper API (not

 Modified return values of E2E Protection Wrapper API (not

Addition of init API for the E2E

 Several bugfixes and modifications in code examples of E2E Protection

Extensions in configuration, making

sender and receiver more

mode CRC calculation

with respect to the CRC Several minor bug fixes

Bugfix in the profile 1 alternating

Clarifications with in E2E Profile 1

Several optimizations in the text

New template with requirements

Corrected the code example for the

4 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**Document Change History**

**Date Release Changed by Change Description**

Administration

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

Administration

Administration

5 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in writing from

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

the publisher.

8 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**CDD**

S2 communication between cores

Receiver 2

H1

H2

RTE int. wrapper

**Microcontroller 2 / ECU 2**

**Typical sources of interferences, causing errors detected by E2E** 

**protection:** SW-related sources: S1. Error in mostly generated RTE S2. Error in partially generated and partially hand-coded COM S3. Error in network stack S4. Error in generated IOC or OS

HW-related sources: H1. Failure of HW network H2. Network electromagnetic interference

H3. Microcontroller failure during context switch (partition) or on the

**I/O Hardware Abstraction**

Direct function call

S3

S1

9 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

2. It verifies the safety-related data elements received from the RTE using this

By using E2E communication protection mechanisms, the faults in the communication link can be detected and handled at runtime.The E2E Library provides mechanisms for E2E protection, adequate for safety-related communication having requirements up to

**Memory Drivers I/O Drivers**

**Communication Drivers**

**Communication Hardware Abstraction**

**Communication Services**

**OS-Application 1** Sender

> E2E protection wrapper

**Microcontroller 1 / ECU 1**

Direct function call

**Memory Hardware Abstraction**

The algorithms of protection mechanisms are implemented in the E2E Library. The

callers of the E2E Library are responsible for the correct usage of the library, in particular

1. It protects the safety-related data elements to be sent over the RTE by attaching

<span id="page-8-0"></span>**1 Introduction and functional overview**

E2E Protocol. This includes interfaces and datatypes used.

document 849 "E2E Protocol Specification".

<span id="page-8-1"></span>**Figure 1-1: Example of faults mitigated by E2E protection** 

**Microcontroller Drivers**

**Onboard Device Abstraction**

**System Services Memory Services**

H3

IOC

Receiver 1

E2E protection wrapper

for providing correct parameters the E2E Library routines.

The E2E protectionallows the following:

control data,

control data, and

collected in the following sub section(s).

**OS-Application 2**

S4

stacks).

**Libraries**

Lib E2E **RTE**

Direct function call

ASIL D.

This document cointains the platform specific implementation requirements of the PRS

Platform dependent functional specifications extending the protocol specifications are

The concept of E2E protection assumes that safety-related data exchange shall be protected at runtime against the effects of faults within the communication link (see [Figure 1-1\)](#page-8-1). Examples for such faults are random HW faults (e.g. corrupt registers of a CAN transceiver), interference (e.g. due to EMC), and systematic faults within the software implementing the VFB communication (e.g. RTE, IOC, COM and network

The main part of the functional specification is given in the AUTOSAR Foundation

3. It indicates that received safety-related data elements faulty,which then has to be

To provide the appropriate solution addressing flexibility and standardization, AUTOSAR specifies a set of flexible E2E profiles that implementan appropriate combination of E2E protection mechanisms. Each specified E2E profile has a fixed behavior, but it has some configuration options by function parameters (e.g. the location of CRC in relation to the

1. E2E Transformer (a new, standardized way to invoke E2E, introduced in R4.2.1)

Regardless where E2E is executed, the E2E Protection is for data elements. The E2E Protection is performed on the serialized representation of data elements, on the same

1. In case E2E Transformer is used, the serialization is performed by a transformer above E2E Transformer (COM-based transformer or Some/IP transformer). 2. In case E2E Protection Wrapper is used, the wrapper needs to serialize the data element into the serialized form of the corresponding signal group (in other words, the wrapper creates a part of I-PDU that represents the signal group and at the

3. In case the COM callout is used, the serialization is done by the communication stack (RTE, COM), so the callout operates directly on the serialized signal groups

A data element (and the corresponding signal group) is either completely E2E-protected,

An I-PDU may carry several data elements (and corresponding signal groups). It is

An appropriate usage of the E2E Library alone is not sufficient to achieve a safe E2E communication according to ASIL D requirements. Solely the user is responsible to

nodes in the network, repetition rate of messages and the usage of a gateway).

demonstrate that the selected profile provides sufficient error detection capabilitiesfor the considered network (e.g. by evaluation hardware failure rates, bit error rates, number of

possible to independently E2E-protect a subset of these data elements.

handled by the receiver SW-C.

data, which are to be protected).

The E2E library is invoked from:

2. E2E Protection Wrapper 3. COM E2E Callout.

same time the data element).

in the I-PDU.

bit layout as the one transmitted on the bus. This means:

or it is not protected. It is not possible to protect a part of it.

10 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

11 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

<span id="page-10-0"></span>**2 Acronyms and abbreviations**

be found in the official AUTOSAR glossary [\[7\].](#page-11-3)

*Abbreviation / Acronym:*

Incorrect addressing

Incorrect sequence

Asymmetric information

a.s.o.

the AUTOSAR glossary appear in the glossary below.

*Description:*

data.

Repetition Repetition of information.

Corruption Corruption of information.

receivers.

**Table 2-1: Acronyms and abbreviations**

Loss Loss of information. Delay Delay of information. Insertion Insertion of information.

Masquerade Masquerade.

All technical terms used in this document, except the ones listed in the table below, can

Acronyms and abbreviations that have a local scope and therefore are not contained in

E2E Library Short name for the End-to-End Communication Protection Library. Data ID An identifier that uniquely identifies the message / data element /

Asymmetric information sent from a sender to multiple receivers.

Source ID An identifier that uniquely identified the source (origin) of the

message / data element / data.

Incorrect addressing of information.

Incorrect sequence of information.

Blocking Blocking access to a communication channel.

Subset Information from a sender received by only a subset of the

In the whole document, there are many requirements that apply to all E2E Profiles at the same time.Such requirements are defined as one requirement that applies to all profiles at the same time. In case some names are profile dependent, then XX notation is used: if in a requirement appears the string containing XX, then it is developed to strings with 01, 02, 04, 4m, 05, 06, 07, 7m, 11, 12, 22, and 44 respectively instead of XX. For example, E2E\_PXXCheck() develops to the following two E2E\_P01Check(), E2E\_P02Check()

12 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

<span id="page-11-0"></span>**3 Related documentation**

<span id="page-11-5"></span>[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

[4] Specification of CRC Routines AUTOSAR\_SWS\_CRCLibrary.pdf

[5] Specification of Platform Types AUTOSAR\_SWS\_PlatformTypes.pdf

<span id="page-11-7"></span>[8] Software Component Template

AUTOSAR\_TPS\_SystemTemplate.pdf

<span id="page-11-2"></span>[11] E2E Protocol Specification AUTOSAR\_PRS\_E2EProtocol.pdf

<span id="page-11-8"></span>[10] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

**3.2 Related standards and norms**

AUTOSAR\_TPS\_SoftwareComponentTemplate.pdf

[6] Requirements on Libraries AUTOSAR\_SRS\_Libraries.pdf

<span id="page-11-3"></span>[7] AUTOSAR Glossary AUTOSAR\_TR\_Glossary.pdf

<span id="page-11-6"></span>[9] System Template

[12] ISO 26262-6:2018

<http://www.iso.org/>

[2] AUTOSAR Layered Software Architecture AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

<span id="page-11-4"></span>[3] General Requirements on Basic Software Modules

<span id="page-11-1"></span>**3.1 Input documents**

13 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

<span id="page-12-0"></span>**4 Constraints and assumptions**

General limitations regarding E2E protection and the detectable failure modes are described in [11]. E2E Profile 2 has in R4.2.1 a new setting offset. This offset can be configured in the system template. However, the E2E Profile 2 specification does not support the case when offset is different than 0. The specification of E2E Profile 2 will be

E2E Profile 1 in the "Double Data ID configuration"uses an implicit 2-byte Data ID, over which CRC8 is calculated. As a CRC over two different 2-byte numbers may result with the same CRC, some precautions must be taken by the user. See UC\_E2E\_00072 and

E2E Profile 2 uses an implicit 1-byte Data ID, selected from a List of Data IDs depending on each value of the counter, for calculation of the CRC. See chapter 13 for details on

**[SWS\_E2E\_00050]**⌈The implementation of the E2E Library shall comply with the

requirements for the development of safety-related software for the automotive domain.⌋

The ASIL assigned to the requirements implemented by the E2E library depends on the safety concept of a particular system. Depending on that application, the E2E Library at least may need to comply with an ASIL A, B, C or D development process. Therefore, it may be most efficient to develop the library according to the highest ASIL, which enables

**[SWS\_E2E\_00311]**⌈The configuration of the E2E Library and of the code invoking it (e.g.

E2E wrapper , E2E callouts , E2E transformer) shall be implemented and configured (including configuration options used from other subsystems, e.g. COM signal to I-PDU mapping) according to the requirements for the development of safety-related software

fixed in a future AUTOSAR release, to support a configurable offset.

<span id="page-12-2"></span>the usage and generation of DataIDList for E2E profile 2.

**4.2 Implementation of the E2E Library**

to use the same library for lower ASILs as well.

for the automotive domain.⌋(RS\_E2E\_08528)

<span id="page-12-1"></span>**4.1 Limitations**

UC\_E2E\_00073.

(RS\_E2E\_08527)

14 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

<span id="page-13-0"></span>**5 Dependencies to/from other modules**

**[SWS\_E2E\_00048]**⌈E2E library shall be built of the following files: E2E.h (common

representing the profile) and E2E\_SM.c (for E2E state machine).⌋(RS\_E2E\_08528)

**[SWS\_E2E\_00215]**⌈Files E2E\_PXX.c and E2E.h shall contain implementation parts

The below requirement is redundant with above ones, but important to be stated

**[SWS\_E2E\_00115]**⌈E2E library files (i.e. E2E\_\*.\*) shall not include any RTE

have changed is functionality since R4.0, i.e. it is different in R3.2 and >=R4.0:

This results with a different value of computed CRC of a given buffer.

header), E2E.c (implementation of common parts),E2E\_PXX.c (where XX: e.g. 01, 02, …

It is important to note that the function Crc\_CalculateCRC8 of CRC library / CRC routines

2. The function has different start value and different XOR values (changed from

To have the same results of the functions E2E\_P01Protect() and E2E\_P01Check() in >=R4.0 and R3.2, while using differently functioning CRC library, E2E "compensates" different behavior of the CRC library. This results with different invocation of the CRC

<span id="page-13-1"></span>**5.1.1 Required file structure**

specific of each profile.⌋(RS\_E2E\_08528)

<span id="page-13-2"></span>**5.1.2 Dependency on CRC library**

library by E2E library in >=R4.0 and R3.2.

1. There is an additional parameter Crc\_IsFirstCall

explicitly:

files.⌋(RS\_E2E\_08528)

0x00 to OxFF).

SWS\_E2E\_00050, SWS\_E2E\_00158, SWS\_E2E\_00160, SWS\_E2E\_00161, SWS\_E2E\_00166, SWS\_E2E\_00338, SWS\_E2E\_00339, SWS\_E2E\_00349, SWS\_E2E\_00350, SWS\_E2E\_00373, SWS\_E2E\_00379, SWS\_E2E\_00382, SWS\_E2E\_00385, SWS\_E2E\_00387, SWS\_E2E\_00390, SWS\_E2E\_00391, SWS\_E2E\_00393, SWS\_E2E\_00446, SWS\_E2E\_00447, SWS\_E2E\_00449, SWS\_E2E\_00450, SWS\_E2E\_00452, SWS\_E2E\_00455, SWS\_E2E\_00457, SWS\_E2E\_00458, SWS\_E2E\_00460, SWS\_E2E\_00546, SWS\_E2E\_00547, SWS\_E2E\_00548, SWS\_E2E\_00549, SWS\_E2E\_00550, SWS\_E2E\_00572, SWS\_E2E\_00573, SWS\_E2E\_00574, SWS\_E2E\_00575, SWS\_E2E\_00576, SWS\_E2E\_00577, SWS\_E2E\_00578, SWS\_E2E\_00579, SWS\_E2E\_00580, SWS\_E2E\_00581, SWS\_E2E\_00583, SWS\_E2E\_00584, SWS\_E2E\_00585, SWS\_E2E\_00586, SWS\_E2E\_00587, SWS\_E2E\_00588, SWS\_E2E\_00589, SWS\_E2E\_00590, SWS\_E2E\_91001, SWS\_E2E\_91002, SWS\_E2E\_91003, SWS\_E2E\_91004, SWS\_E2E\_91005, SWS\_E2E\_91006, SWS\_E2E\_91012, SWS\_E2E\_91013, SWS\_E2E\_91014, SWS\_E2E\_91015, SWS\_E2E\_91017, SWS\_E2E\_91018, UC\_E2E\_00304,

15 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

UC\_E2E\_00328

SWS\_E2E\_00011, SWS\_E2E\_00017, SWS\_E2E\_00018, SWS\_E2E\_00020, SWS\_E2E\_00021, SWS\_E2E\_00033, SWS\_E2E\_00048, SWS\_E2E\_00110, SWS\_E2E\_00115, SWS\_E2E\_00152, SWS\_E2E\_00153, SWS\_E2E\_00154, SWS\_E2E\_00158, SWS\_E2E\_00160, SWS\_E2E\_00161, SWS\_E2E\_00166, SWS\_E2E\_00200, SWS\_E2E\_00215, SWS\_E2E\_00311, SWS\_E2E\_00314, SWS\_E2E\_00318, SWS\_E2E\_00319, SWS\_E2E\_00320, SWS\_E2E\_00321, SWS\_E2E\_00322, SWS\_E2E\_00323, SWS\_E2E\_00324, SWS\_E2E\_00325, SWS\_E2E\_00334, SWS\_E2E\_00335, SWS\_E2E\_00336, SWS\_E2E\_00337, SWS\_E2E\_00338, SWS\_E2E\_00339, SWS\_E2E\_00349, SWS\_E2E\_00350, SWS\_E2E\_00353, SWS\_E2E\_00370, SWS\_E2E\_00371, SWS\_E2E\_00373, SWS\_E2E\_00378, SWS\_E2E\_00379, SWS\_E2E\_00380, SWS\_E2E\_00381,

<span id="page-14-0"></span>**6 Requirements traceability**

RS\_E2E\_08527 Implementation of E2E protocol

RS\_E2E\_08528 E2E protocol shall provide

different E2E profiles

shall fulfill ISO 26262

**Requirement Description Satisfied by**

Specification of SW

SWS\_E2E\_00382, SWS\_E2E\_00383, SWS\_E2E\_00384, SWS\_E2E\_00386, SWS\_E2E\_00387, SWS\_E2E\_00388, SWS\_E2E\_00389, SWS\_E2E\_00390, SWS\_E2E\_00391, SWS\_E2E\_00392, SWS\_E2E\_00393, SWS\_E2E\_00437, SWS\_E2E\_00438, SWS\_E2E\_00439, SWS\_E2E\_00440, SWS\_E2E\_00441, SWS\_E2E\_00443, SWS\_E2E\_00444, SWS\_E2E\_00445, SWS\_E2E\_00446, SWS\_E2E\_00447, SWS\_E2E\_00449, SWS\_E2E\_00450, SWS\_E2E\_00451, SWS\_E2E\_00452, SWS\_E2E\_00455, SWS\_E2E\_00456, SWS\_E2E\_00457, SWS\_E2E\_00458, SWS\_E2E\_00459, SWS\_E2E\_00460, SWS\_E2E\_00476, SWS\_E2E\_00477, SWS\_E2E\_00542, SWS\_E2E\_00544, SWS\_E2E\_00545, SWS\_E2E\_00546, SWS\_E2E\_00547, SWS\_E2E\_00548, SWS\_E2E\_00549, SWS\_E2E\_00550, SWS\_E2E\_00551, SWS\_E2E\_00552, SWS\_E2E\_00555, SWS\_E2E\_00556, SWS\_E2E\_00557, SWS\_E2E\_00558, SWS\_E2E\_00559, SWS\_E2E\_00560, SWS\_E2E\_00561, SWS\_E2E\_00562, SWS\_E2E\_00563, SWS\_E2E\_00564, SWS\_E2E\_00565, SWS\_E2E\_00567, SWS\_E2E\_00568, SWS\_E2E\_00569, SWS\_E2E\_00570, SWS\_E2E\_00571, SWS\_E2E\_00572, SWS\_E2E\_00573, SWS\_E2E\_00574, SWS\_E2E\_00575, SWS\_E2E\_00576, SWS\_E2E\_00577, SWS\_E2E\_00578, SWS\_E2E\_00579, SWS\_E2E\_00580, SWS\_E2E\_00581, SWS\_E2E\_00583, SWS\_E2E\_00584, SWS\_E2E\_00585, SWS\_E2E\_00586, SWS\_E2E\_00587, SWS\_E2E\_00588, SWS\_E2E\_00589, SWS\_E2E\_00590, SWS\_E2E\_00591, SWS\_E2E\_10002, SWS\_E2E\_10004, SWS\_E2E\_10005, SWS\_E2E\_91021, UC\_E2E\_00053, UC\_E2E\_00089, UC\_E2E\_00165, UC\_E2E\_00192, UC\_E2E\_00202, UC\_E2E\_00203, UC\_E2E\_00204, UC\_E2E\_00205, UC\_E2E\_00206, UC\_E2E\_00207, UC\_E2E\_00209, UC\_E2E\_00213, UC\_E2E\_00230, UC\_E2E\_00232, UC\_E2E\_00233, UC\_E2E\_00235, UC\_E2E\_00239, UC\_E2E\_00242, UC\_E2E\_00248, UC\_E2E\_00249, UC\_E2E\_00250, UC\_E2E\_00251, UC\_E2E\_00256, UC\_E2E\_00257, UC\_E2E\_00258, UC\_E2E\_00261, UC\_E2E\_00262, UC\_E2E\_00263, UC\_E2E\_00264, UC\_E2E\_00265, UC\_E2E\_00266, UC\_E2E\_00267, UC\_E2E\_00268, UC\_E2E\_00270, UC\_E2E\_00271, UC\_E2E\_00272, UC\_E2E\_00273, UC\_E2E\_00274,

16 of 234 Document ID 428

-C End

AUTOSAR CP R20

:AUTOSAR\_SWS\_E2ELibrary

Communication Protection Library

-to

-End

-11

UC\_E2E\_00275, UC\_E2E\_00277, UC\_E2E\_00278, UC\_E2E\_00279, UC\_E2E\_00280, UC\_E2E\_00288, UC\_E2E\_00289, UC\_E2E\_00290, UC\_E2E\_00292, UC\_E2E\_00293, UC\_E2E\_00296, UC\_E2E\_00297, UC\_E2E\_00300, UC\_E2E\_00301,

SWS\_E2E\_00021, SWS\_E2E\_00022, SWS\_E2E\_00047, SWS\_E2E\_00154, SWS\_E2E\_00214, SWS\_E2E\_00336, SWS\_E2E\_00337, SWS\_E2E\_00439, SWS\_E2E\_00440, SWS\_E2E\_00444, SWS\_E2E\_00445, SWS\_E2E\_00542, SWS\_E2E\_00563, SWS\_E2E\_00564, SWS\_E2E\_00568, SWS\_E2E\_00569, SWS\_E2E\_00591, SWS\_E2E\_91008, SWS\_E2E\_91009, SWS\_E2E\_91019,

SWS\_E2E\_00334, SWS\_E2E\_00335, SWS\_E2E\_00336, SWS\_E2E\_00338, SWS\_E2E\_00339, SWS\_E2E\_00349, SWS\_E2E\_00350, SWS\_E2E\_00373, SWS\_E2E\_00377, SWS\_E2E\_00378, SWS\_E2E\_00385, SWS\_E2E\_00393, SWS\_E2E\_00437, SWS\_E2E\_00438, SWS\_E2E\_00439, SWS\_E2E\_00440, SWS\_E2E\_00441, SWS\_E2E\_00443, SWS\_E2E\_00444, SWS\_E2E\_00445, SWS\_E2E\_00446, SWS\_E2E\_00447, SWS\_E2E\_00448, SWS\_E2E\_00449, SWS\_E2E\_00450, SWS\_E2E\_00451, SWS\_E2E\_00452, SWS\_E2E\_00453, SWS\_E2E\_00455, SWS\_E2E\_00456, SWS\_E2E\_00457, SWS\_E2E\_00458, SWS\_E2E\_00459, SWS\_E2E\_00460, SWS\_E2E\_00461, SWS\_E2E\_00542, SWS\_E2E\_00544, SWS\_E2E\_00545, SWS\_E2E\_00546, SWS\_E2E\_00547, SWS\_E2E\_00548, SWS\_E2E\_00549, SWS\_E2E\_00550, SWS\_E2E\_00551, SWS\_E2E\_00552, SWS\_E2E\_00584, SWS\_E2E\_00585, SWS\_E2E\_00586, SWS\_E2E\_00590, SWS\_E2E\_00592, SWS\_E2E\_00593, SWS\_E2E\_00594, SWS\_E2E\_00595, SWS\_E2E\_00596, SWS\_E2E\_00597, SWS\_E2E\_00598, SWS\_E2E\_00599, SWS\_E2E\_10001, SWS\_E2E\_10002, SWS\_E2E\_10004, SWS\_E2E\_10005, SWS\_E2E\_91001, SWS\_E2E\_91002, SWS\_E2E\_91003, SWS\_E2E\_91004, SWS\_E2E\_91005, SWS\_E2E\_91006, SWS\_E2E\_91008, SWS\_E2E\_91010, SWS\_E2E\_91011, SWS\_E2E\_91012, SWS\_E2E\_91013, SWS\_E2E\_91014, SWS\_E2E\_91015, SWS\_E2E\_91017, SWS\_E2E\_91018, SWS\_E2E\_91019, SWS\_E2E\_91020

UC\_E2E\_00313

SWS\_E2E\_91022

RS\_E2E\_08534 E2E protocol shall provide E2E

RS\_E2E\_08539 An E2E protection mechanism

provided

Check status to the application

RS\_E2E\_08535 - SWS\_E2E\_NA\_00294

for inter-ECU communication of short to large data shall be

17 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

SWS\_E2E\_00340, SWS\_E2E\_00342, SWS\_E2E\_00343, SWS\_E2E\_00344, SWS\_E2E\_00347, SWS\_E2E\_00351, SWS\_E2E\_00352, SWS\_E2E\_00380, SWS\_E2E\_00381, SWS\_E2E\_00383, SWS\_E2E\_00384, SWS\_E2E\_00453, SWS\_E2E\_00454, SWS\_E2E\_00461, SWS\_E2E\_00462, SWS\_E2E\_00476, SWS\_E2E\_00477, SWS\_E2E\_00553, SWS\_E2E\_00554, SWS\_E2E\_00557, SWS\_E2E\_00558, SWS\_E2E\_00561, SWS\_E2E\_00562, SWS\_E2E\_10003, SWS\_E2E\_10006, SWS\_E2E\_10007

SWS\_E2E\_00032

SWS\_E2E\_00038

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_00037

SWS\_E2E\_00037

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

18 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

RS\_E2E\_08548 E2E protocol shall provide E2E

SRS\_BSW\_00003 All software modules shall

SRS\_BSW\_00004 All Basic SW Modules shall

include files

SRS\_BSW\_00005 Modules of the µC Abstraction

SRS\_BSW\_00006 The source code of software

dependent.

SRS\_BSW\_00007 All Basic SW Modules written in

SRS\_BSW\_00009 All Basic SW Modules shall be

SRS\_BSW\_00010 The memory consumption of all

platforms.

SRS\_BSW\_00159 All modules of the AUTOSAR

SRS\_BSW\_00160 Configuration files of AUTOSAR

SRS\_BSW\_00161 The AUTOSAR Basic Software

SRS\_BSW\_00101 The Basic Software Module

common standard.

provide version and identification information

perform a pre-processor check of the versions of all imported

Layer (MCAL) may not have hard coded horizontal interfaces

C language shall conform to the MISRA C 2012 Standard.

documented according to a

Basic SW Modules shall be documented for a defined configuration for all supported

shall be able to initialize variables and hardware in a separate initialization function

SRS\_BSW\_00158 - SWS\_E2E\_NA\_00294

Basic Software shall support a tool based configuration

Basic SW module shall be readable for human beings

shall provide a microcontroller abstraction layer which provides

modules above the µC Abstraction Layer (MCAL) shall not be processor and compiler

overall state to the application

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_00037

SWS\_E2E\_NA\_00294

SWS\_E2E\_00037

SWS\_E2E\_00037

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

19 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

a standardized interface to higher software layers

shall provide a hardware

Modules shall provide configuration rules and

by a function defined in a common API in the Basis-SW

Components shall provide information about their

SW component that is not required in the ECU shall be configurable at pre-compile-time

dependency from faults, signal qualities, driver demands

built inside the Basic Software Modules shall be compatible with the strategy used in the

Modules shall be identified by an unambiguous name

Modules shall only import the

Modules shall use the following data types instead of native C

Modules shall be compiler and

Modules shall not define global

platform independent

SRS\_BSW\_00305 Data types naming convention SWS\_E2E\_NA\_00294

necessary information

Modules shall only export information needed by other

service routines shall be done by the Operating System, complex drivers or modules

constraints to enable plausibility

SRS\_BSW\_00162 The AUTOSAR Basic Software

SRS\_BSW\_00164 The Implementation of interrupt

SRS\_BSW\_00167 All AUTOSAR Basic Software

checks

SRS\_BSW\_00170 The AUTOSAR SW

SRS\_BSW\_00168 SW components shall be tested

SRS\_BSW\_00171 Optional functionality of a Basic-

SRS\_BSW\_00172 The scheduling strategy that is

system

SRS\_BSW\_00300 All AUTOSAR Basic Software

SRS\_BSW\_00301 All AUTOSAR Basic Software

SRS\_BSW\_00302 All AUTOSAR Basic Software

modules

SRS\_BSW\_00304 All AUTOSAR Basic Software

data types

SRS\_BSW\_00306 AUTOSAR Basic Software

SRS\_BSW\_00307 Global variables naming convention

SRS\_BSW\_00308 AUTOSAR Basic Software

abstraction layer

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_00047

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_00047

20 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

data in their header files, but in

Modules shall indicate all global data with read-only purposes by explicitly assigning the const

SRS\_BSW\_00310 API naming convention SWS\_E2E\_NA\_00294 SRS\_BSW\_00312 Shared code shall be reentrant SWS\_E2E\_NA\_00294

> separate the interrupt frame definition from the service

Software Module file shall provide version numbers in the

AUTOSAR Basic Software Modules shall be enumerated according specific rules

Modules shall check passed API parameters for validity

routines and functions that are running in interrupt context shall

Modules shall avoid the duplication of code

macros instead of functions where source code is used and

shall strictly separate error and

shall be specified if it is called from interrupt context or not

shall provide an XML file that contains the meta data

SRS\_BSW\_00327 Error values naming convention SWS\_E2E\_NA\_00294

the C file SRS\_BSW\_00309 All AUTOSAR Basic Software

keyword

SRS\_BSW\_00314 All internal driver modules shall

routine

header file

SRS\_BSW\_00323 All AUTOSAR Basic Software

SRS\_BSW\_00325 The runtime of interrupt service

be kept short

SRS\_BSW\_00328 All AUTOSAR Basic Software

runtime is critical

status information

SRS\_BSW\_00330 It shall be allowed to use

SRS\_BSW\_00331 All Basic Software Modules

SRS\_BSW\_00333 For each callback function it

SRS\_BSW\_00334 All Basic Software Modules

convention

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00337 Classification of development errors

SRS\_BSW\_00335 Status values naming

SRS\_BSW\_00318 Each AUTOSAR Basic

SRS\_BSW\_00321 The version numbers of

SWS\_E2E\_00216, SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_00037

SWS\_E2E\_00037

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

21 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

SRS\_BSW\_00339 Reporting of production relevant error status

informations

SRS\_BSW\_00342 It shall be possible to create an

SRS\_BSW\_00343 The unit of time for specification

SRS\_BSW\_00344 BSW Modules shall support

SRS\_BSW\_00345 BSW Modules shall support

SRS\_BSW\_00346 All AUTOSAR Basic Software

SRS\_BSW\_00348 All AUTOSAR standard types

SRS\_BSW\_00350 All AUTOSAR Basic Software

errors.

SRS\_BSW\_00351 Encapsulation of compiler

SRS\_BSW\_00353 All integer type definitions of

header

SRS\_BSW\_00357 For success/failure of an API

be defined

SRS\_BSW\_00359 All AUTOSAR Basic Software

void if possible

SRS\_BSW\_00358 The return type of init()

type header file

SRS\_BSW\_00347 A Naming seperation of

contains all needed

code, even mixed

physical time unit

link-time configuration

pre-compile configuration

basic set of module files

different instances of BSW drivers shall be in place

and constants shall be placed and organized in a standard

specific methods to map objects

call a standard return type shall

Modules callback functions shall avoid return types other than

functions implemented by AUTOSAR Basic Software Modules shall be void

target and compiler specific scope shall be placed and organized in a single type

Modules shall allow the enabling/disabling of detection and reporting of development

Modules shall provide at least a

AUTOSAR ECU out of modules provided as source code and modules provided as object

and configuration of Basic SW modules shall be preferably in

SRS\_BSW\_00341 Module documentation shall

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_00049, SWS\_E2E\_NA\_00294

22 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

SRS\_BSW\_00360 AUTOSAR Basic Software

SRS\_BSW\_00361 All mappings of not

Modules callback functions are allowed to have parameters

Modules shall not return specific development error codes via the

as API parameter is forbidden for all AUTOSAR Basic Software Modules

each AUTOSAR Basic Software

shall provide a readable module

Module shall be named according the defined

vendor identification

report wake-up reasons

return a module specific types

provide a module identifier in the header file and in the module XML description file.

stored in memory shall be placed into separate c-files

specifications shall specify which other configuration files from other modules they use at

specifications shall specify at least in the description which other modules they require

configuration for detecting an

SRS\_BSW\_00385 List possible error notifications SWS\_E2E\_NA\_00294

least in the description

SRS\_BSW\_00381 - SWS\_E2E\_NA\_00294

standardized keywords of compiler specific scope shall be placed and organized in a compiler specific type and

keyword header

SRS\_BSW\_00369 All AUTOSAR Basic Software

SRS\_BSW\_00371 The passing of function pointers

SRS\_BSW\_00373 The main processing function of

convention

SRS\_BSW\_00374 All Basic Software Modules

SRS\_BSW\_00375 Basic Software Modules shall

SRS\_BSW\_00377 A Basic Software Module can

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type

SRS\_BSW\_00379 All software modules shall

SRS\_BSW\_00380 Configuration parameters being

SRS\_BSW\_00383 The Basic Software Module

SRS\_BSW\_00384 The Basic Software Module

SRS\_BSW\_00386 The BSW shall specify the

error

API

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

23 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

SRS\_BSW\_00388 Containers shall be used to

object

SRS\_BSW\_00390 Parameter content shall be

SRS\_BSW\_00394 The Basic Software Module

SRS\_BSW\_00395 The Basic Software Module

SRS\_BSW\_00396 The Basic Software Module

parameters

dependencies

SRS\_BSW\_00397 The configuration parameters in

SRS\_BSW\_00398 The link-time configuration is

before linking

SRS\_BSW\_00399 Parameter-sets shall be located

SRS\_BSW\_00400 Parameter shall be selected

started

SRS\_BSW\_00401 Documentation of multiple

SRS\_BSW\_00402 Each module shall provide

SRS\_BSW\_00403 The Basic Software Module

SRS\_BSW\_00404 BSW Modules shall support

SRS\_BSW\_00405 BSW Modules shall support

group configuration parameters that are defined for the same

unique within the module

SRS\_BSW\_00389 Containers shall have names SWS\_E2E\_NA\_00294

SRS\_BSW\_00392 Parameters shall have a type SWS\_E2E\_NA\_00294 SRS\_BSW\_00393 Parameters shall have a range SWS\_E2E\_NA\_00294

> specifications shall specify the scope of the configuration

specifications shall specify the supported configuration classes

specifications shall list all configuration parameter

for changing values and multiplicities for each parameter/container

pre-compile time are fixed before compilation starts

achieved on object code basis in the stage after compiling and

in a separate segment and shall

from multiple sets of parameters after code has been loaded and

be loaded after the code

instances of configuration parameters shall be available

specifications shall specify for each parameter/container whether it supports different values or multiplicity in different

version information

configuration sets

post-build configuration

multiple configuration sets

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

24 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

SRS\_BSW\_00406 A static status variable denoting

module is called

SRS\_BSW\_00407 Each BSW module shall provide

SRS\_BSW\_00408 All AUTOSAR Basic Software

rule

SRS\_BSW\_00409 All production code error ID

SRS\_BSW\_00410 Compiler switches shall have defined values

SRS\_BSW\_00411 All AUTOSAR Basic Software

SRS\_BSW\_00413 An index-based accessing of

SRS\_BSW\_00414 Init functions shall have a

SRS\_BSW\_00415 Interfaces which are provided

header file

SRS\_BSW\_00416 The sequence of modules to be

SRS\_BSW\_00417 Software which is not part of the

operational.

separate c-file

SRS\_BSW\_00422 Pre-de-bouncing of error status

DEM

SRS\_BSW\_00419 If a pre-compile time

shall be done

if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW

a function to read out the version information of a dedicated module implementation

Modules configuration parameters shall be named according to a specific naming

symbols are defined by the Dem module and shall be retrieved by the other BSW

Modules shall apply a naming rule for enabling/disabling the

the instances of BSW modules

exclusively for one module shall be separated into a dedicated

initialized shall be configurable

SW-C shall report error events only after the DEM is fully

configuration parameter is implemented as "const" it should be placed into a

information is done within the

pointer to a configuration structure as single parameter

SRS\_BSW\_00412 - SWS\_E2E\_NA\_00294

modules from Dem configuration

existence of the API

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

25 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

SRS\_BSW\_00423 BSW modules with AUTOSAR

Template

SRS\_BSW\_00424 BSW module main processing

SRS\_BSW\_00425 The BSW module description

objects

SRS\_BSW\_00426 BSW Modules shall ensure data

SRS\_BSW\_00427 ISR functions shall be defined

SRS\_BSW\_00428 A BSW module shall state if its

SRS\_BSW\_00432 Modules should have separate

data path

SRS\_BSW\_00433 Main processing functions are

SRS\_BSW\_00437 Memory mapping shall provide

SRS\_BSW\_00438 Configuration data shall be

SRS\_BSW\_00439 Enable BSW modules to handle interrupts

SRS\_BSW\_00440 The callback function invocation

API

SRS\_BSW\_00441 Naming convention for type,

SRS\_BSW\_00448 Module SWS shall not contain

Modules

SRS\_BSW\_00447 Standardizing Include file

macro and function

structure of BSW Modules Implementing Autosar Service

requirements from Other

BSW Scheduler

defined in a structure

order or sequence

enter a wait state

interfaces shall be describable with the means of the SW-C

functions shall not be allowed to

template shall provide means to model the defined trigger conditions of schedulable

consistency of data which is shared between BSW modules

and documented in the BSW module description template

main processing function(s) has to be executed in a specific

main processing functions for read/receive and write/transmit

only allowed to be called from task bodies provided by the

the possibility to define RAM segments which are not to be initialized during startup

by the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call

SRS\_BSW\_00429 Access to OS is restricted SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

26 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

SRS\_BSW\_00449 BSW Service APIs used by

immediately

harmonized

SRS\_BSW\_00454 An alternative interface without

available.

Modules

SRS\_BSW\_00458 Classification of production errors

SRS\_BSW\_00461 Modules called by generic

SRS\_BSW\_00462 All Standardized Autosar

SRS\_BSW\_00463 Naming convention of callout prototypes

SRS\_BSW\_00464 File names shall be considered

SRS\_BSW\_00465 It shall not be allowed to name

production errors

used

letters

SRS\_BSW\_00466 Classification of extended

EcuM

SRS\_BSW\_00467 The init / deinit services shall

SRS\_BSW\_00457 Callback functions of

SRS\_BSW\_00459 It shall be possible to

SRS\_BSW\_00456 A Header file shall be defined in

the Basis SW

different partitions

generic module

modules shall satisfy all interfaces requested by the

Interfaces shall have unique requirement Id / number

case sensitive regardless of the filesystem in which they are

any two files so that they only differ by the cases of their

only be called by BswM or

SRS\_BSW\_00451 Hardware registers shall be

SRS\_BSW\_00450 A Main function of a un-

SRS\_BSW\_00453 BSW Modules shall be

Autosar Application Software shall return a Std\_ReturnType

initialized module shall return

protected if concurrent access to these registers occur

a parameter of category DATA\_REFERENCE shall be

order to harmonize BSW

components shall be invoked by

concurrently execute a service offered by a BSW module in

SRS\_BSW\_00460 Reentrancy Levels SWS\_E2E\_NA\_00294

Application software

SRS\_BSW\_00452 Classification of runtime errors SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

27 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

SRS\_BSW\_00469 Fault detection and healing of

SRS\_BSW\_00470 Execution frequency of

SRS\_BSW\_00471 Do not cause dead-locks on

errors

root cause.

SRS\_BSW\_00479 Interfaces for handling request

SRS\_BSW\_00480 NullPointer Errors shall follow a naming rule

naming rule

SRS\_BSW\_00482 Get Version Informationfunction

SRS\_LIBS\_00001 The functional behavior of each

configurable

application SW-Cs

until the shutdown

through a port interface

header file with its public

name, the behavior and the parameters shall not evolve once it is a part of an AUTOSAR final release

SRS\_LIBS\_00002 A library shall be operational

SRS\_LIBS\_00003 A library shall be operational

SRS\_LIBS\_00004 Using libraries shall not pass

SRS\_LIBS\_00005 Each library shall provide one

interface

SRS\_LIBS\_00008 For a given function prototype

SRS\_LIBS\_00009 All library functions shall be reentrant

SRS\_LIBS\_00007 Using a library should be documented

SRS\_BSW\_00483 BSW Modules shall handle

SRS\_BSW\_00481 Invalid configuration set

be specified in C90

from external devices

SRS\_BSW\_00477 The functional interfaces of

SRS\_BSW\_00472 Avoid detection of two

production errors

production errors and extended

detection of production errors -

previously detected production

production errors with the same

AUTOSAR BSW modules shall

selection errors shall follow a

shall follow a naming rule

buffer alignments internally

library functions shall not be

before all BSW modules and

SRS\_BSW\_00473 Classification of transient faults SWS\_E2E\_NA\_00294

SRS\_BSW\_00478 Timing limits of main functions SWS\_E2E\_NA\_00294

production error detection

the ability to heal from

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

28 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

SRS\_LIBS\_00010 A library shall define its own

SRS\_LIBS\_00011 All function names and type

SRS\_LIBS\_00012 Passing parameters with

in SWS

short name\_"

SRS\_LIBS\_00013 The error cases, resulting in the

SRS\_LIBS\_00015 It shall be possible to configure

all callers

the market

SRS\_LIBS\_00018 A library function may only call library functions

SRS\_LIBS\_08518 The CRC Library shall provide

SRS\_LIBS\_08521 All CRC routines shall allow

SRS\_LIBS\_08525 The CRC library shall support

polynomials

SRS\_LIBS\_08526 The CRC Library shall support

calculation

or memory usage

a large data block

the standard generator

current standards of CRC

SRS\_LIBS\_00017 Usage of macros should be avoided

SRS\_LIBS\_00016 A SW-C may use a non-

specific types in the library header file if and only if they are not yet defined by AUTOSAR

names shall start with "Library

check at runtime of the value of input parameters, shall be listed

the microcontroller so that the library code is shared between

AUTOSAR library available on

different calculation methods, optimizing either performance

step-by-step-wise calculation of

structure shall be allowed

29 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Libraries have no configuration and therefore a tracing of development errors cannot be disabled or enabled. Thus, there is no possibility to classify errors detected by libraryinternal mechanisms as development or production errors. Moreover, Libraries cannot call BSW modules (e.g. DEM or DET). Therefore, the errors detected by library-internal mechanisms are reported to callers synchronously. Note that both CRC Library and E2E

**[SWS\_E2E\_00049]**⌈The E2E library shall not contain library-internal mechanisms for

**[SWS\_E2E\_00011]**⌈The E2E Library shall report errors detected by library-internal

**[SWS\_E2E\_00216]**⌈The E2E Library shall not call BSW modules for error reporting (in

particular DEM and DET), nor for any other purpose. The E2E Library shall not call RTE.⌋

mechanisms to callers of E2E functions through return value.⌋(RS\_E2E\_08528)

Library are not BSW Modules; Libraries are allowed to call each other.

error detection to be traced as development errors.⌋(SRS\_BSW\_00369)

<span id="page-28-0"></span>**7 Functional specification**

<span id="page-28-1"></span>**7.1 Error classification**

(SRS\_BSW\_00339)

NULL 0x13

WRONG 0x17

WRONGSTATE 0x1A

30 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

<span id="page-29-0"></span>**7.1.1 Development Errors** 

**[SWS\_E2E\_00047]**⌈

specific return values.

<span id="page-29-1"></span>corresponding error handling.

**7.1.2 Runtime Errors**

<span id="page-29-2"></span>There are no runtime errors.

**7.1.3 Transient Faults**

<span id="page-29-3"></span>There are no transient faults.

**7.1.4 Production Errors**

<span id="page-29-4"></span>There are no production errors.

**7.1.5 Extended Production Errors**

There are no extened production errors.

The following error flags for errors shall be used by all E2E Library functions:

At least one pointer parameter is a NULL pointer E2E\_E\_INPUTERR\_

At least one input parameter is erroneous, e.g. out of range E2E\_E\_INPUTERR\_

Function executed in wrong state E2E\_E\_

An internal library error has occurred (e.g. error detected by

⌋(SRS\_BSW\_00337, SRS\_BSW\_00323, RS\_E2E\_08534)

do caller of E2E shall handle it".⌋(RS\_E2E\_08528)

*Type of error Related error code Error* 

program flow monitoring, violated invariant or postcondition) E2E\_E\_INTERR 0x19

The range 0x80..0xFE is foreseen only for extending the AUTOSAR profiles with vendor

**[UC\_E2E\_00313]**⌈The caller of the E2E functions E2E\_PXXProtect() / E2E\_PXXCheck() shall handle the errors/stati defined in SWS\_E2E\_00047 according to the column "How

In other words, the E2E libary does not define any integration errors for itself. However,

the caller of E2E library uses the return values of E2E functions and does the

AUTOSAR CP R20-11

*value*

31 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

<span id="page-30-0"></span>**8 API specification**

**8.1 Imported types**

**[SWS\_E2E\_00017]**⌈

<span id="page-30-2"></span>⌋(RS\_E2E\_08528)

following rules:

**8.2 Type definitions**

1. The offset is in bits,

Std

This chapter specifies the API of E2E Library.

<span id="page-30-1"></span>by table specification items (e.g. [SWS\_E2E\_00018]).

*Module Header File Imported Type*

Members of the configuration structures (e.g. in Figure 8-1) are in alphabetical order. However, for implementation, the sequence of members of this data structure is provided

In this chapter, all types and #defines included from the following files are listed:

Std\_Types.h Std\_MessageResultType

Std\_Types.h Std\_MessageTypeType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

This chapter defines the data types defined by E2E Library that are visible to the callers.

Some attributes shown below define data offset. The offset is defined according to the

2. Within a byte, bits are numbered from 0 upwards, with bit 0 being the least significant bit (regardless of the microcontroller or bus endianness).

**Data[0]** 7 6 5 4 3 2 1 0

**Data[1]** 15 14 13 12 11 10 9 8

**Data[2]** 23 22 21 20 19 18 17 16

**MSB LSB**

CRC with bit offset 0

User data with bit offset 20 User data with bit offset 16

User data with bit offset 12 Counter with offset 8

Example 1 - Counter with bit offset = 8 on MSB microcontroller:

> «enumeration» E2E\_P01Types:: E2E\_P01DataIDMode E2E\_P01\_DATAID\_BOTH = 0 E2E\_P01\_DATAID\_ALT = 1 E2E\_P01\_DATAID\_LOW = 2 E2E\_P01\_DATAID\_NIBBLE = 3

32 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

(otherwise it is ignored by E2E Library).

"Configuration constraints on Data IDs".

*Comment* Bit offset of Counter in MSB first order. CounterOffset shall be a multiple

*Comment* Bit offset of CRC (i.e. since \*Data) in MSB first order. The offset shall be a multiple of 8. In variants 1A, 1B, and 1C, CRCOffset is 0.

constraints on the selection of ID values, described in section

A unique identifier, for protection against masquerading. There are some

Bit offset of the low nibble of the high byte of Data ID. This parameter is used by E2E Library only if DataIDMode = E2E\_P01\_DATAID\_NIBBLE

of 4. In variants 1A, 1B, and 1C, CounterOffset is 8.

Note: Since AUTOSAR 4.1.1, type names were renamed. If an existing application using E2E Library requires compatibility of interfaces to previous release versions, then the

<span id="page-31-0"></span>**8.2.1 E2E Profile 1 types**

**Figure 8-1: E2E Profile 1 configuration**

«structure» E2E\_P01Types::E2E\_P01ConfigType

*Name* E2E\_P01ConfigType

CounterOffset

CRCOffset

DataID

*Comment*

*Comment*

*Type* uint16

*Type* uint16

*Type* uint16

DataIDNibbleOffset

*Type* uint16

**8.2.1.1 E2E\_P01ConfigType**

- DataIDMode: E2E\_P01DataIDMode - DataIDNibbleOffset: uint16 - DataLength: uint16 - MaxDeltaCounterInit: uint8 - MaxNoNewOrRepeatedData: uint8

**[SWS\_E2E\_00018]**⌈

- CounterOffset: uint16 - CRCOffset: uint16 - DataID: uint16

- SyncCounterInit: uint8

*Kind* Structure

*Elements*

header file E2E.h shall contain following type definitions: typedef E2E\_P01ProtectStateType E2E\_P01SenderStateType; typedef E2E\_P01CheckStateType E2E\_P01ReceiverStateType; typedef E2E\_P01CheckStatusType E2E\_P01ReceiverStatusType;

For DataIDMode different than E2E\_P01\_DATAID\_NIBBLE, Data IDNibbleOffset shall be initialized to 0 (even if it is ignored by E2E

*Comment* Inclusion mode of ID in CRC computation (both bytes, alternating, or low

Initial maximum allowed gap between two counter values of two

the receiver can accept Counters with values 2 and 3, but not 4.

*Comment* The maximum amount of missing or repeated Data which the receiver

does not expect to exceed under normal communication conditions.

Number of Data required for validating the consistency of the counter that must be received with a valid counter (i.e. counter within the allowed lockin range) after the detection of an unexpected behavior of a received

consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounterInit is 1, then at the next reception

Note that if the receiver does not receive new Data at a consecutive read,

*Comment* Length of data, in bits. The value shall be a multiple of 8.

then the receiver increments the tolerance by 1.

*Description* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 1. For each

transmitted Data, there is an instance of this typedef.

Library).

*Type* E2E\_P01DataIDMode

byte only of ID included).

DataIDMode

DataLength

*Type* uint16

MaxDeltaCounterInit

MaxNoNewOrRepeatedData

counter.

*Type* uint8

*Type* uint8

SyncCounterInit

*Type* uint8

*Comment*

*Available* 

diagram.

*via* E2E.h

⌋(RS\_E2E\_08528)

**[SWS\_E2E\_00200]**⌈

**8.2.1.2 E2E\_P01DataIDMode**

*Name* E2E\_P01DataIDMode

*Comment*

33 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Note: The values for the enumeration constants are specified on the associated UML

Two bytes are included in the CRC (double ID configuration) This

One of the two bytes byte is included, alternating high and low byte, depending on parity of the counter (alternating ID

configuration). For an even counter, the low byte is included. For an odd counter, the high byte is included. This is used in E2E

Only the low byte is included, the high byte is never used. This is

The low byte is included in the implicit CRC calculation, the low nibble of the high byte is transmitted along with the data (i.e. it is explicitly included), the high nibble of the high byte is not used. This is applicable for the IDs up to 12 bits. This is used in E2E

applicable if the IDs in a particular system are 8 bits.

Counter to be used for protecting the next Data. The initial value is 0, which means that the first Data will have the counter 0. After the

protection by the Counter, the Counter is incremented modulo 0xF. The value 0xF is skipped (after 0xE the next is 0x0), as 0xF value represents

34 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

the error value. The four high bits are always 0.

*Description* State of the sender for a Data protected with E2E Profile 1.

*Kind* Enumeration

E2E\_P01\_ DATAID\_ BOTH

E2E\_P01\_ DATAID\_ ALT

E2E\_P01\_ DATAID\_ LOW

E2E\_P01\_ DATAID\_ NIBBLE

**8.2.1.3 E2E\_P01ProtectStateType**

*Name* E2E\_P01ProtectStateType

Counter

*Comment*

*Type* uint8

0

1

2

3

variant 1B.

variant 1C.

*Description* The Data ID is two bytes long in E2E Profile 1. There are four inclusion modes how the implicit two-byte Data ID is included in the one-byte CRC.

is used in E2E variant 1A.

*Range*

*Available* 

*Elements*

*Available* 

*via* E2E.h

⌋(RS\_E2E\_08528)

*via* E2E.h

⌋(RS\_E2E\_08528)

**[SWS\_E2E\_00020]**⌈

*Kind* Structure

«enumeration» E2E\_P01Types::E2E\_P01CheckStatusType

E2E\_P01STATUS\_OK = 0x00 E2E\_P01STATUS\_NONEWDATA = 0x01 E2E\_P01STATUS\_WRONGCRC = 0x02 E2E\_P01STATUS\_SYNC = 0x03 E2E\_P01STATUS\_INITIAL = 0x04 E2E\_P01STATUS\_REPEATED = 0x08 E2E\_P01STATUS\_OKSOMELOST = 0x20 E2E\_P01STATUS\_WRONGSEQUENCE = 0x40

35 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Note: The values for the enumeration constants are specified on the associated UML diagram. Note that in previous SWS E2E versions, E2E\_P01STATUS\_OK was equal to

> Counter value most recently received. If no data has been yet received, then the value is 0x0. After each reception, the counter is updated with

*Comment* MaxDeltaCounter specifies the maximum allowed difference between two counter values of consecutively received valid messages.

*Comment* If true means that no correct data (with correct Data ID and CRC) has been yet received after the receiver initialization or reinitialization.

> Indicates to E2E Library that a new data is available for Library to be checked. This attribute is set by the E2E Library caller, and not by the

Number of data (messages) lost since reception of last valid one. This attribute is set only if Status equals E2E\_P01STATUS\_OK or E2E\_ P01STATUS\_OKSOMELOST. For other values of Status, the value of

**8.2.1.4 E2E\_P01CheckStateType**

«structure» E2E\_P01Types::E2E\_P01CheckStateType

**Figure 8-2: E2E Profile 1 check state type**

*Name* E2E\_P01CheckStateType

*Comment*

LastValidCounter

*Type* uint8

MaxDeltaCounter

*Type* uint8

WaitForFirstData

*Type* boolean

NewDataAvailable

*Comment*

LostData

*Comment*

*Type* uint8

*Type* boolean

E2E Library.

the value received.

**[SWS\_E2E\_00021]**⌈

+ SyncCounter: uint8 + WaitForFirstData: boolean

+ LastValidCounter: uint8 + LostData: uint8 + MaxDeltaCounter: uint8 + NewDataAvailable: boolean + NoNewOrRepeatedDataCounter: uint8 + Status: E2E\_P01CheckStatusType

*Kind* Structure

*Elements*

0x10.

LostData is undefined. E2E\_P01CheckStatusType Status Result of the

Number of Data required for validating the consistency of the counter that must be received with a valid counter (i.e. counter within the allowed lockin range) after the detection of an unexpected behavior of a received

> OK: The new data has been received according to communication medium, the CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_ OKSOMELOST. This means that no Data has been

Error: the Check function has been invoked but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been

Error: The data has been received according to communication medium, but 1. the CRC is incorrect (applicable for all E2E Profile 1 configurations) or 2. the low nibble of the high byte of Data ID is incorrect (applicable only for E2E Profile 1 with E2E\_P01Data

IDMode = E2E\_P01\_DATAID\_NIBBLE).

lost since the last correct data reception.

consequently executed.

verification of the Data, determined by the Check function.

*Comment* Result of the verification of the Data, determined by the Check function.

*Comment* Amount of consecutive reception cycles in which either (1) there was no

new data, or (2) when the data was repeated.

Status

SyncCounter

*Comment*

⌋(RS\_E2E\_08528, RS\_E2E\_08534)

**8.2.1.5 E2E\_P01CheckStatusType**

*Name* E2E\_P01CheckStatusType

E2E\_P01STATUS\_OK 0x00

NONEWDATA 0x01

WRONGCRC 0x02

E2E\_P01STATUS\_

E2E\_P01STATUS\_

*Available* 

*Range*

*via* E2E.h

**[SWS\_E2E\_00022]**⌈

*Kind* Enumeration

*Type* uint8

*Type* uint8

*Type* E2E\_P01CheckStatusType

counter.

NoNewOrRepeatedDataCounter

*Description* State of the receiver for a Data protected with E2E Profile 1.

36 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

The two above errors can be a result of corruption,

NOT VALID: The new data has been received after detection of an unexpected behavior of counter. The data has a correct CRC and a counter within the expected range with respect to the most recent Data received, but the determined continuity check for the

Initial: The new data has been received according to communication medium, the CRC is correct, but this is the first Data since the receiver's initialization or reinitialization, so the Counter cannot be verified yet.

Error: The new data has been received according to communication medium, the CRC is correct, but the Counter is identical to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST.

OK: The new data has been received according to communication medium, the CRC is correct, the Counter is incremented by DeltaCounter (1 < Delta Counter = MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_ OKSOMELOST. This means that some Data in the sequence have been probably lost since the last correct/initial reception, but this is within the

Error: The new data has been received according to communication medium, the CRC is correct, but the Counter Delta is too big (DeltaCounter > MaxDelta Counter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_

OKSOMELOST. This means that too many Data in the sequence have been probably lost since the last

incorrect addressing or masquerade.

counter is not finalized yet.

configured tolerance range.

correct/initial reception.

*Description* Result of the verification of the Data in E2E Profile 1, determined by the Check

E2E\_P01STATUS\_

E2E\_P01STATUS\_

E2E\_P01STATUS\_

E2E\_P01STATUS\_

E2E\_P01STATUS\_

function.

**8.2.2 E2E Profile 2 types**

file E2E.h shall contain following type definitions:

typedef E2E\_P02ProtectStateType E2E\_P02SenderStateType; typedef E2E\_P02CheckStateType E2E\_P02ReceiverStateType; typedef E2E\_P02CheckStatusType E2E\_P02ReceiverStatusType;

*Available* 

*via* E2E.h

<span id="page-36-0"></span>⌋(RS\_E2E\_08534)

SYNC 0x03

INITIAL 0x04

REPEATED 0x08

OKSOMELOST 0x20

WRONGSEQUENCE 0x40

37 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Since AUTOSAR 4.1.1, type names were renamed. If an existing application using E2E Library requires compatibility of interfaces to previous release versions, then the header

38 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

The position of the counter and CRC is not configurable in profile 2.

Non-modifiable configuration of the data element sent over an RTE port, for E2E

*Comment* Offset of the E2E header in the Data[] array in bits. It shall be: 0 <= Offset <= DataLength-(2\*8).

*Comment* Length of Data, in bits. The value shall be a multiple of 8.

*Comment* An array of appropriately chosen Data IDs for protection against

then the receiver increments the tolerance by 1.

Initial maximum allowed gap between two counter values of two

the receiver can accept Counters with values 2 and 3, but not 4.

*Comment* The maximum amount of missing or repeated Data which the receiver

does not expect to exceed under normal communication conditions.

Number of Data required for validating the consistency of the counter that must be received with a valid counter (i.e. counter within the allowed lockin range) after the detection of an unexpected behavior of a received

consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounterInit is 1, then at the next reception

Note that if the receiver does not receive new Data at a consecutive read,

**8.2.2.1 E2E\_P02ConfigType**

*Name* E2E\_P02ConfigType

DataLength

DataIDList

*Size* 16

MaxDeltaCounterInit

MaxNoNewOrRepeatedData

counter.

*Type* uint8

*Type* uint8

SyncCounterInit

*Type* uint8

*Type* uint16

*Comment*

Offset

profile 2.

*Comment*

*Type* uint16

*Type* Array of uint8

masquerading.

**[SWS\_E2E\_00152]**⌈

*Kind* Structure

*Elements*

*Description*

Counter to be used for protecting the Data. The initial value is 0. As the counter is incremented before sending, the first Data will have the

> «enumeration» E2E\_P02Types::E2E\_P02CheckStatusType

E2E\_P02STATUS\_OK = 0x00 E2E\_P02STATUS\_NONEWDATA = 0x01 E2E\_P02STATUS\_WRONGCRC = 0x02 E2E\_P02STATUS\_SYNC = 0x03 E2E\_P02STATUS\_INITIAL = 0x04 E2E\_P02STATUS\_REPEATED = 0x08 E2E\_P02STATUS\_OKSOMELOST = 0x20 E2E\_P02STATUS\_WRONGSEQUENCE = 0x40

39 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Comment* Counter of last valid received message.

Note that in previous SWS E2E versions, E2E\_P02STATUS\_OK was equal to 0x10.

*Available* 

*Elements*

*Available* 

*via* E2E.h

⌋(RS\_E2E\_08528)

*via* E2E.h

⌋(RS\_E2E\_08528)

**[SWS\_E2E\_00153]**⌈

*Kind* Structure

**8.2.2.2 E2E\_P02ProtectStateType**

*Name* E2E\_P02ProtectStateType

Counter

*Comment*

**8.2.2.3 E2E\_P02CheckStateType**

«structure» E2E\_P02Types::E2E\_P02CheckStateType

**Figure 8-3: E2E Profile 2 check state**

*Name* E2E\_P02CheckStateType

LastValidCounter

*Type* uint8

**[SWS\_E2E\_00154]**⌈

+ LastValidCounter: uint8 + LostData: uint8 + MaxDeltaCounter: uint8 + NewDataAvailable: boolean + NoNewOrRepeatedDataCounter: uint8 + Status: E2E\_P02CheckStatusType

+ SyncCounter: uint8 + WaitForFirstData: boolean

*Kind* Structure

*Elements*

*Type* uint8

counter value 1

*Description* State of the sender for a Data protected with E2E Profile 2.

*Comment* MaxDeltaCounter specifies the maximum allowed difference between two counter values of consecutively received valid messages.

*Comment* If true means that no correct data (with correct Data ID and CRC) has been yet received after the receiver initialization or reinitialization.

*Comment* Number of data (messages) lost since reception of last valid one.

*Comment* Result of the verification of the Data, determined by the Check function.

*Comment* Amount of consecutive reception cycles in which either (1) there was no

new data, or (2) when the data was repeated.

Number of Data required for validating the consistency of the counter that must be received with a valid counter (i.e. counter within the allowed lockin range) after the detection of an unexpected behavior of a received

Indicates to E2E Library that a new data is available for Library to be checked. This attribute is set by the E2E Library caller, and not by the

40 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

MaxDeltaCounter

*Type* uint8

WaitForFirstData

*Type* boolean

NewDataAvailable

*Comment*

LostData

Status

SyncCounter

*Comment*

⌋(RS\_E2E\_08528, RS\_E2E\_08534)

*Available* 

*via* E2E.h

*Type* uint8

*Type* uint8

*Type* uint8

*Type* boolean

E2E Library.

*Type* E2E\_P02CheckStatusType

counter.

NoNewOrRepeatedDataCounter

*Description* State of the sender for a Data protected with E2E Profile 2.

OK: The new data has been received according to communication medium, the CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_ OKSOMELOST. This means that no Data has been

Error: the Check function has been invoked but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been

communication medium, but the CRC is incorrect.

NOT VALID: The new data has been received after detection of an unexpected behavior of counter. The data has a correct CRC and a counter within the expected range with respect to the most recent Data received, but the determined continuity check for the

Initial: The new data has been received according to communication medium, the CRC is correct, but this is the first Data since the receiver's initialization or reinitialization, so the Counter cannot be verified yet.

Error: The new data has been received according to communication medium, the CRC is correct, but the Counter is identical to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST.

OK: The new data has been received according to communication medium, the CRC is correct, the Counter is incremented by DeltaCounter (1 < Delta Counter =MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_ OKSOMELOST. This means that some Data in the sequence have been probably lost since the last correct/initial reception, but this is within the

Error: The new data has been received according to communication medium, the CRC is correct, but the Counter Delta is too big (DeltaCounter > MaxDelta Counter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_

OKSOMELOST. This means that too many Data in

lost since the last correct data reception.

consequently executed.

counter is not finalized yet.

configured tolerance range.

WRONGCRC 0x02 Error: The data has been received according to

41 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Note: The values for the enumeration constants are specified on the associated UML

**8.2.2.4 E2E\_P02CheckStatusType**

*Name* E2E\_P02CheckStatusType

E2E\_P02STATUS\_OK 0x00

NONEWDATA 0x01

SYNC 0x03

INITIAL 0x04

REPEATED 0x08

OKSOMELOST 0x20

WRONGSEQUENCE 0x40

E2E\_P02STATUS\_

E2E\_P02STATUS\_

E2E\_P02STATUS\_

E2E\_P02STATUS\_

E2E\_P02STATUS\_

E2E\_P02STATUS\_

E2E\_P02STATUS\_

diagram.

*Range*

**[SWS\_E2E\_00214]**⌈

*Kind* Enumeration

the sequence have been probably lost since the last

correct/initial reception.

*Description* Result of the verification of the Data in E2E Profile 2, determined by the Check

function.

**8.2.3 E2E Profile 4 types**

«structure» E2E\_P04Types:: E2E\_P04ConfigType

+ DataID: uint32 + MaxDataLength: uint16 + MaxDeltaCounter: uint16 + MinDataLength: uint16 + Offset: uint16

**Figure 8-4: E2E Profile 4 configuration**

*Name* E2E\_P04ConfigType

DataID

Offset

*Comment*

MinDataLength

*Type* uint16

Length.

*Type* uint32

*Type* uint16

*Comment* A system-unique identifier of the Data.

low Byte is written to Byte 2.

**8.2.3.1 E2E\_P04ConfigType**

**[SWS\_E2E\_00334]**⌈

*Kind* Structure

*Elements*

*Available* 

*via* E2E.h

<span id="page-41-0"></span>⌋(RS\_E2E\_08534)

42 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Comment* Minimal length of Data, in bits. E2E checks that Length is >= MinData

Bit offset of the first bit of the E2E header from the beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(12\*8). Example: If Offset equals 8, then the high byte of the E2E Length (16 bit) is written to Byte 1, the

43 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Note: The values for the enumeration constants are specified only on the associated

MaxDataLength

*Type* uint16

MaxDeltaCounter

*Type* uint16

*Comment*

⌋(RS\_E2E\_08528, RS\_E2E\_08539)

**8.2.3.2 E2E\_P04ProtectStateType**

*Name* E2E\_P04ProtectStateType

Counter

*Comment*

⌋(RS\_E2E\_08528, RS\_E2E\_08539)

**8.2.3.3 E2E\_P04CheckStateType**

UML diagram (not in the table).

*Type* uint16

*Available* 

*Elements*

*Available* 

*via* E2E.h

*via* E2E.h

**[SWS\_E2E\_00335]**⌈

*Kind* Structure

DataLength.

*Comment* Maximal length of Data, in bits. E2E checks that DataLength is <= Max

accept Counters with values 2, 3 or 4.

transmitted Data, there is an instance of this typedef.

reported to the caller.

*Description* State of the sender for a Data protected with E2E Profile 4.

*Description* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 4. For each

Maximum allowed gap between two counter values of two consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can

Counter to be used for protecting the next Data. The initial value is 0, which means that in the first cycle, Counter is 0. Each time E2E\_

P04Protect() is called, it increments the counter up to 0xFF'FF. After the maximum value is reached, the next value is 0x0. The overflow is not

«enumeration» E2E\_P04Types::E2E\_P04CheckStatusType

+ E2E\_P04STATUS\_OKSOMELOST = 0x20 + E2E\_P04STATUS\_REPEATED = 0x08 + E2E\_P04STATUS\_NONEWDATA = 0x01 + E2E\_P04STATUS\_WRONGSEQUENCE = 0x40

+ E2E\_P04STATUS\_OK = 0x00

+ E2E\_P04STATUS\_ERROR = 0x07

44 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**Figure 8-5: E2E Profile 4check state**

«structure» E2E\_P04Types:: E2E\_P04CheckStateType

+ Status: E2E\_P04CheckStatusType

*Name* E2E\_P04CheckStateType

*Type* E2E\_P04CheckStatusType

Check function.

*Comment* Counter of the data in previous cycle.

*Description* State of the reception on one single Data protected with E2E Profile 4.

*Comment* Result of the verification of the Data in this cycle, determined by the

Attributes

OK: the checks of the Data in this cycle were successful (including counter check, which was

Error: the Check function has been invoked but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have

incremented by 1).

been consequently executed.

P04STATUS\_REPEATED.

This may be considered similar to E2E\_

Status

Counter

**8.2.3.4 E2E\_P04CheckStatusType**

*Name* E2E\_P04CheckStatusType

E2E\_P04STATUS\_

*Type* uint16

⌋(RS\_E2E\_08528, RS\_E2E\_08539, RS\_E2E\_08534)

E2E\_P04STATUS\_OK 0x00

NONEWDATA 0x01

**[SWS\_E2E\_00336]**⌈

+ Counter: uint16

*Elements*

*Available* 

*Range*

*via* E2E.h

**[SWS\_E2E\_00337]**⌈

*Kind* Enumeration

*Kind* Structure

Error: error not related to counters occurred (e.g. wrong crc, wrong length, wrong options, wrong

successful, with the exception of the repetition.

OK: the checks of the Data in this cycle were successful (including counter check, which was incremented within the allowed configured delta).

Error: the checks of the Data in this cycle were successful, with the exception of counter jump, which changed more than the allowed delta

Data ID).

*Description* Status of the reception on one single Data in one cycle, protected with E2E Profile 4.

Note that the status E2E\_P04STATUS\_ERROR is new (with respect to E2E Profiles 1

REPEATED 0x08 Error: the checks of the Data in this cycle were

45 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Comment* A system-unique identifier of the Data.

E2E\_P04STATUS\_

E2E\_P04STATUS\_

E2E\_P04STATUS\_

E2E\_P04STATUS\_

⌋(RS\_E2E\_08528, RS\_E2E\_08534)

**8.2.4 E2E Profile 4m types**

**8.2.4.1 E2E\_P04mConfigType**

**Figure 8-6: E2E Profile 4m configuration**

*Name* E2E\_P04mConfigType

DataID

Offset

*Type* uint32

*Type* uint16

**[SWS\_E2E\_91021]**⌈

*Kind* Structure

*Elements*

*Available* 

<span id="page-44-0"></span>and 2).

*via* E2E.h

ERROR 0x07

OKSOMELOST 0x20

WRONGSEQUENCE 0x40

Bit offset of the first bit of the E2E header from the beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(12\*8). Example: If Offset equals 8, then the high byte of the E2E Length (16 bit) is written to Byte 1, the

Minimal length of Data, in bits. E2E checks that Length is >= MinData

Maximal length of Data, in bits. E2E checks that DataLength is <= Min DataLength. The value shall be <= 4096\*8 (4kB) and it shall be >= Min

Maximum allowed gap between two counter values of two consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can

The value shall be <= 4096\*8 (4kB) and shall be >= 12\*8

46 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Comment*

*Comment*

*Comment*

*Comment*

**8.2.4.2 E2E\_P04mProtectStateType**

**Figure 8-7: E2E Profile 4m Protect state type**

*Name* E2E\_P04mProtectStateType

*Available* 

*via* E2E.h

⌋(RS\_E2E\_08528)

**[SWS\_E2E\_91020]**⌈

*Kind* Structure

MaxDataLength

*Type* uint16

MaxDeltaCounter

*Type* uint16

MinDataLength

*Type* uint16

Length.

DataLength

low Byte is written to Byte 2.

accept Counters with values 2, 3 or 4.

each transmitted Data, there is an instance of this typedef.

*Description* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 4m. For

Counter to be used for protecting the next Data. The initial value is 0, which means that in the first cycle, Counter is 0. Each time E2E\_P04m Protect() is called, it increments the counter up to 0xFF'FF. After the maximum value is reached, the next value is 0x0. The overflow is not

> «enumeration» E2E::E2E\_P04mTypes::E2E\_P04mCheckStatusType

E2E\_P04MSTATUS\_OKSOMELOST = 0x20 E2E\_P04MSTATUS\_REPEATED = 0x08 E2E\_P04MSTATUS\_NONEWDATA = 0x01 E2E\_P04MSTATUS\_WRONGSEQUENCE = 0x40

E2E\_P04MSTATUS\_OK = 0x00

E2E\_P04MSTATUS\_ERROR = 0x07

47 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Comment* Result of the verification of the Data in this cycle, determined by the

*Elements*

*Available* 

*via* E2E.h

⌋(RS\_E2E\_08539)

Counter

*Comment*

**8.2.4.3 E2E\_P04mCheckStateType**

**Figure 8-8: E2E Profile 4m check state**

«structure» E2E::E2E\_P04mTypes:: E2E\_P04mCheckStateType

+ Status: E2E\_P04mCheckStatusType

Status

Counter

*Type* uint16

*Name* E2E\_P04mCheckStateType

*Type* E2E\_P04mCheckStatusType

Check function.

*Comment* Counter of the data in previous cycle.

*Description* State of the reception on one single Data protected with E2E Profile 4m.

**[SWS\_E2E\_91019]**⌈

+ Counter: uint16

*Elements*

*Kind* Structure

*Type* uint16

reported to the caller.

*Description* State of the sender for a Data protected with E2E Profile 4m.

Error: the Check function has been invoked but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have

Error: error not related to counters occurred (e.g. wrong crc, wrong length, wrong options, wrong

successful, with the exception of the repetition.

OK: the checks of the Data in this cycle were successful (including counter check, which was incremented within the allowed configured delta).

Error: the checks of the Data in this cycle were successful, with the exception of counter jump, which changed more than the allowed delta

been consequently executed.

P04STATUS\_REPEATED.

Data ID).

*Description* Status of the reception on one single Data in one cycle, protected with E2E Profile 4m.

Note that the status E2E\_P04MSTATUS\_ERROR is new (with respect to E2E Profiles 1

REPEATED 0x08 Error: the checks of the Data in this cycle were

This may be considered similar to E2E\_

48 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Available* 

*via* E2E.h

**[SWS\_E2E\_91022]**⌈

*Range*

*Available* 

and 2).

*via* E2E.h

⌋(RS\_E2E\_08534)

*Kind* Enumeration

⌋(RS\_E2E\_08539, RS\_E2E\_08534)

**8.2.4.4 E2E\_P04mCheckStatusType**

*Name* E2E\_P04mCheckStatusType

E2E\_P04MSTATUS\_

E2E\_P04MSTATUS\_

E2E\_P04MSTATUS\_

E2E\_P04MSTATUS\_

E2E\_P04MSTATUS\_

E2E\_P04MSTATUS\_OK 0x00 --

NONEWDATA 0x01

ERROR 0x07

OKSOMELOST 0x20

WRONGSEQUENCE 0x40

49 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

accept Counters with values 2, 3 or 4.

transmitted Data, there is an instance of this typedef.

*Description* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 5. For each

Bit offset of the first bit of the E2E header from the beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= DataLength-(3\*8). Example: If Offset equals 8, then the low byte of the E2E Crc (16 bit) is written to Byte 1, the high Byte

Maximum allowed gap between two counter values of two consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can

<span id="page-48-0"></span>**8.2.5 E2E Profile 5 types**

**8.2.5.1 E2E\_P05ConfigType**

«structure» E2E\_P05Types:: E2E\_P05ConfigType

+ DataID: uint16 + DataLength: uint16 + MaxDeltaCounter: uint8

+ Offset: uint16

**Figure 8-9: E2E Profile 5 configuration**

*Name* E2E\_P05ConfigType

Offset

*Comment*

DataLength

DataID

*Type* uint16

*Type* uint16

MaxDeltaCounter

*Type* uint8

*Comment*

⌋(RS\_E2E\_08528, RS\_E2E\_08539)

*Type* uint16

is written to Byte 2.

*Comment* A system-unique identifier of the Data

*Comment* Length of data, in bits

**[SWS\_E2E\_00437]**⌈

*Kind* Structure

*Elements*

*Available* 

*via* E2E.h

50 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Note: The values for the enumeration constants are specified only on the associated

Counter to be used for protecting the next Data. The initial value is 0, which means that in the first cycle, Counter is 0. Each time E2E\_ P05Protect() is called, it increments the counter up to 0xFF.

Attributes

«enumeration» E2E\_P05Types::E2E\_P05CheckStatusType

+ E2E\_P05STATUS\_WRONGSEQUENCE = 0x40 + E2E\_P05STATUS\_REPEATED = 0x08 + E2E\_P05STATUS\_OKSOMELOST = 0x20

+ E2E\_P05STATUS\_NONEWDATA = 0x01 + E2E\_P05STATUS\_ERROR = 0x07

+ E2E\_P05STATUS\_OK = 0x00

**8.2.5.2 E2E\_P05ProtectStateType**

**Figure 8-10: E2E Profile 5 Protect state type**

*Name* E2E\_P05ProtectStateType

Counter

*Comment*

⌋(RS\_E2E\_08528, RS\_E2E\_08539)

**8.2.5.3 E2E\_P05CheckStateType**

**Figure 8-11: E2E Profile 5 Check state type**

*Name* E2E\_P05CheckStateType

**[SWS\_E2E\_00439]**⌈

+ Counter: uint8

*Kind* Structure

*Elements* Status

UML diagram (not in the table).

«structure» E2E\_P05Types:: E2E\_P05CheckStateType

+ Status: E2E\_P05CheckStatusType

*Type* uint8

*Description* State of the sender for a Data protected with E2E Profile 5.

**[SWS\_E2E\_00438]**⌈

«structure» E2E\_P05Types:: E2E\_P05ProtectStateType + Counter: uint8

*Elements*

*Available* 

*via* E2E.h

*Kind* Structure

51 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Type* E2E\_P05CheckStatusType

Check function.

*Comment* Counter of the data in previous cycle.

*Description* Description: State of the reception on one single Data protected with E2E Profile 5.

Counter

*Available* 

*via* E2E.h

*Type* uint8

⌋(RS\_E2E\_08528, RS\_E2E\_08539, RS\_E2E\_08534)

*Comment* Result of the verification of the Data in this cycle, determined by the

OK: the checks of the Data in this cycle were successful (including counter check, which was

Error: the Check function has been invoked but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have

incremented by 1).

ERROR 0x07 Error: error not related to counters occurred (e.g.

REPEATED 0x08 Error: the checks of the Data in this cycle were

*Description* Status of the reception on one single Data in one cycle, protected with E2E Profile 5.

been consequently executed.

P05STATUS\_REPEATED.

wrong crc, wrong length).

This may be considered similar to E2E\_

successful, with the exception of the repetition.

OK: the checks of the Data in this cycle were successful (including counter check, which was incremented within the allowed configured delta).

Error: the checks of the Data in this cycle were successful, with the exception of counter jump, which changed more than the allowed delta

52 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**8.2.5.4 E2E\_P05CheckStatusType**

*Name* E2E\_P05CheckStatusType

E2E\_P05STATUS\_

E2E\_P05STATUS\_

E2E\_P05STATUS\_

E2E\_P05STATUS\_

E2E\_P05STATUS\_

E2E\_P05STATUS\_OK 0x00

NONEWDATA 0x01

OKSOMELOST 0x20

WRONGSEQUENCE 0x40

⌋(RS\_E2E\_08528, RS\_E2E\_08539, RS\_E2E\_08534)

**[SWS\_E2E\_00440]**⌈

*Range*

*Available* 

*via* E2E.h

*Kind* Enumeration

53 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

accept Counters with values 2, 3 or 4.

Bit offset of the first bit of the E2E header from the beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(5\*8). Example: If Offset equals 8, then the high byte of the E2E Crc (16 bit) is written to Byte 1, the low

*Comment* Minimal length of Data, in bits. E2E checks that Length is >= MinData

*Comment* Maximal length of Data, in bits. E2E checks that DataLength is <= Max

Maximum allowed gap between two counter values of two consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can

<span id="page-52-0"></span>**8.2.6 E2E Profile 6 types**

**8.2.6.1 E2E\_P06ConfigType**

«structure» E2E\_P06Types:: E2E\_P06ConfigType

+ DataID: uint16 + MaxDataLength: uint16 + MaxDeltaCounter: uint8 + MinDataLength: uint16 + Offset: uint16

**Figure 8-12: E2E Profile 6 configuration**

*Name* E2E\_P06ConfigType

Offset

*Comment*

MinDataLength

MaxDataLength

DataID

*Type* uint16

*Type* uint16

MaxDeltaCounter

*Type* uint8

*Comment*

*Type* uint16

Length.

DataLength.

*Comment* A system-unique identifier of the Data

*Type* uint16

Byte is written to Byte 2.

**[SWS\_E2E\_00441]**⌈

*Kind* Structure

*Elements*

54 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Description* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 6. For each

Counter to be used for protecting the next Data. The initial value is 0, which means that in the first cycle, Counter is 0. Each time E2E\_ P06Protect() is called, it increments the counter up to 0xFF. After the maximum value is reached, the next value is 0x0. The overflow is not

transmitted Data, there is an instance of this typedef.

*Available* 

*via* E2E.h

**[SWS\_E2E\_00443]**⌈

+ Counter: uint8

«structure» E2E\_P06Types:: E2E\_P06ProtectStateType

*Kind* Structure

*Elements*

*Available* 

*via* E2E.h

⌋(RS\_E2E\_08528, RS\_E2E\_08539)

**8.2.6.2 E2E\_P06ProtectStateType**

**Figure 8-13: E2E Profile 6 Protect state type**

*Name* E2E\_P06ProtectStateType

Counter

*Comment*

⌋(RS\_E2E\_08528, RS\_E2E\_08539)

*Type* uint8

reported to the caller.

*Description* State of the sender for a Data protected with E2E Profile 6.

«enumeration» E2E\_P06Types::E2E\_P06CheckStatusType

+ E2E\_P06STATUS\_WRONGSEQUENCE = 0x40 + E2E\_P06STATUS\_REPEATED = 0x08 + E2E\_P06STATUS\_OKSOMELOST = 0x20

+ E2E\_P06STATUS\_NONEWDATA = 0x01 + E2E\_P06STATUS\_ERROR = 0x07

+ E2E\_P06STATUS\_OK = 0x00

55 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Note: The values for the enumeration constants are specified only on the associated

*Comment* Result of the verification of the Data in this cycle, determined by the

Attributes

**8.2.6.3 E2E\_P06CheckStateType**

**Figure 8-14: E2E Profile 6 Check state type**

*Name* E2E\_P06CheckStateType

*Type* E2E\_P06CheckStatusType

Check function.

*Comment* Counter of the data in previous cycle.

*Description* State of the reception on one single Data protected with E2E Profile 6.

Status

Counter

*Type* uint8

⌋(RS\_E2E\_08528, RS\_E2E\_08539, RS\_E2E\_08534)

**[SWS\_E2E\_00444]**⌈

+ Counter: uint8

*Elements*

*Available* 

*via* E2E.h

*Kind* Structure

UML diagram (not in the table).

«structure» E2E\_P06Types:: E2E\_P06CheckStateType

+ Status: E2E\_P06CheckStatusType

OK: the checks of the Data in this cycle were successful (including counter check, which was

Error: the Check function has been invoked but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have

incremented by 1).

ERROR 0x07 Error: error not related to counters occurred (e.g.

REPEATED 0x08 Error: the checks of the Data in this cycle were

*Description* Status of the reception on one single Data in one cycle, protected with E2E Profile 6.

been consequently executed.

P06STATUS\_REPEATED.

wrong crc, wrong length).

This may be considered similar to E2E\_

successful, with the exception of the repetition.

OK: the checks of the Data in this cycle were successful (including counter check, which was incremented within the allowed configured delta).

Error: the checks of the Data in this cycle were successful, with the exception of counter jump, which changed more than the allowed delta

56 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**8.2.6.4 E2E\_P06CheckStatusType**

*Name* E2E\_P06CheckStatusType

E2E\_P06STATUS\_

E2E\_P06STATUS\_

E2E\_P06STATUS\_

E2E\_P06STATUS\_

E2E\_P06STATUS\_

E2E\_P06STATUS\_OK 0x00

NONEWDATA 0x01

OKSOMELOST 0x20

WRONGSEQUENCE 0x40

⌋(RS\_E2E\_08528, RS\_E2E\_08539, RS\_E2E\_08534)

**[SWS\_E2E\_00445]**⌈

*Range*

*Available* 

*via* E2E.h

*Kind* Enumeration

57 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

accept Counters with values 2, 3 or 4.

<span id="page-56-0"></span>**8.2.7 E2E Profile 7 types**

**8.2.7.1 E2E\_P07ConfigType**

«structure» E2E\_P07Types:: E2E\_P07ConfigType

**Figure 8-15: E2E Profile 7 configuration**

*Name* E2E\_P07ConfigType

DataID

Offset

*Comment*

MinDataLength

MaxDataLength

*Type* uint32

MaxDeltaCounter

*Type* uint32

*Comment*

*Type* uint32

Length.

*Type* uint32

*Type* uint32

*Comment* A system-unique identifier of the Data.

next byte is written to byte 2 and so on.

*Comment* Minimal length of Data, in bits. E2E checks that Length is >= MinData

*Comment* Maximal length of Data, in bits. E2E checks that DataLength is <= Min DataLength. The value shall be >= MinDataLength

> Maximum allowed gap between two counter values of two consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can

> Bit offset of the first bit of the E2E header from the beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(20\*8). Example: If Offset equals 8, then the first byte of the E2E Length (32 bit) is written to byte 1, the

**[SWS\_E2E\_00544]**⌈

+ DataID: uint32 + MaxDataLength: uint32 + MaxDeltaCounter: uint32 + MinDataLength: uint32 + Offset: uint32

*Kind* Structure

*Elements*

58 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Note: The values for the enumeration constants are specified only on the associated

Counter to be used for protecting the next Data. The initial value is 0, which means that in the first cycle, Counter is 0. Each time E2E\_ P07Protect() is called, it increments the counter up to 0xFF'FF'FF'FF.

*Description* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 7. For each

transmitted Data, there is an instance of this typedef.

*Available* 

*via* E2E.h

**[SWS\_E2E\_00545]**⌈

+ Counter: uint32

«structure» E2E\_P07Types:: E2E\_P07ProtectStateType

*Kind* Structure

*Elements*

*Available* 

*via* E2E.h

⌋(RS\_E2E\_08528, RS\_E2E\_08539)

**8.2.7.2 E2E\_P07ProtectStateType**

**Figure 8-16: E2E Profile 7 Protect state type**

*Name* E2E\_P07ProtectStateType

Counter

*Comment*

⌋(RS\_E2E\_08528, RS\_E2E\_08539)

**8.2.7.3 E2E\_P07CheckStateType**

UML diagram (not in the table).

*Type* uint32

*Description* State of the sender for a Data protected with E2E Profile 7.

«enumeration» E2E\_P07Types::E2E\_P07CheckStatusType

+ E2E\_P07STATUS\_OKSOMELOST = 0x20 + E2E\_P07STATUS\_REPEATED = 0x08 + E2E\_P07STATUS\_NONEWDATA = 0x01 + E2E\_P07STATUS\_WRONGSEQUENCE = 0x40

+ E2E\_P07STATUS\_OK = 0x00

+ E2E\_P07STATUS\_ERROR = 0x07

59 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**Figure 8-17: E2E Profile 7 Check state type**

«structure» E2E\_P07Types:: E2E\_P07CheckStateType

+ Status: E2E\_P07CheckStatusType

*Name* E2E\_P07CheckStateType

*Type* E2E\_P07CheckStatusType

Check function.

*Comment* Counter of the data in previous cycle.

*Description* State of the reception on one single Data protected with E2E Profile 7.

*Comment* Result of the verification of the Data in this cycle, determined by the

Attributes

OK: the checks of the Data in this cycle were successful (including counter check, which was

Error: the Check function has been invoked but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have

incremented by 1).

been consequently executed.

P07STATUS\_REPEATED.

This may be considered similar to E2E\_

Status

Counter

**8.2.7.4 E2E\_P07CheckStatusType**

*Name* E2E\_P07CheckStatusType

E2E\_P07STATUS\_

*Type* uint32

⌋(RS\_E2E\_08528, RS\_E2E\_08539, RS\_E2E\_08534)

E2E\_P07STATUS\_OK 0x00

NONEWDATA 0x01

**[SWS\_E2E\_00542]**⌈

+ Counter: uint32

*Elements*

*Available* 

*Range*

*via* E2E.h

**[SWS\_E2E\_00591]**⌈

*Kind* Enumeration

*Kind* Structure

AUTOSAR CP R20-11

Error: error not related to counters occurred (e.g. wrong crc, wrong length, wrong options, wrong

successful, with the exception of the repetition.

OK: the checks of the Data in this cycle were successful (including counter check, which was incremented within the allowed configured delta).

Error: the checks of the Data in this cycle were successful, with the exception of counter jump, which changed more than the allowed delta

Data ID).

*Description* Status of the reception on one single Data in one cycle, protected with E2E Profile 7.

REPEATED 0x08 Error: the checks of the Data in this cycle were

60 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

E2E\_P07STATUS\_

E2E\_P07STATUS\_

E2E\_P07STATUS\_

E2E\_P07STATUS\_

⌋(RS\_E2E\_08528, RS\_E2E\_08534)

*Available* 

*via* E2E.h

ERROR 0x07

OKSOMELOST 0x20

WRONGSEQUENCE 0x40

61 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

<span id="page-60-0"></span>**8.2.8 E2E Profile 7m types**

**8.2.8.1 E2E\_P07mConfigType**

**Figure 8-18: E2E Profile 7m configuration**

*Name* E2E\_P07mConfigType

DataID

Offset

*Comment*

*Comment*

*Comment*

MaxDataLength

*Type* uint32

MaxDeltaCounter

*Type* uint32

MinDataLength

*Type* uint32

Length.

DataLength.

*Type* uint32

*Type* uint32

*Comment* A system-unique identifier of the Data.

low Byte is written to Byte 2.

Bit offset of the first bit of the E2E header from the beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(12\*8). Example: If Offset equals 8, then the high byte of the E2E Length (16 bit) is written to Byte 1, the

Minimal length of Data, in bits. E2E checks that Length is >= MinData

Maximal length of Data, in bits. E2E checks that DataLength is <= Min

The value shall be <= 4096\*8 (4kB) and it shall be >= MinDataLength

received valid Data. For example, if the receiver gets Data with counter 1

*Comment* Maximum allowed gap between two counter values of two consecutively

The value shall be >= 20\*8 and <= MaxDataLength.

**[SWS\_E2E\_91010]**⌈

*Kind* Structure

*Elements*

and MaxDeltaCounter is 3, then at the next reception the receiver can

Counter to be used for protecting the next Data. The initial value is 0, which means that in the first cycle, Counter is 0. Each time E2E\_P07m Protect() is called, it increments the counter up to 0xFF'FF'FF'FF. After the maximum value is reached, the next value is 0x0. The overflow is not

accept Counters with values 2, 3 or 4.

each transmitted Data, there is an instance of this typedef.

*Available* 

*via* E2E.h

⌋(RS\_E2E\_08539)

**[SWS\_E2E\_91011]**⌈

*Kind* Structure

*Elements*

*Available* 

*via* E2E.h

⌋(RS\_E2E\_08539)

**8.2.8.2 E2E\_P07mProtectStateType**

**Figure 8-19: E2E Profile 7m Protect state type**

*Name* E2E\_P07mProtectStateType

*Type* uint32

reported to the caller.

*Description* State of the sender for a Data protected with E2E Profile 7m.

Counter

*Comment*

*Description* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 7m. For

62 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

«enumeration» E2E::E2E\_P07mTypes::E2E\_P07mCheckStatusType

E2E\_P07MSTATUS\_OKSOMELOST = 0x20 E2E\_P07MSTATUS\_REPEATED = 0x08 E2E\_P07MSTATUS\_NONEWDATA = 0x01 E2E\_P07MSTATUS\_WRONGSEQUENCE = 0x40

E2E\_P07MSTATUS\_OK = 0x00

E2E\_P07MSTATUS\_ERROR = 0x07

63 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

incremented by 1).

OK: the checks of the Data in this cycle were successful (including counter check, which was

Error: the Check function has been invoked but no new Data is not available since the last call, according to communication medium (e.g. RTE,

**8.2.8.3 E2E\_P07mCheckStateType**

«structure» E2E::E2E\_P07mTypes:: E2E\_P07mCheckStateType

+ Status: E2E\_P07mCheckStatusType

**Figure 8-20: E2E Profile 7m Check state type**

*Name* E2E\_P07mCheckStateType

*Type* E2E\_P07mCheckStatusType

Check function.

*Comment* Counter of the data in previous cycle.

*Description* State of the reception on one single Data protected with E2E Profile 7m.

*Comment* Result of the verification of the Data in this cycle, determined by the

Status

Counter

⌋(RS\_E2E\_08539, RS\_E2E\_08534)

**8.2.8.4 E2E\_P07mCheckStatusType**

*Name* E2E\_P07mCheckStatusType

E2E\_P07MSTATUS\_OK 0x00

NONEWDATA 0x01

E2E\_P07MSTATUS\_

*Type* uint32

**[SWS\_E2E\_91008]**⌈

+ Counter: uint32

*Elements*

*Available* 

*via* E2E.h

**[SWS\_E2E\_91009]**⌈

*Range*

*Kind* Enumeration

*Kind* Structure

COM). As a result, no E2E checks of Data have

Error: error not related to counters occurred (e.g. wrong crc, wrong length, wrong options, wrong

successful, with the exception of the repetition.

OK: the checks of the Data in this cycle were successful (including counter check, which was incremented within the allowed configured delta).

Error: the checks of the Data in this cycle were successful, with the exception of counter jump, which changed more than the allowed delta

This may be considered similar to E2E\_

been consequently executed.

P07STATUS\_REPEATED.

Data ID).

*Description* Status of the reception on one single Data in one cycle, protected with E2E Profile 7m.

REPEATED 0x08 Error: the checks of the Data in this cycle were

E2E\_P07MSTATUS\_

E2E\_P07MSTATUS\_

E2E\_P07MSTATUS\_

E2E\_P07MSTATUS\_

*Available* 

*via* E2E.h

⌋(RS\_E2E\_08534)

<span id="page-63-0"></span>**8.2.9 E2E Profile 8 types**

**8.2.9.1 E2E\_P08ConfigType**

«structure» E2E::E2E\_P08Types:: E2E\_P08ConfigType

+ DataID: unint32 + MaxDataLength: uint32 + MaxDeltaCounter: uint32 + MinDataLength: uint32 + Offset: uint32

**Figure 8-21: E2E Profile 08 configuration**

*Name* E2E\_P08ConfigType

DataID

*Type* unint32

**[SWS\_E2E\_91033]**⌈

*Kind* Structure

*Elements*

ERROR 0x07

OKSOMELOST 0x20

WRONGSEQUENCE 0x40

64 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

65 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Comment* A system-unique identifier of the Data.

next byte is written to byte 2 and so on.

accept Counters with values 2, 3 or 4.

each transmitted Data, there is an instance of this typedef.

*Description* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 08. For

*Comment* Minimal length of Data, in bits. E2E checks that Length is >= MinData Length. The value shall be >= 16\*8 and <= MaxDataLength.

*Comment* Maximal length of Data, in bits. E2E checks that DataLength is <= Max DataLength. The value shall be >= MinDataLength

> Maximum allowed gap between two counter values of two consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can

> Bit offset of the first bit of the E2E header from the beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(16\*8). Example: If Offset equals 8, then the high byte of the E2E Length (32 bit) is written to byte 1, the

Offset

*Comment*

MinDataLength

MaxDataLength

*Type* uint32

MaxDeltaCounter

*Type* uint32

*Comment*

**8.2.9.2 E2E\_P08ProtectStateType**

**Figure 8-22: E2E Profile 08 Protect state type**

*Available* 

⌋()

*via* E2E.h

«structure» E2E::E2E\_P08Types:: E2E\_P08ProtectStateType

+ Counter: uint32

**[SWS\_E2E\_91042]**⌈

*Type* uint32

*Type* uint32

Counter to be used for protecting the next Data. The initial value is 0, which means that in the first cycle, Counter is 0. Each time E2E\_ P08Protect() is called, it increments the counter up to 0xFF'FF'FF'FF.

> «enumeration» E2E::E2E\_P08Types::E2E\_P08CheckStatusType

E2E\_P08STATUS\_NONEWDATA = 0x01 E2E\_P08STATUS\_ERROR = 0x07 E2E\_P08STATUS\_REPEATED = 0x08 E2E\_P08STATUS\_OKSOMELOST = 0x20 E2E\_P08STATUS\_WRONGSEQUENCE = 0x40

E2E\_P08STATUS\_OK = 0x00

66 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Comment* Result of the verification of the Data in this cycle, determined by the

*Name* E2E\_P08ProtectStateType

Counter

*Comment*

**8.2.9.3 E2E\_P08CheckStateType** 

**Figure 8-23: E2E Profile 08 Check state type**

*Name* E2E\_P08CheckStateType

*Type* E2E\_P08CheckStatusType

Check function.

*Comment* Counter of the data in previous cycle.

Status

Counter

*Type* uint32

**[SWS\_E2E\_91034]**⌈

+ Counter: uint32

*Elements*

*Kind* Structure

UML diagram (not in the table).

«structure» E2E::E2E\_P08Types:: E2E\_P08CheckStateType

+ Status: E2E\_P08CheckStatusType

*Type* uint32

*Description* State of the sender for a Data protected with E2E Profile 08.

Note: The values for the enumeration constants are specified only on the associated

*Kind* Structure

*Elements*

*Available* 

⌋()

*via* E2E.h

OK: the checks of the Data in this cycle were successful (including counter check, which was

Error: the Check function has been invoked but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar to E2E\_ P08STATUS\_

Error: error not related to counters occurred (e.g. wrong crc, wrong length, wrong options, wrong Data

successful, with the exception of the repetition.

OK: the checks of the Data in this cycle were successful (including counter check, which was incremented within the allowed configured delta).

Error: the checks of the Data in this cycle were successful, with the exception of counter jump, which changed more than the allowed delta

incremented by 1).

REPEATED.

REPEATED 0x08 Error: the checks of the Data in this cycle were

ID).

*Description* Status of the reception on one single Data in one cycle, protected with E2E Profile 08.

67 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Note that the status E2E\_P08STATUS\_ERROR is new (with respect to E2E Profiles 1

*Description* State of the reception on one single Data protected with E2E Profile 08

*Available* 

*Range*

*Available* 

⌋()

and 2).

*via* E2E.h

⌋()

*via* E2E.h

**[SWS\_E2E\_91035]**⌈

*Kind* Enumeration

**8.2.9.4 E2E\_P08CheckStatusType**

*Name* E2E\_P08CheckStatusType

E2E\_P08STATUS\_OK 0x00

NONEWDATA 0x01

ERROR 0x07

OKSOMELOST 0x20

WRONGSEQUENCE 0x40

E2E\_P08STATUS\_

E2E\_P08STATUS\_

E2E\_P08STATUS\_

E2E\_P08STATUS\_

E2E\_P08STATUS\_

68 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Comment* Bit offset of CRC (i.e. since \*Data) in MSB first order. In variants 1A and 1B, CRCOffset is 0. The offset shall be a multiple of 8.

*Comment* Length of data, in bits. The value shall be a multiple of 8.

"Configuration constraints on Data IDs".

accept Counters with values 2, 3 or 4.

A unique identifier, for protection against masquerading. There are some

«enumeration» E2E\_P11Types:: E2E\_P11DataIDMode E2E\_P11\_DATAID\_BOTH = 0 E2E\_P11\_DATAID\_NIBBLE = 3

Maximum allowed gap between two counter values of two consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can

constraints on the selection of ID values, described in section

<span id="page-67-0"></span>**8.2.10 E2E Profile 11 types**

**8.2.10.1 E2E\_P11ConfigType**

«structure» E2E\_P11Types::E2E\_P11ConfigType

+ DataIDMode: E2E\_P11DataIDMode + DataIDNibbleOffset: uint16 + DataLength: uint16 + MaxDeltaCounter: uint8

**Figure 8-24: E2E Profile 11 configuration**

*Name* E2E\_P11ConfigType

DataLength

DataID

*Comment*

*Comment*

DataIDMode

*Comment* --

*Type* uint16

CRCOffset

*Type* E2E\_P11DataIDMode

*Type* uint16

*Type* uint16

MaxDeltaCounter

*Type* uint8

**[SWS\_E2E\_00565]**⌈

+ CounterOffset: uint16 + CRCOffset: uint16 + DataID: uint16

*Kind* Structure

*Elements*

69 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Description* State of the sender for a Data protected with E2E Profile 11.

Counter to be used for protecting the next Data. The initial value is 0, which means that in the first cycle, Counter is 0. Each time E2E\_ P11Protect() is called, it increments the counter up to 0x0E.

CounterOffset

*Type* uint16

DataIDNibbleOffset

*Type* uint16

Library).

*Comment*

**8.2.10.2 E2E\_P11ProtectStateType**

**Figure 8-25: E2E Profile 11 Protect state type**

*Name* E2E\_P11ProtectStateType

Counter

*Comment*

*Type* uint8

*Available* 

*via* E2E.h

⌋(RS\_E2E\_08528)

**[SWS\_E2E\_00567]**⌈

+ Counter: uint8

«structure» E2E\_P11Types:: E2E\_P11ProtectStateType

*Elements*

*Available* 

*via* E2E.h

⌋(RS\_E2E\_08528)

*Kind* Structure

*Comment* Bit offset of Counter in MSB first order. In variants 1A and 1B, Counter

Bit offset of the low nibble of the high byte of Data ID. This parameter is used by E2E Library only if DataIDMode = E2E\_P11\_DATAID\_NIBBLE

For DataIDMode different than E2E\_P11\_DATAID\_NIBBLE, Data IDNibbleOffset shall be initialized to 0 (even if it is ignored by E2E

Offset is 8. The offset shall be a multiple of 4.

(otherwise it is ignored by E2E Library).

*Description* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 11. For

each transmitted Data, there is an instance of this typedef.

«enumeration» E2E\_P11Types::E2E\_P11CheckStatusType

+ E2E\_P11STATUS\_WRONGSEQUENCE = 0x40 + E2E\_P11STATUS\_REPEATED = 0x08 + E2E\_P11STATUS\_OKSOMELOST = 0x20

+ E2E\_P11STATUS\_NONEWDATA = 0x01 + E2E\_P11STATUS\_ERROR = 0x07

+ E2E\_P11STATUS\_OK = 0x00

70 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**8.2.10.3 E2E\_P11CheckStateType**

**Figure 8-26: E2E Profile 11 Check state type**

*Name* E2E\_P11CheckStateType

*Type* E2E\_P11CheckStatusType

Check function.

*Comment* Counter of the data in previous cycle.

*Description* Description: State of the reception on one single Data protected with E2E Profile 11.

Status

Counter

⌋(RS\_E2E\_08528, RS\_E2E\_08534)

*Type* uint8

**[SWS\_E2E\_00563]**⌈

+ Counter: uint8

*Elements*

*Available* 

*via* E2E.h

*Kind* Structure

UML diagram (not in the table).

«structure» E2E\_P11Types:: E2E\_P11CheckStateType

+ Status: E2E\_P11CheckStatusType

Note: The values for the enumeration constants are specified only on the associated

*Comment* Result of the verification of the Data in this cycle, determined by the

Attributes

OK: the checks of the Data in this cycle were successful (including counter check, which was

Error: the Check function has been invoked but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have

incremented by 1).

ERROR 0x07 Error: error not related to counters occurred (e.g.

REPEATED 0x08 Error: the checks of the Data in this cycle were

*Description* Status of the reception on one single Data in one cycle, protected with E2E Profile 11.

been consequently executed.

P11STATUS\_REPEATED.

wrong crc, wrong length).

This may be considered similar to E2E\_

successful, with the exception of the repetition.

OK: the checks of the Data in this cycle were successful (including counter check, which was incremented within the allowed configured delta).

Error: the checks of the Data in this cycle were successful, with the exception of counter jump, which changed more than the allowed delta

71 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**8.2.10.4 E2E\_P11CheckStatusType**

*Name* E2E\_P11CheckStatusType

E2E\_P11STATUS\_

E2E\_P11STATUS\_

E2E\_P11STATUS\_

E2E\_P11STATUS\_

E2E\_P11STATUS\_

⌋(RS\_E2E\_08528, RS\_E2E\_08534)

E2E\_P11STATUS\_OK 0x00

NONEWDATA 0x01

OKSOMELOST 0x20

WRONGSEQUENCE 0x40

**[SWS\_E2E\_00564]**⌈

*Range*

*Available* 

*via* E2E.h

*Kind* Enumeration

72 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

The position of the counter and CRC is not configurable in profile 22.

*Comment* Offset of the E2E header in the Data[] array in bits.

*Comment* Length of Data, in bits. The value shall be a multiple of 8.

*Comment* An array of appropriately chosen Data IDs for protection against

then the receiver increments the tolerance by 1.

It shall be: 0 <= Offset <= MaxDataLength-(2\*8).

Non-modifiable configuration of the data element sent over an RTE port, for E2E

Initial maximum allowed gap between two counter values of two

the receiver can accept Counters with values 2 and 3, but not 4.

consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounterInit is 1, then at the next reception

Note that if the receiver does not receive new Data at a consecutive read,

<span id="page-71-0"></span>**8.2.11 E2E Profile 22 types**

**8.2.11.1 E2E\_P22ConfigType**

**Figure 8-27: E2E Profile 22 configuration**

*Name* E2E\_P22ConfigType

DataLength

DataIDList

*Size* 16

MaxDeltaCounter

*Type* uint8

*Type* uint16

*Comment*

Offset

profile 22.

*Type* uint16

*Type* Array of uint8

masquerading.

**[SWS\_E2E\_00571]**⌈

+ Offset: uint16

«structure» E2E\_P22Types:: E2E\_P22ConfigType + DataIDList: uint8[16] + DataLength: uint16 + MaxDeltaCounter: uint8

*Kind* Structure

*Elements*

*Description*

73 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Note: The values for the enumeration constants are specified only on the associated

Counter to be used for protecting the Data. The initial value is 0, which means that the first Data will have the counter 0. After the protection by

> «enumeration» E2E\_P22Types::E2E\_P22CheckStatusType

E2E\_P22STATUS\_NONEWDATA = 0x01 E2E\_P22STATUS\_ERROR = 0x07 E2E\_P22STATUS\_REPEATED = 0x08 E2E\_P22STATUS\_OKSOMELOST = 0x20 E2E\_P22STATUS\_WRONGSEQUENCE = 0x40

E2E\_P22STATUS\_OK = 0x00

the counter, the counter is incremented modulo 16.

*Available* 

*via* E2E.h

⌋(RS\_E2E\_08528)

**[SWS\_E2E\_00570]**⌈

+ Counter: uint8

«structure» E2E\_P22Types:: E2E\_P22ProtectStateType

*Elements*

*Available* 

*via* E2E.h

⌋(RS\_E2E\_08528)

+ Counter: uint8

*Kind* Structure

**8.2.11.2 E2E\_P22ProtectStateType**

**Figure 8-28: E2E Profile 22 Protect state type**

*Name* E2E\_P22ProtectStateType

Counter

*Comment*

**8.2.11.3 E2E\_P22CheckStateType**

**Figure 8-29: E2E Profile 22 Check state type**

**[SWS\_E2E\_00568]**⌈

UML diagram (not in the table).

«structure» E2E\_P22Types::E2E\_P22CheckStateType

+ Status: E2E\_P22CheckStatusType

*Type* uint8

*Description* State of the sender for a Data protected with E2E Profile 22.

74 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Name* E2E\_P22CheckStateType

Counter

Status

⌋(RS\_E2E\_08528, RS\_E2E\_08534)

*Type* uint8

*Comment* Counter of last valid received message.

*Comment* Result of the verification of the Data, determined by the Check function.

*Type* E2E\_P22CheckStatusType

*Description* State of the sender for a Data protected with E2E Profile 22.

*Kind* Structure

*Available via* E2E.h

*Elements*

OK: The new data has been received according to communication medium, the CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_ OKSOMELOST. This means that no Data has been

Error: the Check function has been invoked but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been

communication medium, but the CRC is incorrect.

Error: The new data has been received according to communication medium, the CRC is correct, but the Counter is identical to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST.

OK: The new data has been received according to communication medium, the CRC is correct, the Counter is incremented by DeltaCounter (1 < Delta Counter =MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_ OKSOMELOST. This means that some Data in the sequence have been probably lost since the last correct/initial reception, but this is within the

Error: The new data has been received according to communication medium, the CRC is correct, but the Counter Delta is too big (DeltaCounter > MaxDelta Counter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_

OKSOMELOST. This means that too many Data in the sequence have been probably lost since the last

lost since the last correct data reception.

consequently executed.

configured tolerance range.

correct/initial reception.

ERROR 0x07 Error: The data has been received according to

75 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Description* Result of the verification of the Data in E2E Profile 22, determined by the Check

**8.2.11.4 E2E\_P22CheckStatusType**

*Name* E2E\_P22CheckStatusType

E2E\_P22STATUS\_OK 0x00

NONEWDATA 0x01

REPEATED 0x08

OKSOMELOST 0x20

WRONGSEQUENCE 0x40

E2E\_P22STATUS\_

E2E\_P22STATUS\_

E2E\_P22STATUS\_

E2E\_P22STATUS\_

E2E\_P22STATUS\_

function.

⌋(RS\_E2E\_08528, RS\_E2E\_08534)

**[SWS\_E2E\_00569]**⌈

*Range*

*Available* 

*via* E2E.h

*Kind* Enumeration

76 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

accept Counters with values 2, 3 or 4

<span id="page-75-0"></span>**8.2.12 E2E Profile 44 types** 

**8.2.12.1 E2E\_P44ConfigType**

**Figure 8-30: E2E Profile 44 configuration**

*Name* E2E\_P44ConfigType

DataID

Offset

*Comment*

MinDataLength

MaxDataLength

*Type* uint32

MaxDeltaCounter

*Type* uint16

*Comment*

*Type* uint32

Length

DataLength.

*Type* uint32

*Type* uint32

*Comment* A system-unique identifier of the Data.

low Byte is written to Byte 2.

Bit offset of the first bit of the E2E header from the beginning of the Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(12\*8). Example: If Offset equals 8, then the high byte of the E2E Length (16 bit) is written to Byte 1, the

*Comment* Minimal length of Data, in bits. E2E checks that Length is >= MinData

*Comment* Maximal length of Data, in bits. E2E checks that DataLength is <= Max

Maximum allowed gap between two counter values of two consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can

**[SWS\_E2E\_91023]**⌈

*Kind* Structure

*Elements*

77 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Note: The values for the enumeration constants are specified only on the associated

*Description* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 44. For

Counter to be used for protecting the next Data. The initial value is 0, which means that in the first cycle, Counter is 0. Each time E2E\_

P44Protect() is called, it increments the counter up to 0xFF'FF. After the maximum value is reached, the next value is 0x0. The overflow is not

each transmitted Data, there is an instance of this typedef.

*Available* 

⌋()

*via* E2E.h

**[SWS\_E2E\_91024]**⌈

*Kind* Structure

*Elements*

*Available* 

⌋()

*via* E2E.h

**[SWS\_E2E\_91025]**⌈

*Name* E2E\_P44CheckStateType

**8.2.12.2 E2E\_P44ProtectStateType**

*Name* E2E\_P44ProtectStateType

Counter

*Comment*

**8.2.12.3 E2E\_P44CheckStateType**

UML diagram (not in the table).

*Type* uint16

reported to the caller.

*Description* State of the sender for a Data protected with E2E Profile 44.

78 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Kind* Structure

Status

Counter

*Type* uint16

**8.2.12.4 E2E\_P44CheckStatusType**

*Name* E2E\_P44CheckStatusType

E2E\_P44STATUS\_OK 0x00

NONEWDATA 0x01

ERROR 0x07

OKSOMELOST 0x20

WRONGSEQUENCE 0x40

E2E\_P44STATUS\_

E2E\_P44STATUS\_

E2E\_P44STATUS\_

E2E\_P44STATUS\_

E2E\_P44STATUS\_

*Type* E2E\_P44CheckStatusType

Check function.

*Comment* Counter of the data in previous cycle.

*Description* State of the reception on one single Data protected with E2E Profile 44.

*Comment* Result of the verification of the Data in this cycle, determined by the

OK: the checks of the Data in this cycle were successful (including counter check, which was

Error: the Check function has been invoked but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar to E2E\_ P44STATUS\_

Error: error not related to counters occurred (e.g. wrong crc, wrong length, wrong options, wrong Data

successful, with the exception of the repetition.

OK: the checks of the Data in this cycle were successful (including counter check, which was incremented within the allowed configured delta).

Error: the checks of the Data in this cycle were successful, with the exception of counter jump, which changed more than the allowed delta

incremented by 1).

REPEATED.

REPEATED 0x08 Error: the checks of the Data in this cycle were

ID).

*Elements*

*Available* 

⌋()

*via* E2E.h

**[SWS\_E2E\_91026]**⌈

*Range*

*Kind* Enumeration

79 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Description* Status of the reception on one single Data in one cycle, protected with E2E Profile 44.

Note that the status E2E\_P44STATUS\_ERROR is new (with respect to E2E Profiles 1

*Available* 

⌋()

and 2).

*via* E2E.h

80 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Comment* Size of the monitoring window for the state machine during state VALID.

E2E\_P\_OK 0x00 OK: the checks of the Data in this cycle were

profile.

any status in future).

E2E\_P\_NONEWDATA 0x05 No new data is available.

0x0F

*Description* Profile-independent status of the reception on one single Data in one cycle.

E2E\_P\_REPEATED 0x01 Data has a repeated counter.

successful (including counter check).

the check function was not OK.

The checks of the Data in this cycle were successful, with the exception of counter jump, which changed more than the allowed delta.

Error not related to counters occurred (e.g. wrong crc, wrong length, wrong Data ID) or the return of

No value has been received yet (e.g. during initialization). This is used as the initialization value for the buffer, it is not returned by any E2E

reserved for runtime errors (shall not be used for

<span id="page-79-0"></span>**8.2.13 E2E state machine types**

**8.2.13.1 E2E\_PCheckStatusType**

*Name* E2E\_PCheckStatusType

E2E\_P\_

E2E\_P\_

**8.2.13.2 E2E\_SMConfigType**

*Name* E2E\_SMConfigType

WindowSizeValid

*Type* uint8

MinOkStateInit

*Type* uint8

WRONGSEQUENCE 0x02

E2E\_P\_ERROR 0x03

NOTAVAILABLE 0x04

reserved 0x07,

**[SWS\_E2E\_00347]**⌈

*Range*

*Available* 

*via* E2E.h

⌋(RS\_E2E\_08548)

**[SWS\_E2E\_00342]**⌈

*Elements*

*Kind* Structure

*Kind* Enumeration

Minimal number of checks in which ProfileStatus equal to E2E\_P\_OK was determined within the last WindowSize checks (for the state E2E\_

Maximal number of checks in which ProfileStatus equal to E2E\_P\_ ERROR was determined, within the last WindowSize checks (for the

Minimal number of checks in which ProfileStatus equal to E2E\_P\_OK was determined within the last WindowSize checks (for the state E2E\_

Maximal number of checks in which ProfileStatus equal to E2E\_P\_ ERROR was determined, within the last WindowSize checks (for the

Minimum number of checks in which ProfileStatus equal to E2E\_P\_OK was determined within the last WindowSize checks (for the state E2E\_

Maximal number of checks in which ProfileStatus equal to E2E\_P\_ ERROR was determined, within the last WindowSize checks (for the

SM\_INVALID) required to change to state E2E\_SM\_VALID.

*Comment* Size of the monitoring windows for the state machine during state INIT.

*Comment* Size of the monitoring window for the state machine during state

SM\_INIT) required to change to state E2E\_SM\_VALID.

SM\_VALID) required to keep in state E2E\_SM\_VALID.

81 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Comment* Clear monitoring window data on transition to state INVALID.

*Comment*

*Comment*

*Comment*

*Comment*

*Comment*

*Comment*

WindowSizeInit

*Type* uint8

WindowSizeInvalid

*Type* uint8

ClearToInvalid

*Type* boolean

INVALID.

MaxErrorStateInit

*Type* uint8

MinOkStateValid

*Type* uint8

MaxErrorStateValid

*Type* uint8

MinOkStateInvalid

*Type* uint8

MaxErrorStateInvalid

*Type* uint8

state E2E\_SM\_INIT).

state E2E\_SM\_VALID).

state E2E\_SM\_INVALID).

82 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

determined, within the last WindowSize checks.

Pointer to an array, in which the ProfileStatus-es of the last E2E-checks

«enumeration» E2E\_StateMachineTypes:: E2E\_SMStateType

+ E2E\_SM\_VALID = 0x00 + E2E\_SM\_DEINIT = 0x01 + E2E\_SM\_NODATA = 0x02 + E2E\_SM\_INIT = 0x03 + E2E\_SM\_INVALID = 0x04 + reserved = 0x07, 0x0F

Attributes

*Description* Configuration of a communication channel for exchanging Data.

Note: The values for the enumeration constants are specified only on the associated

*Available* 

*via* E2E.h

⌋(RS\_E2E\_08548)

**8.2.13.3 E2E\_SMCheckStateType**

UML diagram (not in the table).

«structure» E2E\_StateMachineTypes:: E2E\_SMCheckStateType

+ ProfileStatusWindow: uint8\* + SMState: E2E\_SMStateType + WindowTopIndex: uint8

**Figure 8-31: E2E SM check state**

*Name* E2E\_SMCheckStateType

*Comment*

OkCount

ErrorCount

ProfileStatusWindow

are stored.

The array size shall be WindowSize

*Comment* index in the array, at which the next ProfileStatus is to be written.

*Comment* Count of checks in which ProfileStatus equal to E2E\_P\_OK was determined, within the last WindowSize checks.

*Comment* Count of checks in which ProfileStatus equal to E2E\_P\_ERROR was

*Type* uint8\*

WindowTopIndex

*Type* uint8

*Type* uint8

*Type* uint8

**[SWS\_E2E\_00343]**⌈

+ ErrorCount: uint8 + OkCount: uint8

*Elements*

*Kind* Structure

The current state in the state machine. The value is not explicitly used in the pseudocode of the state machine, because it is expressed in UML as

VALID 0x00 Communication functioning properly according to E2E,

DEINIT 0x01 State before E2E\_SMCheckInit() is invoked, data cannot

NODATA 0x02 No data from the sender is available since the initialization,

E2E\_SM\_INIT 0x03 There has been some data received since startup, but it is

INVALID 0x04 Communication not functioning properly, data cannot be

not yet possible use it, data cannot be used.

reserved for runtime errors (shall not be used for any state

data can be used.

data cannot be used.

be used.

used.

in future)

*Description* Status of the communication channel exchanging the data. If the status is OK, then

83 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

SMState

*Comment*

**8.2.13.4 E2E\_SMStateType**

*Name* E2E\_SMStateType

E2E\_SM\_

E2E\_SM\_

E2E\_SM\_

E2E\_SM\_

reserved 0x07,

the data may be used.

0x0F

*Kind* Enumeration

*Available* 

*Range*

*Available* 

*via* E2E.h

⌋(RS\_E2E\_08548)

*via* E2E.h

⌋(RS\_E2E\_08548)

**[SWS\_E2E\_00344]**⌈

*Type* E2E\_SMStateType

UML states.

*Description* State of the protection of a communication channel.

84 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

This chapter defines the routines provided by E2E Library. The provided routines can be

Std\_ReturnType E2E\_P01Protect (

uint8\* DataPtr

*(in)* ConfigPtr Pointer to static configuration.

const E2E\_P01ConfigType\* ConfigPtr, E2E\_P01ProtectStateType\* StatePtr,

StatePtr Pointer to port/data communication state.

E2E\_E\_INTERR E2E\_E\_OK

*Description* Protects the array/buffer to be transmitted using the E2E profile 1. This includes checksum calculation, handling of counter and Data ID.

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

DataPtr Pointer to Data to be transmitted.

<span id="page-83-0"></span>**8.3 Routine definitions**

<span id="page-83-1"></span>**8.3.1 E2E Profile 1 routines**

*Service Name* E2E\_P01Protect

)

**8.3.1.1 E2E\_P01Protect**

**[SWS\_E2E\_00166]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)* None

*Available via* E2E.h

*Return value* Std\_ReturnType

⌋(RS\_E2E\_08528, RS\_E2E\_08527)

*[hex]* 0x01

*Sync/Async* Synchronous

*Reentrancy* Reentrant

implemented as: 1. Functions 2. Inline functions

3. Macros

85 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Checkstatus E2E Status of the received message

ConfigPtr Pointer to static configuration.

**8.3.1.2 E2E\_P01ProtectInit**

*Service ID [hex]* 0x1b

*Parameters (in)* None

*Parameters (inout)* None

*Available via* E2E.h

⌋(RS\_E2E\_08539, RS\_E2E\_08527)

Counter to 0.⌋(RS\_E2E\_08528)

**8.3.1.3 E2E\_P01Forward**

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x38

**[SWS\_E2E\_00588]**{DRAFT} ⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Name* E2E\_P01Forward (draft)

Std\_ReturnType E2E\_P01Forward (

uint8\* DataPtr

const E2E\_P01ConfigType\* ConfigPtr, E2E\_PCheckStatusType Checkstatus, E2E\_P01ProtectStateType\* StatePtr,

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* E2E\_P01ProtectInit

)

*Description* Initializes the protection state.

Std\_ReturnType E2E\_P01ProtectInit ( E2E\_P01ProtectStateType\* StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

E2E\_E\_OK

**[SWS\_E2E\_00386]**⌈In case State is NULL, E2E\_P01ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall intialize the state structure, setting

**[SWS\_E2E\_00385]**⌈

*Syntax*

86 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Description* Checks the Data received using the E2E profile 1. This includes CRC calculation,

E2E\_E\_INTERR E2E\_E\_OK

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

StatePtr Pointer to port/data communication state.

E2E\_E\_INTERR E2E\_E\_OK

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

Protects data which is forwarded by using the E2E profile 01. This includes

checksum calculation, handling of counter and Data ID. Detected Errors of received

For definitions for return values, see SWS\_E2E\_00047.

DataPtr Pointer to Data to be transmitted.

message will be reconstruct on output data.

Std\_ReturnType E2E\_P01Check (

const uint8\* Data

const E2E\_P01ConfigType\* Config, E2E\_P01CheckStateType\* State,

Config Pointer to static configuration.

Data Pointer to received data.

*(inout)* State Pointer to port/data communication state.

handling of Counter and Data ID.

**Tags:**atp.Status=draft

*Parameters (inout)*

*Parameters* 

*Description*

*(out)* None

*Available via* E2E.h

**8.3.1.4 E2E\_P01Check**

**[SWS\_E2E\_00158]**⌈

*Service ID [hex]* 0x02

*Parameters (in)*

*Parameters* 

*Parameters* 

*(out)* None

*Return value* Std\_ReturnType

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Return value* Std\_ReturnType

⌋(RS\_E2E\_08527, RS\_E2E\_08528)

*Service Name* E2E\_P01Check

)

87 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

The LastValidCounter is ignored in the first cycle(s) because WaitForFirstData is set to

*Available via* E2E.h

**8.3.1.5 E2E\_P01CheckInit**

*Service ID [hex]* 0x1c

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Available via* E2E.h

1. LastValidCounter = 0 2. MaxDeltaCounter = 0 3. WaitForFirstData = TRUE 4. NewDataAvailable = TRUE

**8.3.1.6 E2E\_P01MapStatusToSM**

5. LostData = 0

**[SWS\_E2E\_00382]**⌈

⌋(RS\_E2E\_08528, RS\_E2E\_08527)

**[SWS\_E2E\_00390]**⌈

*Syntax*

⌋(RS\_E2E\_08528, RS\_E2E\_08527)

*Service Name* E2E\_P01CheckInit

)

*Description* Initializes the check state

6. Status = E2E\_P01STATUS\_NONEWDATA

TRUE, therefore the value does not need to be set to 0xE.

7. NoNewOrRepeatedDataCounter = 0 8. SyncCounter = 0.⌋(RS\_E2E\_08528)

Std\_ReturnType E2E\_P01CheckInit ( E2E\_P01CheckStateType\* StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

E2E\_E\_OK

**[SWS\_E2E\_00389]**⌈In case State is NULL, E2E\_P01CheckInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure, setting:

88 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

Status:

*(inout)* None

*(out)* None

*Available via* E2E.h

E2E\_P01STATUS\_OK

**E2E\_P01STATUS\_SYNC**

**E2E\_P01STATUS\_INITIAL**

⌋(RS\_E2E\_08528, RS\_E2E\_08548)

This represents the pre-R4.2 behavior:

*Return value* E2E\_PCheck-

StatusType

⌋(RS\_E2E\_08528, RS\_E2E\_08527) This represents the R4.2 behavior:

E2E\_P01STATUS\_OKSOMELOST

E2E\_P01STATUS\_WRONGSEQUENCE

*(in)*

*[hex]* 0x1d

*Name* E2E\_P01MapStatusToSM

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

E2E\_PCheckStatusType E2E\_P01MapStatusToSM (

CheckReturn Return value of the E2E\_P01Check function

in one cycle.

**Status Return value**

E2E\_P01STATUS\_WRONGCRC E2E\_P\_ERROR E2E\_P01STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P01STATUS\_NONEWDATA E2E\_P\_NONEWDATA

Status Status determined by E2E\_P01Check function

profileBehavior FALSE: check has the legacy behavior, before R4.2 TRUE:

The function maps the check status of Profile 1 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 1 delivers a more

fine-granular status, but this is not relevant for the E2E state machine.

**[SWS\_E2E\_00383]**⌈If CheckReturn == E2E\_E\_OK and ProfileBehavior == TRUE, then the function E2E\_P01MapStatusToSM shall return the values depending on the value of

check behaves like new P4/P5/P6 profiles introduced in R4.2

Profile-independent status of the reception on one single Data

E2E\_P\_OK

E2E\_P\_WRONGSEQUENCE

Std\_ReturnType CheckReturn, E2E\_P01CheckStatusType Status,

boolean profileBehavior

E2E\_P\_WRONGSEQUENCE

E2E\_P\_OK

89 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

E2E\_E\_INTERR

StatePtr Pointer to port/data communication state.

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

DataPtr Pointer to the data to be protected.

If CheckReturn == E2E\_E\_OK and ProfileBehavior == FALSE, then the function E2E\_P01MapStatusToSM shall return the values depending on the value of Status:

**Status Return value**

E2E\_P01STATUS\_WRONGCRC E2E\_P\_ERROR E2E\_P01STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P01STATUS\_NONEWDATA E2E\_P\_NONEWDATA

**[SWS\_E2E\_00384]**⌈If CheckReturn != E2E\_E\_OK, then the function

Std\_ReturnType E2E\_P02Protect (

uint8\* DataPtr

*(in)* ConfigPtr Pointer to static configuration.

const E2E\_P02ConfigType\* ConfigPtr, E2E\_P02ProtectStateType\* StatePtr,

E2E\_P01MapStatusToSM() shall return E2E\_P\_ERROR (regardless of value of

**[SWS\_E2E\_00476]**⌈

E2E\_P01STATUS\_OK

**E2E\_P01STATUS\_INITIAL**

**E2E\_P01STATUS\_SYNC**

E2E\_P01STATUS\_OKSOMELOST

⌋(RS\_E2E\_08528, RS\_E2E\_08548)

**8.3.2 E2E Profile 2 routines**

*Service Name* E2E\_P02Protect

)

**8.3.2.1 E2E\_P02Protect**

**[SWS\_E2E\_00160]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)* None

*Return value* Std\_ReturnType

*[hex]* 0x03

*Sync/Async* Synchronous

*Reentrancy* Reentrant

E2E\_P01STATUS\_WRONGSEQUENCE

<span id="page-88-0"></span>Status).⌋(RS\_E2E\_08528, RS\_E2E\_08548)

For definitions for return values, see SWS\_E2E\_00047.

90 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Std\_ReturnType E2E\_P02Forward (

const E2E\_P02ConfigType\* ConfigPtr, E2E\_PCheckStatusType Checkstatus,

E2E\_E\_OK

*Available via* E2E.h

**[SWS\_E2E\_00387]**⌈

*Syntax*

⌋(RS\_E2E\_08528, RS\_E2E\_08527)

*Service Name* E2E\_P02ProtectInit

)

*Description* Initializes the protection state.

**8.3.2.2 E2E\_P02ProtectInit**

*Service ID [hex]* 0x1e

*Parameters (in)* None

*Parameters (inout)* None

*Available via* E2E.h

⌋(RS\_E2E\_08528, RS\_E2E\_08527)

Counter to 0.⌋(RS\_E2E\_08528)

**8.3.2.3 E2E\_P02Forward**

*Service* 

*Syntax*

**[SWS\_E2E\_00583]**{DRAFT} ⌈

*Name* E2E\_P02Forward (draft)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Description* Protects the array/buffer to be transmitted using the E2E profile 2. This includes checksum calculation, handling of sequence counter and Data ID.

> Std\_ReturnType E2E\_P02ProtectInit ( E2E\_P02ProtectStateType\* StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

E2E\_E\_OK

**[SWS\_E2E\_00388]**⌈In case State is NULL, E2E\_P02ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall intialize the state structure, setting

91 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

ConfigPtr Pointer to static configuration.

E2E\_P02ProtectStateType\* StatePtr,

ConfigPtr Pointer to static configuration.

Checkstatus E2E Status of the received message

DataPtr Pointer to Data to be transmitted.

message will be reconstruct on output data.

Std\_ReturnType E2E\_P02Check (

const uint8\* DataPtr

DataPtr --

const E2E\_P02ConfigType\* ConfigPtr, E2E\_P02CheckStateType\* StatePtr,

**Tags:**atp.Status=draft

StatePtr Pointer to port/data communication state.

E2E\_E\_INTERR E2E\_E\_OK

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

Protects data which is forwarded by using the E2E profile 02. This includes

checksum calculation, handling of counter and Data ID. Detected Errors of received

For definitions for return values, see SWS\_E2E\_00047.

uint8\* DataPtr

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Description*

*(out)* None

*Available via* E2E.h

**8.3.2.4 E2E\_P02Check**

**[SWS\_E2E\_00161]**⌈

*Syntax*

*Service ID* 

*Parameters (in)*

*[hex]* 0x04

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Return value* Std\_ReturnType

⌋(RS\_E2E\_08527, RS\_E2E\_08528)

*Service Name* E2E\_P02Check

)

*(in)*

*[hex]* 0x32

92 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**[SWS\_E2E\_00392]**⌈In case State is NULL, E2E\_P02CheckInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure, setting:

*Parameters* 

*Parameters* 

*(out)* None

*Available via* E2E.h

**8.3.2.5 E2E\_P02CheckInit**

*Service ID [hex]* 0x1f

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Available via* E2E.h

1. LastValidCounter = 0 2. MaxDeltaCounter = 0 3. WaitForFirstData = TRUE 4. NewDataAvailable = TRUE

⌋(RS\_E2E\_08528, RS\_E2E\_08527)

**[SWS\_E2E\_00391]**⌈

*Syntax*

*Return value* Std\_ReturnType

⌋(RS\_E2E\_08528, RS\_E2E\_08527)

*Service Name* E2E\_P02CheckInit

)

*Description* Initializes the check state

*(inout)* StatePtr Pointer to port/data communication state.

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

*Description* Check the array/buffer using the E2E profile 2. This includes checksum calculation, handling of sequence counter and Data ID.

> Std\_ReturnType E2E\_P02CheckInit ( E2E\_P02CheckStateType\* StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

E2E\_E\_OK

93 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

[SWS\_E2E\_00380]⌈If CheckReturn == E2E\_E\_OKand ProfileBehavior == 1, then the function E2E\_P02MapStatusToSM shall return the values depending on the value of

5. LostData = 0

**[SWS\_E2E\_00379]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

Status:

*(inout)* None

*(out)* None

*Available via* E2E.h

*Return value* E2E\_PCheck-

StatusType

⌋(RS\_E2E\_08528, RS\_E2E\_08527)

This represents the R4.2 behavior:

*(in)*

*[hex]* 0x20

6. Status = E2E\_P02STATUS\_NONEWDATA

TRUE, therefore the value does not need to be set to 0xF.

The LastValidCounter is ignored in the first cycle(s) because WaitForFirstData is set to

E2E\_PCheckStatusType E2E\_P02MapStatusToSM (

CheckReturn Return value of the E2E\_P02Check function

in one cycle.

Status Status determined by E2E\_P02Check function

profileBehavior FALSE: check has the legacy behavior, before R4.2 TRUE:

The function maps the check status of Profile 2 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 2 delivers a more

fine-granular status, but this is not relevant for the E2E state machine.

check behaves like new P4/P5/P6 profiles introduced in R4.2

Profile-independent status of the reception on one single Data

Std\_ReturnType CheckReturn, E2E\_P02CheckStatusType Status,

boolean profileBehavior

7. NoNewOrRepeatedDataCounter = 0 8. SyncCounter = 0.⌋(RS\_E2E\_08528)

**8.3.2.6 E2E\_P02MapStatusToSM**

*Name* E2E\_P02MapStatusToSM

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

E2E\_P\_WRONGSEQUENCE

E2E\_P\_OK

E2E\_P\_OK

E2E\_P\_WRONGSEQUENCE

94 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**Status Return value**

E2E\_P02STATUS\_WRONGCRC E2E\_P\_ERROR E2E\_P02STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P02STATUS\_NONEWDATA E2E\_P\_NONEWDATA

If CheckReturn == E2E\_E\_OK and ProfileBehavior == 0, then the function

**Status Return value**

E2E\_P02STATUS\_WRONGCRC E2E\_P\_ERROR E2E\_P02STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P02STATUS\_NONEWDATA E2E\_P\_NONEWDATA

**[SWS\_E2E\_00381]**⌈If CheckReturn != E2E\_E\_OK, then the function

E2E\_P02MapStatusToSM() shall return E2E\_P\_ERROR (regardless of value of

E2E\_P02MapStatusToSM shall return the values depending on the value of Status:

E2E\_P02STATUS\_OK

**E2E\_P02STATUS\_SYNC**

**E2E\_P02STATUS\_INITIAL**

**[SWS\_E2E\_00477]**⌈

E2E\_P02STATUS\_OK

**E2E\_P02STATUS\_INITIAL**

**E2E\_P02STATUS\_SYNC**

⌋(RS\_E2E\_08528, RS\_E2E\_08548)

This represents the pre-R4.2 behavior:

E2E\_P02STATUS\_OKSOMELOST

⌋(RS\_E2E\_08528, RS\_E2E\_08548)

E2E\_P02STATUS\_WRONGSEQUENCE

Status).⌋(RS\_E2E\_08528, RS\_E2E\_08548)

E2E\_P02STATUS\_OKSOMELOST

E2E\_P02STATUS\_WRONGSEQUENCE

95 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Std\_ReturnType E2E\_P04ProtectInit ( E2E\_P04ProtectStateType\* StatePtr

<span id="page-94-0"></span>**8.3.3 E2E Profile 4 routines**

*Service Name* E2E\_P04Protect

)

Std\_ReturnType E2E\_P04Protect (

uint8\* DataPtr, uint16 Length

const E2E\_P04ConfigType\* ConfigPtr, E2E\_P04ProtectStateType\* StatePtr,

ConfigPtr Pointer to static configuration.

DataPtr Pointer to Data to be transmitted.

StatePtr Pointer to port/data communication state.

E2E\_E\_INTERR E2E\_E\_OK

*Description* Protects the array/buffer to be transmitted using the E2E profile 4. This includes checksum calculation, handling of counter and Data ID.

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

Length Length of the data in bytes.

**8.3.3.1 E2E\_P04Protect**

**[SWS\_E2E\_00338]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)* None

*Available via* E2E.h

**8.3.3.2 E2E\_P04ProtectInit**

*Service ID [hex]* 0x22

*Service Name* E2E\_P04ProtectInit

)

**[SWS\_E2E\_00373]**⌈

*Syntax*

*Return value* Std\_ReturnType

⌋(RS\_E2E\_08528, RS\_E2E\_08539, RS\_E2E\_08527)

*(in)*

*[hex]* 0x21

*Sync/Async* Synchronous

*Reentrancy* Reentrant

96 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Checkstatus E2E Status of the received message

DataPtr Pointer to Data to be transmitted.

StatePtr Pointer to port/data communication state.

*Sync/Async* Synchronous

*Description* Initializes the protection state.

⌋(RS\_E2E\_08528, RS\_E2E\_08539, RS\_E2E\_08527)

Std\_ReturnType E2E\_P04Forward (

uint16 Length,

uint8\* DataPtr

const E2E\_P04ConfigType\* ConfigPtr,

ConfigPtr Pointer to static configuration.

Length Length of the data in bytes.

E2E\_PCheckStatusType Checkstatus, E2E\_P04ProtectStateType StatePtr,

*Parameters (out)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

E2E\_E\_OK

**[SWS\_E2E\_00377]**⌈In case State is NULL, E2E\_P04ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall intialize the state structure, setting

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Available via* E2E.h

Counter to 0.⌋(RS\_E2E\_08539)

**8.3.3.3 E2E\_P04Forward**

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*(in)*

*[hex]* 0x33

**[SWS\_E2E\_00584]**{DRAFT} ⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Name* E2E\_P04Forward (draft)

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

Protects data which is forwarded by using the E2E profile 04. This includes

checksum calculation, handling of counter and Data ID. Detected Errors of received

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

message will be reconstruct on output data.

Std\_ReturnType E2E\_P04Check (

const uint8\* DataPtr,

uint16 Length

*(inout)* StatePtr Pointer to received data.

handling of Counter and Data ID.

const E2E\_P04ConfigType\* ConfigPtr, E2E\_P04CheckStateType\* StatePtr,

ConfigPtr Pointer to static configuration.

DataPtr Pointer to received data.

Length Length of the data in bytes.

**Tags:**atp.Status=draft

⌋(RS\_E2E\_08528, RS\_E2E\_08527, RS\_E2E\_08539)

97 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Description* Checks the Data received using the E2E profile 4. This includes CRC calculation,

E2E\_E\_INTERR E2E\_E\_OK

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

*Parameters* 

*Description*

*(out)* None

*Available via* E2E.h

**8.3.3.4 E2E\_P04Check**

*Service Name* E2E\_P04Check

)

**[SWS\_E2E\_00339]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)* None

*Return value* Std\_ReturnType

*(in)*

*[hex]* 0x23

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Return value* Std\_ReturnType

The function checks only one single data in one cycle, it does not determine/

compute the accumulated state of the communication link.

Std\_ReturnType E2E\_P04CheckInit ( E2E\_P04CheckStateType\* StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

E2E\_E\_OK

**[SWS\_E2E\_00378]**⌈In case State is NULL, E2E\_P04CheckInit shall return immediately

with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure, setting:

2. Status to E2E\_P04STATUS\_ERROR.⌋(RS\_E2E\_08528, RS\_E2E\_08539)

*Available via* E2E.h

**8.3.3.5 E2E\_P04CheckInit**

*Service ID [hex]* 0x24

*Parameters (in)* None

*Parameters (inout)* None

*Available via* E2E.h

1. Counter to 0xFF'FF.

**8.3.3.6 E2E\_P04MapStatusToSM**

*Name* E2E\_P04MapStatusToSM

**[SWS\_E2E\_00349]**⌈

*Service* 

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* E2E\_P04CheckInit

)

*Description* Initializes the check state

⌋(RS\_E2E\_08528, RS\_E2E\_08539, RS\_E2E\_08527)

**[SWS\_E2E\_00350]**⌈

*Syntax*

⌋(RS\_E2E\_08528, RS\_E2E\_08539, RS\_E2E\_08527)

98 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

99 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

E2E\_PCheckStatusType E2E\_P04MapStatusToSM (

CheckReturn Return value of the E2E\_P04Check function

Data in one cycle.

fine-granular status, but this is not relevant for the E2E state machine.

E2E\_P04MapStatusToSMshall return the values depending on the value of Status:

The function maps the check status of Profile 4 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 4 delivers a more

Status Status determined by E2E\_P04Check function

Profile-independent status of the reception on one single

Std\_ReturnType CheckReturn, E2E\_P04CheckStatusType Status

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Available via* E2E.h

⌋(RS\_E2E\_08548)

Status).⌋(RS\_E2E\_08548)

**8.3.4.1 E2E\_P04mProtect**

**[SWS\_E2E\_91005]**⌈

<span id="page-98-0"></span>**8.3.4 E2E Profile 4m routines**

*Return value* E2E\_PCheckStatus-Type

⌋(RS\_E2E\_08528, RS\_E2E\_08539, RS\_E2E\_08527)

**[SWS\_E2E\_00351]**⌈If CheckReturn = E2E\_E\_OK, then the function

**[SWS\_E2E\_00352]**⌈If CheckReturn != E2E\_E\_OK, then the function

E2E\_P04MapStatusToSM() shall return E2E\_P\_ERROR (regardless of value of

**Status Return value** E2E\_P04STATUS\_OK or E2E\_P04STATUS\_OKSOMELOST E2E\_P\_OK E2E\_P04STATUS\_ERROR E2E\_P\_ERROR E2E\_P04STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P04STATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P04STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

*(in)*

*[hex]* 0x25

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

100 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Service Name* E2E\_P04mProtect

)

Std\_ReturnType E2E\_P04mProtect (

uint32 SourceID,

uint8\* DataPtr, uint16 Length

const E2E\_P04mConfigType\* ConfigPtr, E2E\_P04mProtectStateType\* StatePtr,

ConfigPtr Pointer to static configuration.

Length Length of the data in bytes.

SourceID A system-unique identifier of the Data Source.

MessageType Type of the message (request/response)

StatePtr Pointer to port/data communication state.

E2E\_E\_INTERR E2E\_E\_OK

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

Protects the array/buffer to be transmitted using the E2E profile 4m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result,

For definitions for return values, see SWS\_E2E\_00047.

MessageResult Result of the message (OK/ERROR)

DataPtr Pointer to Data to be transmitted.

Std\_MessageTypeType MessageType, Std\_MessageResultType MessageResult,

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Description*

*(out)* None

*Available via* E2E.h

**[SWS\_E2E\_91006]**⌈

*Return value* Std\_ReturnType

and Source ID.

⌋(RS\_E2E\_08539, RS\_E2E\_08527)

*Service Name* E2E\_P04mProtectInit

**8.3.4.2 E2E\_P04mProtectInit**

*(in)*

*[hex]* 0x46

*Sync/Async* Synchronous

*Reentrancy* Reentrant

101 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

ConfigPtr Pointer to static configuration.

Std\_ReturnType E2E\_P04mProtectInit ( E2E\_P04mProtectStateType\* StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state.

**[SWS\_E2E\_00592]**⌈In case State is NULL, E2E\_P04mProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall intialize the state

Std\_ReturnType E2E\_P04mForward (

const E2E\_P04mConfigType\* ConfigPtr,

E2E\_PCheckStatusType Checkstatus, E2E\_P04mProtectStateType\* StatePtr,

Std\_MessageTypeType MessageType, Std\_MessageResultType MessageResult,

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

E2E\_E\_OK

*Syntax*

)

*Description* Initializes the protection state.

structure, setting Counter to 0.⌋(RS\_E2E\_08539)

uint16 Length,

uint32 SourceID,

uint8\* DataPtr

*Service ID [hex]* 0x47

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Available via* E2E.h

**8.3.4.3 E2E\_P04mForward**

**[SWS\_E2E\_91007]**{DRAFT} ⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Name* E2E\_P04mForward (draft)

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x48

⌋(RS\_E2E\_08539, RS\_E2E\_08527)

102 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

SourceID A system-unique identifier of the Data Source.

ConfigPtr Pointer to static configuration.

Std\_ReturnType E2E\_P04mSourceCheck ( const E2E\_P04mConfigType\* ConfigPtr, E2E\_P04mCheckStateType\* StatePtr,

Std\_MessageTypeType MessageType, Std\_MessageResultType MessageResult,

uint32 SourceID,

uint16 Length

const uint8\* DataPtr,

Length Length of the data in bytes.

Checkstatus E2E Status of the received message

SourceID A system-unique identifier of the Data Source.

MessageType Type of the message (request/response)

StatePtr Pointer to port/data communication state.

E2E\_E\_INTERR E2E\_E\_OK

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

Protects data which is forwarded by using the E2E profile 4m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and Source ID. Detected Errors of received message will be reconstruct on output data.

For definitions for return values, see SWS\_E2E\_00047.

MessageResult Result of the message (OK/ERROR)

DataPtr Pointer to Data to be transmitted.

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Description*

*Available via* E2E.h

**[SWS\_E2E\_91002]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x43

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(out)* None

*Return value* Std\_ReturnType

⌋(RS\_E2E\_08527, RS\_E2E\_08539)

**8.3.4.4 E2E\_P04mSourceCheck**

)

*Service Name* E2E\_P04mSourceCheck

**Tags:**atp.Status=draft

*(in)*

103 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

MessageType Type of the message (request/response)

ConfigPtr Pointer to static configuration.

MessageType Type of the message (request/response)

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

This function is intended for usage at the data source (i.e., in case of C/S

Checks the Data received using the E2E profile 4m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and Source ID. The function checks only one single data in one cycle, it does not determine/

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

compute the accumulated state of the communication link.

Std\_ReturnType E2E\_P04mSinkCheck (

Std\_MessageTypeType MessageType, Std\_MessageResultType MessageResult,

const E2E\_P04mConfigType\* ConfigPtr, E2E\_P04mCheckStateType StatePtr,

MessageResult Result of the message (OK/ERROR)

DataPtr Pointer to received data.

*(inout)* StatePtr Pointer to received data.

communication at the client).

uint32\* SourceID,

uint16 Length

const uint8\* DataPtr,

*Parameters* 

*Parameters* 

*Description*

*Available via* E2E.h

**[SWS\_E2E\_91003]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x44

*Sync/Async* Synchronous

*Reentrancy* Reentrant

⌋(RS\_E2E\_08539, RS\_E2E\_08527)

*Service Name* E2E\_P04mSinkCheck

)

**8.3.4.5 E2E\_P04mSinkCheck**

*(out)* None

*Return value* Std\_ReturnType

Length Length of the data in bytes.

104 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Parameters (out)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

E2E\_E\_OK

MessageResult Result of the message (OK/ERROR)

DataPtr Pointer to received data.

*(inout)* StatePtr Pointer to received data.

communication at the server).

*Parameters* 

*Parameters* 

*Description*

*Available via* E2E.h

**[SWS\_E2E\_91001]**⌈

*Syntax*

⌋(RS\_E2E\_08539, RS\_E2E\_08527)

*Service Name* E2E\_P04mCheckInit

)

*Description* Initializes the check state

**8.3.4.6 E2E\_P04mCheckInit**

*Service ID [hex]* 0x42

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Available via* E2E.h

*Return value* Std\_ReturnType

Length Length of the data in bytes.

*(out)* SourceID A system-unique identifier of the Data Source.

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

Checks the Data received using the E2E profile 4m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and Source ID. The function checks only one single data in one cycle, it does not determine/

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

compute the accumulated state of the communication link.

Std\_ReturnType E2E\_P04mCheckInit ( E2E\_P04mCheckStateType\* StatePtr

This function is intended for usage at the data sink (i.e., in case of C/S

105 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**[SWS\_E2E\_00593]**⌈In case State is NULL, E2E\_P04mCheckInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure, setting:

E2E\_PCheckStatusType E2E\_P04mMapStatusToSM (

CheckReturn Return value of the E2E\_P04mSinkCheck/E2E\_P04m SourceCheck function

Status Status determined by E2E\_P04mSinkCheck/E2E\_P04m

The function maps the check status of Profile 4m to a generic check status, which can be used by E2E state machine check function. The E2E Profile 4m delivers a more fine-granular status, but this is not relevant for the E2E state machine.

Profile-independent status of the reception on one single

SourceCheck function

Data in one cycle.

2- Status to E2E\_P04MSTATUS\_ERROR.⌋(RS\_E2E\_08539)

Std\_ReturnType CheckReturn, E2E\_P04mCheckStatusType Status

⌋(RS\_E2E\_08539, RS\_E2E\_08527)

1- Counter to 0xFF'FF.

**[SWS\_E2E\_91004]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Available via* E2E.h

*Return value* E2E\_PCheckStatus-Type

⌋(RS\_E2E\_08539, RS\_E2E\_08527)

*(in)*

*[hex]* 0x45

**8.3.4.7 E2E\_P04mMapStatusToSM**

*Name* E2E\_P04mMapStatusToSM

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

106 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

E2E\_E\_INTERR E2E\_E\_OK

**[SWS\_E2E\_00594]**⌈If CheckReturn = E2E\_E\_OK, then the function

**[SWS\_E2E\_00595]**⌈If CheckReturn != E2E\_E\_OK, then the function

Std\_ReturnType E2E\_P05Protect (

uint8\* DataPtr, uint16 Length

const E2E\_P05ConfigType\* ConfigPtr, E2E\_P05ProtectStateType\* StatePtr,

ConfigPtr Pointer to static configuration.

DataPtr Pointer to Data to be transmitted.

StatePtr Pointer to port/data communication state.

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

Length Length of the data in bytes

⌋(RS\_E2E\_08539)

Status).⌋(RS\_E2E\_08539)

**8.3.5.1 E2E\_P05Protect**

**[SWS\_E2E\_00446]**⌈

*Syntax*

*Service ID* 

*Parameters (in)*

*Parameters (inout)*

*Parameters* 

*(out)* None

*Return value* Std\_ReturnType

*[hex]* 0x26

*Sync/Async* Synchronous

*Reentrancy* Reentrant

<span id="page-105-0"></span>**8.3.5 E2E Profile 5 routines**

*Service Name* E2E\_P05Protect

)

**Status Return value** E2E\_P04MSTATUS\_OK or E2E\_P04MSTATUS\_OKSOMELOST E2E\_P\_OK E2E\_P04MSTATUS\_ERROR E2E\_P\_ERROR E2E\_P04MSTATUS\_REPEATED E2E\_P\_REPEATED E2E\_P04MSTATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P04MSTATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

E2E\_P04mMapStatusToSMshall return the values depending on the value of Status:

E2E\_P04mMapStatusToSM() shall return E2E\_P\_ERROR (regardless of value of

107 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Std\_ReturnType E2E\_P05Forward (

uint16 Length,

const E2E\_P05ConfigType\* ConfigPtr,

E2E\_PCheckStatusType Checkstatus, E2E\_P05ProtectStateType\* StatePtr,

*Description* Protects the array/buffer to be transmitted using the E2E profile 5. This includes

Std\_ReturnType E2E\_P05ProtectInit ( E2E\_P05ProtectStateType\* StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

E2E\_E\_OK

**[SWS\_E2E\_00448]**⌈In case State is NULL, E2E\_P05ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall intialize the state structure, setting

checksum calculation, handling of counter.

⌋(RS\_E2E\_08528, RS\_E2E\_08539, RS\_E2E\_08527)

*Available via* E2E.h

**8.3.5.2 E2E\_P05ProtectInit**

*Service ID [hex]* 0x27

*Parameters (in)* None

*Parameters (inout)* None

*Available via* E2E.h

Counter to 0.⌋(RS\_E2E\_08539)

**8.3.5.3 E2E\_P05Forward**

*Service* 

*Syntax*

**[SWS\_E2E\_00585]**{DRAFT} ⌈

*Name* E2E\_P05Forward (draft)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* E2E\_P05ProtectInit

)

*Description* Initializes the protection state.

⌋(RS\_E2E\_08528, RS\_E2E\_08539, RS\_E2E\_08527)

**[SWS\_E2E\_00447]**⌈

*Syntax*

108 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

uint8\* DataPtr

ConfigPtr Pointer to static configuration.

Checkstatus E2E Status of the received message

DataPtr Pointer to Data to be transmitted.

message will be reconstruct on output data.

Std\_ReturnType E2E\_P05Check (

const uint8\* DataPtr,

uint16 Length

const E2E\_P05ConfigType\* ConfigPtr, E2E\_P05CheckStateType\* StatePtr,

**Tags:**atp.Status=draft

⌋(RS\_E2E\_08528, RS\_E2E\_08527, RS\_E2E\_08539)

StatePtr Pointer to port/data communication state.

E2E\_E\_INTERR E2E\_E\_OK

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

Protects data which is forwarded by using the E2E profile 05. This includes

checksum calculation, handling of counter and Data ID. Detected Errors of received

For definitions for return values, see SWS\_E2E\_00047.

Length Length of the data in bytes.

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Description*

*(out)* None

*Available via* E2E.h

**8.3.5.4 E2E\_P05Check**

*Service Name* E2E\_P05Check

)

**[SWS\_E2E\_00449]**⌈

*Syntax*

*Service ID* 

*[hex]* 0x28

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Return value* Std\_ReturnType

*(in)*

*[hex]* 0x34

109 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

ConfigPtr Pointer to static configuration.

DataPtr Pointer to received data.

*(inout)* StatePtr Pointer to port/data communication state.

Length Length of the data in bytes.

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

Checks the Data received using the E2E profile 5. This includes CRC calculation,

The function checks only one single data in one cycle, it does not determine/

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

compute the accumulated state of the communication link.

Std\_ReturnType E2E\_P05CheckInit ( E2E\_P05CheckStateType\* StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

E2E\_E\_OK

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(out)* None

*Available via* E2E.h

**8.3.5.5 E2E\_P05CheckInit**

*Service ID [hex]* 0x29

*Parameters (in)* None

*Parameters (inout)* None

*Available via* E2E.h

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* E2E\_P05CheckInit

)

*Description* Initializes the check state

⌋(RS\_E2E\_08528, RS\_E2E\_08539, RS\_E2E\_08527)

**[SWS\_E2E\_00450]**⌈

*Syntax*

*Return value* Std\_ReturnType

handling of Counter.

⌋(RS\_E2E\_08528, RS\_E2E\_08539, RS\_E2E\_08527)

*(in)*

110 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

E2E\_P05MapStatusToSM shall return the values depending on the value of Status:

**[SWS\_E2E\_00451]**⌈In case State is NULL, E2E\_P05CheckInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure, setting:

2. Status to E2E\_P05STATUS\_ERROR.⌋(RS\_E2E\_08528, RS\_E2E\_08539)

E2E\_PCheckStatusType E2E\_P05MapStatusToSM (

CheckReturn Return value of the E2E\_P05Check function

Data in one cycle.

fine-granular status, but this is not relevant for the E2E state machine.

The function maps the check status of Profile 5 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 5 delivers a more

Status Status determined by E2E\_P05Check function

Profile-independent status of the reception on one single

Std\_ReturnType CheckReturn, E2E\_P05CheckStatusType Status

1. Counter to 0xFF

**[SWS\_E2E\_00452]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Available via* E2E.h

*Return value* E2E\_PCheckStatus-Type

⌋(RS\_E2E\_08539, RS\_E2E\_08548)

⌋(RS\_E2E\_08528, RS\_E2E\_08539, RS\_E2E\_08527)

**[SWS\_E2E\_00453]**⌈If CheckReturn = E2E\_E\_OK, then the function

**Status Return value** E2E\_P05STATUS\_OK or E2E\_P05STATUS\_OKSOMELOST E2E\_P\_OK E2E\_P05STATUS\_ERROR E2E\_P\_ERROR E2E\_P05STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P05STATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P05STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

*(in)*

*[hex]* 0x2a

**8.3.5.6 E2E\_P05MapStatusToSM**

*Name* E2E\_P05MapStatusToSM

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

111 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**[SWS\_E2E\_00454]**⌈If CheckReturn != E2E\_E\_OK, then the function

Std\_ReturnType E2E\_P06Protect (

uint8\* DataPtr, uint16 Length

const E2E\_P06ConfigType\* ConfigPtr, E2E\_P06ProtectStateType\* StatePtr,

ConfigPtr Pointer to static configuration.

DataPtr Pointer to Data to be transmitted.

StatePtr Pointer to port/data communication state.

E2E\_E\_INTERR E2E\_E\_OK

*Description* Protects the array/buffer to be transmitted using the E2E profile 6. This includes

checksum calculation, handling of counter.

⌋(RS\_E2E\_08528, RS\_E2E\_08539, RS\_E2E\_08527)

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

Length Length of the data in bytes.

Status).⌋(RS\_E2E\_08548)

**8.3.6.1 E2E\_P06Protect**

**[SWS\_E2E\_00393]**⌈

*Syntax*

*Service ID* 

*Parameters (in)*

*Parameters (inout)*

*Parameters* 

*(out)* None

*Available via* E2E.h

**8.3.6.2 E2E\_P06ProtectInit**

*Service Name* E2E\_P06ProtectInit

**[SWS\_E2E\_00455]**⌈

*Return value* Std\_ReturnType

*[hex]* 0x2b

*Sync/Async* Synchronous

*Reentrancy* Reentrant

<span id="page-110-0"></span>**8.3.6 E2E Profile 6 routines**

*Service Name* E2E\_P06Protect

)

E2E\_P05MapStatusToSM() shall return E2E\_P\_ERROR (regardless of value of

112 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Checkstatus E2E Status of the received message

ConfigPtr Pointer to static configuration.

Length Length of the data in bytes.

Std\_ReturnType E2E\_P06ProtectInit ( E2E\_P06ProtectStateType\* StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

E2E\_E\_OK

**[SWS\_E2E\_00456]**⌈In case State is NULL, E2E\_P06ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall intialize the state structure, setting

*Syntax*

)

*Description* Initializes the protection state.

⌋(RS\_E2E\_08528, RS\_E2E\_08539, RS\_E2E\_08527)

Counter to 0.⌋( RS\_E2E\_08528, RS\_E2E\_08539)

uint16 Length,

uint8\* DataPtr

Std\_ReturnType E2E\_P06Forward (

const E2E\_P06ConfigType\* ConfigPtr,

E2E\_PCheckStatusType Checkstatus, E2E\_P06ProtectStateType\* StatePtr,

*Service ID [hex]* 0x2c

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Available via* E2E.h

**8.3.6.3 E2E\_P06Forward**

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x35

**[SWS\_E2E\_00586]**{DRAFT} ⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Name* E2E\_P06Forward (draft)

113 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

E2E\_E\_INTERR

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

StatePtr Pointer to port/data communication state.

E2E\_E\_INTERR E2E\_E\_OK

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

Protects data which is forwarded by using the E2E profile 06. This includes

checksum calculation, handling of counter and Data ID. Detected Errors of received

For definitions for return values, see SWS\_E2E\_00047.

DataPtr Pointer to Data to be transmitted.

message will be reconstruct on output data.

Std\_ReturnType E2E\_P06Check (

const uint8\* DataPtr,

uint16 Length

const E2E\_P06ConfigType\* ConfigPtr, E2E\_P06CheckStateType\* StatePtr,

ConfigPtr Pointer to static configuration.

DataPtr Pointer to received data.

*(inout)* StatePtr Pointer to port/data communication state.

Length Length of the data in bytes.

**Tags:**atp.Status=draft

⌋(RS\_E2E\_08528, RS\_E2E\_08527, RS\_E2E\_08539)

*Parameters (inout)*

*Parameters* 

*Description*

*(out)* None

*Available via* E2E.h

**8.3.6.4 E2E\_P06Check**

*Service Name* E2E\_P06Check

)

**[SWS\_E2E\_00457]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)* None

*Return value* Std\_ReturnType

*(in)*

*[hex]* 0x2d

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Return value* Std\_ReturnType

For definitions for return values, see SWS\_E2E\_00047.

Checks the Data received using the E2E profile 6. This includes CRC calculation,

The function checks only one single data in one cycle, it does not determine/

114 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

E2E\_E\_OK

compute the accumulated state of the communication link.

Std\_ReturnType E2E\_P06CheckInit ( E2E\_P06CheckStateType\* StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

E2E\_E\_OK

**[SWS\_E2E\_00459]**⌈In case State is NULL, E2E\_P06CheckInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure, setting:

2. Status to E2E\_P06STATUS\_ERROR.⌋(RS\_E2E\_08528, RS\_E2E\_08539)

handling of Counter.

⌋(RS\_E2E\_08528, RS\_E2E\_08539, RS\_E2E\_08527)

*Description*

*Available via* E2E.h

**8.3.6.5 E2E\_P06CheckInit**

*Service ID [hex]* 0x2e

*Parameters (in)* None

*Parameters (inout)* None

*Available via* E2E.h

1. Counter to 0xFF

**[SWS\_E2E\_00460]**⌈

*Service* 

**8.3.6.6 E2E\_P06MapStatusToSM**

*Name* E2E\_P06MapStatusToSM

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* E2E\_P06CheckInit

)

*Description* Initializes the check state

⌋(RS\_E2E\_08528, RS\_E2E\_08539, RS\_E2E\_08527)

**[SWS\_E2E\_00458]**⌈

*Syntax*

115 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

E2E\_PCheckStatusType E2E\_P06MapStatusToSM (

CheckReturn Return value of the E2E\_P06Check function

Data in one cycle.

fine-granular status, but this is not relevant for the E2E state machine.

E2E\_P06MapStatusToSM shall return the values depending on the value of Status:

The function maps the check status of Profile 6 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 6 delivers a more

Status Status determined by E2E\_P06Check function

Profile-independent status of the reception on one single

Std\_ReturnType CheckReturn, E2E\_P06CheckStatusType Status

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Available via* E2E.h

*Return value* E2E\_PCheckStatus-Type

⌋(RS\_E2E\_08539, RS\_E2E\_08548)

<span id="page-114-0"></span>**8.3.7 E2E Profile 7 routines**

Status).⌋(RS\_E2E\_08548)

**8.3.7.1 E2E\_P07Protect**

**[SWS\_E2E\_00546]**⌈

⌋(RS\_E2E\_08528, RS\_E2E\_08539, RS\_E2E\_08527)

**[SWS\_E2E\_00461]**⌈If CheckReturn = E2E\_E\_OK, then the function

**[SWS\_E2E\_00462]**⌈If CheckReturn != E2E\_E\_OK, then the function

E2E\_P06MapStatusToSM() shall return E2E\_P\_ERROR (regardless of value of

**Status Return value** E2E\_P06STATUS\_OK or E2E\_P06STATUS\_OKSOMELOST E2E\_P\_OK E2E\_P06STATUS\_ERROR E2E\_P\_ERROR E2E\_P06STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P06STATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P06STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

*(in)*

*[hex]* 0x2f

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

116 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Std\_ReturnType E2E\_P07ProtectInit ( E2E\_P07ProtectStateType\* StatePtr

*Service Name* E2E\_P07Protect

)

Std\_ReturnType E2E\_P07Protect (

uint8\* DataPtr, uint32 Length

const E2E\_P07ConfigType\* ConfigPtr, E2E\_P07ProtectStateType\* StatePtr,

ConfigPtr Pointer to static configuration.

DataPtr Pointer to Data to be transmitted.

StatePtr Pointer to port/data communication state.

E2E\_E\_INTERR E2E\_E\_OK

*Description* Protects the array/buffer to be transmitted using the E2E profile 7. This includes checksum calculation, handling of counter and Data ID.

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

Length Length of the data in bytes.

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)* None

*Available via* E2E.h

**8.3.7.2 E2E\_P07ProtectInit**

*Service ID [hex]* 0x22

*Parameters (in)* None

*Parameters (inout)* None

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* E2E\_P07ProtectInit

)

**[SWS\_E2E\_00547]**⌈

*Syntax*

*Return value* Std\_ReturnType

⌋(RS\_E2E\_08528, RS\_E2E\_08539, RS\_E2E\_08527)

*(in)*

*[hex]* 0x21

*Sync/Async* Synchronous

*Reentrancy* Reentrant

117 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

E2E\_E\_INTERR

*Parameters (out)* StatePtr Pointer to port/data communication state.

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

**[SWS\_E2E\_00551]**⌈In case State is NULL, E2E\_P07ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall intialize the state structure, setting

*Return value* Std\_ReturnType

*Available via* E2E.h

**8.3.7.3 E2E\_P07Forward**

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)* None

*Return value* Std\_ReturnType

*(in)*

*[hex]* 0x39

**[SWS\_E2E\_00590]**{DRAFT} ⌈

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Name* E2E\_P07Forward (draft)

*Description* Initializes the protection state.

⌋(RS\_E2E\_08528, RS\_E2E\_08539, RS\_E2E\_08527)

Counter to 0.⌋(RS\_E2E\_08528, RS\_E2E\_08539)

uint16 Length,

uint8\* DataPtr

Std\_ReturnType E2E\_P07Forward ( E2E\_P07ConfigType\* ConfigPtr,

E2E\_PCheckStatusType Checkstatus, E2E\_P07ProtectStateType\* StatePtr,

ConfigPtr Pointer to static configuration.

Checkstatus E2E Status of the received message

DataPtr Pointer to Data to be transmitted.

StatePtr Pointer to port/data communication state.

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

Length Length of the data in bytes.

For definitions for return values, see SWS\_E2E\_00047.

118 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

compute the accumulated state of the communication link.

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

Checks the Data received using the E2E profile 7. This includes CRC calculation,

The function checks only one single data in one cycle, it does not determine/

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

E2E\_E\_OK

message will be reconstruct on output data.

Std\_ReturnType E2E\_P07Check (

const uint8\* DataPtr,

uint32 Length

*(inout)* StatePtr Pointer to received data.

handling of Counter and Data ID.

⌋(RS\_E2E\_08528, RS\_E2E\_08539, RS\_E2E\_08527)

const E2E\_P07ConfigType\* ConfigPtr, E2E\_P07CheckStateType\* StatePtr,

ConfigPtr Pointer to static configuration.

DataPtr Pointer to received data.

Length Length of the data in bytes.

**Tags:**atp.Status=draft

⌋(RS\_E2E\_08528, RS\_E2E\_08527, RS\_E2E\_08539)

Protects data which is forwarded by using the E2E profile 07. This includes

checksum calculation, handling of counter and Data ID. Detected Errors of received

*Description*

*Available via* E2E.h

**8.3.7.4 E2E\_P07Check**

*Service Name* E2E\_P07Check

)

**[SWS\_E2E\_00548]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(out)* None

*Available via* E2E.h

*Return value* Std\_ReturnType

*(in)*

*[hex]* 0x23

*Sync/Async* Synchronous

*Reentrancy* Reentrant

119 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

E2E\_PCheckStatusType E2E\_P07MapStatusToSM (

E2E\_PCheckStatusType return, E2E\_P07CheckStatusType Status

**8.3.7.5 E2E\_P07CheckInit**

*Service ID [hex]* 0x24

*Parameters (in)* None

*Parameters (inout)* None

*Available via* E2E.h

*Sync/Async* Synchronous

*Return value* Std\_ReturnType

*Description* Initializes the check state

1. Counter to 0xFF'FF'FF'FF

**8.3.7.6 E2E\_P07MapStatusToSM**

*Name* E2E\_P07MapStatusToSM

)

*Sync/Async* Synchronous

**[SWS\_E2E\_00550]**⌈

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x25

⌋(RS\_E2E\_08528, RS\_E2E\_08539, RS\_E2E\_08527)

*Reentrancy* Reentrant

*Service Name* E2E\_P07CheckInit

)

Std\_ReturnType E2E\_P07CheckInit ( E2E\_P07CheckStateType\* StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state.

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

**[SWS\_E2E\_00552]**⌈In case State is NULL, E2E\_P07CheckInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure, setting:

2. Status to E2E\_P07STATUS\_ERROR.⌋( RS\_E2E\_08528, RS\_E2E\_08539)

**[SWS\_E2E\_00549]**⌈

*Syntax*

return Profile-independent status of the reception on one single

The function maps the check status of Profile 7 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 7 delivers a more

Profile-independent status of the reception on one single

Data in one cycle.

Data in one cycle.

fine-granular status, but this is not relevant for the E2E state machine.

E2E\_P07MapStatusToSM shall return the values depending on the value of Status:

Status Status determined by E2E\_P07Check function

120 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Reentrancy* Reentrant

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Available via* E2E.h

⌋(RS\_E2E\_08548)

Status).⌋(RS\_E2E\_08548)

*Return value* E2E\_PCheckStatus-Type

⌋(RS\_E2E\_08528, RS\_E2E\_08539, RS\_E2E\_08527)

**[SWS\_E2E\_00553]**⌈If CheckReturn = E2E\_E\_OK, then the function

**[SWS\_E2E\_00554]**⌈If CheckReturn != E2E\_E\_OK, then the function

E2E\_P07MapStatusToSM() shall return E2E\_P\_ERROR (regardless of value of

**Status Return value** E2E\_P07STATUS\_OK or E2E\_P07STATUS\_OKSOMELOST E2E\_P\_OK E2E\_P07STATUS\_ERROR E2E\_P\_ERROR E2E\_P07STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P07STATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P07STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

*(in)*

121 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

<span id="page-120-0"></span>**8.3.8 E2E Profile 7m routines**

**8.3.8.1 E2E\_P07mProtect**

*Service Name* E2E\_P07mProtect

)

Std\_ReturnType E2E\_P07mProtect (

uint32 SourceID,

uint8\* DataPtr, uint16 Length

const E2E\_P07mConfigType\* ConfigPtr, E2E\_P07mProtectStateType\* StatePtr,

ConfigPtr Pointer to static configuration.

Length Length of the data in bytes.

SourceID A system-unique identifier of the Data Source.

MessageType Type of the message (request/response)

StatePtr Pointer to port/data communication state.

E2E\_E\_INTERR E2E\_E\_OK

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

Protects the array/buffer to be transmitted using the E2E profile 7m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result,

For definitions for return values, see SWS\_E2E\_00047.

MessageResult Result of the message (OK/ERROR)

DataPtr Pointer to Data to be transmitted.

Std\_MessageTypeType MessageType, Std\_MessageResultType MessageResult,

**[SWS\_E2E\_91014]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Description*

*(out)* None

*Available via* E2E.h

*Return value* Std\_ReturnType

and Source ID.

⌋(RS\_E2E\_08539, RS\_E2E\_08527)

*(in)*

*[hex]* 0x4b

*Sync/Async* Synchronous

*Reentrancy* Reentrant

122 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**8.3.8.2 E2E\_P07mProtectInit**

*Service ID [hex]* 0x4c

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Available via* E2E.h

**8.3.8.3 E2E\_P07mForward**

**[SWS\_E2E\_91016]**{DRAFT} ⌈

)

*Sync/Async* Synchronous

*Name* E2E\_P07mForward (draft)

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x4d

⌋(RS\_E2E\_08539, RS\_E2E\_08527)

*Service Name* E2E\_P07mProtectInit

)

*Description* Initializes the protection state.

structure, setting Counter to 0.⌋(RS\_E2E\_08539)

uint16 Length,

uint32 SourceID,

uint8\* DataPtr

Std\_ReturnType E2E\_P07mProtectInit ( E2E\_P07mProtectStateType\* StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state.

**[SWS\_E2E\_00596]**⌈In case State is NULL, E2E\_P07mProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall intialize the state

Std\_ReturnType E2E\_P07mForward (

const E2E\_P07mConfigType\* ConfigPtr,

E2E\_PCheckStatusType Checkstatus, E2E\_P07mProtectStateType\* StatePtr,

Std\_MessageTypeType MessageType, Std\_MessageResultType MessageResult,

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

E2E\_E\_OK

**[SWS\_E2E\_91015]**⌈

*Syntax*

123 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Std\_ReturnType E2E\_P07mSourceCheck ( const E2E\_P07mConfigType\* ConfigPtr, E2E\_P07mCheckStateType\* StatePtr,

Std\_MessageTypeType MessageType, Std\_MessageResultType MessageResult,

uint32 SourceID,

uint16 Length

const uint8\* DataPtr,

*Reentrancy* Reentrant

ConfigPtr Pointer to static configuration.

Checkstatus E2E Status of the received message

SourceID A system-unique identifier of the Data Source.

MessageType Type of the message (request/response)

StatePtr Pointer to port/data communication state.

E2E\_E\_INTERR E2E\_E\_OK

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

Protects data which is forwarded by using the E2E profile 7m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and Source ID. Detected Errors of received message will be reconstruct on output data.

For definitions for return values, see SWS\_E2E\_00047.

MessageResult Result of the message (OK/ERROR)

DataPtr Pointer to Data to be transmitted.

Length Length of the data in bytes.

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Description*

*Available via* E2E.h

**[SWS\_E2E\_91018]**⌈

*Syntax*

*Service ID* 

*[hex]* 0x4f

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(out)* None

*Return value* Std\_ReturnType

⌋(RS\_E2E\_08527, RS\_E2E\_08539)

**8.3.8.4 E2E\_P07mSourceCheck**

)

*Service Name* E2E\_P07mSourceCheck

**Tags:**atp.Status=draft

*(in)*

124 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

ConfigPtr Pointer to static configuration.

DataPtr Pointer to received data.

*(inout)* StatePtr Pointer to received data.

communication at the client).

uint32\* SourceID,

uint16 Length

const uint8\* DataPtr,

Length Length of the data in bytes.

SourceID A system-unique identifier of the Data Source.

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

This function is intended for usage at the data source (i.e., in case of C/S

Checks the Data received using the E2E profile 7m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and Source ID. The function checks only one single data in one cycle, it does not determine/

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

compute the accumulated state of the communication link.

Std\_ReturnType E2E\_P07mSinkCheck (

Std\_MessageTypeType MessageType, Std\_MessageResultType MessageResult,

const E2E\_P07mConfigType\* ConfigPtr, E2E\_P07mCheckStateType\* StatePtr,

MessageType Type of the message (request/response)

MessageResult Result of the message (OK/ERROR)

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Available via* E2E.h

**[SWS\_E2E\_91017]**⌈

*Syntax*

*Service ID* 

*[hex]* 0x4e

*Sync/Async* Synchronous

*Reentrancy* Reentrant

⌋(RS\_E2E\_08539, RS\_E2E\_08527)

*Service Name* E2E\_P07mSinkCheck

)

**8.3.8.5 E2E\_P07mSinkCheck**

*(out)* None

*Return value* Std\_ReturnType

*(in)*

125 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

E2E\_E\_OK

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

*Parameters (out)* StatePtr Pointer to port/data communication state.

ConfigPtr Pointer to static configuration.

DataPtr Pointer to received data.

*(inout)* StatePtr Pointer to received data.

communication at the server).

Length Length of the data in bytes.

*(out)* SourceID A system-unique identifier of the Data Source.

MessageType Type of the message (request/response)

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

Checks the Data received using the E2E profile 7m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and Source ID. The function checks only one single data in one cycle, it does not determine/

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

compute the accumulated state of the communication link.

Std\_ReturnType E2E\_P07mCheckInit ( E2E\_P07mCheckStateType\* StatePtr

This function is intended for usage at the data sink (i.e., in case of C/S

MessageResult Result of the message (OK/ERROR)

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Available via* E2E.h

**[SWS\_E2E\_91012]**⌈

*Syntax*

⌋(RS\_E2E\_08539, RS\_E2E\_08527)

*Service Name* E2E\_P07mCheckInit

)

**8.3.8.6 E2E\_P07mCheckInit**

*Service ID [hex]* 0x49

*Parameters (in)* None

*Parameters (inout)* None

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Return value* Std\_ReturnType

*(in)*

126 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**[SWS\_E2E\_00597]**⌈In case State is NULL, E2E\_P07mCheckInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure, setting:

E2E\_PCheckStatusType E2E\_P07mMapStatusToSM (

CheckReturn Return value of the E2E\_P07mSinkCheck/E2E\_P07m SourceCheck function

Status Status determined by E2E\_P07mSinkCheck/E2E\_P07m

The function maps the check status of Profile 7m to a generic check status, which can be used by E2E state machine check function. The E2E Profile 7m delivers a more fine-granular status, but this is not relevant for the E2E state machine.

Profile-independent status of the reception on one single

SourceCheck function

Data in one cycle.

4- Status to E2E\_P07MSTATUS\_ERROR.⌋(RS\_E2E\_08539)

Std\_ReturnType CheckReturn, E2E\_P07mCheckStatusType Status

*Description* Initializes the check state

*Available via* E2E.h

3- Counter to 0xFF'FF.

**[SWS\_E2E\_91013]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Available via* E2E.h

*Return value* E2E\_PCheckStatus-Type

⌋(RS\_E2E\_08539, RS\_E2E\_08527)

*(in)*

*[hex]* 0x4a

**8.3.8.7 E2E\_P07mMapStatusToSM**

*Name* E2E\_P07mMapStatusToSM

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

⌋(RS\_E2E\_08539, RS\_E2E\_08527)

127 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**[SWS\_E2E\_00598]**⌈If CheckReturn = E2E\_E\_OK, then the function

**[SWS\_E2E\_00599]**⌈If CheckReturn != E2E\_E\_OK, then the function

⌋(RS\_E2E\_08539)

Status).⌋(RS\_E2E\_08539)

**Status Return value** E2E\_P07MSTATUS\_OK or E2E\_P07MSTATUS\_OKSOMELOST E2E\_P\_OK E2E\_P07MSTATUS\_ERROR E2E\_P\_ERROR E2E\_P07MSTATUS\_REPEATED E2E\_P\_REPEATED E2E\_P07MSTATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P07MSTATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

E2E\_P07mMapStatusToSMshall return the values depending on the value of Status:

E2E\_P07mMapStatusToSM() shall return E2E\_P\_ERROR (regardless of value of

128 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Std\_ReturnType E2E\_P08ProtectInit ( E2E\_P08ProtectStateType\* StatePtr

<span id="page-127-0"></span>**8.3.9 E2E Profile 8 routines**

*Service Name* E2E\_P08Protect

)

Std\_ReturnType E2E\_P08Protect (

uint8\* DataPtr, uint32 Length

const E2E\_P08ConfigType\* ConfigPtr, E2E\_P08ProtectStateType\* StatePtr,

ConfigPtr Pointer to static configuration.

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

*Description* Protects the array/buffer to be transmitted using the E2E profile 08. This includes checksum calculation, handling of counter and Data ID.

Length Length of the data in bytes

*(inout)* StatePtr Pointer to port/data communication state.

*(out)* DataPtr Pointer to Data to be transmitted.

**8.3.9.1 E2E\_P08Protect**

**[SWS\_E2E\_91036]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(in)*

⌋()

*[hex]* 0x57

*Sync/Async* Synchronous

*Return value* Std\_ReturnType

*Available via* E2E.h

**8.3.9.2 E2E\_P08ProtectInit**

*Service ID [hex]* 0x58

*Service Name* E2E\_P08ProtectInit

)

**[SWS\_E2E\_91037]**⌈

*Syntax*

*Reentrancy* Reentrant

129 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Checkstatus E2E Status of the received message

DataPtr Pointer to Data to be transmitted.

StatePtr Pointer to port/data communication state.

*Sync/Async* Synchronous

*Return value* Std\_ReturnType

*Description* Initializes the protection state.

Counter to 0.⌋(RS\_E2E\_08528, RS\_E2E\_08539)

uint32 Length,

uint8\* DataPtr

Std\_ReturnType E2E\_P08Forward (

const E2E\_P08ConfigType\* ConfigPtr,

ConfigPtr Pointer to static configuration.

Length Length of the data in bytes.

E2E\_PCheckStatusType Checkstatus, E2E\_P08ProtectStateType StatePtr,

*Parameters (out)* StatePtr Pointer to port/data communication state.

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

**[SWS\_E2E\_10004]**⌈In case State is NULL, E2E\_P08ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall intialize the state structure, setting

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Available via* E2E.h

**8.3.9.3 E2E\_P08Forward**

**[SWS\_E2E\_91038]**{DRAFT} ⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Name* E2E\_P08Forward (draft)

⌋()

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*(in)*

*[hex]* 0x59

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

Protects data which is forwarded by using the E2E profile 08. This includes

checksum calculation, handling of counter and Data ID. Detected Errors of received

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

message will be reconstruct on output data.

Std\_ReturnType E2E\_P08Check (

const uint8\* DataPtr,

*(inout)* StatePtr Pointer to received data.

uint32 Length

const E2E\_P08ConfigType\* ConfigPtr, E2E\_P08CheckStateType\* StatePtr,

ConfigPtr Pointer to static configuration.

DataPtr Pointer to received data.

Length Length of the data in bytes.

**Tags:**atp.Status=draft

130 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

E2E\_E\_INTERR E2E\_E\_OK

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

*Parameters* 

*Description*

⌋()

*(out)* None

*Available via* E2E.h

**8.3.9.4 E2E\_P08Check** 

*Name* E2E\_P08Check

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

**[SWS\_E2E\_91039]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)* None

*Return value* Std\_ReturnType

*(in)*

*[hex]* 0x5a

*Return value* Std\_ReturnType

Checks the Data received using the E2E profile 08. This includes CRC calculation, handling of Counter and Data ID. The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication

Std\_ReturnType E2E\_P08CheckInit ( E2E\_P08CheckStateType\* StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed E2E\_E\_OK

**[SWS\_E2E\_10005]**⌈In case State is NULL, E2E\_P08CheckInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure, setting:

2. Status to E2E\_P08STATUS\_ERROR.⌋( RS\_E2E\_08528, RS\_E2E\_08539)

131 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Syntax* E2E\_PCheckStatusType E2E\_P08MapStatusToSM ( Std\_ReturnType return,

*Description*

⌋()

*Available via* E2E.h

**[SWS\_E2E\_91040]**⌈

*Syntax*

⌋()

**8.3.9.5 E2E\_P08CheckInit** 

*Service ID [hex]* 0x5b

*Parameters (in)* None

*Parameters (inout)* None

*Available via* E2E.h

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* E2E\_P08CheckInit

)

*Description* Initializes the check state

1. Counter to 0xFF'FF'FF'FF

**8.3.9.6 E2E\_P08MapStatusToSM**

*Name* E2E\_P08MapStatusToSM

**[SWS\_E2E\_91041]**⌈

*Service* 

link.

132 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

E2E\_P08CheckStatusType Status

**[SWS\_E2E\_10006]**⌈If CheckReturn = E2E\_E\_OK, then the function

**[SWS\_E2E\_10007]**⌈If CheckReturn != E2E\_E\_OK, then the function

E2E\_P08MapStatusToSM() shall return E2E\_P\_ERROR (regardless of value of

**Status Return value**  E2E\_P08STATUS\_OK or E2E\_P08STATUS\_OKSOMELOST E2E\_P\_OK E2E\_P08STATUS\_ERROR E2E\_P\_ERROR E2E\_P08STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P08STATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P08STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

return Return value of the E2E\_P08Check function

Data in one cycle.

E2E\_P08MapStatusToSM shall return the values depending on the value of Status:

The function maps the check status of Profile 08 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 08 delivers a more fine-granular status, but this is not relevant for the E2E state machine.

Status Status determined by E2E\_P08Check function

Profile-independent status of the reception on one single

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Available via* E2E.h

⌋(RS\_E2E\_08548)

Status).⌋(RS\_E2E\_08548)

*Return value* E2E\_PCheckStatus-Type

*(in)*

*[hex]* 0x5c

133 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Std\_ReturnType E2E\_P11ProtectInit ( E2E\_P11ProtectStateType\* StatePtr

<span id="page-132-0"></span>**8.3.10 E2E Profile 11 routines**

**8.3.10.1 E2E\_P11Protect**

*Service Name* E2E\_P11Protect

)

Std\_ReturnType E2E\_P11Protect (

ConfigPtr Pointer to static configuration.

DataPtr Pointer to Data to be transmitted.

checksum calculation, handling of counter.

StatePtr Pointer to port/data communication state.

*Description* Protects the array/buffer to be transmitted using the E2E profile 11. This includes

E2E\_E\_INPUTERR\_NULL, E2E\_E\_OK, E2E\_E\_INPUTERR\_ WRONG, For definitions for return values, see SWS\_E2E\_00047.

Length Length of the data in bytes

uint8 DataPtr, uint16 Length

const E2E\_P11ConfigType\* ConfigPtr, E2E\_P11ProtectStateType StatePtr,

**[SWS\_E2E\_00575]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)* None

*Return value* Std\_-

*Available via* E2E.h

**[SWS\_E2E\_00576]**⌈

*Service ID [hex]* 0x3c

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

ReturnType

⌋(RS\_E2E\_08528, RS\_E2E\_08527)

**8.3.10.2 E2E\_P11ProtectInit**

*Service Name* E2E\_P11ProtectInit

)

*(in)*

*[hex]* 0x3b

*Sync/Async* Synchronous

*Reentrancy* Reentrant

E2E\_E\_INPUTERR\_NULL - null pointer passed, E2E\_E\_

134 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

E2E\_E\_INPUTERR\_WRONG

*Parameters (in)* None

*(inout)* None

*Available via* E2E.h

*Return value* Std\_Return-

⌋(RS\_E2E\_08528, RS\_E2E\_08527)

Counter to 0.⌋(RS\_E2E\_08528)

**8.3.10.3 E2E\_P11Forward**

**[SWS\_E2E\_00587]**{DRAFT} ⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Name* E2E\_P11Forward (draft)

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)* None

*(in)*

*[hex]* 0x36

Type

*Description* Initializes the protection state.

*Parameters (out)* StatePtr Pointer to port/data communication state.

Std\_ReturnType E2E\_P11Forward (

uint16 Length,

uint8\* DataPtr

const E2E\_P11ConfigType\* ConfigPtr,

ConfigPtr Pointer to static configuration.

Checkstatus E2E Status of the received message

DataPtr Pointer to Data to be transmitted.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

StatePtr Pointer to port/data communication state.

Length Length of the data in bytes.

E2E\_PCheckStatusType Checkstatus, E2E\_P11ProtectStateType\* StatePtr,

OK.

**[SWS\_E2E\_00555]**⌈In case State is NULL, E2E\_P11ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall intialize the state structure, setting

*Parameters* 

For definitions for return values, see SWS\_E2E\_00047.

135 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

compute the accumulated state of the communication link.

E2E\_E\_INPUTERR\_NULL, E2E\_E\_OK, E2E\_E\_INPUTERR\_ WRONG, For definitions for return values, see SWS\_E2E\_00047.

Checks the Data received using the E2E profile 11. This includes CRC calculation,

The function checks only one single data in one cycle, it does not determine/

E2E\_E\_INTERR E2E\_E\_OK

message will be reconstruct on output data.

Std\_ReturnType E2E\_P11Check (

ConfigPtr Pointer to static configuration.

DataPtr Pointer to received data.

*(inout)* StatePtr Pointer to port/data communication state.

Length Length of the data in bytes.

const uint8\* DataPtr,

uint16 Length

const E2E\_P11ConfigType\* ConfigPtr, E2E\_P11CheckStateType StatePtr,

**Tags:**atp.Status=draft

Protects data which is forwarded by using the E2E profile 11. This includes

checksum calculation, handling of counter and Data ID. Detected Errors of received

*Description*

*Available via* E2E.h

**[SWS\_E2E\_00572]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(out)* None

*Return value* Std\_-

*Available via* E2E.h

⌋(RS\_E2E\_08528, RS\_E2E\_08527)

ReturnType

handling of Counter.

*(in)*

*[hex]* 0x38

*Sync/Async* Synchronous

*Reentrancy* Reentrant

⌋(RS\_E2E\_08527, RS\_E2E\_08528)

**8.3.10.4 E2E\_P11Check**

*Service Name* E2E\_P11Check

)

136 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

CheckReturn Return value of the E2E\_P11Check function

E2E\_PCheckStatusType E2E\_P11MapStatusToSM (

**8.3.10.5 E2E\_P11CheckInit**

*Service Name* E2E\_P11CheckInit

)

Std\_ReturnType E2E\_P11CheckInit ( E2E\_P11CheckStateType\* StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state.

2. Status to E2E\_P11STATUS\_ERROR.⌋(RS\_E2E\_08528)

Std\_ReturnType CheckReturn, E2E\_P11CheckStatusType Status

OK.

**[SWS\_E2E\_00556]**⌈In case State is NULL, E2E\_P11CheckInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure, setting:

E2E\_E\_INPUTERR\_NULL - null pointer passed E2E\_E\_

**[SWS\_E2E\_00573]**⌈

*Service ID [hex]* 0x39

*Parameters (in)* None

*(inout)* None

*Available via* E2E.h

1. Counter to 0xE

**[SWS\_E2E\_00574]**⌈

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x3a

*Return value* Std\_Return-

⌋(RS\_E2E\_08528, RS\_E2E\_08527)

**8.3.10.6 E2E\_P11MapStatusToSM**

*Name* E2E\_P11MapStatusToSM

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

Type

*Description* Initializes the check state

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

Profile-independent status of the reception on one single

137 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*(in)* Status Status determined by E2E\_P11Check function

**[SWS\_E2E\_00557]**⌈If CheckReturn = E2E\_E\_OK, then the function

**[SWS\_E2E\_00558]**⌈If CheckReturn != E2E\_E\_OK, then the function

E2E\_P11MapStatusToSM() shall return E2E\_P\_ERROR (regardless of value of

**Status Return value** E2E\_P11STATUS\_OK or E2E\_P11STATUS\_OKSOMELOST E2E\_P\_OK E2E\_P11STATUS\_ERROR E2E\_P\_ERROR E2E\_P11STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P11STATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P11STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

Data in one cycle.

E2E\_P11MapStatusToSM shall return the values depending on the value of Status:

The function maps the check status of Profile 11 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 11 delivers a more fine-granular status, but this is not relevant for the E2E state machine.

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Available via* E2E.h

*Return value* E2E\_PCheckStatus-Type

⌋(RS\_E2E\_08528, RS\_E2E\_08527)

⌋(RS\_E2E\_08528, RS\_E2E\_08548)

Status).⌋(RS\_E2E\_08528, RS\_E2E\_08548)

138 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Std\_ReturnType E2E\_P22ProtectInit ( E2E\_P22ProtectStateType\* StatePtr

<span id="page-137-0"></span>**8.3.11 E2E Profile 22 routines**

**8.3.11.1 E2E\_P22Protect**

*Service Name* E2E\_P22Protect

)

Std\_ReturnType E2E\_P22Protect (

ConfigPtr Pointer to static configuration.

DataPtr Pointer to Data to be transmitted.

checksum calculation, handling of counter.

StatePtr Pointer to port/data communication state.

*Description* Protects the array/buffer to be transmitted using the E2E profile 22. This includes

E2E\_E\_INPUTERR\_NULL, E2E\_E\_OK, E2E\_E\_INPUTERR\_ WRONG, For definitions for return values, see SWS\_E2E\_00047.

Length Length of the data in bytes

uint8 DataPtr, uint16 Length

const E2E\_P22ConfigType\* ConfigPtr, E2E\_P22ProtectStateType StatePtr,

**[SWS\_E2E\_00580]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)* None

*Return value* Std\_-

*Available via* E2E.h

**[SWS\_E2E\_00581]**⌈

*Service ID [hex]* 0x41

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

ReturnType

⌋(RS\_E2E\_08528, RS\_E2E\_08527)

**8.3.11.2 E2E\_P22ProtectInit**

*Service Name* E2E\_P22ProtectInit

)

*(in)*

*[hex]* 0x40

*Sync/Async* Synchronous

*Reentrancy* Reentrant

E2E\_E\_INPUTERR\_NULL - null pointer passed, E2E\_E\_

139 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

E2E\_E\_INPUTERR\_WRONG

*Parameters (in)* None

*(inout)* None

*Available via* E2E.h

*Return value* Std\_Return-

⌋(RS\_E2E\_08528, RS\_E2E\_08527)

Counter to 0.⌋(RS\_E2E\_08528)

**8.3.11.3 E2E\_P22Forward**

**[SWS\_E2E\_00589]**{DRAFT} ⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Name* E2E\_P22Forward (draft)

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)* None

*(in)*

*[hex]* 0x37

Type

*Description* Initializes the protection state.

*Parameters (out)* StatePtr Pointer to port/data communication state.

Std\_ReturnType E2E\_P22Forward ( E2E\_P22ConfigType\* ConfigPtr,

E2E\_PCheckStatusType Checkstatus, E2E\_P22ProtectStateType\* StatePtr,

ConfigPtr Pointer to static configuration.

Checkstatus E2E Status of the received message

DataPtr Pointer to Data to be transmitted.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

StatePtr Pointer to port/data communication state.

Length Length of the data in bytes.

uint16 Length,

uint8 DataPtr

OK.

**[SWS\_E2E\_00559]**⌈In case State is NULL, E2E\_P22ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall intialize the state structure, setting

*Parameters* 

For definitions for return values, see SWS\_E2E\_00047.

140 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

compute the accumulated state of the communication link.

E2E\_E\_INPUTERR\_NULL, E2E\_E\_OK, E2E\_E\_INPUTERR\_ WRONG, For definitions for return values, see SWS\_E2E\_00047.

Checks the Data received using the E2E profile 22. This includes CRC calculation,

The function checks only one single data in one cycle, it does not determine/

E2E\_E\_INTERR E2E\_E\_OK

message will be reconstruct on output data.

Std\_ReturnType E2E\_P22Check (

ConfigPtr Pointer to static configuration.

DataPtr Pointer to received data.

*(inout)* StatePtr Pointer to port/data communication state.

Length Length of the data in bytes.

const uint8\* DataPtr,

uint16 Length

const E2E\_P22ConfigType\* ConfigPtr, E2E\_P22CheckStateType StatePtr,

**Tags:**atp.Status=draft

Protects data which is forwarded by using the E2E profile 22. This includes

checksum calculation, handling of counter and Data ID. Detected Errors of received

*Description*

*Available via* E2E.h

**[SWS\_E2E\_00577]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(out)* None

*Return value* Std\_-

*Available via* E2E.h

⌋(RS\_E2E\_08528, RS\_E2E\_08527)

ReturnType

handling of Counter.

*(in)*

*[hex]* 0x3d

*Sync/Async* Synchronous

*Reentrancy* Reentrant

⌋(RS\_E2E\_08527, RS\_E2E\_08528)

**8.3.11.4 E2E\_P22Check**

*Service Name* E2E\_P22Check

)

141 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

CheckReturn Return value of the E2E\_P22Check function

E2E\_PCheckStatusType E2E\_P22MapStatusToSM (

**8.3.11.5 E2E\_P22CheckInit**

*Service Name* E2E\_P22CheckInit

)

Std\_ReturnType E2E\_P22CheckInit ( E2E\_P22CheckStateType\* StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state.

4. Status to E2E\_P22STATUS\_ERROR.⌋(RS\_E2E\_08528)

Std\_ReturnType CheckReturn, E2E\_P22CheckStatusType Status

OK.

**[SWS\_E2E\_00560]**⌈In case State is NULL, E2E\_P22CheckInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure, setting:

E2E\_E\_INPUTERR\_NULL - null pointer passed E2E\_E\_

**[SWS\_E2E\_00578]**⌈

*Service ID [hex]* 0x3e

*Parameters (in)* None

*(inout)* None

*Available via* E2E.h

3. Counter to 0xF

**[SWS\_E2E\_00579]**⌈

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x3f

*Return value* Std\_Return-

⌋(RS\_E2E\_08528, RS\_E2E\_08527)

**8.3.11.6 E2E\_P22MapStatusToSM**

*Name* E2E\_P22MapStatusToSM

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

Type

*Description* Initializes the check state

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

Profile-independent status of the reception on one single

142 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*(in)* Status Status determined by E2E\_P22Check function

**[SWS\_E2E\_00561]**⌈If CheckReturn = E2E\_E\_OK, then the function

**[SWS\_E2E\_00562]**⌈If CheckReturn != E2E\_E\_OK, then the function

E2E\_P22MapStatusToSM() shall return E2E\_P\_ERROR (regardless of value of

**Status Return value** E2E\_P22STATUS\_OK or E2E\_P22STATUS\_OKSOMELOST E2E\_P\_OK E2E\_P22STATUS\_ERROR E2E\_P\_ERROR E2E\_P22STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P22STATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P22STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

Data in one cycle.

E2E\_P22MapStatusToSM shall return the values depending on the value of Status:

The function maps the check status of Profile 22 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 22 delivers a more fine-granular status, but this is not relevant for the E2E state machine.

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Available via* E2E.h

*Return value* E2E\_PCheckStatus-Type

⌋(RS\_E2E\_08528, RS\_E2E\_08527)

⌋(RS\_E2E\_08528, RS\_E2E\_08548)

Status).⌋(RS\_E2E\_08528, RS\_E2E\_08548)

143 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Std\_ReturnType E2E\_P44ProtectInit ( E2E\_P44ProtectStateType\* StatePtr

<span id="page-142-0"></span>**8.3.12 E2E Profile 44 routines**

**8.3.12.1 E2E\_P44Protect**

*Service Name* E2E\_P44Protect

)

Std\_ReturnType E2E\_P44Protect (

uint8\* DataPtr, uint16 Length

const E2E\_P44ConfigType\* ConfigPtr, E2E\_P44ProtectStateType\* StatePtr,

ConfigPtr Pointer to static configuration.

DataPtr Pointer to Data to be transmitted.

StatePtr Pointer to port/data communication state.

E2E\_E\_INTERR E2E\_E\_OK

*Description* Protects the array/buffer to be transmitted using the E2E profile 44. This includes checksum calculation, handling of counter and Data ID.

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

Length Length of the data in bytes.

**[SWS\_E2E\_91027]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)* None

*Available via* E2E.h

**[SWS\_E2E\_91028]**⌈

*Syntax*

*Return value* Std\_ReturnType

**8.3.12.2 E2E\_P44ProtectInit**

*Service ID [hex]* 0x51

*Sync/Async* Synchronous

*Service Name* E2E\_P44ProtectInit

)

*(in)*

⌋()

*[hex]* 0x50

*Sync/Async* Synchronous

*Reentrancy* Reentrant

144 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Reentrancy* Reentrant

*Description* Initializes the protection state.

*Parameters (out)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

E2E\_E\_OK

**[SWS\_E2E\_10001]**⌈In case State is NULL, E2E\_P44ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall intialize the state structure, setting

*Parameters (in)* None

*Parameters (inout)* None

*Available via* E2E.h

Counter to 0.⌋(RS\_E2E\_08539)

**8.3.12.3 E2E\_P44Forward**

**[SWS\_E2E\_91029]**{DRAFT} ⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Name* E2E\_P44Forward (draft)

Std\_ReturnType E2E\_P44Forward (

uint16 Length,

uint8\* DataPtr

const E2E\_P44ConfigType\* ConfigPtr,

E2E\_P44CheckStatusType Checkstatus, E2E\_P44ProtectStateType StatePtr,

ConfigPtr Pointer to static configuration.

Checkstatus E2E Status of the received message

DataPtr Pointer to Data to be transmitted.

StatePtr Pointer to port/data communication state.

Length Length of the data in bytes.

⌋()

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)* None

*(in)*

*[hex]* 0x52

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG E2E\_E\_INTERR E2E\_E\_OK

Protects data which is forwarded by using the E2E profile 44. This includes

message will be reconstruct on output data.

Std\_ReturnType E2E\_P44Check (

const uint8\* DataPtr,

*(inout)* StatePtr Pointer to received data.

uint16 Length

const E2E\_P44ConfigType\* ConfigPtr, E2E\_P44CheckStateType\* StatePtr,

ConfigPtr Pointer to static configuration.

DataPtr Pointer to received data.

Length Length of the data in bytes.

**Tags:**atp.Status=draft

checksum calculation, handling of counter and Data ID. Detected Errors of received

For definitions for return values, see SWS\_E2E\_00047.

145 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

E2E\_E\_INTERR E2E\_E\_OK

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

Checks the Data received using the E2E profile 44. This includes CRC calculation, handling of Counter and Data ID. The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication

For definitions for return values, see SWS\_E2E\_00047.

*Return value* Std\_ReturnType

*Description*

⌋()

*Available via* E2E.h

**[SWS\_E2E\_91030]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Available via* E2E.h

*(out)* None

*Return value* Std\_ReturnType

link.

*(in)*

*[hex]* 0x53

**8.3.12.4 E2E\_P44Check**

*Name* E2E\_P44Check

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

146 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

E2E\_P44CheckStatusType E2E\_P44MapStatusToSM (

Std\_ReturnType CheckReturn, E2E\_P44CheckStatusType Status

⌋()

**8.3.12.5 E2E\_P44CheckInit**

*Service Name* E2E\_P44CheckInit

)

*Description* Initializes the check state.

Std\_ReturnType E2E\_P44CheckInit ( E2E\_P44CheckStateType\* StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed E2E\_E\_OK

**[SWS\_E2E\_10002]**⌈In case State is NULL, E2E\_P44CheckInit shall return immediately

with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure, setting:

2. Status to E2E\_P44STATUS\_ERROR.⌋(RS\_E2E\_08528, RS\_E2E\_08539)

**[SWS\_E2E\_91031]**⌈

*Service ID [hex]* 0x55

*Parameters (in)* None

*Parameters (inout)* None

*Available via* E2E.h

1. Counter to 0xFF'FF.

**[SWS\_E2E\_91032]**⌈

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x56

**8.3.12.6 E2E\_P44MapStatusToSM**

*Name* E2E\_P44MapStatusToSM

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

⌋()

147 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

CheckReturn Return value of the E2E\_P44Check function

Data in one cycle.

**[SWS\_E2E\_10003]**⌈ If CheckReturn = E2E\_E\_OK, then the function

E2E\_P\_ERROR (regardless of value of Status).

**Status Return value**  E2E\_P44STATUS\_OK or E2E\_P44STATUS\_OKSOMELOST E2E\_P\_OK E2E\_P44STATUS\_ERROR E2E\_P\_ERROR E2E\_P44STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P44STATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P44STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

E2E\_P44MapStatusToSMshall return the values depending on the value of Status:

If CheckReturn != E2E\_E\_OK, then the function E2E\_P44MapStatusToSM() shall return

The function maps the check status of Profile 44 to a generic check status, which can be used by E2E state machine check function. The E2E Profile 44 delivers a more fine-granular status, but this is not relevant for the E2E state machine.

Status Status determined by E2E\_P44Check function

Profile-independent status of the reception on one single

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋(RS\_E2E\_08548)

⌋()

*(inout)* None

*(out)* None

*Available via* E2E.h

*Return value* E2E\_P44CheckStatus-Type

*(in)*

148 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Else, the function E2E\_SMCheck shall perform the logic according to the specified state

<span id="page-147-0"></span>**8.3.13 E2E State machine routines**

Std\_ReturnType E2E\_SMCheck (

E2E\_PCheckStatusType ProfileStatus, const E2E\_SMConfigType\* ConfigPtr, E2E\_SMCheckStateType\* StatePtr

one cycle

ConfigPtr Pointer to static configuration.

E2E\_E\_INPUTERR\_NULL E2E\_E\_INPUTERR\_WRONG

E2E\_E\_WRONGSTATE

Checks the communication channel. It determines if the data can be used for safety-related application, based on history of checks performed by a corresponding

E2E\_E\_INTERR E2E\_E\_OK

**[SWS\_E2E\_00371]**⌈In case State is NULL or Config is NULL, the function E2E\_SMCheck shall return immediately with E2E\_E\_INPUTERR\_NULL.

*(inout)* StatePtr Pointer to port/data communication state.

E2E\_P0XCheck() function.

ProfileStatus Profile-independent status of the reception on one single Data in

For definitions for return values, see SWS\_E2E\_00047.

**8.3.13.1 E2E\_SMCheck**

*Service Name* E2E\_SMCheck

)

**[SWS\_E2E\_00340]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Available via* E2E.h

machine.⌋(RS\_E2E\_08528)

⌋(RS\_E2E\_08548)

*(out)* None

*Return value* Std\_ReturnType

*(in)*

*[hex]* 0x30

*Sync/Async* Synchronous

*Reentrancy* Reentrant

149 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**8.3.13.2 E2E\_SMCheckInit**

*Service ID [hex]* 0x31

*Parameters (inout)* None

*Available via* E2E.h

⌋(RS\_E2E\_08528)

State structure, setting:

3. OKCount to 0 4. ERRORCount to 0

2. WindowTopIndex to 0

5. SMState to E2E\_SM\_NODATA

and it shall return with E2E\_E\_OK.⌋(RS\_E2E\_08528)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* E2E\_SMCheckInit

)

*Description* Initializes the state machine.

Std\_ReturnType E2E\_SMCheckInit ( E2E\_SMCheckStateType\* StatePtr, const E2E\_SMConfigType\* ConfigPtr

*Parameters (in)* ConfigPtr Pointer to configuration of the state machine

*Parameters (out)* StatePtr Pointer to port/data communication state.

**[SWS\_E2E\_00370]**⌈In case State is NULL or Config is NULL, the function E2E\_SMCheckInit shall return immediately with E2E\_E\_INPUTERR\_NULL.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

E2E\_E\_OK

Else (i.e. both pointers arenot NULL), the function E2E\_SMCheckInit shall initialize the

1. ProfileStatusWindow[] to E2E\_P\_NOTAVAILABLE on each element of the array

**[SWS\_E2E\_00353]**⌈

*Syntax*

150 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

<span id="page-149-0"></span>**8.3.14 Auxiliary Functions**

**8.3.14.1 E2E\_GetVersionInfo**

*Service Name* E2E\_GetVersionInfo

)

void E2E\_GetVersionInfo (

*Description* Returns the version information of this module.

information of this module. The version information includes:

<span id="page-149-2"></span>None. The E2E library does not have call-back notifications.

None. The E2E library does not have scheduled functions.

<span id="page-149-1"></span>sw\_patch\_version⌋(RS\_E2E\_08528)

Std\_VersionInfoType\* VersionInfo

*Parameters (out)* VersionInfo Pointer to where to store the version information of this module.

**[SWS\_E2E\_00033]**⌈The function E2E\_GetVersionInfo shall return the version

**[SWS\_E2E\_00032]**⌈

*Service ID [hex]* 0x14

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* E2E.h

 sw\_major\_version sw\_minor\_version

**8.4 Call-back notifications**

**8.5 Scheduled functions**

⌋(SRS\_BSW\_00003)

 vendor ID module ID

*Syntax*

151 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

In this chapter, all interfaces required from other modules are listed. The functions of the E2E Library are not allowed to call any other external functions than the listed below. In

**[SWS\_E2E\_00110]**⌈The E2E library shall not call any functions from external modules

This chapter defines the interfaces, which are required to fulfill the core functionality of

<span id="page-150-1"></span>apart from explicitly listed expected interfaces of E2E Library.⌋(RS\_E2E\_08528)

«module» E2E

Crc\_CalculateCRC8 Crc\_CalculateCRC16 Crc\_CalculateCRC32P4 Crc\_CalculateCRC8H2F Crc\_CalculateCRC64

«mandatory» «mandatory» «mandatory» «mandatory» «mandatory»

<span id="page-150-0"></span>**8.6 Expected Interfaces**

particular, E2E library does not call RTE.

**8.6.1 Mandatory Interfaces**

**Figure 8-28: Expected mandatory interfaces by E2E library**

the module.

152 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

<span id="page-151-0"></span>**9 Sequence Diagrams for invoking E2E Library**

<span id="page-151-1"></span>shows how the E2E Library is used to protect data elements and I-PDUs.

PXXConfigType and PXXProtectStateType, separately for each Data to be

**9.1 Sender**

protected.⌋(RS\_E2E\_08528)

= 0.⌋(RS\_E2E\_08528)

This chapter describes how the E2E library is supposed to be invoked by the callers. It

**[UC\_E2E\_00202]**⌈During its initialization, the Sender shall instantiate the structures

**[UC\_E2E\_00203]**⌈During its initialization, the Sender shall initialize the PXXConfigType with the required configured settings, for each Data to be protected.⌋(RS\_E2E\_08528)

E2E\_PXXProtectStateType for each Data, with the configured following values: Counter

Settings for each instance of PXXConfigType are different for each Data; they are

**[UC\_E2E\_00205]**⌈In every send cycle, the Sender shall invoke once the function

This means that is not allowed e.g. to call E2E\_PXXProtect() twice without having

After the diagram, there are requirements specific to Sender of data elements.

Rte\_Send\_<p>\_<o>() in between. It is also not allowed e.g. to call PduR\_ComTransmit()

The diagram below specifies the overall sequence involving the E2E Library called by the Sender of data elements. The Sender itself can be realized by one or more modules/files.

defined in Software Component template in the class EndToEndDescription.

**[UC\_E2E\_00204]**⌈During its initialization, the Sender shall initialize the

E2E\_PXXProtect() and then once the function to transmit the data (e.g.

<span id="page-151-2"></span>twice without having E2E\_PXXProtect() in between.⌋(RS\_E2E\_08528)

Rte\_Send\_<p>\_<o>() or PduR\_ComTransmit()).

**9.1.1 Sender of data elements**

Rte

E2E Library CRC Library «module»

153 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Counter

Counter

Write updated control fields in Data, e.g. CRC and

Execute library logic, e.g. increment

to calculate CRC over DataID and Data

[in case E2E Profile 1 and 2]:Use Crc\_CalculateCRCx()

Sender of Data Elements

[allowed for any Data Element]

[for opaque arrays the implementer is allowed to use casting]

State structures

Data =

Data)

E2E\_PXXProtect(Config, State,

(uint8\*)DataElement

Update DataElements with fresh values

create array Data from DataElements. Data must have the same layout as corresponding I-PDU

[At Sender startup]:Instantiate and initialize Config and

[inter-ECU communication and DataElement is not uint8 array]

ret0

errors

DataElements

Copy control fields from array Data to

DataElement)

RTE\_Write\_<p>\_<o>(Instance,

Evaluate ret0 and handle library internal

alt

alt

154 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

After the new data element is available, before calling E2E\_PXXProtect(), the Sender of

**[UC\_E2E\_00230]**⌈In case the data element communication is inter-ECU and the data element is not an opaque uint8 array, then the user of the E2E Library shall serialize the data element into the array Data. The content of the array Data shall be the equal to the

To fulfill the above requirement, the user of E2E library needs to know how safety-related data elements are mapped by RTE to signals and then by COM to areas in I-PDUs so that it can replay this step. This is quite a complex activity because this means that the

**[UC\_E2E\_00232]**⌈For sending of data elements different from opaque arrays, the caller

E2E\_PXXProtect() routine and then it shall copy back the control fields from Data to data

By its nature, the serialization involves data copying. If a data element is an opaque array, then there is no need for data serialization to array and the caller can cast adata elementto uint8\*. However, to avoid a special treatment of opaque arrays with respect to other data types, an implementer may decide to apply serialization of data element to

The offsets of control fields in Data are defined in Software Component Template

The diagram below species the overall sequence involving the E2E Library by the Sender at the signal group level. The Sender itself can be realized by one or more modules/files

The diagram shows the example when there is only one E2E-protected signal group in the I-PDU, but in general it is possible to have several of them (0 or 1 E2E-protections per signal group). In such case, the sender of I-PDUs invokes E2E\_PXXProtect on each

content of the serialized representation of corresponding signal group in an I-

of E2E Library shall serialize the data element to Data, then it shall call the

Note that there can be several protected signal groups in an I-PDU.

**Figure 9-1: Sender of data elements**

data elements, shall:

PDU.⌋(RS\_E2E\_08528)

element.⌋(RS\_E2E\_08528)

Data also for opaque arrays.

E2E-protected signal group.

<span id="page-153-0"></span>metaclass EndToEndDescription.

**9.1.2 Sender at signal group level**

(e.g. COM plus callouts, or COM plus complex device driver).

Sender needs to do a "user-level" COM.

PduR

155 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Note: When selecting the following initialization and configuration parameters the functional behaviour of the enhanced E2E\_PXXCheck()-functions (introduced in

**[UC\_E2E\_00206]**⌈During its initialization, the Receiver shall instantiate the structures

PduR\_ComTransmit

[in case E2E Profile 1 and 2]:Use Crc\_CalculateCRCx() to

Execute library logic, e.g. increment

calculate CRC over DataID and Data

Write updated control fields in Data, e.g. CRC and Counter

Counter

Sender of I-PDUs E2E Library CRC Library «module»

[At Sender startup]:Instantiate and initialize Config and State

Update I-PDU with fresh values from signals

Data = (uint8\*) I-PDU

E2E\_PXXProtect(Config, State, Data)

Evaluate ret and handle library internal errors, e.g. report to DEM

PXXConfigType and PXXReceiverType.⌋(RS\_E2E\_08528)

ret

<span id="page-154-0"></span>**Figure 9-2: Sender of I-PDUs**

**9.2 Receiver**

structures

156 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

AUTOSAR R4.0.4 and R3.2.2) is application-wise backward compatible to the

Config → MaxNoNewOrRepeatedData := 14 (when using Profile 1); Config → MaxNoNewOrRepeatedData := 15 (when using Profile 2);

Config <sup>→</sup> MaxDeltaCounterInit <sup>=</sup> 2 (i.e. tolerance interval for initial counter differences) Config <sup>→</sup> MaxNoNewOrRepeatedData= 3 (i.e. tolerance interval for maxium counter differences)

Timout interval monitored by receiver

Config <sup>→</sup> SyncCounterInit <sup>=</sup> 2 (i.e. duration of counter continuity check)

<span id="page-155-0"></span>**Figure 9-3: Configuration parameters of the E2E\_PxxCheck() function and their effects**

trustable anymore since the NoNewOrRepeatedData exceeds

**[UC\_E2E\_00209]**⌈In every receive cycle, the Receiver shall:

3. Update Data, using received data element or I-PDU.

1. Invoke once the reception function Rte\_Read\_<p>\_<o>().

with the required configured settings, for each Data.⌋(RS\_E2E\_08528)

from cycle 10-11.

counter

E2E\_PxxConfigType:

without any errors:

Clarification regarding SYNC states in [Figure 9-3:](#page-155-0) In cycle 9, the counter value is not

E2ELib-State Invalid message, counter continuity check running (with E2E-Lib return value) Tolerance interval for counter values Expected value of next counter E2ELib-State E2ELib-State Valid message (with corresponding E2E-Lib return value) Initial message (with corresponding E2E-Lib return value) E2ELib-State Missing message (with corresponding E2E-Lib return value **Explanation:**

<sup>0</sup> <sup>1</sup> <sup>2</sup> <sup>3</sup> cycle LastValidCounter <sup>=</sup> <sup>4</sup>

OK OK OK OK OK OK INITIAL OKSOME LOST *Parameter: MaxNoNewOrRepeatedData*

*Parameter: SyncCounterInit*

4 5 6 7 8 9 10 11 12 13 14 15 16 17 18

SYNC OK OK SYNC SYNC OK OK LastValidCounter <sup>=</sup> <sup>9</sup>

MaxNoNewOrRepeatedData. The resulting behavior is similar to as if an "unexpected behavior of the counter" is detected in cycle 9. Thus, the "counter continuity check" spans

**[UC\_E2E\_00207]**⌈During its initialization, the Receiver shall initialize the PXXConfigType

2. Set the attribute State->NewDataAvailable to TRUE if new data has been received

a. In case of single channel or channel 1: State->NewDataAvailable =

b. In case of channel 2: State->NewDataAvailable = TRUE; (note: the second

Settings for each instance of PXXConfigType are different for each Data; they are

defined in Software Component template in the class EndToEndDescription.

(retRteRead == RTE\_E\_OK) ? TRUE : FALSE;

channel has no access to Rte\_Read return value).

E2E\_PxxCheck()-function of the earlier AUTOSAR releases:

**Exemplary configuration parameters and resulting behaviour of the E2E\_PxxCheck function:**

State → SyncCounter := 0;

Config → SyncCounterInit := 0;

Timout interval checked by SWC <sup>=</sup> 8 transmission cycles

NONEW DATA

NONEW DATA

Counter lock-in range

LastValidCounter <sup>=</sup> 2

OK

*Parameter: MaxDeltaCounterInit*

NONEW

DATA NONEW DATA NONEW DATA

157 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

4. Call once the function E2E\_PXXCheck().

E2E\_PXXCheck().⌋(RS\_E2E\_08528)

FALSE 3. Steps 3.-5. as stated in [UC\_E2E\_00209].

2. Distinguish

5. Handle results (return value and State parameter) returned by

1. Invoke once the function Rte\_IsUpdated\_<p>\_<o>().

b) If Rte\_IsUpdated\_<p>\_<o>() returned TRUE :

3.2.1 – 3.2.2 / AR 4.0.1 – AR 4.1.1. It was changed as the functionality of

E2E\_PXXSTATUS\_OK and E2E\_PXXSTATUS\_OKSOMELOST.

evaluate the attribute State->LostData.⌋(RS\_E2E\_08528)

<span id="page-156-0"></span>**9.2.1 Receiver at data element level**

elements.

**Note:** In case of single channel only, the NewDataAvailable flag may additionally

incorporate the return value of the Rte\_IsUpdated() API (if available) in the following way:

a) If Rte\_IsUpdated\_<p>\_<o>() returned FALSE : Set the attribute State- >NewDataAvailable to FALSE and retRteRead to RTE\_E\_OK

i. Invoke once the reception function Rte\_Read\_<p>\_<o>() ii. Set the attribute State->NewDataAvailable to TRUE if

This resembles the optional functionality of E2EPW\_Read\_<p>\_<o>() as specified in AR

RTE\_IsUpdated\_<p>\_<o>() strongly depends on the underlying Com stack to provide a reliable reception indication (callback). Otherwise, corrupted data might be masked.

The Functions E2E\_PXXCheck() return the results of verification, by means of parameter

E2E\_PXXSTATUS\_OK and E2E\_PXXSTATUS\_OKSOMELOST, then the caller shall not

The diagram below species the overall sequence involving the E2E Library called by the

Receiver atdata element level. The Sender itself can be realized by one or more modules/files. After the diagram, there are requirements specific to Sender of data

State. Within the State (structure E2E\_PXXCheckStateType), there is the attribute LostData, which is has a defined value and makes sense only for the following states:

**[UC\_E2E\_00233]**⌈If the return from the function E2E\_PXXCheck() is different than

Rte\_Read\_<p>\_<o>() returned RTE\_E\_OK, otherwise set it to

Rte

E2E Library CRC Library «module»

[State.NewDataAvailable == TRUE]:Rte\_Read\_<p>\_<o>(Instance, DataElement) : ret0

Execute library logic, e.g. check all

[In case E2E Profile 1,2, 11 and 22]:Use Crc\_CalculateCRCx to calculate CRC

control fields

update State depending on checks

create array Data from DataElement. Data must have the

Verify that in DataElement all unused "high" bits are 0s.

[At Receiver startup]:Instantiate and initialize Config and

State.NewDataAvailable = Rte\_IsUpdated\_<p>\_<o>(Instance)

158 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**[UC\_E2E\_00277]**⌈In case the data element communication is inter-ECU and the data element is not an opaque uint8 array, then the Receiver shall serialize the data element into the array Data. The layout (content) of Data shall be the same as the layout of the

Receiver of Data Elements

alt

[allowed for any Data Element]

ret

**Figure 9-4: Receiver ofdata elements**

Consume DataElement

Evaluate ret and handle library internal errors

[for opaque arrays the implementer is allowed to use casting]

State structures

Data = (uint8\*)DataElement

same layout as corresponding I-PDU

E2E\_P01Check(Config, State, Data)

159 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

corresponding I-PDU over which the data element is sent. Moreover, the Receiver shall also verify that all bits that are not transmitted in I-PDU (i.e. which are not present in

To fulfill the above requirement, the Receiver needs to know how safety-related data elements are mapped by RTE to signals and then by COM to I-PDUs so that it can replay this step. This is quite a complex activity because this means that the Sender needs to

An example of bit verification: Assuming that 10 bits in I-PDU are expanded by COM into

**[UC\_E2E\_00278]**⌈For reception of data elements different from opaque arrays, the caller

The diagram below summarizes the sequence involving the E2E Library by the Receiver

The diagram shows the example when there is only one E2E-protected signal group in the I-PDU, but in general, it is possible to have several of them (0 or 1 E2E-protections per signal group). In such case, the receiverof I-PDUs invokes E2E\_PXXCheck on each

This applies only for channel 2. For channel 1 and single channel, the step is

"State.NewDataAvailable = (ret0 == RTE\_E\_OK) ? TRUE : FALSE".

16-bit signal and then by RTE into a 16-bit data element. In this case, the 6 most significant bits of the data element shall be 0. This shall be verified by the Receiver.

of E2E Library shall serialize the data element to Data, then it shall call the check

Data) are equal to 0.⌋(RS\_E2E\_08528)

do a "user-level" COM.

<span id="page-158-0"></span>routine.⌋(RS\_E2E\_08528)

at signal group level.

E2E-protected signal group.

Diagram below shows the step "State.".

**9.2.2 Receiver at signal group level**

160 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

PduR

161 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

update State depending on checks

control fields

CRC over DataID and Date

Execute library logic, e.g. check all

[In case E2E Profile 1,2, 11 and 22]: Use Crc\_CalculateCRCx() to calculate

ret

**9-5: Receiver of I-PDUs** 

Evaluate ret and handle library internal errors, e.g. report to DEM

Update Signals with the Content from I-PDU

Receiver of I-PDUs E2E Library CRC Library «module»

read I-PDU: Read\_Status

State->NewDataAvailable = TRUE

[At Receiver startup]:Instantiate and initialize Config and State structures

Data = (uint8\*) I-PDU

E2E\_P01Check(Config, State, Data)

AUTOSAR CP R20-11

**Figure** 

162 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

<span id="page-161-0"></span>**10 Configuration specification**

**10.1Published Information**

Software Modules [\[1\].](#page-11-5)⌋(SRS\_BSW\_00004)

Config, which contains the options for the protection of Data.

<span id="page-161-1"></span>SRS\_BSW\_00171, SRS\_BSW\_00170, SRS\_BSW\_00101)

E2E Library, like all AUTOSAR libraries, has no configuration options. All the information needed for execution of Library functions is passed at runtime by function parameters. For the functions E2E\_PXXProtect() and E2E\_PXXCheck(), one of the parameters is

**[SWS\_E2E\_00037]**⌈The E2E library shall not have any configuration options.⌋

(SRS\_BSW\_00344, SRS\_BSW\_00345, SRS\_BSW\_00159, SRS\_BSW\_00167,

**[SWS\_E2E\_00038]**⌈The standardized common published parameters as required by SRS\_BSW\_00402 in the General Requirements on Basic Software Module[s\[3\]s](#page-11-4)hall be published within the header file of this module and need to be provided in the BSW

Additional module-specific published parameters are listed below if applicable.

Module Description. The according module abbreviation can be found in the List of Basic

163 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

<span id="page-162-0"></span>**11 Annex A: Safety Manual for usage of E2E Library**

<span id="page-162-1"></span>The description how to invoke/call of E2E Library API is defined in Chapter [9.](#page-151-0)

E2E Library provides two E2E Profiles. They can be used for inter and intra ECU

Because E2E Profile 1 has several configuration options, the recommended/default

**[UC\_E2E\_00053]**⌈Any user of E2E Profile 1 shall use whenever possible the defined

The E2E library itselfdoes not handle detected communication errors. It only detects such

A general standardization of the error handing of an application is usually not possible.

This section summarizes the steps needed to use the E2E Library. In AUTOSAR R4.0 the usage of E2E Library is not defined by AUTOSAR methodology. There are four main

In the first step, the user selects the architectural approach how E2E Library is used in a given system (through COM callouts, through E2E Protection wrapper etc). There are several architectural solutions of usage of E2E Library described in Chapter [11.5.](#page-164-0)

**[UC\_E2E\_00235]**⌈The user (caller) of E2E Library, in particular the receiver, shall provide

errors for single received data elements and returns this information to the callers

the error handling mechanisms for the faults detected by the E2E Library

values for the options are defined asstandard E2E profile 1 variants.

**11.1E2E profiles and their standard variants**

communication.

communication.

<span id="page-162-2"></span>E2E variants.⌋(RS\_E2E\_08528)

**11.2E2E error handling**

<span id="page-162-3"></span>.⌋(RS\_E2E\_08528)

steps, as described below.

(e.g.SW-Cs), which haveto react appropriately.

**11.3Methodology of usage of E2E Library**

This chapter contains requirements on usage of E2E Library when designing and implementing safety-related systems, which are depending on E2E Protection of

164 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

In the second step, the user selects which data elements or signal groups need to be protected and with which E2E Profile.In principle, all transmitted data identified as safety-

In the third step, the user determines the settings for each selected data element or signal group to be protected. The settings are stored in Software Component Template

EndToEndDescription, associated in System Template to ISignalIPdu metaclass.

In the fourth and last step, the user generates (or otherwise develops) the necessary glue code (e.g. E2E Protection Wrapper, COM callouts), responsible for invocation of E2E Library functions. The glue code serves as an adapter between the communication

In case the E2E Library is used to protect data elements, there are a few constraints how

If the protection takes place at the level of I-PDUs, then there are no constraints from the

AUTOSAR RTE supports different communication models, like client-server, sender-

The E2E Library is not intended to be used for N:1 sender-receiver multiplicities.

**[UC\_E2E\_00258]**⌈In case the E2E Library is used to protect data elements, then the

Sender-receiver SW-C communication is asynchronous in the sense that the sender does not wait for the receiver. It means that the sender passes the data element to RTE and continues the execution – it does not wait for the receiver to receive the data – this is not configurable. RTE transmits the data to the receiver concurrently to the execution of

metaclass EndToEndDescription. The settings include e.g. Data ID, CRC offset. 1. For each signal group to be protected, there is a separate instance of

2. For each data element to be protected, there is a separate instance of EndToEndDescription, associated indirectly to VariableDataPrototype,

SenderComSpec and ReceiverComSpec metaclasses.

**11.4RTE configuration constraints for SW-C level protection**

**11.4.1 Communication model for SW-C level protection**

**11.4.2 Multiplicities for SW-C level protection**

<span id="page-163-3"></span>selected multiplicity shall be 1:N or 1:1.⌋(RS\_E2E\_08528)

related are those that need to be protected.

<span id="page-163-0"></span>modules (e.g. COM, RTE) and E2E Library.

RTE needs to be configured.

<span id="page-163-2"></span>receiver, mode switch etc.

**11.4.3 Explicit access**

the sender.

<span id="page-163-1"></span>side of E2E on RTE configuration.

165 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**COM Feature / brief description Classification** [SRS\_Com\_02078] Support of endianess conversion supported

Now, the question is how the receiver gets the data. There are two ways to do it in

1. The receiver waits for new data: it is blocked/waiting until new data element from the sender arrives (RTE communication modes "wake up of wait point" and

2. The receiver gets the currently available data element from RTE, i.e. the most

E2E Profile 1 and 2 together with the proposed E2E protection wrapper provide timeout detection (which is one of the failure modes to handle – e.g. message loss). This is achieved by having the receiver executing independently from the reception of the data, and by the usage of a counter within E2E Profiles. By this means, if e.g. a data element is lost, it is seen by the receiver that every time the read data element has the same counter. This however requires that the receiver is not solely executed uponthe arrival of

In case the receiver is event-driven, then a timeout mechanism at the receiver needs to

elements accessed with E2E Protection Wrapper shall use the activation "Explicit data

**Note:** This list only covers features of the BSW module COM in combination with E2E Library and E2E Protection Wrapper. It does not address features of above layers (e.g. RTE) or use-cases where the E2E Transformer is used. The latter usually is used above

"**supported**" means that both (E2E COM Callout and E2EPW) do support this

 "**use case dependent**" means that the feature might be used/usable depending on the actual use case and configuration on sender and receiver side. However, suitability for an actual system and its influence on the safety requirements has to

 "**not supported**" means that at least one variant (either E2E COM Callout or E2EPW) does not support this feature or a failure mode can be masked.

**[UC\_E2E\_00089]**⌈In case the E2E Library is used to protect data elements, data

The following table lists COM features with a brief description and provides a classification of restriction of use in combination with End-to-End communication

be used. The timeout mechanism is not a part of E2E Library.

**11.5Restrictions on the use of COM features**

protection as described in this document.

The restriction classes are as follows:

read access" (i.e. it shall not use the activations "Implicit data read

recent data element (RTE communication modes "Implicit data read access" and

AUTOSAR, which is configurable in RTE:

"activation of Runnable entity")

"Explicit data read access")

<span id="page-164-0"></span>access").⌋(RS\_E2E\_08528)

the BSW module LdCom.

be analysed.

feature.

data.

166 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**COM Feature / brief description Classification** [SRS\_Com\_02086] Support of Sign-Extension for received signals supported [SRS\_Com\_02042] Initialization of unused areas/ bits of an I-PDU supported

[SRS\_Com\_02046] Configuration of signal notification supported

[SRS\_Com\_00218] Starting/ Stopping communication of I-PDU groups supported

[SRS\_Com\_02041] Consistent transfer of complex data types supported [SRS\_Com\_02091] Placement of large or dynamical length signals not supported [SRS\_Com\_02092] Support only one dynamic length signal per I-PDU not supported [SRS\_Com\_02093] Dynamic length signal must be placed last in I PDU not supported [SRS\_Com\_02094] Dynamic length signals must be of type UINT8[n] not supported

[SRS\_Com\_02030] Identify if a signal/signal group is updated by the sender use case dependent

[SRS\_Com\_02099] I-PDU Counter mechanism use case dependent [SRS\_Com\_02100] I-PDU Counter configuration use case dependent [SRS\_Com\_02101] Transmission and reception using I-PDU Counter use case dependent [SRS\_Com\_02102] I-PDU Counter error handling use case dependent [SRS\_Com\_02103] I-PDU Replication mechanism use case dependent [SRS\_Com\_02104] I-PDU replication configuration use case dependent [SRS\_Com\_02105] Transmission and reception using I-PDU Replication use case dependent [SRS\_Com\_02106] I-PDU Replication error handling use case dependent Minimum Delay Time use case dependent Filtering at receiver side (e.g. COM273) use case dependent Filtering at sender side use case dependent Multiple Signal groups within an I-PDU use case dependent

[SRS\_Com\_02113] Signal data based transmission modes for configured

[SRS\_Com\_02080] Cancelation outstanding repetitions in case of a new send

[SRS\_Com\_02089] Two configurable options to handle signal timeouts on

[SRS\_Com\_02088] Substitution of the last received value by the init value in case

[SRS\_Com\_00192] Enabling/ disabling reception deadline monitoring of I-PDU

[SRS\_Com\_02095] TP shall be used to fragment and reassemble large signals

[SRS\_Com\_02058] Deadline monitoring of receiving updated signals/signal

serialized data

receiver side

of signal timeout

and dynamical signals

**Table 11-1: Classification of COM features**

groups

groups

request

[SRS\_Com\_02083] Transmission Modes use case dependent [SRS\_Com\_02082] Two different Transmission Modes use case dependent [SRS\_Com\_02084] Signal data based selection of Transmission Mode use case dependent

[SRS\_Com\_02077] Signal invalidation mechanism on sender-side use case dependent [SRS\_Com\_02079] Signal invalidation mechanism on receiver-side use case dependent [SRS\_Com\_02087] Substitution of invalid value by configurable data value use case dependent

AUTOSAR CP R20-11

use case dependent

use case dependent

use case dependent

use case dependent

use case dependent

not supported

use case dependent

167 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

To generate the wrapper, the user defines EndToEnd\* metaclasses and associates them to VariableDataPrototypes (representing complex data elements). To generate the COM

<span id="page-166-0"></span>**12 Annex B: Application hints on usage of E2E Library**

usage of other SW/HW mechanisms.

RTE (sectio[n12.1\)](#page-167-0)

3. hybrid / unused (section [12.3\)](#page-232-0)

It is also possible to have mixed scenarios, e.g.:

this chapter):

RTE and safe COM.

12.2).

safety requirements of his particular safety-related system.

evaluated with regard to functional safety prior to their use.

receiver using COM E2E callouts (or reverse)

protection Wrapper and some with COM E2E callouts.

The best situation is when the integrity of operation of RTE and COM for

data elements (which is called COM E2E Callouts, see Chapter [12.2\)](#page-224-0).

To enable the proper usage of the E2E Library different solutions are possible. They may depend e.g. on the integrity of RTE, COM or other basic software modules as well as the

The user is responsible for selecting the solution for usage of E2E Library that is fulfilling

Each particular implementation based on solutions described in this chapter needs to be

The E2E Library can be used in different ways (each explained in a separate section of

2. COM callouts – non-standard integrator code to protect I-PDUs (sectio[n12.2\)](#page-224-0).

1. For a particular data element, a sender using E2E Protection Wrapper and

2. In a given ECU network or one ECU: some data elements protected with E2E

The first scenario is useful for network diagnostic (e.g. when a monitoring device without RTE checks messages), or when one of the communication partners does not have RTE.

transmitting/converting safety-related data can be guaranteed. In short, we call this safe

This annex describes two exemplary,basic solutions how E2E Library can be invoked. First, this is by means of a dedicated sub-layer for a SW-C or several SW-Cs (which is called E2E Protection Wrapper, see Chapter [12.1\)](#page-167-0). Secondly, this can be done by means of dedicated COM Callouts invoking E2E Library to protect signal groups representing

Chapter 12.3 shows how a component which requires the Protection Wrapper interfaces (Chapter 12.1) can be integrated on a ECU providing the COM Callout solution (Chapter

All necessary options, enabling to generate the code for the described solutions are available in AUTOSAR configuration, defined in System Template [\[9\]](#page-11-6) and Software Component Template [\[8\].](#page-11-7) This contains e.g. association of I-PDUs with Data IDs.

4. Out-of-box protection at RTE level (E2E Transformer)(section [12.4\)](#page-232-1)

1. E2E Protection Wrapper – non-standard integrator software to protect data, above

168 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

<sup>1</sup>The term SW-C includes any software module that has an RTE interface, i.e. a sensor/actuator/application

**[UC\_E2E\_00292]**⌈If the E2E Library is invoked from E2E Protection Wrapper (at the level of data elements), then multiple instantiation is not allowed. For an AUTOSAR software component which uses the E2E Protection Wrapper the value of the attribute

E2E callouts for an I-PDU, the user defines EndToEnd\* metaclasses and associates

There are a few E2E mechanisms in which an I-PDU can be protected. There is a new

mechanisms COM E2E callouts and E2E Protection Wrapper. Finally, some integrators use their own mechanisms like safe COM module. It makes only sense to use one of the

**[UC\_E2E\_00271]**⌈A given I-PDU, if protected by E2E, shall be protected by only one

Caveat: The E2E wrapper approach involves technologies that are not subjected to the AUTOSAR standard and is superseded by the superior E2E transformer approach (which is fully standardized by AUTOSAR). Hence, new projects (without legacy constraints due

In this approach, every safety-related SW-C has its own additional sub-layer (which is a .h/.c file pair) called E2E Protection Wrapper, which is responsible for marshalling of complex data elements into the layout identical to the corresponding I-PDUs (for inter-

The usage of E2E Protection Wrapper allows the use of VFB communication between

The communication between such SW-Cs can be within an ECU (which means on the

microcontroller) or across ECUs (SW-Cs connected by a VFB also using a network).

The end-to-end protection is a systematic solution for protecting SW-C communication, regardless of the communication resources used (e.g. COM and network, OS/IOC or internal communication within the RTE). Relocation of SW-Cs may only require selection

The usage of E2E Protection Wrapper can be optimized by appropriate software/memory

The E2E Protection Wrapper does not support multiple instantiation of the SW-Cs. This means, if an SW-C is supposed to use E2E Protection Wrapper, then this SW-C must be

, without the need of further measures to ensure VFB's integrity.

same or different cores or within the same or different memory partitions of a

of other protection parameters, but no changes on SW-C application code.

to carry-over parts) shall use the fully standardized E2E transformer approach.

ECU communication), and for correct invocation of E2E Library and of RTE.

standard mechanism: E2E Transformer, and there are two de-facto-standard

them to ISignalIPdu metaclass (representing the I-PDU).

mechanism for a given I-PDU.

<span id="page-167-0"></span>E2E mechanism.⌋(RS\_E2E\_08528)

**12.1E2E Protection Wrapper**

SW-Cs<sup>1</sup>

partitioning.

single-instantiated.

SW-C, an AUTOSAR service, or a Complex Driver.

169 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

supportsMultipleInstantiation of the SwcInternalBehavior shall be set to FALSE in the

and some of them are in Software Component Template [\[8\].](#page-11-7)⌋(RS\_E2E\_08528)

**[UC\_E2E\_00249]**⌈The integrity of the operation of E2E Protection Wrapper (for transmitting/converting safety-related data) shall be guaranteed.⌋(RS\_E2E\_08528)

**[UC\_E2E\_00288]**⌈Each E2E Protection Wrapper function shall not be called

The E2E Protection Wrapper itself is not a part of E2E Library. However, its options are standardized. Most of the options for E2E Protection Wrapper are in System Template [\[9\]](#page-11-6)

The functions of the E2E Protection Wrapper are not reentrant, therefore they are not to

To implement the above requirement, it is recommended to design the SW-Cs and the E2E ports in the way that one particular E2E Protection Wrapper function is called from one Runnable only, i.e. one E2E Protection Wrapper should "belong" to a particular

Note: The caller of E2EPW API functions shall make sure that internal status data structures of E2EPW are initialized correctly. Initialization can be done by ECU start-up

The E2E Protection Wrapper functions as a wrapper over the Rte\_Write and Rte\_Read

The E2E Protection Wrapper functions are responsible for instantiation and initialization of data structures required for calling the E2E Library, for invocation of E2E Library and invocation of Rte\_Read/Rte\_Write functions and for serialization of data elements. The initialization of data structures depend on specific data element, e.g. the Data ID, or E2E

The functions E2EPW\_Write\_<p>\_<o>() and E2EPW\_Read\_<p>\_<o>() return 32-bit

from SW-Cs (the 1st number on the labels defines the order of execution):

[Figure 12-1](#page-169-1) shows the overall flow of usage of E2E Library and E2E Protection Wrapper

For a data element to transmit, there is a set of wrapper functions (Read/Write/Init)

functions, offered to SW-Cs. The E2E Protection Wrapper encapsulates the Rte\_Read/Write invocations and protection of data exchange using E2E Library.

AUTOSAR software component description.

be called concurrently.

Runnable.

Profile to be used.

concurrently.⌋(RS\_E2E\_08528)

<span id="page-168-0"></span>code or explicitly via E2EPW init functions.

generated for Sender and for the Receiver.

**12.1.1 Functional overview**

integers that represent the status.

**OS-Application 2**

9/R8. Consume safe data elements

6/R1. Invoke safe read do get the data element - E2EPW\_Read\_<p>\_<o>()

8/R4. Call E2E check on array - E2E\_P0xCheck()

**AUTOSAR Runtime Environment (RTE)**

7/R2.1. Invoke RTE read - RTE\_Read\_<p>\_<o>() to get the data element

Receiver 1

170 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

<span id="page-169-1"></span><span id="page-169-0"></span>**Figure 12-1: Example E2E Protection Wrapper - overall flow**

4/S7. Invoke RTE - RTE\_Write\_<p>\_<o>() to transmit the data element

**AUTOSAR Runtime Environment (RTE)**

**OS-Application 1**

Sender 1

3/S4: Call E2E protect on array – E2E\_P0x\_Protect()

**Libraries**

E2E Lib

reverse steps for the reception of such data.

AUTOSAR.

**12.1.2 Application scenario with Transmission Manager**

E2E protection wrapper E2E protection wrapper

Application logic Application logic

2/S1: Invoke safe transmission request - E2EPW\_Write\_<p>\_<o>()

1/S0: Produce safe data elements

a given ECU to transmit them combined through a network.

It is possible to have one central SW-C to collect safety-related data of severalSW-Cs on

5: RTE communication (intra or inter ECU), either through COM, IOC, or local in RTE

On thesender ECU, there is a dedicated SW-C called Transmission Manager, containing E2E Protection Wrapper. The Transmission Manager collects safety-related data from related SW-Cs, combines them and protects them using E2E Protection Wrapper. Finally, it provides the combined and protected Data as data element to RTE.

On the receiver ECU there may also be a Transmission Manager, which does the

The Transmission Manager SW-C modules are not part of E2E Library nor part of

AUTOSAR CP R20-11

**Libraries**

E2E Lib

171 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**Figure 12-2: Example Transmission Manager – sender ECU**

**SW-C 4**

**AUTOSAR Interface**

8: proprietary protected dataEl1 and dataEl2

8: I-PDU:

**SW-C 2**

**AUTOSAR Interface**

1: proprietary protected dataEl1

RTE

RTE

**AUTOSAR Interface**

**SW-C 5**

**AUTOSAR Interface**

**SW-C 1**

**Figure 12-3: Example Transmission Manager – receiver ECU**

2: I-PDU:

1: I-PDU:

AUTOSAR CP R20-11

4: E2E\_Protect(&dataEl3…)

5: CRC\_Compute (…)

**E2E Library**

**CRC Library**

**E2E Library**

5: CRC\_Compute (…)

4: E2E\_Check(&dataEl3…)

6: convert (e.g. int -> float) consider unused areas

**CRC Library**

3: convert (e.g. float -> int) consider unused areas

**S W-C 3 (transmission manager)**

**AUTOSAR Interface**

E2E protection wrapper

6: signalGroup: signal 1 <-> CRC signal 2 <-> counter signal 3 <-> dataEl1 signal 4 <-> dataEl2

2: proprietary protected dataEl2

7: I-PDU: CRC counter signal1 signal2

CRC counter signal1 signal2

7: proprietary protected dataEl2

CRC counter signal1 signal2

CRC counter signal1 signal2

**COM**

**PDU Router**

**Fx/LIN/CAN Interface Fx/LIN/CAN Driver**

**S W-C 3 (transmission manager)**

**AUTOSAR Interface**

6: signalGroup: signal 1 <-> CRC signal 2 <-> counter signal 3 <-> dataEl1 signal 4 <-> dataEl2

E2E protection wrapper

**COM**

**PDU Router**

**Fx/LIN/CAN Interface Fx/LIN/CAN Driver**

E2EPW\_Write\_<p>\_<o>(data3)

Merge, selection and conversion of data elements(data1, data2): data3

SWC3

172 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

The E2E Manager and Conversion Manager SW-C modules are not part of E2E Library

**Figure 12-4: Example Transmission Manager –sender ECU sequence**

Rte\_Write\_<p>\_<o>(data2)

Rte\_Write\_<p>\_<o>(data1)

<span id="page-171-0"></span>related software for automotive domain.⌋(RS\_E2E\_08528)

Conversion Manager.

nor part of AUTOSAR.

where it is visible that the receiver of SW-C1 and of SW-C2 is SW-C3.

In this example, for SW-C1 and SW-C2 it is not visible that the communication is going through such a Transmission Manager, which can support the portability and optimize resource usage of communication network. It is only through AUTOSAR configuration

Rte\_Read\_<p>\_<o>(data2)

Rte\_Read\_<p>\_<o>(data1)

Rte\_Write\_<p>\_<o>(data3)

SWC1 SWC2 RTE «transmissio... E2E

**[UC\_E2E\_00213]**⌈The implementation of the Transmission Manager (as a safety-related Software Component), shall comply with the requirements for the development of safety-

This application scenario is similar to the previous one, where the Transmission Manager

advantage of the scenario is that the E2E Manager can be automatically generated and

**12.1.3 Application scenario with E2E Manager and Conversion Manager**

is split into two separate SW-Cs (E2E Manager and Conversion Manager). The

The Conversion Manager is an SW-C responsible for data conversion, e.g. float-tointeger conversion. On sender ECU, the E2E Manager is responsible for assembling all data elements to be transmitted and protecting them through E2E Protection Wrapper. On receiver ECU, the Conversion Manager is responsible for checking the data through E2E Protection Wrapper and then by filtering out the data that is not needed by receiver

that Conversion Manager is independent completely from E2E protection.

3: convert DataEl1, DataEl2 (e.g. float -> int) into DataEl1c, DataEl2c, DataEl3

> 7: signalGroup: signal 1 <-> CRC signal 2 <-> counter signal 3 <-> dataEl1c signal 4 <-> dataEl2c signal 5 <-> dataEl3c

4: {dataEl1c, dataEl2c, dataEl3c}

**S W-C 4 (E2E Manager)**

**AUTOSAR Interface**

E2E protection wrapper

**COM**

**PDU Router**

**Fx/LIN/CAN Interface**

**Fx/LIN/CAN Driver**

7: filter out unused DataEl3

4: {CRC, counter, dataEl1c, dataEl2c, dataEl3c}

**COM**

**PDU Router**

**Fx/LIN/CAN Interface**

**Fx/LIN/CAN Driver**

**S W-C 8 (E2E Manager)**

**AUTOSAR Interface**

3: signalGroup: signal 1 <-> CRC signal 2 <-> counter signal 3 <-> dataEl1c signal 4 <-> dataEl2c signal 5 <-> dataEl3c

8: {dataEl1c, dataEl2c}

E2E protection wrapper

173 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

dataEl2 and dataEl3) but the SW-Cs of receiver ECU use only two data elements

In the above example, the SW-Cs of sender ECU generate three data elements (dataEl1,

CRC counter signal1 signal2

CRC counter signal1 signal2

**Figure 12-5: E2E Manager and Conversion Manager – sender ECU**

10: dataEl1

9: I-PDU:

**SW-C 6**

9: convert DataEl1c, DataEl2c (e.g. int->float)

into DataEl1, DataEl2

**AUTOSAR Interface**

2: I-PDU:

1: I-PDU:

11: {dataEl1, dataEl2}

**S W-C 2**

**AUTOSAR Interface**

2: dataEl2, dataEl3

8: I-PDU: CRC counter signal1 signal2

**SW-C 7 (Conversion Manager) AUTOSAR Interface**

**S W-C 3 (Conversion Manager) AUTOSAR Interface**

CRC counter signal1 signal2

RTE

RTE

**AUTOSAR Interface**

**S W-C 5**

**AUTOSAR Interface**

1: dataEl1

**S W-C 1**

**Figure 12-6: E2E Manager and Conversion Manager – receiver ECU**

AUTOSAR CP R20-11

5: E2E\_Protect(…)

**E2E Library**

**CRC Library**

**E2E Library**

5: E2E\_Check(…)

**CRC Library**

> **SW-C 7 (Conversion Manager)**

174 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**/\* copy from Inputswc8 the primitive data elements that are also in** 

(dataEl1 and dataEl2). The unused DataEl3c is not delivered to Conversion Manager. Thanks to this, if due to e.g. system evolution, the definition of DataEl3 changes, then the receiver SW-Cs (SW-C 5, SW-C 6 and SW-C 7 Conversion Manager) do not need to be

The corresponding system configuration description looks as shown by [Figure 12-7.](#page-173-0) Note that the SW-C 7 has as input only the required data elements. The unused data elements

> {dataEl1c, dataEl2c, dataEl3c, crc, counter}

**S W-C 8 (E2E Manager)** {dataEl1c, dataEl2c}

changed.

dataEl1

{dataEl2, dataEl3}

**SW-C 2**

**SW-C 1**

described in [0.](#page-196-0)

**typedef struct { uint8 crc; uint8 counter; uint16 dataEl1c; uint16 dataEl2c; uint16 dataEl3c;**

**} Inputswc8Type;**

**typedef struct {**

**outputswc8 \*/**

**...**

**uint16 dataEl1c; uint16 dataEl2c;**

**} Outputswc8DataType;**

**Inputswc8Type Inputswc8; Outputswc8Type Outputswc8;**

(CRC, counter, dataEl3c) are not provided:

{dataEl1c, dataEl2c, dataEl3c}

**S W-C 3 (Conversion Manager)**

 **unused by other SW-Cs of the ECU \*/**

**data used by other SW-Cs of the ECU \*/**

<span id="page-173-0"></span>**Figure 12-7: E2E Manager and Conversion Manager - system configuration**

**S W-C 4 (E2E Manager)**

The E2E protection wrapper of E2E manager can be automatically generated, as

For the example above, the application code of E2E Manager may look as follows:

**/\* the input complex data element contains primitive data elements** 

**/\* the output complex data element is a subset of input, with the**

The application code of E2E manager is responsible only for "routing" of the input data elements into output data elements, which is also straightforward and can be generated.

**ECU1 ECU2**

AUTOSAR CP R20-11

{dataEl1, dataEl2}

dataEl1

**SW-C 5**

**SW-C 6**

175 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

related Software Component) shall comply with the requirements for the development of

**[UC\_E2E\_00257]**⌈The implementation of the E2E Protection Wrapper (as a safety-

**Outputswc8Type.dataEl1c = Inputswc8Type.dataEl1c; Outputswc8Type.dataEl2c = Inputswc8Type.dataEl2c;**

prefix and data element with output prefix⌋(RS\_E2E\_08528)

primitive data element of the input complex data element.

<span id="page-174-0"></span>used by Conversion Manager SW-C.⌋(RS\_E2E\_08528)

equal).⌋(RS\_E2E\_08528)

**12.1.4 File structure**

not contain dataEl3c, crc, nor counter.

dataEl2c from **Inputswc8** to **Outputswc8**.

related data elements.⌋(RS\_E2E\_08528)

**[UC\_E2E\_00274]**⌈E2E Manager shall have complex data elements with prefix Input or with prefix Output. There is one-to-one relationship between the data element with input

**[UC\_E2E\_00275]**⌈The output data element shall contain the subset of primitive data elements of those of the corresponding input data element (in particular, they may be

For each primitive data element of output complex data element, the (generated)

In the example above, the application code of E2E manager copies dataEl1c and

a safety-related Software Component), shall comply with the requirements for the development of safety-related software for automotive domain.⌋(RS\_E2E\_08528)

**[UC\_E2E\_00273]**⌈The E2E Manager SW-C at receiver ECU shall filter out the data elements that are not used by the SW-Cs of the ECU. The E2E Manager SW-C at

**[UC\_E2E\_00239]**⌈The E2E Protection Wrapper, for the given SW-C identified with <SWC-Type-short name>, shall be made of two files: E2EPW\_<SWC-Type-short

**[UC\_E2E\_00242]**⌈The SW-C implementation files that invoke E2E Protection Wrapper

**[UC\_E2E\_00256]**⌈The E2E Protection Wrapper shall ensure the integrity of the safety-

functions shall include E2EPW\_<SWC-Type-short name>.h⌋(RS\_E2E\_08528)

name>.c and E2EPW\_<SWC-Type-short name>.h.⌋(RS\_E2E\_08528)

safety-related software for the automotive domain.⌋(RS\_E2E\_08528)

In the example above, Outputswc8 contains the subset of attributes of Inputswc8. It does

application code of E2E manager shall write it with the value read from the corresponding

**[UC\_E2E\_00272]**⌈The implementation of the Conversion Manager and E2E Manager (as

receiver ECU shall forward to Conversion Manager SW-C only the data elements that are

In the example above, there is Inputswc8 and the corresponding Outputswc8.

176 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Note: Different releases of AUTOSAR have different names for COM classes. The text description below is generalized to fit to different releases, but the diagrams are slightly

generated/configuredfrom its description. All necessary information required to generate the E2E Protection Wrapper can be configured using AUTOSAR templates (system

The generation of the E2E protection wrapper can be done along the execution the step

**[UC\_E2E\_00248]**⌈The E2E Protection Wrapper shall be generated for the complex data elements (represented by VariableDataPrototype metaclass) for which the corresponding

EndToEndProtectionISignalIPdu and EndToEndProtectionVariablePrototype shall be

**[UC\_E2E\_00289]**⌈If the E2EProtection is done in the E2E Wrapper then both

Most of the settings are defined under Software Component Template [\[8\].](#page-11-7)

During the RTE contract phase (i.e. when SW-C interface files are generated), the standard AUTOSAR RTE generator generates, for an SW-C, the SW-C interface file Rte\_<SWC-Type-short name>.h. This file contains the RTE's generated functions like Rte\_Write\_<p>\_<o>(). For each function in this file used to transmit safety-related data,

different (main differences are different names of classes and objects).

there is the corresponding function in Rte\_<SWC-Type-short name>.h.

The E2E protection wrapper can be implemented manually, or can be

"Generate Component API", which step generates "Component API".

template, SW-C template, ECU configuration).

EndToEnd\* metaclasses are defined.⌋(RS\_E2E\_08528)

<span id="page-175-0"></span>**12.1.5 Methodology**

defined.⌋(RS\_E2E\_08528)

EndToEndDescription

VariableDataPrototypeInSystemInstanceRef

VariableDataPrototype

1 {redefines atpTarget}

+targetDataPrototype

+ category: NameToken + counterOffset: PositiveInteger [0..1] + crcOffset: PositiveInteger [0..1] + dataId: PositiveInteger [0..\*] {ordered} + dataIdMode: PositiveInteger [0..1] + dataIdNibbleOffset: PositiveInteger [0..1] + dataLength: PositiveInteger [0..1] + maxDeltaCounterInit: PositiveInteger [0..1] + maxNoNewOrRepeatedData: PositiveInteger [0..1] + syncCounterInit: PositiveInteger [0..1]

177 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**Figure 12-8: Release R4.0.1 and newer: E2E Protection Wrapper configuration (hardcopy from** 

*ARElement*

*Identifiable*

0..\* +endToEndProtection

EndToEndProtectionSet

EndToEndProtection

«atpVariation,atpSplitable»

EndToEndProtectionVariablePrototype + shortLabel: Identifier [0..1]

«atpVariation,atpSplitable»

+endToEndProtectionVariablePrototype 0..\*

The metaclass EndToEndProtectionVariablePrototype defines that a particular (complex) data element shall be protected. This data element has at most onespecific sender and any quantity of receivers (VariableDataPrototype). The specific settings how the data element shall be protected are defined in the class EndToEndDescription (these settings

«instanceRef»

«atpSplitable»

+endToEndProfile

1

«instanceRef»

+sender 0..1

+receiver 0..\*

+sender 0..1

+receiver 0..\*

Apart from configuring EndToEndProtectionVariablePrototype,further settings involve the

mapping signal groups to I-PDUs, which is done according to System Template [\[9\]:](#page-11-6)

**DOC\_EndtoEndProtection)**

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

can be reused by different data prototypes).

AUTOSAR CP R20-11

*AtpInstanceRef*

*AutosarDataPrototype*

EndToEndDescription

+ category: NameToken

+ counterOffset: PositiveInteger [0..1] + crcOffset: PositiveInteger [0..1] + dataId: PositiveInteger [0..\*] {ordered} + dataIdMode: PositiveInteger [0..1] + dataIdNibbleOffset: PositiveInteger [0..1] + dataLength: PositiveInteger [0..1] + maxDeltaCounterInit: PositiveInteger [0..1] + maxNoNewOrRepeatedData: PositiveInteger [0..1]

+ syncCounterInit: PositiveInteger [0..1]

178 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**Figure 12-9: Release R4.0.1 and newer: E2E Protection Wrapper configuration (hardcopy from** 

*Identifiable*

*FibexElement*

ISignalGroup

+iSignalGroup 0..1

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

«atpSplitable»

+endToEndProfile

1

a. ISignalIPdu.unusedBitPattern:bits that are not used in an I-PDU,

3. EndToEndProtectionISignalIPdu: association of one E2E protection to a one I-

a. EndToEndProtectionISignalIPdu.dataOffset: offset in bits of the signal

a. ISignalToIPduMapping.startPosition: offset in bits of a signal in the I-PDU,

2. ISignalToIPduMapping: describes the mapping of signals to I-PDUs,

It is possible to add several signal groups into one I-PDU using several

**DOC\_PduEndToEndProtection)**

+iSignalToPduMapping 0..\*

The important settings are:

1. ISignalIPdu (represents an I-PDU)

+ packingByteOrder: ByteOrderEnum [0..1]

+ transferProperty: TransferPropertyEnum [0..1] + updateIndicationBitPosition: Integer [0..1]

+ startPosition: Integer [0..1]

«atpVariation»

*ARElement*

*Identifiable*

«atpVariation,atpSplitable»

EndToEndProtectionISignalIPdu

*IPdu*

+iSignalIPdu <sup>1</sup> +iSignalGroup <sup>1</sup>

ISignalToIPduMapping

EndToEndProtectionSet

EndToEndProtection

«atpVariation,atpSplitable»

+ dataOffset: Integer

+endToEndProtectionISignalIPdu 0..\*

+endToEndProtection 0..\*

ISignalIPdu + unusedBitPattern: Integer

PDU and to one signal group,

EndToEndProtectionISignalIPdu elements.

group in the I-PDU.

179 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**Figure 12-10: Release R4.0.1 and newer: SenderComSpec (hardcopy from DOC\_SenderComSpec)**

*ValueSpecification* + shortLabel: Identifier [0..1]

NonqueuedSenderComSpec

*SenderComSpec*

«atpVariation» SwDataDefProps

0..1 +networkRepresentation

+networkRepresentation 1

CompositeNetworkRepresentation

«instanceRef»

+leafElement 1

*ApplicationCompositeElementDataPrototype*

*DataPrototype*

The ISignalIPdu.unusedBitPattern is used by COM to create the final I-PDU and by E2E Protection Wrapper, to create a correct I-PDU representation of the protected data (on

ReceiverComSpec may override maxDeltaCounterInit provided by EndToEndDescription (by means of attribute ReceiverComSpec. maxDeltaCounterInit). This may be useful if different receivers of one data element (for the same sender) require different settings.

It is also necessary to configure SenderComSpec and ReceiverComSpec.

which a correct CRC can be computed).

*PPortComSpec*

+providedComSpec 0..\*

*AbstractProvidedPortPrototype*

«atpVariation»

TransmissionAcknowledgementRequest

+ timeout: TimeValue

«enumeration» HandleOutOfRangeEnum

externalReplacement

none ignore saturate default invalid

+ dataUpdatePeriod: TimeValue [0..1] + handleOutOfRange: HandleOutOfRangeEnum

+ usesEndToEndProtection: Boolean [0..1]

*PortPrototype*

QueuedSenderComSpec

+transmissionAcknowledge 0..1 +initValue 1

AUTOSAR CP R20-11

VariableDataPrototype

*DataPrototype AutosarDataPrototype*

+dataElement 0..1

0..\* +compositeNetworkRepresentation

*DataPrototype*

180 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

The wrapper uses the standard E2E error codes of E2E library functions, which are

**Figure 12-11: Release R4.0.1 and newer: ReceiverComSpec (hardcopy from** 

«enumeration» HandleOutOfRangeStatusEnum

> silent indicate

+initValue 0..1

*RPortComSpec*

+requiredComSpec 0..\*

*AbstractRequiredPortPrototype*

*PortPrototype*

+ dataUpdatePeriod: TimeValue [0..1] + handleOutOfRange: HandleOutOfRangeEnum

«atpVariation»

+ aliveTimeout: TimeValue + enableUpdate: Boolean + handleDataStatus: Boolean [0..1] + handleNeverReceived: Boolean + handleTimeoutType: HandleTimeoutEnum

+ shortLabel: Identifier [0..1]

+ x: UnlimitedInteger [0..1] «enumeration»

*ReceiverComSpec*

+filter 0..1

«atpVariation» SwDataDefProps

+networkRepresentation 1

+networkRepresentation 0..1

CompositeNetworkRepresentation

«instanceRef»

+leafElement 1

*ApplicationCompositeElementDataPrototype*

QueuedReceiverComSpec + q u e u e L e n g th : Po si ti ve In te g e r

DataFilter + dataFilterType: DataFilterTypeEnum + mask: UnlimitedInteger [0..1] + max: UnlimitedInteger [0..1] + min: UnlimitedInteger [0..1] + offset: PositiveInteger [0..1] + period: PositiveInteger [0..1]

+ handleOutOfRangeStatus: HandleOutOfRangeStatusEnum [0..1]

+ maxNoNewOrRepeatedData: PositiveInteger [0..1] + syncCounterInit: PositiveInteger [0..1]

+ maxDeltaCounterInit: PositiveInteger [0..1] + usesEndToEndProtection: Boolean [0..1]

NonqueuedReceiverComSpec

+timeoutSubstitutionValue 0..1

*ValueSpecification*

<span id="page-179-0"></span>**DOC\_ReceiverComSpec)**

HandleTimeoutEnum

replaceByTimeoutSubstitutionValue

replace none

none ignore saturate default invalid

«enumeration» HandleOutOfRangeEnum

externalReplacement

**[UC\_E2E\_0302]**:

**12.1.6 Error classification**

extended with additional error codes.

*AbstractAccessPoint AtpStructureElement Identifiable*

*DataPrototype*

+dataElement 0..1

+replaceWith 0..1

VariableAccess + scope: VariableAccessScopeEnum [0..1]

*AutosarDataPrototype*

VariableDataPrototype

AUTOSAR CP R20-11

*Describable*

*TransformationComSpecProps*

0..\* +transformationComSpecProps

+compositeNetworkRepresentation 0..\*

181 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

status of voting between Write1 and Write2 failed Integration or production E2EPW\_E\_REDUNDAN

**Table 12-2: Error codes of E2E Wrapper functions (in addition to E2E Library error codes)**

**Table 12-1: Error codes of E2E Wrapper functions (in addition to E2E Library error codes)**

Note that the previous versions of E2E Library (R3.2.1, R4.0.1, R4.0.2) returned the value 0x10 as E2EPW\_STATUS\_OK, so in case of upgrade of E2E libraries from those

Where applicable, the following error flags shall be used by E2E Wrapper functions on

**E2E Wrapper handle it**

byte 1 of the return value, in addition to the error codes already defined by

**Type or error or status How should the caller of** 

Where applicable, the following error status shall be used by E2E Wrapper

**Type or error or status How should the caller of** 

by [SWS\_E2E\_00047] (chapter [7.1\)](#page-28-1):

since the last correct data reception.

consequently executed.

by addressing faults.

is not finalized yet

Counter cannot be verified yet.

\_OK, or \_OKSOMELOST.

**[UC\_E2E\_0303]**:

OK: The new data has been received according to communication medium, the CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that no Data has been lost

Error: the Check function has been invoked but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been

Error: The data has been received according to communication

incorrect/corrupted.This may be caused by corruption, insertion or

NOT VALID: The new data has been received after detection of an unexpected behaviour of counter. The data has a correct CRC and a counter within the expected range with respect to the most recent Data received, but the determined continuity check for the counter

communication medium, the CRC is correct, but this is the first Data since the receiver's initialization or reinitialization, so the

communication medium, the CRC is correct, but the Counter is identical to the most recent Data received with Status \_INITIAL,

OK: The new data has been received according to communication medium, the CRC is correct, the Counter is incremented by DeltaCounter (1 < DeltaCounter ≤ MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that some Data in the sequence have been probably lost since the last correct/initial reception, but

communication medium, the CRC is correct, but the Counter Delta is too big (DeltaCounter > MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that too many Data in the sequence have been probably lost since the last correct/initial reception.

medium, but the CRC or Data or part of Data is

Error: The new data has been received according to

Error: The new data has been received according to

this is within the configured tolerance range.

Error: The new data has been received according to

versions, the SW-Cs need an update.

[SWS\_E2E\_00047] (chapter [7.1\)](#page-28-1):

Extension/expansion error(s) occurred. It is the status if bit extension (conversion of shortened I-PDU representation into data elements) is correct. For example, if 12 bits from I-PDU are expanded into 16-bit uint, then the top most 4 bits shall be 0.

The control fields computed by Write1 and Write2 are not equal, i.e.

functionswithin byte 3 of the return value, in addition to the error codes already defined

**E2E Wrapper handle it**

Production E2EPW\_STATUS\_OK 0x0

Production E2EPW\_STATUS\_NONEW

Production E2EPW\_STATUS\_WRONG

Production E2EPW\_STATUS\_SYNC 0x3

Production E2EPW\_STATUS\_INITI

Production E2EPW\_STATUS\_REPEA

Production E2EPW\_STATUS\_OKSOM

Production E2EPW\_STATUS\_WRONG

Integration or production E2EPW\_E\_DESERIALIZ ATION

AUTOSAR CP R20-11

**Related code Value** 

DATA 0x1

CRC 0x2

AL 0x4

TED 0x8

ELOST 0x20

SEQUENCE 0x40

**Related code Value** 

CY 0x5

**[hex]**

0x3

**[hex]**

182 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**[UC\_E2E\_00328]**⌈Redundant wrapper routines shall use separate configuration and

state data structures for each of the redundant channels.⌋(RS\_E2E\_08527)

**[SWS\_E2E\_00314]**⌈The caller of the E2E Wrapper functions *should* handle the

There are two ways how the wrapper is generated. The first way is to have single channel functions Read and Write. The second way is to have redundant functions

Write1, Write2, Read1 and Read2. Typically, the user should use either single channel or

supported by E2E Proteciton wrapper, this means that the optional parameter <instance>

**[UC\_E2E\_00293]**⌈The parameter <instance> of the E2E Protection Wrapper routines shall be present if and only if the calling software component is multiply instantiated. Because in the current release multiple instantiation of software components is not

Because the above may change in future (the support for multiple instances may be introduced), and because of the goal to have the same API as the corresponding API of

To support future protocol and wrapper extensions on one side and the proprietary extensionson the other side, the set of return values are divided (for each byte) into

**[UC\_E2E\_00304]**⌈The return values returned by the E2E Wrapperread/write functions

 For byte 1, 2 and 3 the set of return values ranging from 0x80 to 0xFE (i.e. decimal 128 to 254) is not restricted and shall be used for proprietary implementation specific return values that are not part of AUTOSAR

For byte 1, 2 and 3 the value 0xFF (i.e. decimal 255) represents the invalid

Only a subset of return values out of the set of restricted return values (i.e. 0x00 to 0x7F) is used within AUTOSAR specifications today, the remaining ones are reserved for future

 For byte 1, 2 and 3 the set of return values ranging from 0x00 to 0x7F (i.e. decimal 0 to 127) is restrictedfor usage within AUTOSAR specifications only and shall not be used for proprietary return values that are not part of AUTOSAR specifications.

do caller of E2E shall handle it".⌋(RS\_E2E\_08528)

<span id="page-181-0"></span>functions and does the corresponding error handling.

**12.1.7 E2E Protection Wrapper routines**

shall never be present.⌋(RS\_E2E\_08528)

AUTOSAR use and proprietary use.

shall be used as follows:

specifications.

use by AUTOSAR.

value..⌋(RS\_E2E\_08527)

RTE, the optional parameter <instance> is kept.

redundant function sets.

errors/stati defined in UC\_E2E\_0302 and UC\_E2E\_0303 according to the column "How

In other words, the E2E libary does not define any integration errors for itself, it does not call DEM nor DET. However, the caller of E2E library uses the return values of E2E

183 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

PXXProtect is a NULL pointer

E2EPW\_Write is erroneous, e.g. out of range

E.g. use config1\_<p>\_<o>/state1\_<p>\_<o> for channel 1 and

**12.1.7.1 Single channel wrapper routines and init routines**

uint32 E2EPW\_Write\_<p>\_<o> ( Rte\_Instance <instance>,

[12.1.9.1.](#page-207-0)

**12.1.7.1.1E2EPW\_Write\_<p>\_<o>**

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*(in)* <instance>

*(inout)* <data>

*(out)* None

*Return value* uint32

*Name* E2EPW\_Write\_<p>\_<o>

-- <data>

**[UC\_E2E\_00279]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*[hex]* 0x1b

config2\_<p>\_<o>/state2\_<p>\_<o> for channel 2, as indicated in the code example in

SW-C instance. This parameter is passed to the corresponding Rte\_ Write function, and apart from that the parameter is unused by E2E Protection Wrapper. This means that the wrapper ignores the instance

of SW-C. The name and data type are the same as in the

Data element to be protected and sent. The parameter is inout,

The byte 0 (lowest byte) is the status of Rte\_Write function:

RTE\_E\_COM\_STOPPED - the RTE could not perform the operation because the COM service is currently not available (inter ECU

RTE\_E\_SEG\_FAULT - a segmentation violation is detected in the handed over parameters to the RTE API. No transmission is executed RTE\_E\_OK - data passed to communication service successfully The byte 1 is the status of runtime checks done within E2E Protection

E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of E2EPW\_

E2E\_E\_INTERR - An internal error has occurred in E2EPW\_Write (e.g.

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of

error detected by program flow monitoring, violated invariant or

E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of E2E\_

E2E\_E\_OK - Function E2EPW\_Write completed successfully The byte 2 is the return value of E2E\_PXXProtect function:

because this function invokes E2E\_PXXProtect function, which updates the values of control fields. The name and data type are the same as in

corresponding Rte\_Write function.

the corresponding Rte\_Write function.

communication only)

Wrapper function:

postcondition)

Write is a NULL pointer

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of E2E\_

E2E\_E\_INTERR - An internal error has occurred in E2E\_PXXProtect (e.g. error detected by program flow monitoring, violated invariant or

The byte 3 is a placeholder for future use and takes the following values

E2E\_E\_OK - Function E2E\_PXXProtect completed successfully

Initiates a safe explicit sender-receiver transmission of a safety-related data element with data semantic. It protects data with E2E Library function E2E\_PXXProtect and

PXXProtect is erroneous, e.g. out of range

1. If this communication is inter-ECU and the Data element is not an opaque uint8

3. If this communication is inter-ECU and the Data element is not an opaque uint8

byte array , store the computed CRC/Counter in the data element

See also [Figure 12-12: E2EPW\\_Write sequence diagram](#page-198-1) and [Figure 12-17:](#page-203-0) 

Std\_ReturnType E2EPW\_WriteInit\_<p>\_<o> (

*(in)* <instance> SW-C instance. This parameter is not used (it is ignored).

Type Status of runtime checks:

Rte\_Instance <instance>

byte array, then serialize the data element into the layout identical to the one of the

postcondition)

**[UC\_E2E\_00280]**⌈The function E2EPW\_Write\_<p>\_<o>() shall:

2. Invoke E2E Library function E2E\_PXXProtect()

4. Invoke Rte\_Write\_<p>\_<o>()⌋(RS\_E2E\_08528)

corresponding area in I-PDU

[E2EPW\\_Write activity diagram.](#page-203-0)

**12.1.7.1.2E2EPW\_WriteInit\_<p>\_<o>**

)

*Service Name* E2EPW\_WriteInit\_<p>\_<o>

*Description*

*Available via* E2E.h

⌋(RS\_E2E\_08528)

**[UC\_E2E\_00300]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*[hex]* 0x15

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

E2E\_E\_OK - default case

then it calls the corresponding RTE\_Write function.

184 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

E2E\_E\_INTERR - An internal error has occurred in the function (e.g. error detected by program flow monitoring, violated invariant or

SW-C instance. This parameter is passed to the corresponding Rte\_ Read function, and apart from that the parameter is unused by E2E Protection Wrapper. This means that the wrapper ignores the instance of SW-C. The name and data type are the same as in the corresponding

parameter <data> must remain valid until the function call returns.

RTE\_E\_NEVER\_RECEIVED - No data received since system start or

RTE\_E\_UNCONNECTED - Indicates that the receiver port is not

The byte 0 (lowest byte) is the status of Rte\_Read function:

RTE\_E\_MAX\_AGE\_EXCEEDED - data element outdated

E2E\_E\_OK - Function completed successfully

*Description* The function reinitializes the corresponding data structure after a detected error or

**[UC\_E2E\_00301]**⌈The function E2EPW\_WriteInit\_<p>\_<o>shall initialize the

E2E\_PXXProtectStateType\_<p>\_<o> with the following values:

uint32 E2EPW\_Read\_<p>\_<o> ( Rte\_Instance <instance>,

Rte\_Read function.

partition restart

connected.

postcondition)

at startup.

Counter = 0⌋(RS\_E2E\_08528)

**12.1.7.1.3E2EPW\_Read\_<p>\_<o>**

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*(in)* <instance>

*Name* E2EPW\_Read\_<p>\_<o>

-- <data>

*Available via* E2E.h

⌋(RS\_E2E\_08528)

**[UC\_E2E\_00165]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return* 

*(inout)* None

*value* uint32

*[hex]* 0x1c

185 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

RTE\_E\_OK - data read successfully

*(out)* <data> Parameter to pass back the received data. The pointer to the OUT.

RTE\_E\_INVALID - data element invalid

Specification of SW

- At least one pointer parameter of E2EPW\_

- At least one input parameter of

- extension/expansion error(s)

- At least one pointer parameter of E2E\_

- An internal error has occurred in E2E\_PXXCheck

- At least one input parameter of E2E\_

- Error: the Check function has been

- Error: The data has been received

- Error: The new data has been received

- Error: The new data has been

- OK: The new data has been

- Error: The new data has

- OK: The new data has been received

-bit uint, then the top most 4 bits shall

- An internal error has occurred in E2EPW\_Read (e.g.

The byte 1 is the status of runtime checks done within E2E Protection

error detected by program flow monitoring, violated invariant or

occurred. It is the status if bit extension (conversion of shortened I

The byte 2 is the return value of E2E\_PXXCheck function:

representation into data elements) is correct. For example, if 12 bits

(e.g. error detected by program flow monitoring, violated invariant or

- Function E2E\_PXXCheck completed successfully The byte 3 is the value of E2E\_PXXCheckStatusType Enumeration, representing the result of the verification of the Data in E2E Profile XX,

invoked but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of

according to communication medium, but the CRC or Data or part of Data is incorrect/corrupted. This may be caused by corruption, insertion

according to communication medium, the CRC is correct, but this is the first Data since the receiver's initialization or reinitialization, so the

received according to communication medium, the CRC is correct, but the Counter is identical to the most recent Data received with Status \_

according to communication medium, the CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that no Data

received according to communication medium, the CRC is correct, the Counter is incremented by DeltaCounter (1 < DeltaCounter = MaxDelta Counter) with respect to the most recent Data received with Status \_ INITIAL, \_OK, or \_OKSOMELOST. This means that some Data in the sequence have been probably lost since the last correct/initial reception,

been received according to communication medium, the CRC is correct, but the Counter Delta is too big (DeltaCounter > MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that too many Data in the sequence have

- Function E2EPW\_Read completed successfully

Wrapper function, plus including bit extension checks:

E2EPW\_Read is erroneous, e.g. out of range

E2E\_E\_INPUTERR\_NULL

E2EPW\_E\_DESERIALIZATION

E2E\_E\_INPUTERR\_NULL

E2E\_E\_INTERR

postcondition) E2E\_E\_OK

E2EPW

PXXCheck is a NULL pointer E2E\_E\_INPUTERR\_WRONG

determined by the Check function.

or by addressing faults. E2EPW\_STATUS\_INITIAL

E2EPW\_STATUS\_OK

Counter cannot be verified yet. E2EPW\_STATUS\_REPEATED

INITIAL, \_OK, or \_OKSOMELOST.

E2EPW\_STATUS\_OKSOMELOST

has been lost since the last correct data reception.

but this is within the configured tolerance range E2EPW\_STATUS\_WRONGSEQUENCE

-PDU are expanded into 16

PXXCheck is erroneous, e.g. out of range

\_STATUS\_NONEWDATA

Data have been consequently executed. E2EPW\_STATUS\_WRONGCRC

Read is a NULL pointer E2E\_E\_INPUTERR\_WRONG

E2E\_E\_INTERR

postcondition)

from I

be 0. E2E\_E\_OK

186 of 234 Document ID 428

-C End

AUTOSAR CP R20

:AUTOSAR\_SWS\_E2ELibrary

Communication Protection Library

-to

-PDU

-End

-11

been probably lost since the last correct/initial reception.

Performs a safe explicit read on a sender-receiver safety-related communication data element with data semantics. The function calls the corresponding function RTE\_

check for the counter is not finalized yet.

2. If this communication is inter-ECU and the Data element is not an opaque uint8 byte array, then serialize the data element into the layout identical to the one of

Read, and then checks received data with E2E\_PXXCheck.

See also [Figure 12-13: E2EPW\\_Read sequence diagram](#page-199-0) and [Figure 12-14:](#page-200-0) 

Std\_ReturnType E2EPW\_ReadInit\_<p>\_<o> (

*(in)* <instance> SW-C instance. This parameter is not used (it is ignored).

Status of runtime checks:

Rte\_Instance <instance>

**[UC\_E2E\_00192]**⌈The function E2EPW\_Read\_<p>\_<o>() shall:

*Description*

*Available* 

*via* E2E.h

1. Invoke Rte\_Read\_<p>\_<o>()

[E2EPW\\_Read activity diagram.](#page-200-0)

**12.1.7.1.4E2EPW\_ReadInit\_<p>\_<o>**

)

*Service Name* E2EPW\_ReadInit\_<p>\_<o>

the corresponding area in I-PDU

3. Invoke E2E Library function E2E\_PXXCheck() 4. Do the deserialization check.⌋(RS\_E2E\_08528)

⌋(RS\_E2E\_08528)

**[UC\_E2E\_00296]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*[hex]* 0x16

*(inout)* None

*(out)* None

*Return value* Std\_Return-

Type

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

E2EPW\_STATUS\_SYNC - NOT VALID: The new data has been received after detection of an unexpected behaviour of counter. The data has a correct CRC and a counter within the expected range with respect to the most recent Data received, but the determined continuity

187 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

E2E\_E\_INTERR - An internal error has occurred in the function (e.g. error detected by program flow monitoring, violated invariant or

188 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

the corresponding Rte\_Write function.

corresponding Rte\_Write function.

SW-C instance. This parameter is passed to the corresponding Rte\_ Write function, and apart from that the parameter is unused by E2E Protection Wrapper. This means that the wrapper ignores the instance

of SW-C. The name and data type are the same as in the

Data element to be protected and sent. The parameter is inout,

because this function invokes E2E\_PXXProtect function, which updates the values of control fields. The name and data type are the same as in

postcondition)

**[UC\_E2E\_00297]**⌈The functionE2EPW\_ReadInit\_<p>\_<o>shall initialize the

E2E\_PXXCheckStateType\_<p>\_<o> with the following values:

Status = E2E\_PXXSTATUS\_NONEWDATA

uint32 E2EPW\_Write1\_<p>\_<o> ( Rte\_Instance <instance>,

NoNewOrRepeatedDataCounter = 0 SyncCounter = 0⌋(RS\_E2E\_08528)

**12.1.7.2 Redundant wrapper routines**

**12.1.7.2.1E2EPW\_Write1\_<p>\_<o>**

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*(in)* <instance>

*(inout)* <data>

*(out)* None

*Name* E2EPW\_Write1\_<p>\_<o>

-- <data>

**[UC\_E2E\_00261]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*[hex]* 0x1d

at startup.

LastValidCounter = 0 MaxDeltaCounter = 0 WaitForFirstData = TRUE NewDataAvailable = FALSE

LostData = 0

*Available via* E2E.h

⌋(RS\_E2E\_08528)

E2E\_E\_OK - Function completed successfully

*Description* The function reinitializes the corresponding data structure after a detected error or

The byte 0 (lowest byte) is equal to E2E\_E\_OK (because Rte\_Write is

The byte 1 is the status of runtime checks done within E2E Protection

E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of E2EPW\_

E2E\_E\_INTERR - An internal eror has occurred in E2EPW\_Write (e.g.

E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of E2E\_

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of E2E\_

E2E\_E\_INTERR - An internal error has occurred in E2E\_PXXProtect (e.g. error detected by program flow monitoring, violated invariant or

E2E\_E\_OK - Function E2E\_PXXProtect completed successfully The byte 3 is a placeholder for future use and takes the following

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of

error detected by program flow monitoring, violated invariant or

E2E\_E\_OK - Function E2EPW\_Write completed successfully The byte 2 is the return value of E2E\_PXXProtect function:

E2EPW\_Write is erroneous, e.g. out of range

PXXProtect is erroneous, e.g. out of range

not invoked)

Wrapper function:

postcondition)

postcondition)

values:

corresponding RTE\_Write function.

**[UC\_E2E\_00262]**⌈The function E2EPW\_Write1\_<p>\_<o>() shall:

byte array, store the computed CRC/Counter in the data

the corresponding area in I-PDU.

element.⌋(RS\_E2E\_08528)

**12.1.7.2.2E2EPW\_Write2\_<p>\_<o>**

)

*Name* E2EPW\_Write2\_<p>\_<o>

-- <data>

2. Invoke E2E Library function E2E\_PXXProtect()

See also [Figure 12-18: E2EPW\\_Write1 activity diagram.](#page-204-0)

uint32 E2EPW\_Write2\_<p>\_<o> ( Rte\_Instance <instance>,

Write is a NULL pointer

PXXProtect is a NULL pointer

E2E\_E\_OK - default case

*Description* It protects data with E2E Library function E2E\_PXXProtect. it does not call the

1. If this communication is inter-ECU and the Data element is not an opaque uint8 byte array, then serialize the data element into the layout identical to the one of

3. If this communication is inter-ECU and the Data element is not an opaque uint8

189 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Return value* uint32

*Available via* E2E.h

⌋(RS\_E2E\_08528)

**[UC\_E2E\_00263]**⌈

*Service* 

*Syntax*

SW-C instance. This parameter is passed to the corresponding Rte\_ Write function, and apart from that the parameter is unused by E2E Protection Wrapper. This means that the wrapper ignores the instance

Data element to be protected and sent. The parameter is IN, because this function compares the calculated protection fields from E2EPW\_ Write1 with independently calculated fields from invoking E2E\_ PXXProtect. Nothing is changed in <data> in case of success. The name and data type are the same as in the corresponding Rte\_Write

of SW-C. The name and data type are the same as in the

The byte 0 (lowest byte) is the status of Rte\_Write function:

RTE\_E\_COM\_STOPPED - the RTE could not perform the operation because the COM service is currently not available (inter ECU

RTE\_E\_SEG\_FAULT - a segmentation violation is detected in the handed over parameters to the RTE API. No transmission is executed RTE\_E\_OK - data passed to communication service successfully The byte 1 is the status of runtime Protects done within E2E Protection

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of

error detected by program flow monitoring, violated invariant or

E2E\_E\_OK - Function E2EPW\_Write completed successfully The byte 2 is the return value of E2E\_PXXProtect function:

E2EPW\_Write is erroneous, e.g. out of range

E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of E2EPW\_

E2E\_E\_INTERR - An internal error has occurred in E2EPW\_Write (e.g.

E2EPW\_E\_REDUNDANCY - The control fields computed by Write1 and Write2 are not equal, i.e. status of voting between Write1 and

E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of E2E\_

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of E2E\_

E2E\_E\_INTERR - An internal error has occurred in E2E\_PXXProtect (e.g. error detected by program flow monitoring, violated invariant or

E2E\_E\_OK - Function E2E\_PXXProtect completed successfully The byte 3 is a placeholder for future use and takes the following

corresponding Rte\_Write function.

190 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Description* Initiates a safe explicit sender-receiver transmission of a safety-related data element

with data semantic. It protects data with E2E Library function E2E\_PXXProtect,

PXXProtect is erroneous, e.g. out of range

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* uint32

*(in)*

*[hex]* 0x1e

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

<instance>

<data>

function.

communication only)

Wrapper function:

postcondition)

Write2 failed

postcondition)

values:

Write is a NULL pointer

PXXProtect is a NULL pointer

E2E\_E\_OK - default case

compares the computed control fields with the ones computed by Write1, and then it

1. If this communication is inter-ECU and the Data element is not an opaque uint8 byte array, then serialize the data element into the layout identical to the one of

calls the corresponding RTE\_Write function.

**[UC\_E2E\_00264]**⌈The function E2EPW\_Write2\_<p>\_<o>() shall:

3. Execute voting on control fields between Write1 and Write2

uint8 E2EPW\_WriteInit1\_<p>\_<o> ( Rte\_Instance <instance>

*(in)* <instance> SW-C instance. This parameter is not used (it is ignored).

postcondition)

the corresponding area in I-PDU

**12.1.7.2.3E2EPW\_WriteInit1\_<p>\_<o>**

)

*Service Name* E2EPW\_WriteInit1\_<p>\_<o>

2. Invoke E2E Library function E2E\_PXXProtect()

4. Invoke Rte\_Write\_<p>\_<o>() .⌋(RS\_E2E\_08528)

See also [Figure 12-19: E2EPW\\_Write2 activity diagram.](#page-205-0)

*Available via* E2E.h

⌋(RS\_E2E\_08528)

**[SWS\_E2E\_00318]**⌈

*[hex]* 0x17

*(inout)* None

*(out)* None

*Return value* uint8

*Available via* E2E.h

⌋(RS\_E2E\_08528)

at startup.

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

191 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

*Description* The function reinitializes the corresponding data structure after a detected error or

The byte 0 is the status of runtime checks:

E2E\_E\_OK - Function completed successfully

E2E\_E\_INTERR - An internal error has occurred in the function (e.g. error detected by program flow monitoring, violated invariant or

192 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**[SWS\_E2E\_00322]**⌈The function E2EPW\_WriteInit1\_<p>\_<o> shall initialize the

uint8 E2EPW\_WriteInit2\_<p>\_<o> ( Rte\_Instance <instance>

*(in)* <instance> SW-C instance. This parameter is not used (it is ignored).

postcondition)

The byte 0 is the status of runtime checks:

E2E\_E\_OK - Function completed successfully

*Description* The function reinitializes the corresponding data structure after a detected error or

**[SWS\_E2E\_00323]**⌈The function E2EPW\_WriteInit2\_<p>\_<o> shall initialize the

E2E\_PXXProtectStateType\_<p>\_<o> related to redundant channel 2 with the following

E2E\_E\_INTERR - An internal error has occurred in the function (e.g. error detected by program flow monitoring, violated invariant or

values:

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

Counter = 0.⌋(RS\_E2E\_08528)

*Service Name* E2EPW\_WriteInit2\_<p>\_<o>

**12.1.7.2.4E2EPW\_WriteInit2\_<p>\_<o>**

)

**[SWS\_E2E\_00319]**⌈

*[hex]* 0x18

*(inout)* None

*(out)* None

*Return value* uint8

*Available via* E2E.h

⌋(RS\_E2E\_08528)

**[UC\_E2E\_00265]**⌈

values:

at startup.

Counter = 0.⌋(RS\_E2E\_08528)

**12.1.7.2.5E2EPW\_Read1\_<p>\_<o>**

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

E2E\_PXXProtectStateType\_<p>\_<o> related to redundant channel 1 with the following

SW-C instance. This parameter is passed to the corresponding Rte\_ Read function, and apart from that the parameter is unused by E2E Protection Wrapper. This means that the wrapper ignores the instance of SW-C. The name and data type are the same as in the corresponding

parameter <data> must remain valid until the function call returns.

RTE\_E\_NEVER\_RECEIVED - No data received since system start or

The byte 1 is the status of runtime checks done within E2E Protection

E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of E2EPW\_

E2E\_E\_INTERR - An internal error has occurred in E2EPW\_Read (e.g.

occurred. It is the status if bit extension (conversion of shortened I-PDU representation into data elements) is correct. For example, if 12 bits from I-PDU are expanded into 16-bit uint, then the top most 4 bits shall

RTE\_E\_UNCONNECTED - Indicates that the receiver port is not

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of

error detected by program flow monitoring, violated invariant or

E2EPW\_E\_DESERIALIZATION - extension/expansion error(s)

E2E\_E\_OK - Function E2EPW\_Read completed successfully The byte 2 is the return value of E2E\_PXXCheck function:

E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of E2E\_

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of E2E\_

E2E\_E\_INTERR - An internal error has occurred in E2E\_PXXCheck (e.g. error detected by program flow monitoring, violated invariant or

E2E\_E\_OK - Function E2E\_PXXCheck completed successfully The byte 3 is the value of E2E\_PXXCheckStatusType Enumeration, representing the result of the verification of the Data in E2E Profile XX,

The byte 0 (lowest byte) is the status of Rte\_Read function:

RTE\_E\_MAX\_AGE\_EXCEEDED - data element outdated

193 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

PXXCheck is erroneous, e.g. out of range

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return* 

*value* uint32

*(inout)* None

*[hex]* 0x1f

*Name* E2EPW\_Read1\_<p>\_<o>

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*(in)* <instance>

-- <data>

uint32 E2EPW\_Read1\_<p>\_<o> ( Rte\_Instance <instance>,

Rte\_Read function.

partition restart

Wrapper function:

postcondition)

postcondition)

be 0.

Read is a NULL pointer

PXXCheck is a NULL pointer

connected.

*(out)* <data> Parameter to pass back the received data. The pointer to the OUT.

RTE\_E\_INVALID - data element invalid

RTE\_E\_OK - data read successfully

E2EPW\_Read is erroneous, e.g. out of range

194 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

2. If this communication is inter-ECU and the Data element is not an opaque uint8 byte array, then serialize the data element into the layout identical to the one of

determined by the Check function.

or by addressing faults.

Counter cannot be verified yet.

INITIAL, \_OK, or \_OKSOMELOST.

Data have been consequently executed.

E2EPW\_STATUS\_NONEWDATA - Error: the Check function has been invoked but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of

E2EPW\_STATUS\_WRONGCRC - Error: The data has been received according to communication medium, but the CRC or Data or part of Data is incorrect/corrupted. This may be caused by corruption, insertion

E2EPW\_STATUS\_INITIAL - Error: The new data has been received according to communication medium, the CRC is correct, but this is the first Data since the receiver's initialization or reinitialization, so the

E2EPW\_STATUS\_REPEATED - Error: The new data has been received according to communication medium, the CRC is correct, but the Counter is identical to the most recent Data received with Status \_

E2EPW\_STATUS\_OK - OK: The new data has been received

E2EPW\_STATUS\_OKSOMELOST - OK: The new data has been received according to communication medium, the CRC is correct, the Counter is incremented by DeltaCounter (1 < DeltaCounter = MaxDelta Counter) with respect to the most recent Data received with Status \_ INITIAL, \_OK, or \_OKSOMELOST. This means that some Data in the sequence have been probably lost since the last correct/initial reception,

E2EPW\_STATUS\_WRONGSEQUENCE - Error: The new data has been received according to communication medium, the CRC is correct, but the Counter Delta is too big (DeltaCounter > MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that too many Data in the sequence have

E2EPW\_STATUS\_SYNC - NOT VALID: The new data has been received after detection of an unexpected behaviour of counter. The data has a correct CRC and a counter within the expected range with respect to the most recent Data received, but the determined continuity

has been lost since the last correct data reception.

but this is within the configured tolerance range.

check for the counter is not finalized yet.

Read, and then checks received data with E2E\_PXXCheck.

**[UC\_E2E\_00266]**⌈The function E2EPW\_Read1\_<p>\_<o>() shall:

*Description*

*Available* 

*via* E2E.h

1. Invoke Rte\_Read\_<p>\_<o>()

the corresponding area in I-PDU.

3. Invoke E2E Library function E2E\_PXXCheck() 4. Do the deserialization check.⌋(RS\_E2E\_08528)

⌋(RS\_E2E\_08528)

been probably lost since the last correct/initial reception

Performs a safe explicit read on a sender-receiver safety-related communication data element with data semantics. The function calls the corresponding function RTE\_

according to communication medium, the CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that no Data

195 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

PXXCheck is a NULL pointer

SW-C instance. This parameter is passed to the corresponding Rte\_ Read function, and apart from that the parameter is unused by E2E Protection Wrapper. This means that the wrapper ignores the instance of SW-C. The name and data type are the same as in the corresponding

The received data to be checked. The parameter is IN, because this function re-performs the checks on the already received data (by E2EPW\_Read1\_<p>\_<o>). Nothing is changed in <data>. The pointer to the IN parameter <data> must remain valid until the function call

The byte 0 (lowest byte) equal to RTE\_E\_OK (because Rte\_Read is not

The byte 1 is the status of runtime checks done within E2E Protection

E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of E2EPW\_

E2E\_E\_INTERR - An internal error has occurred in E2EPW\_Read (e.g.

occurred. It is the status if bit extension (conversion of shortened I-PDU representation into data elements) is correct. For example, if 12 bits from I-PDU are expanded into 16-bit uint, then the top most 4 bits shall

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of

error detected by program flow monitoring, violated invariant or

E2EPW\_E\_DESERIALIZATION - extension/expansion error(s)

E2E\_E\_OK - Function E2EPW\_Read completed successfully The byte 2 is the return value of E2E\_PXXCheck function:

E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of E2E\_

E2EPW\_Read is erroneous, e.g. out of range

See also [Figure 12-15: E2EPW\\_Read1 activity diagram.](#page-201-0)

uint32 E2EPW\_Read2\_<p>\_<o> ( Rte\_Instance <instance>,

Rte\_Read function.

returns.

invoked)

Wrapper function:

postcondition)

be 0.

Read is a NULL pointer

**12.1.7.2.6E2EPW\_Read2\_<p>\_<o>**

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

<instance>

<data>

*Name* E2EPW\_Read2\_<p>\_<o>

-- <data>

**[UC\_E2E\_00267]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return* 

*(inout)* None

*(out)* None

*value* uint32

*(in)*

*[hex]* 0x20

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of E2E\_

E2E\_E\_INTERR - An internal error has occurred in E2E\_PXXCheck (e.g. error detected by program flow monitoring, violated invariant or

E2EPW\_STATUS\_NONEWDATA - Error: the Check function has been invoked but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of

E2EPW\_STATUS\_WRONGCRC - Error: The data has been received according to communication medium, but the CRC or Data or part of Data is incorrect/corrupted. This may be caused by corruption, insertion

E2EPW\_STATUS\_INITIAL - Error: The new data has been received according to communication medium, the CRC is correct, but this is the first Data since the receiver's initialization or reinitialization, so the

E2EPW\_STATUS\_REPEATED - Error: The new data has been received according to communication medium, the CRC is correct, but the Counter is identical to the most recent Data received with Status \_

E2EPW\_STATUS\_OK - OK: The new data has been received

E2EPW\_STATUS\_OKSOMELOST - OK: The new data has been received according to communication medium, the CRC is correct, the Counter is incremented by DeltaCounter (1 < DeltaCounter = MaxDelta Counter) with respect to the most recent Data received with Status \_ INITIAL, \_OK, or \_OKSOMELOST. This means that some Data in the sequence have been probably lost since the last correct/initial reception,

E2EPW\_STATUS\_WRONGSEQUENCE - Error: The new data has been received according to communication medium, the CRC is correct, but the Counter Delta is too big (DeltaCounter > MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that too many Data in the sequence have

E2EPW\_STATUS\_SYNC - NOT VALID: The new data has been received after detection of an unexpected behaviour of counter. The data has a correct CRC and a counter within the expected range with respect to the most recent Data received, but the determined continuity

has been lost since the last correct data reception.

but this is within the configured tolerance range.

been probably lost since the last correct/initial reception

according to communication medium, the CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that no Data

E2E\_E\_OK - Function E2E\_PXXCheck completed successfully The byte 3 is the value of E2E\_PXXCheckStatusType Enumeration, representing the result of the verification of the Data in E2E Profile XX,

PXXCheck is erroneous, e.g. out of range

determined by the Check function.

or by addressing faults.

Counter cannot be verified yet.

INITIAL, \_OK, or \_OKSOMELOST.

Data have been consequently executed.

postcondition)

196 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

check for the counter is not finalized yet.

*Description* The function re-checks the data received with corresponding function Read1 by

means of execution of E2E\_PXXCheck.

**[UC\_E2E\_00268]**⌈The function E2EPW\_Read2\_<p>\_<o>() shall:

*Available* 

*via* E2E.h

⌋(RS\_E2E\_08528)

197 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

1. If this communication is inter-ECU and the Data element is not an opaque uint8 byte array, then serialize the data element into the layout identical to the one of

the corresponding area in I-PDU.

**12.1.7.2.7E2EPW\_ReadInit1\_<p>\_<o>**

)

*Service Name* E2EPW\_ReadInit1\_<p>\_<o>

**[SWS\_E2E\_00320]**⌈

*[hex]* 0x19

*(inout)* None

*(out)* None

*Return value* uint8

*Available via* E2E.h

⌋(RS\_E2E\_08528)

values:

at startup.

LastValidCounter = 0 MaxDeltaCounter = 0 WaitForFirstData = TRUE NewDataAvailable = FALSE

Status = E2E\_PXXSTATUS\_NONEWDATA

LostData = 0

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

2. Invoke E2E Library function E2E\_PXXCheck() 3. Do the deserialization check.⌋(RS\_E2E\_08528)

<span id="page-196-0"></span>See also [Figure 12-16: E2EPW\\_Read2 activity diagram.](#page-202-0)

uint8 E2EPW\_ReadInit1\_<p>\_<o> ( Rte\_Instance <instance>

*(in)* <instance> SW-C instance. This parameter is not used (it is ignored).

postcondition)

The byte 0 is the status of runtime checks:

E2E\_E\_OK - Function completed successfully

*Description* The function reinitializes the corresponding data structure after a detected error or

**[SWS\_E2E\_00324]**⌈The function E2EPW\_ReadInit1\_<p>\_<o> shall initialize the

E2E\_PXXCheckStateType\_<p>\_<o> related to redundant channel 1 with the following

E2E\_E\_INTERR - An internal error has occurred in the function (e.g. error detected by program flow monitoring, violated invariant or

198 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

NoNewOrRepeatedDataCounter = 0 SyncCounter = 0.⌋(RS\_E2E\_08528)

**12.1.7.2.8E2EPW\_ReadInit2\_<p>\_<o>**

)

*Service Name* E2EPW\_ReadInit2\_<p>\_<o>

uint8 E2EPW\_ReadInit2\_<p>\_<o> ( Rte\_Instance <instance>

*(in)* <instance> SW-C instance. This parameter is not used (it is ignored).

postcondition)

The byte 0 is the status of runtime checks:

E2E\_E\_OK - Function completed successfully

*Description* The function reinitializes the corresponding data structure after a detected error or

**[SWS\_E2E\_00325]**⌈The function E2EPW\_ReadInit2\_<p>\_<o> shall initialize the

E2E\_PXXCheckStateType\_<p>\_<o> related to redundant channel 2 with the following

E2E\_E\_INTERR - An internal error has occurred in the function (e.g. error detected by program flow monitoring, violated invariant or

**[SWS\_E2E\_00321]**⌈

*[hex]* 0x1a

*(inout)* None

*(out)* None

*Return value* uint8

*Available via* E2E.h

⌋(RS\_E2E\_08528)

values:

at startup.

LastValidCounter = 0 MaxDeltaCounter = 0 WaitForFirstData = TRUE NewDataAvailable = FALSE

Status = E2E\_PXXSTATUS\_NONEWDATA

NoNewOrRepeatedDataCounter = 0 SyncCounter = 0.⌋(RS\_E2E\_08528)

LostData = 0

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

> SWC interface wrapper converts the complex data element into an array which is identical to corresponding signal group mapped to an I-PDU. Bits unused between signals in the signal group in the I-PDU are filled with either 0 or 1. The array has the size of the signal group in the I-PDU. Note that what is outside the signal group (before and after

signal group) is not included.

Invoke CRC Library multiple times to calculate CRC of Data and DataID: crc

update State->Counter write State->Counter to Data

write CRC to Data

<span id="page-198-1"></span>199 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**Figure 12-12: E2EPW\_Write sequence diagram**

<span id="page-198-0"></span>**12.1.8 E2EPW Routines Diagrams**

Step S0: Application writes some values in each primitive element speed and accel of the complex data element AppDataEl. AppDataEl also contains primitive elements crc for CRC and counter for Counter, used for End-to-End Communication

Step S1: SWC invokes E2EPWrite\_ <p>\_<o>(..) instead of RTE\_Write\_ <p>\_<o>(..), using the same parameters.

> Step S8: Return value is returned to SWC. The value is composed of the return values of E2E\_P01Protect (..) and Rte\_Write (..).

Protection.

**12.1.8.1 Sequence Diagrams – Read and Write**

Sender SWC

AppDataEl.speed = 250

AppDataEl.accel = 1

Step S3: SWC interface wrapper calls E2E\_PXXProtect function, passing the data element configuration, state and serialized representation of the data element.

Step S2: Serialize AppDataEl.

Step S5: Write protection information back to data element (CRC, Counter; DataIdNibble, if applicable).

Step S6: E2EPW calls RTE function to send the data element.

Step S7: E2EPW creates the return value and returns.

ret

Sender SWC application Sender SWC RTE E2E Library

Protection Wrapper

E2EPW\_Write\_<p>\_<o>(&AppDataEl)

Interface

Step S4: E2E library executes protection, updates State and

[retE2EProtect is E\_OK]:RTE\_Write\_<p>\_<o>(&AppDataEl)

retE2EProtect and retRteWrite are written to ret

retE2EProtect Write protection information back to data element.

AppDataEl.

retRteWrite

Evaluate E2EPW\_Write\_Status and handle errors

Sender E2E CRC Library

E2E\_PXXProtect(&Config, &State, &Data)

Serialize data element to I-PDU replica array(&AppDataEl, &Data)

> Check CRC, Counter, NewDataAvailable

Invoke CRC Library multiple times to calculate CRC of Data and DataID: crc

E2E\_PXXCheck(&Config, &State, &Data)

update State

<span id="page-199-0"></span>200 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**Figure 12-13: E2EPW\_Read sequence diagram**

Receiver E2E

E2EPW\_Read\_<p>\_<o>(&dataEl)

Step R2: E2EPW invokes RTE Read interface, getting the most current received data element.

Step R3: NewDataAvailable is set to TRUE if Rte\_Read returned with no

Step R4: Serialize data element to I-PDU representation.

Step R5: Call E2E\_PXXCheck (..)

executes checks.

Step R6: E2E library computes CRC,

Step R7: Perform Deserialization

Step R8: Combine return and status values

ret

Check return value

check.

error.

Step R1: SWC invokes E2EPW\_Read\_ <p>\_<o>(..) instead of RTE\_Read\_ <p>\_<o>(..), using the same parameters.

Step R9: Decide if DataEl can be used or if a fault reaction must be

triggered.

Receiver SWC application Receiver SWC E2E Library

Protection Wrapper

RTE Interface

retRteRead

ret = combination of (return) values Rte\_Read\_<p>\_<o> (..), E2E\_PXXCheck (..), State->Status, deserialization valid

Verify that deserialization by COM was correctly done (sign extension/value ranges): bool

retE2ECheck

Receiver E2E CRC Library

Serialize data element to I-PDU replica array(&AppDataEl, &Data)

Rte\_Read\_<port>\_<data>(&DataEl)

State->NewDataAvailable = (retRteRead == RTE\_E\_OK) ? TRUE : FALSE

<span id="page-200-0"></span>201 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

return ret

ret = ( (retRteRead) | (retE2ECheck<<8) | (plausibilityChecks<<16) | (State->Status<<24) )

WriteVariable

plausibilityChecks = E2EPW\_E\_DESERIALIZATION

WriteVariable

**Figure 12-14: E2EPW\_Read activity diagram**

**12.1.8.2 Activity Diagrams – E2EPW Read, Read1 and Read2**

retRteRead = RTE\_E\_OK; plausibilityChecks = E2E\_E\_OK; retE2ECheck = E2E\_E\_OK;

[TRUE] [FALSE]

E2EPW\_Read\_<p>\_<o> (AppDataEl)

WriteVariable

AppDataEl == NULL

State->NewDataAvailable = TRUE

WriteVariable

plausibilityChecks = E2E\_E\_INPUTERR\_NULL

WriteVariable

rteRead = Rte\_Read\_<p>\_<o> (AppDataEl) (::)

> Check deserialization of AppDataEl

[TRUE]

[TRUE]

retRteRead == RTE\_E\_OK

WriteVariable

[FALSE]

Deserialization invalid?

[FALSE]

State->NewDataAvailable = FALSE

SerializeAppDataEl to IPDU representation Data if AppDataEl is complex data element; else it is a byte array, copy it to Data.

> retE2ECheck = E2E\_PXXCheck (Config, State, Data) (::)

<span id="page-201-0"></span>202 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

return ret

ret = ( (retRteRead) | (retE2ECheck<<8) | (plausibilityChecks<<16) | (State1->Status<<24) )

WriteVariable

plausibilityChecks = E2EPW\_E\_DESERIALIZATION

WriteVariable

AppDataEl == NULL

[FALSE]

State->NewDataAvailable = TRUE

WriteVariable

plausibilityChecks = E2E\_E\_INPUTERR\_NULL

WriteVariable

rteRead = Rte\_Read\_<p>\_<o> (AppDataEl) (::)

[TRUE]

[TRUE]

Check deserialization of AppDataEl

retRteRead == RTE\_E\_OK

WriteVariable

[FALSE]

Deserialization invalid?

[FALSE]

State->NewDataAvailable = FALSE

SerializeAppDataEl to IPDU representation Data if AppDataEl is complex data element; else it is a byte array, copy it to Data.

> retE2ECheck = E2E\_PXXCheck (Config1, State1, Data) (::)

E2EPW\_Read1\_<p>\_<o> (AppDataEl)

retRteRead = RTE\_E\_OK; plausibilityChecks = E2E\_E\_OK; retE2ECheck = E2E\_E\_OK;

WriteVariable

[TRUE]

**Figure 12-15: E2EPW\_Read1 activity diagram**

SerializeAppDataEl to IPDU representation Data if AppDataEl is complex data element; else it is a byte array, copy it to Data.

> retE2ECheck = E2E\_PXXCheck (Config2, State2, Data) (::)

203 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

<span id="page-202-0"></span>**Figure 12-16: E2EPW\_Read2 activity diagram**

return ret

ret = ( (retRteRead) | (retE2ECheck<<8) | (plausibilityChecks<<16) | (State2->Status<<24) )

WriteVariable

plausibilityChecks = E2EPW\_E\_DESERIALIZATION

WriteVariable

plausibilityChecks = E2E\_E\_INPUTERR\_NULL

WriteVariable

AppDataEl == NULL

[FALSE]

Check deserialization of AppDataEl

State2->NewDataAvailable = TRUE

WriteVariable

[TRUE]

Deserialization invalid?

[FALSE]

E2EPW\_Read2\_<p>\_<o> (AppDataEl)

retRteRead = RTE\_E\_OK; plausibilityChecks = E2E\_E\_OK; retE2ECheck = E2E\_E\_OK;

WriteVariable

[TRUE]

<span id="page-203-0"></span>204 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**Figure 12-17: E2EPW\_Write activity diagram**

ret = retRteWrite | (retE2EProtect<<8) | (plausibilityChecks<<16)

return ret

WriteVariable

**12.1.8.3 Activity Diagrams – E2EPW Write, Write1 and Write2**

E2EPW\_Write\_<p>\_<o> (AppDataEl)

WriteVariable

[TRUE]

plausibilityChecks = E2E\_E\_INPUTERR\_NULL

WriteVariable

retRteWrite = RTE\_E\_OK; retE2EProtect = E2E\_E\_OK; plausibilityChecks = E2E\_E\_OK;

AppDataEl == NULL

SerializeAppDataEl to IPDU representation Data if AppDataEl is complex data element; else it is a byte array, copy it to Data.

[FALSE]

retE2EProtect = E2E\_PXXProtect (Config, State, Data) (::)

> Write back CRC and Counter from Data to AppDataEl

[FALSE]

[TRUE]

retE2EProtect == E2E\_E\_OK

retRteWrite = Rte\_Write\_<p>\_<o> (AppDataEl) (::)

205 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

<span id="page-204-0"></span>**Figure 12-18: E2EPW\_Write1 activity diagram**

ret = retRteWrite | (retE2EProtect<<8) | (plausibilityChecks<<16)

return ret

WriteVariable

E2EPW\_Write1\_<p>\_<o> (AppDataEl)

retRteWrite = RTE\_E\_OK; retE2EProtect = E2E\_E\_OK; plausibilityChecks = E2E\_E\_OK;

AppDataEl == NULL

SerializeAppDataEl to IPDU representation Data if AppDataEl is complex data element; else it is a byte array, copy it to Data.

[FALSE]

retE2EProtect = E2E\_PXXProtect (Config1, State1, Data) (::)

[FALSE]

Write back CRC and Counter from Data to AppDataEl

[TRUE]

retE2EProtect == E2E\_E\_OK

WriteVariable

[TRUE]

plausibilityChecks = E2E\_E\_INPUTERR\_NULL

WriteVariable

retRteWrite = Rte\_Write\_<p>\_<o> (AppDataEl) (::)

Crc and Counter value in Data equal CRC and Counter value in data element

retE2EProtect == E2E\_E\_OK

<span id="page-205-0"></span>206 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**Figure 12-19: E2EPW\_Write2 activity diagram**

plausibilitychecks = E2EPW\_E\_REDUNDANCY

[FALSE]

ret = retRteWrite | (retE2EProtect<<8) | (plausibilityChecks<<16)

return ret

WriteVariable

E2EPW\_Write2\_<p>\_<o>

WriteVariable

[TRUE]

retRteWrite = RTE\_E\_OK; retE2EProtect = E2E\_E\_OK; plausibilityChecks = E2E\_E\_OK;

AppDataEl == NULL

SerializeAppDataEl to IPDU representation Data if AppDataEl is complex data element; else it is a byte array, copy it to Data.

[FALSE]

retE2EProtect = E2E\_PXXProtect (Config2, State2, Data) (::)

[TRUE]

[TRUE] [FALSE]

(AppDataEl)

plausibilityChecks = E2E\_E\_INPUTERR\_NULL

WriteVariable

207 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

There are no configuration options in AUTOSAR templates to select which wrapper shall

E2EPW\_Write2, E2EPW\_Read1, E2EPW\_Read2.

be generated. Either redundant or single channel functions should be generated

To enable proper memory mapping by the AUTOSAR memmap methodology and to enable the use of init functions, function-static and function-constant variables cannot be used and must be defined on module level. To avoid name clashes, they shall be

1. For functions E2EPW\_Write\_<p>\_<o> and E2EPW\_Read\_<p>\_<o>: with

2. For functions E2EPW\_Write1\_<p>\_<o> and E2EPW\_Read1\_<p>\_<o>: with

3. For functions E2EPW\_Write2\_<p>\_<o> and E2EPW\_Read2\_<p>\_<o>: with

suffix "\_<p>\_<o>" (e.g. variable\_<p>\_<o> instead of variable)

suffix "1\_<p>\_<o>" (e.g. variable \_<p>\_<o> instead of variable)

suffix "2\_<p>\_<o>" (e.g. variable \_<p>\_<o> instead of variable)

The below code example illustrates the possible implementation of E2E Protection wrapper. The example shows Profile 1, but this is applicable also for Profile 2.

**Note:** The below code is only pseudocode to provide a better understanding of the intention of the functionality and does not claim to be correct or to be a reference

protection, where the wrapper to protect the data on behalf of theapplication.

The code example shows the single channel and redundant wrapper. The single channel wrapper is the simplest way to keep the application logic of SW-C independent from data

a. For each Rte\_Write\* function, there are corresponding E2EPW\_Write1\*

b. For each Rte\_Read\* function, there are corresponding E2EPW\_Read1\*

a. The functions E2EPW\_Write1\* and E2EPW\_Write2\* on the sender side and E2EPW\_Read1\* and E2EPW\_Write2\* are executed one after each

a. All data used by the redundant wrapper, apart from application data

b. The application data element is instantiated by Rte one time only. To

mitigate faults, is written/read by application at each call of E2EPW\_Write1,

The redundant wrapper requires that it is invoked twice by application, but it has the

In the code example, the suffix is formatted like this: **\_***<p>***\_***<o>*

This is to emphasize that <p> and <o> are placeholders.

and E2EPW\_Write2\* functions

and E2EPW\_Read2\* functions

element, is redundant

<span id="page-206-0"></span>**12.1.9 Code Example**

The suffixes used shall be:

**Important:**

suffixed.

implementation.

following additional features: 1. Code redundancy:

2. Time diversity:

other. 3. Data redundancy:

208 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**Std\_ReturnType E2EPW\_WriteInit\_***<p>***\_***<o>***(Rte\_Instance Instance) {**

(generating both single channel and redundant wrapper calls for the same SW-Cs would signify generation of dead code). The choice which wrapper is generated may be a global option in the wrapper generator. Alternatively, a wrapper may be able to generated either

On the sender side, the two functions Write1 and Write2 compute (create) the values for the control fields (which are CRC and counter for Profiles 1 and 2). Because two different outputs (one from Write1 and one from Write2) are generated, they are compared by

On the receiver side however, there is no creation of control fields. Instead, they are double-checked (once by Read1 and once by Read2). Therefore, it is checked if both Read1 and Read2 functions agree on the check results (e.g. if both Read1 and Read2 report that the CRC is correct). This voting is done by comparing byte 2 of return values

<span id="page-207-0"></span>of Read1 and Read2 (and is executed by application (no by the wrapper).

**12.1.9.1.1 Sender– E2EPW\_WriteInit, E2EPW\_WriteInit1 and E2EPW\_WriteInit2**

**E2EPW\_WriteInit2\_***<p>***\_***<o>***()** as well as definition of the module-static configuration and state data structures.*<DataLength / 8>* is the dataLength configuration value divided by 8 (to represent the length in bytes). The example configuration values are random, but

This chapter presents an example implementation of functions

**static const E2E\_P01ConfigType Config\_***<p>***\_***<o>* **=** 

**static E2E\_P01ProtectStateType State\_***<p>***\_***<o>* **=** 

**static uint8 Data\_***<p>***\_***<o>***[***<DataLength / 8>***]***;*

**E2EPW\_WriteInit\_***<p>***\_***<o>***()**,**E2EPW\_WriteInit1\_***<p>***\_***<o>***()**and

single-channel or redundant wrapper only.

Write2 before sending them through RTE.

**12.1.9.1 Code Example – Sender SW-C**

**{ 8, /\* CounterOffset \*/ 0, /\* CRCOffset \*/ 0x12, /\* DataID \*/**

**64, /\* DataLength \*/**

**{ 0 /\* Counter \*/**

**return E2E\_E\_OK;**

 **12, /\* DataIDNibbleOffset \*/ E2E\_P01\_DATAID\_BOTH, /\* DataIDMode \*/**

 **1, /\* MaxDeltaCounterInit \*/ 3, /\* MaxNoNewOrRepeatedData \*/**

 **2, /\* SyncCounterInit \*/**

**/\* byte array for call of E2Elib \*/**

 **State\_***<p>***\_***<o>.Counter* **= 0;**

**Write/Read symmetry**

valid values.

 **};**

 **};**

**}**

209 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**/\* byte array for call of E2Elib – only one is needed for redundant** 

**Std\_ReturnType E2EPW\_WriteInit1\_***<p>***\_***<o>***(Rte\_Instance Instance) {**

**Std\_ReturnType E2EPW\_WriteInit2\_***<p>***\_***<o>***(Rte\_Instance Instance) {**

For redundant wrapper:

**64, /\* DataLength \*/**

**{ 0 /\* Counter \*/**

 **};**

 **};**

 **};**

 **};**

**}**

**}**

**wrapper \*/**

**{ 8, /\* CounterOffset \*/ 0, /\* CRCOffset \*/ 0x12, /\* DataID \*/**

 **12, /\* DataIDNibbleOffset \*/ E2E\_P01\_DATAID\_BOTH, /\* DataIDMode \*/**

 **1, /\* MaxDeltaCounterInit \*/ 3, /\* MaxNoNewOrRepeatedData \*/**

 **2, /\* SyncCounterInit \*/**

**{ 8, /\* CounterOffset \*/ 0, /\* CRCOffset \*/ 0x12, /\* DataID \*/**

**64, /\* DataLength \*/**

**{ 0 /\* Counter \*/**

**return E2E\_E\_OK;**

**return E2E\_E\_OK;**

 **12, /\* DataIDNibbleOffset \*/ E2E\_P01\_DATAID\_BOTH, /\* DataIDMode \*/**

 **1, /\* MaxDeltaCounterInit \*/ 3, /\* MaxNoNewOrRepeatedData \*/**

 **2, /\* SyncCounterInit \*/**

 **State1\_***<p>***\_***<o>.Counter* **= 0;**

 **State2\_***<p>***\_***<o>.Counter* **= 0;**

**static const E2E\_P01ConfigType Config1\_***<p>***\_***<o>* **=** 

**static E2E\_P01ProtectStateType State1\_***<p>***\_***<o>* **=**

**static const E2E\_P01ConfigType Config2\_***<p>***\_***<o>* **=** 

**static E2E\_P01ProtectStateType State2\_***<p>***\_***<o>* **=**

**static uint8 Data\_***<p>***\_***<o>***[***<DataLength \* 8>***]***;*

**12.1.9.1.2Sender –E2EPW\_Write and E2EPW\_Write1**

210 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

This chapter presents an example implementation of functions **E2EPW\_Write\_<p>\_<o>()**

Generation/Initialization: RTE generates a complex data element (case A) or an opaque

The RTE Generator generates the complex data element. The complex data element has additional two data elements crc and counter, which are unused by SW-C application

**uint8 crc; /\* additional data el, unused by SW-C \*/ uint8 counter; /\* additional data el, unused by SW-C \*/ uint8 dataIDHighByteNibble; /\* for nibble configuration of** 

 **E2E profile 1 only \*/ uint16 speed; /\* 16-bit, but 12 bits used in I-PDU\*/**

**uint8 accel; /\* 8-bit number, 4 bits used \*/**

and **E2EPW\_Write1\_<p>\_<o>()**.

Case A (complex data type):

uint8 array (Case B).

**typedef struct {**

**} DataType;**

Case B (array):

*12.1.9.1.2.2 Step S0*

Case B (array):

Case A (complex data type)

**AppDataEl [3] |= 0xF0; AppDataEl [4] = 0xFF;**

*12.1.9.1.2.3 Step S1*

**...**

*12.1.9.1.2.1 Generation / Initialization*

part, but only by the E2E Protection Wrapper.

**static DataType AppDataElVal;**

**static uint8 AppDataEl[8];**

**static DataType \*AppDataEl = &AppDataElVal;**

The RTE Generator generates an opaque uint8 array.

**AppDataEl [1] = (U8\_G\_EARTH & 0x0F) << 4; AppDataEl [2] = (uint8) (U16\_V\_MAX& 0x00FF); AppDataEl [3] = (uint8) (U16\_V\_MAX) >> 8;**

Step S1: Application calls E2E Protection Wrapper.

Step S0: Application writes the values in a complex data type:

**AppDataEl->speed = U16\_V\_MAX; /\*16-bit number, 12 bits used \*/ AppDataEl->accel = U8\_G\_EARTH; /\* 8-bit number, 4 bits used \*/**

211 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**/\* Data[4] is unused but transmitted, so it is explicitly set** 

**/\* high nibble of high byte of Data[3] is unused, so it is set with 1s** 

**/\* single channel - Write \*/**

**/\* redundant – Write1 \*/**

Case A (complex data type):

**if (AppDataEl == NULL) {**

**Data\_***<p>***\_***<o>***[0] = 0;**

**on each unused bit \*/ Data\_***<p>***\_***<o>***[3] |= 0xF0;**

<span id="page-210-0"></span>*12.1.9.1.2.4 Step S2*

**...**

**}**

The redundant step is identical, apart from "1" suffix:

**uint32 wrapperRet = E2EPW\_Write\_<p>\_<o>(Instance, AppDataEl);**

**uint32 wrapperRet1 = E2EPW\_Write1\_<p>\_<o>(Instance, AppDataEl);**

checks for wrong parameters from SW-C and it creates a data copy:

unusedBitPattern of ISignalIPdu; To get '1'-s, unusedBitPattern is 0xFF).

representation of only one signal group mapped to the I-PDU.

**Std\_ReturnType plausibilityChecks = E2E\_E\_OK;**

**/\* example of possible plausibility checks \*/**

**return (E2E\_E\_INPUTERR\_NULL<< 8);**

**unusedBitPattern in system template. \*/**

**/\* in speed, only 8+4 bits are used. low byte of speed goes to Data[2].\*/**

**/\* in accel, only 4 bits are used, they go** 

 **To high nibble of Data[1], next to Counter. \*/ Data\_***<p>***\_***<o>***[1] = (AppDataEl->accel & 0x0F) << 4;**

**Data\_***<p>***\_***<o>***[2] = (AppDataEl->speed & 0x00FF);**

**/\* low nibble of high byte goes to Data[3] \*/**

**Data\_***<p>***\_***<o>***[3] = (AppDataEl->speed & 0x0F00) >> 8;**

Step S2: The E2E Wrapper (**E2EPW\_Write\_<p>\_<o>, E2EPW\_Write1\_<p>\_<o>()**)

TheE2E Protection Wrapper (**E2EPW\_Write\_<p>\_<o>, E2EPW\_Write1\_<p>\_<o>()**)

in the I-PDU. It fills in unused bits with a predefined pattern, e.g. '1'-s (as defined in

by means of the wrapper. This means that the **Data\_***<p>***\_***<o>* array contains the

**/\* Data has the same layout as serialized signal group in I-PDU.**

 **Initialize all bytes of Data[] with the unused bit pattern (called** 

serializes the data to the layout identical with the layout of the corresponding signal group

Note that there can be several signal groups in an I-PDU, each protected or not with E2E

212 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

TheE2E Protection Wrapper (**E2EPW\_Write\_<p>\_<o>, E2EPW\_Write1\_<p>\_<o>()**)

accel speed 0xF0 0xFF

Step S3: E2E Protection Wrapper (**E2EPW\_Write\_***<p>***\_***<o>***, E2EPW\_Write1\_***<p>***\_***<o>***()**)

**Std\_ReturnType retE2EProtect = E2E\_P01Protect(&Config\_***<p>***\_***<o>***,** 

**Std\_ReturnType retE2EProtect = E2E\_P01Protect(&Config1\_***<p>***\_***<o>***,** 

Step S5: E2E executes protection, updates State and AppDataEl.

 **to 0xFF\*/**

**} DataEl;**

**typedef struct {**

Case B (array):

**if (AppDataEl == NULL) {**

*12.1.9.1.2.5 Step S3*

**...**

**}**

**Data\_***<p>***\_***<o>***[4] = 0xFF;**

The above example is illustrated by the figure below:

**Uint8 crc;** /\* additional data el, unused by SW-C \*/ **Uint8 counter;** /\* additional data el, unused by SW-C \*/ **Uint16 speed;** /\* 16-bit, but 12 bits used in I-PDU\*/ **Uint8 accel;** /\* 16-bit, but 12 bits used in I-PDU\*/

**Figure 12-20: Mapping of Data elements into I-PDU**

simply casts the data element to the array and copies it:

**Std\_ReturnType plausibilityChecks = E2E\_E\_OK;**

**/\* example of possible plausibility checks \*/**

**return (E2E\_E\_INPUTERR\_NULL<< 8);**

**memcpy(Data\_***<p>***\_***<o>***,AppDataEl, 8);**

**/\* single channel - Write \*/**

**/\* redundant – Write1 \*/**

<span id="page-211-0"></span>*12.1.9.1.2.6 Step S4*

**&State\_***<p>***\_***<o>***, Data\_***<p>***\_***<o>***);**

**&State1\_***<p>***\_***<o>***, Data\_***<p>***\_***<o>***);**

calls the E2E library to protect the data element.

The redundant step is identical, apart from "1" suffix:

213 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**Std\_ReturnType retRteWrite = Rte\_Write\_<p>\_<o>(Instance, AppDataEl);**

**AppDataEl[1] = (AppDataEl[1]&0xF0) | (Data\_***<p>***\_***<o>***[1]&0x0F); /\* Copy** 

accel speed 0xF0 0xFF

Step S6: Single channel Wrapper (**E2EPW\_Write\_<p>\_<o>**) calls RTE function to send

**Figure 12-21: Step 4**

**\*/**

Case B (array):

*12.1.9.1.2.8 Step S6*

**/\* Single channel – Write\*/**

**CRC \*/**

<span id="page-212-1"></span>*12.1.9.1.2.7 Step S5*

**typedef struct {**

**} AppDataEl;**

Case A (complex data type):

This is illustrated by the [Figure 12-22:](#page-212-0)

Step S5: The E2E Protection Wrapper (**E2EPW\_Write\_<p>\_<o>,** 

Data Id Sig1 CRC Counter 0xF 0xFF Sig1

<span id="page-212-0"></span>**Figure 12-22: Copy back of CRC and alive from I-PDU copy to data element**

CRC counter

the data element and returns the extended status to SW-C.

**AppDataEl[0] = Data\_***<p>***\_***<o>***[0]; /\* Copy CRC from byte 0 \*/**

**E2EPW\_Write1\_<p>\_<o>()**) copies back the control fields to **AppDataEl**.

**AppDataEl->crc = Data\_***<p>***\_***<o>***[0]; /\* Copy CRC from byte 0 \*/**

**Uint8 crc;** /\* additional data el, unused by SW-C \*/ **Uint8 counter;** /\* additional data el, unused by SW-C \*/ **Uint16 speed;** /\* 16-bit, but 12 bits used in I-PDU\*/ **Uint8 accel;** /\* 16-bit, but 12 bits used in I-PDU\*/

**AppDataEl->counter = Data\_***<p>***\_***<o>***[1]&0x0F; /\* Copy counter from byte 1**

CRC := CRC8 over (1) Data Id, (2) all serialized signal (including empty areas, excluding CRC byte itself)

214 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Steps S11-S18 represent the steps of the function **E2EPW\_Write2\_<p>\_<o>().**

**uint32 wrapperRet2 = E2EPW\_Write2\_<p>\_<o>(Instance, AppDataEl);**

Step S11: Application calls E2E Protection Wrapper for the second time, this time

Step S10-S19 are only for the redundant scenario. The step S10 is just the repetition of S0 on the same values. The application rewrites the data in AppDataEl. The values must be identical to the values written in step S0, otherwise the voting in step S17 will fail. This redundant write is to prevent some faults related to **AppDataEl** (e.g. corruption from

Redundant wrapper (**E2EPW\_Write\_<p>\_<o>**) in step S7 does *not* call

Step S7: The E2E Wrapper creates the return value and returns.

**if(wrapperRet != 0) swc\_error\_handler(wrapperRet);**

**if(wrapperRet1 != 0) swc\_error\_handler(wrapperRet1);**

This chapter presents an example implementation of function

Step S10: Application writes the values in a complex data type.

Step S8: Caller SW-C checks the return value of the wrapper and handles errors, if any.

**Rte\_Write\_<p>\_<o>()** function.

**| (plausibilityChecks<<8));**

**/\* single channel – Write \*/**

**/\* redundant – Write1 \*/**

**12.1.9.1.3Sender - E2EPW\_Write2**

outside, random memory fault on that area)

**E2EPW\_Write2\_<p>\_<o>()** function.

**E2EPW\_Write2\_<p>\_<o>()**.

*12.1.9.1.3.1 Step S10*

*12.1.9.1.3.2 Step S11*

This behavior is specific to the application.

**Std\_ReturnType retRteWrite = E2E\_E\_OK;**

**return ((retRteWrite) | (retE2EProtect<<16)**

**/\* Redundant – Write1 \*/**

*12.1.9.1.2.9 Step S7*

*12.1.9.1.2.10 Step S8*

215 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**if( (AppDataEl->counter != (Data\_port1\_de1[1] & 0x0F)) ||**

**(AppDataEl->crc != (Data\_port1\_de1[0] )) )**

Only in case of successful voting, the data (application data from second round and

The step S13 (of function **E2EPW\_Write2\_<p>\_<o>()**) is 100% identical t[oStep S2\(](#page-210-0)of

Step S3: E2E Protection Wrapper (**E2EPW\_Write2\_***<p>***\_***<o>***()**) calls the E2E library to

The step S14 (of function **E2EPW\_Write2\_***<p>***\_***<o>***()**) is 100% identical to [Step S4\(](#page-211-0)of

Contrary to [Step S5,](#page-212-1) there is no copying back of control fields back to **AppDataEl** in

At this stage, the Wrapper (**E2EPW\_Write2\_<p>\_<o>()**) has to its disposition the

b. **crc** and **counter** filled in by **E2EPW\_Write1\_<p>\_<o>()** based on

a. **crc** and **counter** filled in by **E2EPW\_Write2\_<p>\_<o>()**, based on

1. The control fields (**crc** and **counter** from **AppDataEl** and from **Data**) are binary compared by the voter. By this means, the results Write1 and Write2 are voted by

2. The**AppDataEl** at this stage contains the application data filled in step S10, but the control fields are computed on data filled in Step S0. In case of error (difference) that has not been detected by the sender voter, the receiver serves as the second

1. **AppDataEl** containingdata partly from Step S0 and Step S10: a. application data filled in by the SW-C in Step S10

**AppDataEl** filled in in step S0.

**AppDataEl** from Step S10.

control fields from first round) is transmitted through RTE.

There are two safety mechanisms provided:

**Std\_ReturnType retE2EProtect = E2E\_P01Protect(Config2\_***<p>***\_***<o>***,** 

*12.1.9.1.3.3 Step S12*

*12.1.9.1.3.4 Step S13*

*12.1.9.1.3.5 Step S14*

protect the data element.

**/\* redundant – Write2 \*/**

function **E2EPW\_Write1\_<p>\_<o>()**).

**State2\_***<p>***\_***<o>***, Data\_***<p>***\_***<o>***);**

function **E2EPW\_Write1\_***<p>***\_***<o>***()**).

*12.1.9.1.3.6 Step S15–skipped*

**E2EPW\_Write2\_<p>\_<o>().**

*12.1.9.1.3.7 Steps S16*

2. **Data** containing:

the sender

voter.

Case A (structure):

following:

216 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**plausibilityChecks = E2EPW\_E\_REDUNDANCY; /\* 0x05 \*/**

**/\* Write data regardless if redundancy error detected ... \*/**

**if( ((AppDataEl[1] & 0x0F) != (Data\_port1\_de1[1] & 0x0F)) ||**

**plausibilityChecks= E2EPW\_E\_REDUNDANCY; /\* 0x05 \*/**

**/\* Write data regardless if redundancy error detected ... \*/**

Step S18: Caller SW-C checks the return value (of function **E2EPW\_Write2\_<p>\_<o>()**)

**E2EPW\_Write2\_<p>\_<o>()** against return value of **E2EPW\_Write1\_<p>\_<o>()** .

**12.1.9.2.1Receiver - E2EPW\_ReadInit, E2EPW\_ReadInit1 and E2EPW\_ReadInit2**

**E2EPW\_ReadInit2\_***<p>***\_***<o>***()** as well as definition of the module-static configuration and state data structures.*<DataLength / 8>* is the dataLength configuration value divided by 8 (to represent the length in bytes). The example configuration values are random, but

**retRteWrite = Rte\_Write\_<p>\_<o>(Instance, AppDataEl);**

Step S17: The E2E Wrapper creates the return value and returns.

and handles errors, if any. It also compares the return values of

**if(wrapperRet2 != 0) swc\_error\_handler(wrapperRet2);**

This chapter presents an example implementation of functions **E2EPW\_ReadInit\_***<p>***\_***<o>***()**, **E2EPW\_ReadInit1\_***<p>***\_***<o>***()**and

**static const E2E\_P01ConfigType Config\_***<p>***\_***<o>* **=** 

**12.1.9.2 Code Example – Receiver SW-C**

**return ((retRteWrite) | (retE2EProtect<< 16)**

**| (plausibilityChecks<< 8));**

**retRteWrite = Rte\_Write\_<p>\_<o>(Instance, AppDataEl);**

**(AppDataEl[0] != (Data\_port1\_de1[0] )) )**

**Std\_ReturnType retRteWrite = E2E\_E\_OK;**

**Std\_ReturnType retRteWrite = E2E\_E\_OK;**

Case B (array):

*12.1.9.1.3.8 Step S17*

*12.1.9.1.3.9 Step S18*

valid values.

**{ 8, /\* CounterOffset \*/ 0, /\* CRCOffset \*/ 0x12, /\* DataID \*/**

 **64, /\* DataLength \*/**

 **12, /\* DataIDNibbleOffset \*/ E2E\_P01\_DATAID\_BOTH, /\* DataIDMode \*/**

217 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**1, /\* MaxDeltaCounterInit \*/**

**{ 0, /\* LastValidCounter \*/ 0, /\* MaxDeltaCounter \*/ TRUE, /\* WaitForFirstData \*/ FALSE, /\* NewDataAvailable \*/**

**0, /\* LostData \*/**

**0, /\* SyncCounter \*/**

**State\_***<p>***\_***<o>***.LostData = 0;**

**{ 8, /\* CounterOffset \*/ 0, /\* CRCOffset \*/ 0x12, /\* DataID \*/**

 **64, /\* DataLength \*/ 1, /\* MaxDeltaCounterInit \*/**

 **12, /\* DataIDNibbleOffset \*/ E2E\_P01\_DATAID\_BOTH, /\* DataIDMode \*/**

 **2, /\* SyncCounterInit \*/**

 **{ 8, /\* CounterOffset \*/ 0, /\* CRCOffset \*/ 0x12, /\* DataID \*/**

 **64, /\* DataLength \*/ 1, /\* MaxDeltaCounterInit \*/**

 **12, /\* DataIDNibbleOffset \*/ E2E\_P01\_DATAID\_BOTH, /\* DataIDMode \*/**

 **2, /\* SyncCounterInit \*/**

 **3, /\* MaxNoNewOrRepeatedData \*/**

 **3, /\* MaxNoNewOrRepeatedData \*/**

**return E2E\_E\_OK;**

For redundant wrapper:

**}**

 **};**

 **};**

**State\_***<p>***\_***<o>***.SyncCounter = 0;**

 **};**

 **};**

 **2, /\* SyncCounterInit \*/**

 **3, /\* MaxNoNewOrRepeatedData \*/**

**static E2E\_P01CheckStateType State\_***<p>***\_***<o>* **=** 

 **E2E\_P01STATUS\_NONEWDATA, /\* Status \*/**

**/\* byte array for call of E2Elib \*/**

 **State\_***<p>***\_***<o>***.LastValidCounter = 0; State\_***<p>***\_***<o>***.MaxDeltaCounter = 0; State\_***<p>***\_***<o>***.WaitForFirstData = TRUE; State\_***<p>***\_***<o>***.NewDataAvailable = FALSE;**

 **0 /\* NoNewOrRepeatedDataCounter \*/**

**static uint8 Data\_<p>\_<o>[<DataLength / 8>];**

 **State\_***<p>***\_***<o>***.Status = E2E\_P01STATUS\_NONEWDATA;**

**static const E2E\_P01ConfigType Config1\_***<p>***\_***<o>* **=** 

**static const E2E\_P01ConfigType Config2\_***<p>***\_***<o>* **=** 

 **State\_***<p>***\_***<o>***.NoNewOrRepeatedDataCounter = 0;**

**Std\_ReturnType E2EPW\_ReadInit\_***<p>***\_***<o>***(Rte\_Instance Instance) {**

218 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

This chapter presents an example implementation of functions **E2EPW\_Read\_<p>\_<o>()**

**static E2E\_P01CheckStateType State1\_***<p>***\_***<o>* **=** 

 **E2E\_P01STATUS\_NONEWDATA, /\* Status \*/**

 **0 /\* NoNewOrRepeatedDataCounter \*/**

**static E2E\_P01CheckStateType State2\_***<p>***\_***<o>* **=** 

 **E2E\_P01STATUS\_NONEWDATA, /\* Status \*/**

**/\* byte array for call of E2Elib \*/**

 **State1\_***<p>***\_***<o>***.LastValidCounter = 0; State1\_***<p>***\_***<o>***.MaxDeltaCounter = 0; State1\_***<p>***\_***<o>***.WaitForFirstData = TRUE; State1\_***<p>***\_***<o>***.NewDataAvailable = FALSE;**

 **State2\_***<p>***\_***<o>***.LastValidCounter = 0; State2\_***<p>***\_***<o>***.MaxDeltaCounter = 0; State2\_***<p>***\_***<o>***.WaitForFirstData = TRUE; State2\_***<p>***\_***<o>***.NewDataAvailable = FALSE;**

 **State1\_***<p>***\_***<o>***.LostData = 0;**

**State1\_***<p>***\_***<o>***.SyncCounter = 0;**

**State2\_***<p>***\_***<o>***.LostData = 0;**

and **E2EPW\_Read1\_<p>\_<o>()**.

**State2\_***<p>***\_***<o>***.SyncCounter = 0;**

**return E2E\_E\_OK;**

 **return E2E\_E\_OK;**

**}**

**}**

 **0 /\* NoNewOrRepeatedDataCounter \*/**

**static uint8 Data\_<p>\_<o>[<DataLength \* 8>];**

 **State1\_***<p>***\_***<o>***.Status = E2E\_P01STATUS\_NONEWDATA;**

 **State2\_***<p>***\_***<o>***.Status = E2E\_P01STATUS\_NONEWDATA;**

 **State2\_***<p>***\_***<o>***.NoNewOrRepeatedDataCounter = 0;**

**12.1.9.2.2Receiver - E2EPW\_Read and E2EPW\_Read1**

 **State1\_***<p>***\_***<o>***.NoNewOrRepeatedDataCounter = 0;**

**Std\_ReturnType E2EPW\_ReadInit1\_***<p>***\_***<o>***(Rte\_Instance Instance) {**

**Std\_ReturnType E2EPW\_ReadInit2\_***<p>***\_***<o>***(Rte\_Instance Instance) {**

**{ 0, /\* LastValidCounter \*/ 0, /\* MaxDeltaCounter \*/ TRUE, /\* WaitForFirstData \*/ FALSE, /\* NewDataAvailable \*/**

**0, /\* LostData \*/**

**0, /\* LostData \*/**

**0, /\* SyncCounter \*/**

 **};**

 **};**

**0, /\* SyncCounter \*/**

**{ 0, /\* LastValidCounter \*/ 0,/\* MaxDeltaCounter \*/**

**TRUE, /\* WaitForFirstData \*/ FALSE, /\* NewDataAvailable \*/**

219 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**retRteRead = Rte\_Read\_<p>\_<o>(Instance, AppDataEl);**

*12.1.9.2.2.1 Generation / Initialization*

same on the sender and on the receiver SW-C.

**static DataType \*AppDataEl = &AppDataElVal;**

The RTE Generator generates an opaque uint8 array.

Step R1: Application calls E2E Protection Wrapper to get the data.

**uint32 wrapperRet = E2EPW\_Read\_<p>\_<o>(Instance, AppDataEl);**

**uint32 wrapperRet1 = E2EPW\_Read1\_<p>\_<o>(Instance, AppDataEl);**

**Std\_ReturnType plausibilityChecks = E2E\_E\_OK, retRteRead;**

**/\* example of possible plausibility checks \*/**

**return (E2E\_E\_INPUTERR\_NULL);**

Step R2: Wrapper (**E2EPW\_Read\_<p>\_<o>, E2EPW\_Read1\_<p>\_<o>()**) checks the parameters and then calls RTE function**Rte\_Read** to receive the data element.

uit8 array (Case B).

**typedef struct {**

**} DataType;**

**static DataType AppDataElVal;**

**static uint8 AppDataEl[8];**

**/\* single channel – Read \*/**

**/\* redundant – Read1 \*/**

**if (AppDataEl == NULL) {**

**...**

Case B (array):

*12.1.9.2.2.2 Step R1*

*12.1.9.2.2.3 Step R2*

**...**

**}**

Case A (complex data type):

Generation/Initialization: RTE generates a complex data element (case A) or an opaque

The RTE Generator generates the complex data element for the receiver. The complex data element has additional two data elements crc and counter, which are unused by SW-C application part, but only by the E2E Protection Wrapper. The data element is the

**uint8 crc; /\* additional data el, unused by SW-C \*/ uint8 counter; /\* additional data el, unused by SW-C \*/ uint8 dataIDHighByteNibble; /\* for nibble configuration of** 

**uint16 speed; /\* 16-bit, but 12 bits used in I-PDU\*/ uint8 accel; /\* 16-bit, but 12 bits used in I-PDU\*/**

 **E2E profile 1 only \*/**

220 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**/\* high nibble of high byte of Data[3] is unused, so it is set with 1s** 

The E2E Protection Wrapper (**E2EPW\_Read\_<p>\_<o>, E2EPW\_Read1\_<p>\_<o>()**) simply

**/\* Data[4] is unused but transmitted, so it is explicitly set** 

Step R3: NewDataAvailable is set if **Rte\_Read\_***<p>***\_***<o>***()** returned without error.

**State\_***<p>***\_***<o>***.NewDataAvailable = (retRteRead == RTE\_E\_OK) ? TRUE :** 

**State1\_***<p>***\_***<o>***.NewDataAvailable = (retRteRead == RTE\_E\_OK) ? TRUE :** 

Step R4:the E2E Protection Wrapper serializes the data to the layout identical with the

serialization (I-PDU from the received data), so that E2E Library can compute and check

one of the corresponding I-PDU. The E2E Protection wrapper needs to do the

**/\* For storing the same layout as the one of I-PDU \*/**

**they go To high nibble of Data[1], next to Counter. \*/**

**Data\_***<p>***\_***<o>***[1] = (AppDataEl->accel &0x0F) << 4;**

**Data\_***<p>***\_***<o>***[2] = (AppDataEl->speed & 0x00FF);**

**/\* low nibble of high byte goes to Data[3] \*/**

casts the data element to the array and copies it:

**/\* Copy from AppDataEl to Data \*/ memcpy(Data\_***<p>***\_***<o>***, AppDataEl, 8);**

**Data\_***<p>***\_***<o>***[3] = (AppDataEl->speed & 0x0F00) >> 8;**

*12.1.9.2.2.4 Step R3*

Redundant wrapper: **/\* redundant \*/**

<span id="page-219-0"></span>*12.1.9.2.2.5 Step R4*

Case A (complex data type):

**/\* in accel, only 4 bits are used,**

**/\* in speed, only 8+4 bits are used. low byte of speed goes to Data[2].\*/**

**Data\_***<p>***\_***<o>***[0] = 0;**

**on each unused bit \*/ Data\_***<p>***\_***<o>***[3] |= 0xF0;**

**Data\_***<p>***\_***<o>***[4] = 0xFF;**

 **to 0xFF\*/**

Case B:

**FALSE;**

**FALSE;**

the CRC.

**/\* single channel \*/**

221 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

Step R5: E2E Protection Wrapper calls the E2E library to check the data element.

**Std\_ReturnType retE2ECheck = E2E\_P01Check(&Config\_***<p>***\_***<o>***,** 

**Std\_ReturnType retE2ECheck = E2E\_P01Check(&Config1\_***<p>***\_***<o>***,** 

Step R7: the E2E Protection Wrapper checks if the deserialization is done correctly

CRC := CRC8 over (1) Data Id, (2) all serialized signal (including empty areas, excluding CRC byte itself)

The E2E Protection Wrapper verifies that the bit extensions done by COM are done correctly. This step is needed, because unused most significant bits of primitive data elements are simply cut out (not placed in I-PDUs). On the receiver side, these unused bits shall have a specified value (e.g. they shall be 0 for unsigned numbers). Note that the unused most significant bits of signals are not related to unused bits between signals

*12.1.9.2.2.6 Step R5*

**/\* single channel - Read \*/**

**/\* redundant – Read1 \*/**

<span id="page-220-1"></span>*12.1.9.2.2.7 Step R7*

in I-PDUs.

Case B (array):

**\*/**

Case A (complex data type):

<span id="page-220-0"></span>Step R6

**&State\_***<p>***\_***<o>***, Data\_***<p>***\_***<o>***);**

**&State1\_***<p>***\_***<o>***, Data\_***<p>***\_***<o>***);**

The redundant step is identical, apart from "1" suffix:

Step R6: E2E computes CRC, and executes the checks.

Data Id Sig1 CRC Counter 0xF 0xFF Sig1

**/\* in accel, only 4 bits are used, they go To high nibble of Data[1], next to Counter.**

**plausibilityChecks = E2EPW\_E\_DESERIALIZATION;**

Not present, as there is no bit extension done by COM

**plausibilityChecks = E2EPW\_E\_DESERIALIZATION;**

**if( (AppDataEl->accel & 0xF0) != 0)**

**/\* in speed, only 8+4 bits are used.**

**if( (AppDataEl->accel & 0xF000) != 0)**

 **Topmost 4 bits shall be 0 \*/**

222 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**plausibilityChecks = E2E\_E\_OK;**

Step R8: The E2E wrapper returns to the application.

**return ( (retRteRead) | (retE2ECheck<<16) |** 

**return ( (retRteRead) | (retE2ECheck<<16) |** 

The redundant step is identical, apart from "1" suffix:

to E2E\_PXXSTATUS\_OKSOMELOST).

**swc\_error\_handler(wrapperRet);**

**targetSpeed = AppDataEl->speed; targetAccel = AppDataEl->accel;**

**swc\_error\_handler(wrapperRet1);**

**targetSpeed1 = AppDataEl->speed; targetAccel1 = AppDataEl->accel;**

**if( ((wrapperRet )&0xFF != 0) ||** 

**if( ((wrapperRet )&0xFF != 0) || ((wrapperRet>>8 )&0xFF != 0) || ((wrapperRet>>16)&0xFF != 0) ||** 

**if( ((wrapperRet1 )&0xFF != 0) || ((wrapperRet1>>8 )&0xFF != 0) || ((wrapperRet1>>16)&0xFF != 0) ||** 

Case A (complex data type): **/\* single channel \*/**

**(plausibilityChecks<<8) | (uint32)(State\_***<p>***\_***<o>***.Status)<<24 );**

**(plausibilityChecks<<8) | (uint32)(State1\_***<p>***\_***<o>***.Status)<<24 );**

Step R9: Caller SW-C checks the return value and handles errors, if any. This behavior is specific to the application. Then it copies the data from **AppDataEl**to application buffer

Note that the caller may accept some errors on byte 3 (e.g. it may accept if byte 3 equals

 **(((wrapperRet>>24)&0xFF != E2EPW\_STATUS\_OKSOMELOST) &&**

 **(((wrapperRet1>>24)&0xFF != E2EPW\_STATUS\_OKSOMELOST) &&**

 **((wrapperRet1>>24)&0xFF != E2EPW\_STATUS\_OK))** 

 **((wrapperRet>>24)&0xFF != E2EPW\_STATUS\_OK))** 

*12.1.9.2.2.8 Step R8*

**/\* redundant \*/**

*12.1.9.2.2.9 Step R9*

and consumes it.

**/\* redundant \*/**

Case B (array):

**/\* single channel \*/**

**) {**

**) {**

**}**

**}**

**/\* single channel \*/**

223 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

 **((wrapperRet>>8 )&0xFF != 0) || ((wrapperRet>>16)&0xFF != 0) ||** 

**uint8 targetAccel = AppDataEl[1] >> 4;**

**if( ((wrapperRet1 )&0xFF != 0) || ((wrapperRet1>>8 )&0xFF != 0) || ((wrapperRet1>>16)&0xFF != 0) ||** 

**uint8 targetAccel1 = AppDataEl[1] >> 4;**

**swc\_error\_handler(wrapperRet);**

**swc\_error\_handler(wrapperRet1);**

**12.1.9.2.3Receiver - E2EPW\_Read2**

*12.1.9.2.3.1 Step R10 – skipped*

*12.1.9.2.3.2 Step R11*

Value unused to numbering consistency.

*12.1.9.2.3.3 Step R12 – partially skipped*

There is only checking for parameters:

**if (AppDataEl == NULL) {**

Step R11: Application calls the wrapper again.

**/\* example of possible plausibility checks \*/**

**return (E2E\_E\_INPUTERR\_NULL);**

**) {**

**) {**

**...**

**}**

**}**

**/\* redundant \*/**

**}**

 **(((wrapperRet>>24)&0xFF != E2EPW\_STATUS\_OKSOMELOST) &&**

**uint16 targetSpeed = (AppDataEl[2]) | (AppDataEl[3]<<8&0x0F);**

 **(((wrapperRet1>>24)&0xFF != E2EPW\_STATUS\_OKSOMELOST) &&**

**uint16 targetSpeed1 = (AppDataEl[2]) | (AppDataEl[3]<<8&0x0F);**

**uint32 wrapperRet2 = E2EPW\_Read2\_<p>\_<o>(Instance, AppDataEl);**

Contrary to step R2 RTE is not read. Both read steps use the same data from RTE.

**Std\_ReturnType plausibilityChecks = E2E\_E\_OK, retRteRead = E2E\_E\_OK;**

This chapter presents an example implementation of function **E2EPW\_Read2\_<p>\_<o>()**.

 **((wrapperRet1>>24)&0xFF != E2EPW\_STATUS\_OK))** 

**if(wrapperRet1 != 0) swc\_error\_handler(wrapperRet1);**

 **((wrapperRet>>24)&0xFF != E2EPW\_STATUS\_OK))** 

224 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

 **In particular, byte2 of ret1 and ret2 shall be identical. If not,**

*12.1.9.2.3.4 Steps R13*

*12.1.9.2.3.5 Steps R14*

*12.1.9.2.3.6 Step R15*

*12.1.9.2.3.7 Step R16*

*12.1.9.2.3.8 Step R17*

*12.1.9.2.3.9 Step R18*

*12.1.9.2.3.10 Step R19*

Case A (complex data type):

function **E2EPW\_Read1\_<p>\_<o>()**).

**State2\_***<p>***\_***<o>***, Data\_***<p>***\_***<o>***);**

function **E2EPW\_Read1\_<p>\_<o>()**).

function **E2EPW\_Read1\_<p>\_<o>()**).

Step R8: The E2E wrapper returns to the application.

**return ( (retRteRead) | (retE2ECheck<<16) |** 

(from Read1 and from Read2) and consumes them.

**/\* check if E2EPW\_Read2 was successful \*/**

**if(wrapperRet2 != 0) swc\_error\_handler(wrapperRet2);** 

**/\* Check if both Read1 and Read2 report the same status.**

 **then it means that there is a disagreement on evaluation** 

**/\* copy values from data element \*/ uint16 targetSpeed2 = AppDataEl->speed; uint8 targetAccel2 = AppDataEl->accel;**

Step R13: contrary to R3, NewDataAvailable is always set.

**State2\_***<p>***\_***<o>***.NewDataAvailable = TRUE;**

**/\* set always to true, because Rte\_Read is not invoked. \*/**

Thestep R14 (of function **E2EPW\_Read2\_<p>\_<o>()**) is 100% identical t[oStep](#page-219-0) R4 (of

Step R15: E2E Protection Wrapper calls the E2E library to check the data element.

The step R16 (of function **E2EPW\_Read2\_<p>\_<o>()**) is 100% identical t[oStep R6](#page-220-0) (of

The step R17 (of function **E2EPW\_Read2\_<p>\_<o>()**) are 100% identical to [Step R7\(](#page-220-1)of

**(plausibilityChecks<<8) | (uint32)(State2\_***<p>***\_***<o>***.Status)<<24 );**

Step R19: Application reads the values from the complex data type, compares them

**Std\_ReturnType retE2ECheck = E2E\_P01Check(Config2\_***<p>***\_***<o>***,** 

225 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

 **of data between Read1 and Read2 \*/**

**/\* copy values from data element \*/**

**uint8 targetAccel2 = AppDataEl[1] >> 4;**

**/\* check if E2EPW\_Read2 was successful \*/**

 **of data between Read1 and Read2 \*/**

**if(wrapperRet2 != 0) swc\_error\_handler(wrapperRet2);** 

**/\* Check if both Read1 and Read2 report the same status.**

 **then it means that there is a disagreement on evaluation** 

**if(wrapperRet2 != wrapperRet1) swc\_error\_handlerR(wrapperRet1,** 

**/\* check for corruption of AppDataEl after CRC has been checked \*/ if(targetSpeed2 != targetSpeed1) swc\_error\_handlerR(wrapperRet1,** 

**if(targetAccel2 != targetAccel1) swc\_error\_handlerR(wrapperRet1,** 

<span id="page-224-0"></span>**/\* consume targetSpeed1/targetSpeed2 and targetAccel1/targetAccel2\*/**

In this approach, the E2E communication protection protects the data exchange between COM modules. The protection is done at the level of COM's signal groups, which are

This solution works with all communication models, multiplicities offered by RTE for inter-

The callout invokes the E2E Library,once for each E2E-protected signal group ina given

**wrapperRet2);**

**wrapperRet2);**

**wrapperRet2);**

Case B (array):

**wrapperRet2);**

**wrapperRet2);**

**wrapperRet2);**

**12.2COM E2E Callouts**

ECU communication.

I-PDU.

protected and checked by E2E Library.

**if(wrapperRet2 != wrapperRet1) swc\_error\_handlerR(wrapperRet1,** 

**/\* check for corruption of AppDataEl after CRC has been checked \*/ if(targetSpeed2 != targetSpeed1) swc\_error\_handlerR(wrapperRet1,** 

**if(targetAccel2 != targetAccel1) swc\_error\_handlerR(wrapperRet1,** 

**uint16 targetSpeed2 = (AppDataEl[2]) | (AppDataEl[3]<<8 & 0x0F);**

 **In particular, byte2 of ret1 and ret2 shall be identical. If not,**

**/\* consume targetSpeed1/targetSpeed2 and targetAccel1/targetAccel2\*/**

226 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

The diagram below summarizes the COM E2E Callout solution. The very important step is that the E2E Library overwrites CRC byte in the signal group by the check status bits

**AUTOSAR Runtime Environment (RTE)**

**Communication Services**

**COM E2E Callouts**

6. IPDU\_E2EProtect\_<IPDU ID>( TxPduId, IPduInfo)

10. ret: TRUE if no error else FALSE; updated SduData

**COM**

**OS-Application 1** SW-C 1

1. Produce safe data elements

2. Invoke RTE - RTE\_\*\_<p>\_<o>() to transmit the data element

5. Serialize signals on I-PDU

11. If (ret = TRUE) deliver SduData; else no

action

3. Map Data Elements to signals

4. COM Signals

**PDU Router**

This solution can be used in the systems where the integrity of operation of COM and

For each I-PDU, there is a separate callout function. Each I-PDU callout function "knows" if and how each signal group of the I-PDU needs to be protected/checked. This means that the callout invokes the E2E Library functions with appropriate settings and state parameters. The E2E Library does now "know" signal groups and their settings – entire

On both receiver and sender side, if a callout returns TRUE, then COM continues. If a COM E2E Callout returns FALSE, then COM stops to process the given I-PDU (in this cycle). The COM E2E Callout returns FALSE if and only if there is an internal error, e.g.

The sender callout always TRUE if there are no runtime errors detected (e.g. wrong parameter), otherwise FALSE. The receiver callout receiver returns TRUE if there are no runtime errors detected and the result of the check is either E2E\_P02STATUS\_OK or

The diagram below summarizes the COM E2E Callout solution on the sender side. The SW-C is completely not impacted, and only additional activities in COM is invocation of the generated callout (step 6). If the return value from the callout is TRUE, then the IpduData modified by E2E Library is then transmitted by PDU router. If false, then COM

information is passed as function parameters to E2E library functions.

program flow error, data corruption error in E2E Lib.

stops further processing of this I-PDU in this cycle.

**Libraries**

7. E2E\_PXXProtect(&Config, &State, IPduInfo->SduDataPtr)

9. Updated parameters State and SduData

E2E Lib

<span id="page-225-0"></span>RTE is provided.

**12.2.1 Functional overview**

E2E\_P02STATUS\_OKSOMELOST.

**Figure 12-23: Callout – overall flow – P-port**

8. Execute E2E Library, write control fields (e.g. CRC, Counter) in SduData

7. Deserialize I-PDU to signals

1. Received I-PDU

9. Map signals to Data Elements

11. Consume safe data element

10. Invoke RTE - RTE\_\*\_<p>\_<o>() to get the data element

8. COM Signals

**PDU Router**

227 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

On the sender COM side, when the I-PDU has been built from signals and the

conversions (e.g. Endianness) have taken place, and the I-PDU is ready, then COM calls a callout function. There is a separate callout for each I-PDU (if defined). Once the callout returns, COM invokes the PDU Router to transmit the data (fuction PduR\_ComTransmit).

The callout function is generated to protect the signal groups of one I-PDU and simply invokes the E2E Library(once per each E2E-protected signal group) with the correct hard-coded settings. The hard-coded settings have been generated from the settings

When the callout returns TRUE, COM invokes PduR\_ComTransmit(), to route the I-PDU

(E2E\_PXXCheckStateType). Then, this overwritten CRC byte is converted by COM to signals and then by RTE to data elements. As a result, the SW-C receives in the CRC

**AUTOSAR Runtime Environment (RTE)**

**Communication Services**

2. IPDU\_E2ECheck\_<IPDU ID>(RxPduId,

6. ret: TRUE if no error; updated SduData

IPduInfo)

**COM E2E Callouts**

**COM**

**OS-Application 2** SW-C 2

data element the E2E check bits, and not the CRC value.

**Libraries**

3. E2E\_PXXCheck(&Config, &State, IPduInfo->SduDataPtr)

5. Updated parameters State and SduData

E2E Lib

**Figure 12-24: Callout – overall flow – R-port**

described in the previous section.

through the network.

**Sending/Calling**

4. Execute E2E Library, check control fields, write the check results E2E\_PXXCheckStateType in SduData at the location of CRC

Data elements to transmit

«module» Rte

228 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

According to COM SWS, the callouts shall conform to the following syntax:

boolean <IPDU\_CalloutName> (PduIdType TxPduId, const PduInfoType\* PduInfoPtr)

E2E\_P01Protect(&Settings, &State, IPduInfo->SduDataPtr)

structures

Updated SduData

Signals to transmit

Create I-PDU\_21 out of signals, do necessary conversions e.g.

**[UC\_E2E\_00250]**⌈The transmission callout for usage with E2E shall be the following: IPDU\_E2EProtect\_<IPDU ID>(PduIdType TxPduId, PduInfoType\* PduInfoPtr).

For example, the callout to protect the I-PDU with handle 21 shall have the name

On the receiver COM side, when the I-PDU is available at PDU Router, PDU Router invokes COM's function COM\_RxIndication(). COM then calls the generated I-PDU callout (if configured for the given I-PDU). The callout, generated specifically for that I-PDU, calls the E2E Library with specific parameters (once for each E2E-protected signal group). The E2E Library executes the checks and stores the check results in the status. Once E2E Library check function returns, the callout copies the status into the CRC byte,

**Figure 12-25: Callout – sequence – sending**

PduR\_ComTransmit( )

«module» Com

«module» PduR

COM Callout IPDU\_E2EProtect\_21

IPDU\_E2EProtect\_21(TxPduId,

endiannes

Updated SduData

IPduInfo)

«module» E2E

[One time at startup]:Hardcoded initialization of config and state

Execute protection algorithms

IPDU\_E2EProtect\_21().⌋(RS\_E2E\_08528)

so that it can be analyzed, if needed, by receiver SW-C.

**Reception**

AUTOSAR CP R20-11

SWC

Received data elements

«module» Rte

ret = ((State.Status == E2E\_P01STATUS\_OK) || (State.Status == E2E\_P01STATUS\_OK))

Execute check algorithms

229 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

By means of the settings defined by AUTOSAR templates, it is possible to generate the

**[UC\_E2E\_00251]**⌈The reception callout for usage with E2E shall be the following: IPDU\_E2ECheck\_<IPDU ID>(PduIdType RxPduId, PduInfoType\* PduInfoPtr).

Create signals out of I-PDU 21, do necessary conversions e.g. endiannes

[ret == FALSE]:exit processing of I-PDU

Received signals

Updated State

For example, the callout to protect the signal groups inan I-PDU with handle 21 shall

Note: Different releases of AUTOSAR have different names for COM classes. The text description below is generalized to fit to different releases, but the diagrams are slightly

The information how each signal group needs to be protected (e.g. which E2E Profile, which offset) is defined in System Template [\[9\],](#page-11-6) Software Component Template [\[8\]](#page-11-7) and ECU configuration [\[10\].](#page-11-8) This configuration information is used to generate the callout

different (main differences are different names of classes and objects).

**Figure 12-26: Callout - sequence - reception**

«module» Com

«module» PduR

COM\_RxIndication( )

COM Callout IPDU\_E2ECheck\_21

IPDU\_E2ECheck\_21(RxPduId,

ret

IPduInfo)

«module» E2E

[One time at startup]:Hardcoded initialization of config/state

E2E\_P01Check(&Settings, &State, IPduInfo->SduDataPtr)

State.NewDataAvailable = TRUE

structures

COM callouts for invoking the E2E Library.

**12.2.2 Methodology**

functions.

<span id="page-228-0"></span>have the name IPDU\_E2ECheck\_21().⌋(RS\_E2E\_08528)

AUTOSAR CP R20-11

SWC

230 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

The configuration is done in the following configuration areas:

4. Definition of I-PDU details (ECU configuration)

The four above steps are described in more details below.

2. Definition of E2E settings (software component template)

3. Association of I-PDUs to E2E protection settings (system template).

First, according to System Template, the I-PDUs exchanged by COM are defined.

Secondly, according to Software Component Template, for each signal group to be protected, the classes EndToEndProtection and EndToEndDescription are defined. The

Thirdly, according to System Template, each I-PDU to be protected is associated to a

Fourth, after the extraction of ECU configuration, according to ECU configuration, the I-PDU handles (numerical I-PDU identifers) and callout functions are defined. COM

Allconfiguration options needed to generate the COM callouts automatically is available in AUTOSAR methodology. For each I-PDU to be protected/checked, a separate callout

**[UC\_E2E\_00270]**⌈The COM E2E callout shall be generated for the I-PDU for which the

routine shall be genrated, which invokes E2E Library (once or several times).

corresponding EndToEnd\* metaclasses are defined.⌋(RS\_E2E\_08528)

EndToEndProtectionISignalIPdu shall be defined.⌋(RS\_E2E\_08528)

**[UC\_E2E\_00290]**⌈If the E2EProtection is done via COM Callouts then the

requires that there is a separate callout function for each I-PDU (separate piece of code).

1. Definition of I-PDUs (system template)

settings include information like CRC offset.

corresponding EndToEndProtection.

EndToEndDescription

+ category: NameToken

+ counterOffset: PositiveInteger [0..1] + crcOffset: PositiveInteger [0..1] + dataId: PositiveInteger [0..\*] {ordered} + dataIdMode: PositiveInteger [0..1] + dataIdNibbleOffset: PositiveInteger [0..1] + dataLength: PositiveInteger [0..1] + maxDeltaCounterInit: PositiveInteger [0..1] + maxNoNewOrRepeatedData: PositiveInteger [0..1]

+ syncCounterInit: PositiveInteger [0..1]

231 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**Figure 12-27: Release R4.0.1 and newer: COM Callouts Configuration (hardcopy from** 

Note that in R3.2 (contrary to >=R4.0), the ISignalIPdu is called "SignalIPdu" and it

*FibexElement*

*Identifiable*

ISignalGroup

+iSignalGroup 0..1

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

«atpSplitable»

+endToEndProfile

1

2. ISignalToIPduMapping: describes the mapping of signals to I-PDUs,

a. ISignalIPdu.unusedBitPattern: bits that are not used in an I-PDU,

3. EndToEndProtectionISignalIPdu: association of one E2E protection to a one I-

a. EndToEndProtectionISignalIPdu.dataOffset: offset in bits of the signal

a. ISignalToIPduMapping.startPosition: offset in bits of a signal in the I-PDU,

**DOC\_PduEndToEndProtection)**

+iSignalToPduMapping 0..\*

The important settings are:

inherits the unusedBitPattern attribute from IPdu.

+ packingByteOrder: ByteOrderEnum [0..1]

+ transferProperty: TransferPropertyEnum [0..1] + updateIndicationBitPosition: Integer [0..1]

+ startPosition: Integer [0..1]

«atpVariation»

1. ISignalIPdu (represents an I-PDU)

*ARElement*

*Identifiable*

«atpVariation,atpSplitable»

EndToEndProtectionISignalIPdu

*IPdu*

+iSignalIPdu <sup>1</sup> +iSignalGroup <sup>1</sup>

ISignalToIPduMapping

EndToEndProtectionSet

EndToEndProtection

«atpVariation,atpSplitable»

+ dataOffset: Integer

+endToEndProtectionISignalIPdu 0..\*

+endToEndProtection 0..\*

ISignalIPdu + unusedBitPattern: Integer

PDU and to one signal group,

group in the I-PDU.

232 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

ISignalIPdu.unusedBitPattern is not used by E2E COM callouts, because they are set by

Note that the code examples for the COM E2E callouts are for the case when there is one signal group in the I-PDU. In general, it is possible to have N signal groups in an I-PDU and M signal groups protected by E2E, where 0<= M <= N. In such a case, the callout invokes E2E Library functions M times (for each of the protected signal group).

**FUNC(boolean, COM\_APPL\_CODE) IPDU\_E2EProtect\_21 (PduIdType RxPduId, CONSTP2VAR (PduInfoType, AUTOMATIC, COM\_VAR\_NOINIT) PduInfoPtr){**

**/\* At first run, instantiate the structures and set the init** 

<span id="page-231-0"></span>COM and E2E COM callouts operate on the same buffers.

**static E2E\_P01ConfigType Cfg\_Write\_21 =**

**static E2E\_P01ConfigType Cfg\_Read\_21 =** 

**Sta\_Read\_21.NewDataAvailable = TRUE;** 

**static E2E\_P01CheckStateType Sta\_Read\_21 =** 

**(Sta\_Read\_21.Status == E2E\_P01STATUS\_OK ||**

 **{ 64, 21, E2E\_P01\_DATAID\_BOTH, 1, 0, 8 }; static E2E\_P01ProtectStateType Sta\_Write\_21 = {0};**

**Std\_ReturnType ret = E2E\_P01Protect(& Cfg\_Write\_21,** 

**FUNC(boolean, COM\_APPL\_CODE) IPDU\_E2ECheck\_21 (PduIdType RxPduId, CONSTP2CONST (PduInfoType, AUTOMATIC, COM\_VAR\_NOINIT) PduInfoPtr) { /\* At first run, instantiate the structures and set the init** 

 **{ 64, 21, E2E\_P01\_DATAID\_BOTH, 1, 0, 8 };**

 **{0, 0, TRUE, FALSE, E2E\_P01STATUS\_NONEWDATA}; /\* If callout is invoked, this means that new data is available** 

**Std\_ReturnType ret = E2E\_P01Check(Cfg\_Read\_21, Sta\_Read\_21,** 

**/\* return TRUE if no error, possibly only some messages lost**

 **Sta\_Read\_21.Status == E2E\_P02STATUS\_OKSOMELOST) ) {**

 **IPduInfo->SduDataPtr); /\* return TRUE if no error in protect function \*/**

**12.2.3 Code Example**

**Transmitter**

**Values\*/**

**& Sta\_Write\_21,**

**}**

**Receiver**

**values\*/**

**At COM \*/**

**}**

**else {**

**IPduInfo->SduDataPtr);**

**if(ret == E2E\_OK &&**

**return TRUE;**

**Within counter tolerance \*/**

**return (ret != 0);**

233 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

**return FALSE;**

**Callout solution**

**12.3Provision of the Protection Wrapper Interface on a ECU with COM** 

In case an ECU can provide a safe hardware, COM Layer and RTE, it is possible to integrate SWCs which require the E2E Protection Wrapper interfaces by using a direct mapping of E2E Wrapper interfaces to RTE interfaces and perform the E2E protection according to the "COM Callout" approach. By this approach compatibility between the two solutions "E2E Protection Wrapper" and "COM Callout" is achieved. This implies that the CRC and Ctr fields are not yet filled on RTE level in Tx direction. For Rx direction the

CRC and Ctr on RTE level are already evaluated by COM and filled with status information and thus do not contain the PDU checksum and counter anymore.

<span id="page-232-1"></span>to carry-over parts) shall use the fully standardized E2E transformer approach.

**12.4Protection at RTE level through E2E Transformer**

it. Then, RTE provides this E2E-protected dynamic-size signal to COM.

there is no need of integrator code for the E2E invocation.

This scenario is specified in details in SWS E2E Transformer.

Caveat: The E2E wrapper approach involves technologies that are not subjected to the AUTOSAR standard and is superseded by the superior E2E transformer approach (which is fully standardized by AUTOSAR). Hence, new projects (without legacy constraints due

In this scenario, the RTE is considered safety-related. COM is QM. The RTE does the serialization of data elements into one dynamic-size signal, then RTE calls E2E to protect

This solution is out-of-box, which means that AUTOSAR needs to be configured, but

**}**

<span id="page-232-0"></span>**}**

234 of 234 Document ID 428:AUTOSAR\_SWS\_E2ELibrary

SRS\_LIBS\_08521, SRS\_LIBS\_08525, SRS\_LIBS\_08526)

<span id="page-233-0"></span>**13 Not applicable requirements**

**[SWS\_E2E\_NA\_00294]**⌈These requirements are not applicable to this

specification.⌋(SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00007,

SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00158, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00168, SRS\_BSW\_00172, SRS\_BSW\_00300, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00304, SRS\_BSW\_00305, SRS\_BSW\_00306, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00310, SRS\_BSW\_00312, SRS\_BSW\_00314, SRS\_BSW\_00318,SRS\_BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_00327, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00333, SRS\_BSW\_00334, SRS\_BSW\_00335, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00346, SRS\_BSW\_00347, SRS\_BSW\_00348, SRS\_BSW\_00350, SRS\_BSW\_00351, SRS\_BSW\_00353, SRS\_BSW\_00357, SRS\_BSW\_00358, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00361, SRS\_BSW\_00369, SRS\_BSW\_00371, SRS\_BSW\_00373, SRS\_BSW\_00374, SRS\_BSW\_00375, SRS\_BSW\_00377, SRS\_BSW\_00378, SRS\_BSW\_00379, SRS\_BSW\_00380, SRS\_BSW\_00381, SRS\_BSW\_00383, SRS\_BSW\_00384, SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00401, SRS\_BSW\_00402, SRS\_BSW\_00403, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00406, SRS\_BSW\_00407, SRS\_BSW\_00408, SRS\_BSW\_00409, SRS\_BSW\_00410, SRS\_BSW\_00411, SRS\_BSW\_00412, SRS\_BSW\_00413, SRS\_BSW\_00414, SRS\_BSW\_00415, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00419, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_00439, SRS\_BSW\_00440, SRS\_BSW\_00441, SRS\_BSW\_00447, SRS\_BSW\_00448, SRS\_BSW\_00449, SRS\_BSW\_00450, SRS\_BSW\_00451, SRS\_BSW\_00452, SRS\_BSW\_00453, SRS\_BSW\_00454, SRS\_BSW\_00456, SRS\_BSW\_00457, SRS\_BSW\_00458, SRS\_BSW\_00459, SRS\_BSW\_00460, SRS\_BSW\_00461, SRS\_BSW\_00462, SRS\_BSW\_00463, SRS\_BSW\_00464, SRS\_BSW\_00465, SRS\_BSW\_00466, SRS\_BSW\_00467, SRS\_BSW\_00469, SRS\_BSW\_00470, SRS\_BSW\_00471, SRS\_BSW\_00472, SRS\_BSW\_00473, SRS\_BSW\_00477, SRS\_BSW\_00478, SRS\_BSW\_00479, SRS\_BSW\_00480, SRS\_BSW\_00481, SRS\_BSW\_00482, SRS\_BSW\_00483, RS\_E2E\_08535, SRS\_LIBS\_00001, SRS\_LIBS\_00002, SRS\_LIBS\_00003, SRS\_LIBS\_00004, SRS\_LIBS\_00005, SRS\_LIBS\_00007, SRS\_LIBS\_00008, SRS\_LIBS\_00009, SRS\_LIBS\_00010, SRS\_LIBS\_00011, SRS\_LIBS\_00012, SRS\_LIBS\_00013, SRS\_LIBS\_00015, SRS\_LIBS\_00016, SRS\_LIBS\_00017, SRS\_LIBS\_00018, SRS\_LIBS\_08518,