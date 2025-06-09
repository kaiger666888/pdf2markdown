Added clarification regarding

Fixed inconsistent definition of

Clarification of parameters

E2E\_P01ConfigType

profiles 1 and 2.

Corrected name of step

E2E\_SM\_checkinit Various clarifications in

7.

configuration and routine

parameters, mainly of profile 2 and

and P06

**to-End Communication** 

**Protection Library**

assumptions on failure modes and detection capabilities in annex A.

length in E2E header for P04, P05,

CounterOffset and CRCOffset in

 Updated traceability to SRS E2E. Fixed enumeration literals for

E2E\_PxxCheckStatusType for

E2E\_SMClearProfileStatus to E2E\_SMClearStatus in Routine

1 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**Document Change History**

**Document Title Specification of SW-C End-**

**Date Release Changed by Change Description**

Release Management

Release Management

2018-10-31 4.4.0 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 428

**Document Status** Final

**Part of Standard Release** 4.4.0

2017-12-08 4.3.1 AUTOSAR

 Added new Profiles 7, 11 and 22. Fixed initialization of profile 1 and 2 in the init function. Now properly sets WaitForFirstData to TRUE. Corrected/unified initialization of

Counter state variable and bit/byte conversion in configuration data in

 Removed chapter 8.3.7 elementary protocol functions that were marked obsolete since several releases.

Introduced new E2E state machine

E2E\_P\_NONEWDATA. Adapted figures, API tables and mapping functions. This solves an issue with deterministic startup of the state

 Updated Figure 7-7, added behavior in case ReceivedCounter is out of

over Data ID and Data", which was already fixed in R4.1.2 but falsely

status mapping functions for profiles

 Introduction of E2E profiles 4, 5, 6 Introduction of E2E state machine Introduction of init functions and

Overview of wrapper, by means of

 Assigned new specification ID SWS\_E2E\_00478 to duplicate specification SWS\_E2E\_00324

(specification of profile 4). Fixed figure 7-6 "Calculate CRC

included as of R4.1.1.

several new diagrams.

Editorial changes

profiles 4, 5, and 6.

profile status

machine.

range.

1, 2

2 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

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

signal group level

Rte\_IsUpdated

Removed dependency to

3 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Administration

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

4 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

Administration

Administration

5 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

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

8.4 [Call-back notifications.................................................................................](#page-96-0) 97 8.5 Scheduled functions [...................................................................................](#page-96-1) 97 8.6 [Expected Interfaces....................................................................................](#page-96-2) 97 8.6.1 Mandatory Interfaces [..............................................................................](#page-96-3) 97

9 [Sequence Diagrams for invoking E2E Library](#page-97-0) ................................................... 98

10 Configuration specification [..............................................................................](#page-106-0) 107

11 [Annex A: Safety Manual for usage of E2E Library](#page-107-0) .......................................... 108

10.1 [Published Information...............................................................................](#page-106-1) 107

11.1 [E2E profiles and their standard variants...................................................](#page-107-1) 108 11.2 [E2E error handling....................................................................................](#page-107-2) 108 11.3 [Maximal lengths of Data,](#page-107-3) communication buses ...................................... 108 11.4 [Methodology of usage of E2E Library.......................................................](#page-109-0) 110 11.5 [Configuration constraints on Data IDs......................................................](#page-110-0) 111 11.5.1 [Data IDs................................................................................................](#page-110-1) 111 11.5.2 [Double Data ID configuration of E2E Profile 1](#page-110-2) ...................................... 111 11.5.3 [Alternating Data ID configuration of E2E Profile 1](#page-111-0) ................................ 112 11.5.4 [Nibble configuration of E2E Profile 1](#page-112-0) .................................................... 113 11.6 [Building custom E2E protocols.................................................................](#page-112-1) 113 11.7 [I-PDU Layout............................................................................................](#page-113-0) 114 11.7.1 Alignment of signals to byte [limits.........................................................](#page-113-1) 114 11.7.2 [Unused bits...........................................................................................](#page-113-2) 114 11.7.3 Byte order (Endianness) [.......................................................................](#page-114-0) 115 11.7.4 Bit order [................................................................................................](#page-116-0) 117 11.8 RTE configuration constraints [for SW-C level protection..........................](#page-117-0) 118 11.8.1 [Communication model for SW-C level protection](#page-117-1) ................................. 118 11.8.2 [Multiplicities for SW-C level protection..................................................](#page-117-2) 118 11.8.3 Explicit access [......................................................................................](#page-117-3) 118 11.9 Restrictions on the use [of COM features..................................................](#page-118-0) 119 11.10 [Examples for the implementation of E2E protection concepts based on](#page-119-0) 

9.1 [Sender........................................................................................................](#page-97-1) 98 9.1.1 [Sender of data elements.........................................................................](#page-97-2) 98 9.1.2 Sender atsigal group level [....................................................................](#page-99-0) 100 9.2 Receiver [...................................................................................................](#page-100-0) 101 9.2.1 [Receiver atdata element level...............................................................](#page-102-0) 103 9.2.2 [Receiver atsignal group level................................................................](#page-104-0) 105

7 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

E2E-Library- [Branch.................................................................................](#page-119-0) 120 11.10.1 [Basic principles................................................................................](#page-120-0) 121

[the receiver...........................................................................................](#page-121-0) 122

11.10.2 [Determination of the integrity of a communication channel within](#page-121-0) 

12 [Annex B:Application hints on usage of E2E Library](#page-124-0) ........................................ 125

12.1 [E2E Protection Wrapper...........................................................................](#page-125-0) 126 12.1.1 Functional overview [..............................................................................](#page-126-0) 127 12.1.2 [Application scenario with Transmission Manager](#page-127-0) ................................. 128 12.1.3 [Application scenario with E2E Manager and Conversion Manager](#page-129-0) ...... 130 12.1.4 File structure [.........................................................................................](#page-132-0) 133 12.1.5 Methodology [.........................................................................................](#page-133-0) 134

12.1.6 [Error classification.................................................................................](#page-137-0) 138 12.1.7 [E2E Protection Wrapper routines..........................................................](#page-139-0) 140 12.1.8 E2EPW [Routines Diagrams..................................................................](#page-154-0) 155 12.1.9 Code Example [......................................................................................](#page-163-0) 164 12.2 COM E2E Callouts [...................................................................................](#page-182-0) 183 12.2.1 Functional overview [..............................................................................](#page-182-1) 183 12.2.2 Methodology [.........................................................................................](#page-186-0) 187 12.2.3 Code Example [......................................................................................](#page-188-0) 189

[Callout solution.........................................................................................](#page-189-0) 190

12.4 [Protection at RTE level through E2E Transformer](#page-189-1) ................................... 190

13.1 [Example A \(persistent routing error\).........................................................](#page-190-1) 191 13.2 [Example B \(forbidden configuration\)](#page-192-0) ........................................................ 193 13.3 [Conclusion................................................................................................](#page-193-0) 194 13.4 DataIDList example [..................................................................................](#page-193-1) 194

13 [Usage and generation of DataIDLists for E2E profile 2](#page-190-0) ................................... 191

14 [Not applicable requirements............................................................................](#page-204-0) 205

12.3 Provision of the Protection [Wrapper Interface on a ECU with COM](#page-189-0) 

8 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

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

9 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

<span id="page-8-0"></span>**1 Introduction and functional overview**

<span id="page-8-1"></span>**Figure 1-1: Example of faults mitigated by E2E protection** 

having requirements up to ASIL D.

**Microcontroller Drivers**

**Onboard Device Abstraction**

**OS-Application 2**

S4

**System Services Memory Services**

H3

IOC

Receiver 1

E2E protection wrapper

The E2E protectionallows the following:

be handled by the receiver SW-C.

attaching control data,

control data, and

By using E2E communication protection mechanisms, the faults in the

**Memory Hardware Abstraction**

particular for providing correct parameters the E2E Library routines.

communication link can be detected and handled at runtime.The E2E Library

**Microcontroller 1 / ECU 1**

Direct function call

provides mechanisms for E2E protection, adequate for safety-related communication

**Memory Drivers I/O Drivers**

**Communication Drivers**

**Communication Hardware Abstraction**

**Communication Services**

**OS-Application 1** Sender

> E2E protection wrapper

The algorithms of protection mechanisms are implemented in the E2E Library. The callers of the E2E Library are responsible for the correct usage of the library, in

1. It protects the safety-related data elements to be sent over the RTE by

To provide the appropriate solution addressing flexibility and standardization, AUTOSAR specifies a set of flexible E2E profiles that implementan appropriate combination of E2E protection mechanisms. Each specified E2E profile has a fixed

2. It verifies the safety-related data elements received from the RTE using this

3. It indicates that received safety-related data elements faulty,which then has to

stacks).

**Libraries**

Lib E2E **RTE**

Direct function call

The concept of E2E protection assumes that safety-related data exchange shall be protected at runtime against the effects of faults within the communication link (see [Figure 1-1\)](#page-8-1). Examples for such faults are random HW faults (e.g. corrupt registers of a CAN transceiver), interference (e.g. due to EMC), and systematic faults within the software implementing the VFB communication (e.g. RTE, IOC, COM and network

10 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

behavior, but it has some configuration options by function parameters (e.g. the

1. E2E Transformer (a new, standardized way to invoke E2E, introduced in

Regardless where E2E is executed, the E2E Protection is for data elements. The E2E Protection is performed on the serialized representation of data elements, on the

1. In case E2E Transformer is used, the serialization is performed by a

3. In case the COM callout is used, the serialization is done by the

A data element (and the corresponding signal group) is either completely E2E-

An I-PDU may carry several data elements (and corresponding signal groups). It is

An appropriate usage of the E2E Library alone is not sufficient to achieve a safe E2E communication according to ASIL D requirements. Solely the user is responsible to demonstrate that the selected profile provides sufficient error detection capabilitiesfor the considered network (e.g. by evaluation hardware failure rates, bit error rates, number of nodes in the network, repetition rate of messages and the usage of a

protected, or it is not protected. It is not possible to protect a part of it.

possible to independently E2E-protect a subset of these data elements.

transformer above E2E Transformer (COM-based transformer or Some/IP

2. In case E2E Protection Wrapper is used, the wrapper needs to serialize the data element into the serialized form of the corresponding signal group (in other words, the wrapper creates a part of I-PDU that represents the signal

communication stack (RTE, COM), so the callout operates directly on the

location of CRC in relation to the data, which are to be protected).

same bit layout as the one transmitted on the bus. This means:

group and at the same time the data element).

serialized signal groups in the I-PDU.

The E2E library is invoked from:

2. E2E Protection Wrapper 3. COM E2E Callout.

R4.2.1)

transformer).

gateway).

11 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

<span id="page-10-0"></span>**2 Acronyms and abbreviations**

can be found in the official AUTOSAR glossary [\[10\].](#page-11-2)

*Description:*

data.

Masquerade Masquerade (see [4.3.3.5\)](#page-16-4)

*Abbreviation / Acronym:*

Incorrect addressing

Incorrect sequence

Asymmetric information

in the AUTOSAR glossary appear in the glossary below.

Repetition Repetition of information (se[e4.3.3.1\)](#page-16-1) Loss Loss of information (see 4.3.3.2) Delay Delay of information (se[e4.3.3.3\)](#page-16-2) Insertion Insertion of information (se[e4.3.3.4\)](#page-16-3)

Corruption Corruption of information (se[e4.3.3.8\)](#page-16-7).

receivers (see [4.3.3.10\)](#page-17-2)

example, E2E\_PXXCheck() develops to the following two

(see [4.3.3.9\)](#page-17-1)

**Table 2-1: Acronyms and abbreviations**

E2E\_P01Check(),E2E\_P02Check().

All technical terms used in this document, except the ones listed in the table below,

Acronyms and abbreviations that have a local scope and therefore are not contained

E2E Library Short name for the End-to-End Communication Protection Library Data ID An identifier that uniquely identifies the message / data element /

Incorrect addressing of information (se[e4.3.3.6\)](#page-16-5).

Incorrect sequence of information (se[e4.3.3.7\)](#page-16-6).

Subset Information from a sender received by only a subset of the

Blocking Blocking access to a communication channel (see [4.3.3.11\)](#page-17-3)

In the whole document, there are many requirements that apply to all E2E Profiles at the same time.Such requirements are defined as one requirement that applies to all profiles at the same time. In case some names are profile dependent, then XX notation is used: if in a requirement appears the string containing XX, then it is developed to two strings with 01,02, 04, 05, 06respectively instead of XX. For

Asymmetric information sent from a sender to multiple receivers

12 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

<span id="page-11-0"></span>**3 Related documentation**

<span id="page-11-4"></span>[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

[5] Specification of BSW Scheduler

[6] Specification of Memory Mapping AUTOSAR\_SWS\_MemoryMapping.pdf

[7] Specification of CRC Routines AUTOSAR\_SWS\_CRCLibrary.pdf

[8] Specification of Platform Types AUTOSAR\_SWS\_PlatformTypes.pdf

<span id="page-11-6"></span>[11] Software Component Template

AUTOSAR\_TPS\_SystemTemplate.pdf

<span id="page-11-7"></span>[13] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_TPS\_SoftwareComponentTemplate.pdf

[9] Requirements on Libraries AUTOSAR\_SRS\_Libraries.pdf

<span id="page-11-2"></span>[10] AUTOSAR Glossary AUTOSAR\_TR\_Glossary.pdf

<span id="page-11-5"></span>[12] System Template

AUTOSAR\_SWS\_Scheduler.pdf

[4] Specification of COM AUTOSAR\_SWS\_COM.pdf

[2] AUTOSAR Layered Software Architecture AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

<span id="page-11-3"></span>[3] General Requirements on Basic Software Modules

<span id="page-11-1"></span>**3.1 Input documents**

13 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

<span id="page-12-0"></span>**3.2 Related standards and norms**

<span id="page-12-1"></span>[14] ISO 26262:2011 <http://www.iso.org/>

14 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**[UC\_E2E\_00255]**⌈ If the E2E Library is invoked at the level of data elements and 1:N communication model is used and the data elements are sent using more than one I-

<span id="page-13-0"></span>**4 Constraints and assumptions**

future AUTOSAR release, to support a configurable offset.

[UC\\_E2E\\_00072](#page-111-1) and [UC\\_E2E\\_00073.](#page-111-2)

E2E Profile 2 has in R4.2.1 a new setting offset. This offset can be conigured in the system template. However, the E2E Profile 2 specification does not support the case when offset is different than 0. The specification of E2E Profile 2 will be fixed in a

E2E Profile 1 in the "Double Data ID configuration"uses an implicit 2-byte Data ID, over which CRC8 is calculated. As a CRC over two different 2-byte numbers may result with the same CRC, some precautions must be taken by the user. See

E2E Profile 2 uses an implicit 1-byte Data ID, selected from a List of Data IDs

for details on the usage and generation of DataIDList for E2E profile 2.

<span id="page-13-2"></span>profile-specific position of the Counter (like for inter-ECU communication).

explicit sender-receiver communication, in 1:1 and 1:N multiplicities.⌋

particular client-server model) are not supported.

**4.1.1 Limitations when invoking library at the level of data elements**

In other words, if E2E Library is invoked at the level of data elements, then N:1 multiplicity, implicit communication, and remaining communication models (in

PDU, then all these I-PDUs shall have the same layout.⌋ (SRS\_E2E\_08528)

**[UC\_E2E\_00224]**⌈ If the E2E Library is invoked at the level of data elements (e.g. from SW-Cs or from E2E Protection Wrapper), then the communication shall be an

depending on each value of the counter, for calculation of the CRC. See chapter 13

If a given sender-receiver communication is only intra-ECU (within microcontroller), then it is not defined within the configuration what the layout of the serialized Data shall be. On the other side, as the communication is intra-ECU, on both sides the software is probably generated by the same RTE generator, so the decision on the layout can be specific to the generator. It is recommended to serialize the data to have the CRC at the profile-specific position of the CRC and the Counter at the

<span id="page-13-1"></span>**4.1 Limitations**

(SRS\_E2E\_08528)

15 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

mechanisms for the in-time detection of causes for faults or effects of faults as listed below can be used to design according safety concepts e.g. whichachieve freedom from interference between system elements sharing a common communication

**[UC\_E2E\_00226]**⌈ For each 1:N sender-receiver relationship the user of AUTOSAR

If a user of AUTOSAR needs a protected intra-ECU communication to implement a safety-related sender-receiver relationship,then a specific layout(not restricted to the

Currently AUTOSAR does not provide the functionality to describe and handlemore than one layout for the same data element (e.g. within theRTE) by using different protection mechanisms depending on Intra-ECU andInter-ECU communication. Thus, for a 1:N sender-receiver relationship the userof E2E-Library is responsible to select one appropriate layout for the to beprotected data elements. E.g. for a 1:N sender-receiver relationship the COMI-PDU layout can be used for the transmission of data elements protected byE2E-Library to receivers located within and without the

The library is applicable for the realization of safety-related automotive systems implemented by various SW-Cs distributed across different ECUsin a vehicle, interacting via communication links. The library may also be used for intra-ECU

This chapter provides some safety background information considered during the design ofthe E2E library, including the fault model for communication and definition of

<span id="page-14-1"></span>communication (e.g. between memory partitions or between CPUcores).

**4.3 Background information concerning functional safety**

With respect to the exchange of information in safety-related systems,the

shall define one specific layout to which the data elements that are going be protected by E2E-Library are mapped for data transmission.⌋ (SRS\_E2E\_08528)

**[UC\_E2E\_00326]**⌈ In case a user of AUTOSAR needs protected intra-ECU communication and protected inter-ECU communication to implement a safetyrelated sender-receiver relationship, the defined inter-ECU communication I-PDU

layout shall be used for both transmissions.⌋ ( SRS\_E2E\_08528)

needs of COM I-PDUs) can be defined and used.

**4.2 Applicability to automotive domains**

**4.3.1 Functional safety and communication**

infrastructure(see ISO 2626[2\[14\]](#page-12-1) part 6, annex D.2.4):

repetition of information;

loss of information;

<span id="page-14-0"></span>ECU.

<span id="page-14-2"></span>sources of faults.

16 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

 delay of information; insertion of information;

corruption of information;

communication faults arising from: 1. (systematic) software faults, 2. (random) hardware faults,

**4.3.2.1 Software faults**

a systematic nature.

diagnostics).

incorrect sequence of information;

masquerade or incorrect addressing of information;

<span id="page-15-0"></span>blocking access to a communication channel.

**4.3.2 Sources of faults in E2E communication**

3. transient faults due to external influences.

underrun of the sender (e.g. buffer empty).

**4.3.2.3 External influences, environmental stress**

**4.3.2.2 Random hardware faults**

mechanical stress (e.g. vibration).

These three sources are described in the sections below.

 asymmetric information sent from a sender to multiple receivers; information from a sender received by only a subset of the receivers;

E2Ecommunication protection aims to detect and mitigate thecauses for or effects of

Software likecommunication stack modules and RTE may contain faults, which are of

always appear when the circumstances (e.g. trigger conditions for the root-cause)are the same. The consequences of software faults can be failures of the communication like interruption of sending of data, overrun of the receiver (e.g. buffer overflow), or

To prevent(or to handle) resulting failures the appropriatetechnical measuresto detect and handle such faults (e.g.program flow monitoring or E2E) have to beconsidered.

A random hardware fault is typically the result ofelectrical overload, degradation, aging or exposure toexternal influences (e.g. environmental stress) of hardware parts. A random hardware fault cannot be avoided completely, but its probability can

be evaluated and appropriate technical measures can be implemented (e.g.

This includes influences like EMI, ESD, humidity,corrosion,temperature or

Systematic faultsmayoccur in any stage of the system's life cycle including specification, design, manufacturing, operation, and maintenance, and they will

17 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

<span id="page-16-0"></span>**4.3.3 Communication faults**

**4.3.3.1 Repetitionof information**

**4.3.3.2 Loss of information** 

**4.3.3.3 Delay of information**

**4.3.3.4 Insertionof information**

<span id="page-16-5"></span>authentic information by a receiver.

**4.3.3.7 Incorrect sequence of information**

A type of communication fault, which changes information.

**4.3.3.6 Incorrect addressing**

<span id="page-16-7"></span>stream of transmitted information.

**4.3.3.8 Corruption of information**

<span id="page-16-6"></span>or by an incorrect receiver.

<span id="page-16-4"></span>transmitted information.

**4.3.3.5 Masquerading**

<span id="page-16-2"></span>from a stream of transmitted information.

<span id="page-16-1"></span>Relevant faults related to the exchange of information are listed in this section.

A type of communication fault, were information is received more than once.

A type of communication fault, were information or parts of information are removed

<span id="page-16-3"></span>A type of communication fault, were information is received later than expected.

A type of communication fault, were non-authentic information is accepted as

A type of communication fault, were additional information is inserted into a stream of

A type of communication fault, were information is accepted from an incorrect sender

A type of communication fault, which modifies the sequence of the information in a

18 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

<span id="page-17-1"></span>**4.3.3.9 Asymmetric information sent from a sender to multiple receivers**

**4.3.3.10 Information from a sender received by only a subset of the** 

**4.3.3.11 Blocking access to a communication channel**

**4.4 Implementation of the E2E Library**

<span id="page-17-2"></span>the same sender.

<span id="page-17-0"></span>blocked.

**receivers**

domain.⌋ (SRS\_E2E\_08527)

A type of communication fault, were receivers do receive different information from

<span id="page-17-3"></span>A type of communication fault, were some receivers do not receive the information.

A type of communication fault, were the access to a communication channel is

**[SWS\_E2E\_00050]**⌈ The implementation of the E2E Library shall comply with the requirements for the development of safety-related software for the automotive

The ASIL assigned to the requirements implemented by the E2E library depends on the safety concept of a particular system. Depending on that application, the E2E Library at least may need to comply with an ASIL A, B, C or D development process. Therefore, it may be most efficient to develop the library according to the highest

**[SWS\_E2E\_00311]**⌈ The configuration of the E2E Library and of the code invoking it (e.g. E2E wrapper or E2E callouts) shall be implemented and configured (including

configuration options used from other subsystems, e.g. COM signal to I-PDU mapping) according to the requirements for the development of safety-related

ASIL, which enables to use the same library for lower ASILs as well.

software for the automotive domain.⌋ (SRS\_E2E\_08528)

19 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

<span id="page-18-0"></span>**5 Dependencies to/from other modules**

02, …representing the profile) and E2E\_SM.c (for E2E state

partsspecific of each profile.⌋ (SRS\_E2E\_08528)

**5.1.2 Dependency on CRC library**

library by E2E library in >=R4.0 and R3.2.

1. There is an additional parameter Crc\_IsFirstCall

This results with a different value of computed CRC of a given buffer.

**[SWS\_E2E\_00048]**⌈ E2E library shall be built of the following files: E2E.h (common header), E2E.c (implementation of common parts),E2E\_PXX.c (where XX: e.g. 01,

**[SWS\_E2E\_00215]**⌈ Files E2E\_PXX.c and E2E.h shall contain implementation

The below requirement is redundant with above ones, but important to be stated

It is important to note that the function Crc\_CalculateCRC8 of CRC library / CRC routines have changed is functionality since R4.0, i.e. it is different in R3.2 and

2. The function has different start value and different XOR values (changed from

To have the same results of the functions E2E\_P01Protect() and E2E\_P02Check() in >=R4.0 and R3.2, while using differently functioning CRC library, E2E "compensates" different behavior of the CRC library. This results with different invocation of the CRC

**[SWS\_E2E\_00115]**⌈ E2E library files (i.e. E2E\_\*.\*) shall not include any RTE

<span id="page-18-1"></span>**5.1.1 Required file structure**

machine).⌋ (SRS\_E2E\_08528)

<span id="page-18-2"></span>files.⌋ (SRS\_E2E\_08528)

0x00 to OxFF).

explicitly:

>=R4.0:

20 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

<span id="page-19-0"></span>**6 Requirements traceability**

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

SRS\_BSW\_00162 The AUTOSAR Basic Software

abstraction layer

SRS\_BSW\_00101 The Basic Software Module

common standard.

provide version and identification information

perform a pre-processor check of the versions of all imported

Layer (MCAL) may not have hard coded horizontal interfaces

Abstraction Layer (MCAL) shall not be processor and compiler

C language shall conform to the MISRA C 2012 Standard.

documented according to a

Basic SW Modules shall be documented for a defined configuration for all supported

shall be able to initialize variables and hardware in a separate initialization function

SRS\_BSW\_00158 - SWS\_E2E\_NA\_00294

Basic Software shall support a tool based configuration

Basic SW module shall be readable for human beings

shall provide a hardware

SRS\_BSW\_00164 The Implementation of interrupt SWS\_E2E\_NA\_00294

shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

modules above the µC

**Requirement Description Satisfied by**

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

SWS\_E2E\_NA\_00294

21 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

service routines shall be done by the Operating System, complex drivers or modules

constraints to enable plausibility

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

Modules shall not define global data in their header files, but in

Modules shall indicate all global data with read-only purposes by

platform independent

SRS\_BSW\_00305 Data types naming convention SWS\_E2E\_NA\_00294

necessary information

Modules shall only export information needed by other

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

the C file

SRS\_BSW\_00309 All AUTOSAR Basic Software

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

SWS\_E2E\_NA\_00294

SWS\_E2E\_00216, SWS\_E2E\_NA\_00294

SWS\_E2E\_00047

22 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

explicitly assigning the const

separate the interrupt frame definition from the service

Software Module file shall provide version numbers in the

AUTOSAR Basic Software Modules shall be enumerated according specific rules

Modules shall check passed API parameters for validity

routines and functions that are running in interrupt context shall

Modules shall avoid the duplication of code

runtime is critical

status information

macros instead of functions where source code is used and

shall strictly separate error and

shall be specified if it is called from interrupt context or not

shall provide an XML file that contains the meta data

SRS\_BSW\_00327 Error values naming convention SWS\_E2E\_NA\_00294

SRS\_BSW\_00310 API naming convention SWS\_E2E\_NA\_00294 SRS\_BSW\_00312 Shared code shall be reentrant SWS\_E2E\_NA\_00294

keyword

SRS\_BSW\_00314 All internal driver modules shall

routine

header file

SRS\_BSW\_00323 All AUTOSAR Basic Software

SRS\_BSW\_00325 The runtime of interrupt service

be kept short

SRS\_BSW\_00328 All AUTOSAR Basic Software

SRS\_BSW\_00330 It shall be allowed to use

SRS\_BSW\_00331 All Basic Software Modules

SRS\_BSW\_00333 For each callback function it

SRS\_BSW\_00334 All Basic Software Modules

convention

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00337 Classification of development errors

SRS\_BSW\_00341 Module documentation shall

SRS\_BSW\_00339 Reporting of production relevant error status

contains all needed

SRS\_BSW\_00335 Status values naming

SRS\_BSW\_00318 Each AUTOSAR Basic

SRS\_BSW\_00321 The version numbers of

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

SWS\_E2E\_NA\_00294

23 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

informations SRS\_BSW\_00342 It shall be possible to create an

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

Modules callback functions are allowed to have parameters

SRS\_BSW\_00361 All mappings of not SWS\_E2E\_NA\_00294

functions implemented by AUTOSAR Basic Software Modules shall be void

target and compiler specific scope shall be placed and organized in a single type

Modules shall allow the enabling/disabling of detection and reporting of development

Modules shall provide at least a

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

SRS\_BSW\_00360 AUTOSAR Basic Software

void if possible

SRS\_BSW\_00358 The return type of init()

type header file

SRS\_BSW\_00347 A Naming seperation of

AUTOSAR ECU out of modules provided as source code and modules provided as object

and configuration of Basic SW modules shall be preferably in

SWS\_E2E\_00049, SWS\_E2E\_NA\_00294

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

24 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

standardized keywords of compiler specific scope shall be placed and organized in a compiler specific type and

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

group configuration parameters that are defined for the same

SRS\_BSW\_00385 List possible error notifications SWS\_E2E\_NA\_00294

least in the description

SRS\_BSW\_00381 - SWS\_E2E\_NA\_00294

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

SRS\_BSW\_00388 Containers shall be used to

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

25 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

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

SRS\_BSW\_00406 A static status variable denoting SWS\_E2E\_NA\_00294

unique within the module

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

26 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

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

SRS\_BSW\_00423 BSW modules with AUTOSAR SWS\_E2E\_NA\_00294

pointer to a configuration structure as single parameter

SRS\_BSW\_00412 - SWS\_E2E\_NA\_00294

modules from Dem configuration

existence of the API

module is called SRS\_BSW\_00407 Each BSW module shall provide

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

27 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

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

Template SRS\_BSW\_00424 BSW module main processing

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

28 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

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

SRS\_BSW\_00467 The init / deinit services shall SWS\_E2E\_NA\_00294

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

SWS\_E2E\_00050, SWS\_E2E\_00158, SWS\_E2E\_00160, SWS\_E2E\_00161, SWS\_E2E\_00166, SWS\_E2E\_00338, SWS\_E2E\_00339, SWS\_E2E\_00349, SWS\_E2E\_00350, SWS\_E2E\_00373, SWS\_E2E\_00379, SWS\_E2E\_00382, SWS\_E2E\_00385, SWS\_E2E\_00387, SWS\_E2E\_00390, SWS\_E2E\_00391, SWS\_E2E\_00393, SWS\_E2E\_00446, SWS\_E2E\_00447, SWS\_E2E\_00449, SWS\_E2E\_00450, SWS\_E2E\_00452, SWS\_E2E\_00455, SWS\_E2E\_00457, SWS\_E2E\_00458, SWS\_E2E\_00460, SWS\_E2E\_00572, SWS\_E2E\_00573, SWS\_E2E\_00574, SWS\_E2E\_00575, SWS\_E2E\_00576, SWS\_E2E\_00577, SWS\_E2E\_00578, SWS\_E2E\_00579, SWS\_E2E\_00580, SWS\_E2E\_00581, UC\_E2E\_00304, UC\_E2E\_00317,

29 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

SRS\_E2E\_08528 E2E library shall provide E2E SWS\_E2E\_00011, SWS\_E2E\_00017,

UC\_E2E\_00328

only be called by BswM or

production error detection

the ability to heal from

production errors and extended

detection of production errors -

previously detected production

production errors with the same

AUTOSAR BSW modules shall

selection errors shall follow a

shall follow a naming rule

buffer alignments internally

profiles, in a form of library

SRS\_BSW\_00473 Classification of transient faults SWS\_E2E\_NA\_00294

SRS\_BSW\_00478 Timing limits of main functions SWS\_E2E\_NA\_00294

EcuM

SRS\_BSW\_00470 Execution frequency of

SRS\_BSW\_00471 Do not cause dead-locks on

errors

root cause.

SRS\_BSW\_00479 Interfaces for handling request

SRS\_BSW\_00480 NullPointer Errors shall follow a naming rule

naming rule

SRS\_BSW\_00482 Get Version Informationfunction

SRS\_BSW\_00483 BSW Modules shall handle

SRS\_E2E\_08527 E2E library shall provide E2E

functions

SRS\_BSW\_00481 Invalid configuration set

be specified in C90

from external devices

SRS\_BSW\_00477 The functional interfaces of

SRS\_BSW\_00472 Avoid detection of two

SRS\_BSW\_00469 Fault detection and healing of

production errors

SWS\_E2E\_00018, SWS\_E2E\_00020, SWS\_E2E\_00021, SWS\_E2E\_00033, SWS\_E2E\_00048, SWS\_E2E\_00110, SWS\_E2E\_00115, SWS\_E2E\_00152, SWS\_E2E\_00153, SWS\_E2E\_00154, SWS\_E2E\_00158, SWS\_E2E\_00160, SWS\_E2E\_00161, SWS\_E2E\_00166, SWS\_E2E\_00200, SWS\_E2E\_00215, SWS\_E2E\_00311, SWS\_E2E\_00314, SWS\_E2E\_00318, SWS\_E2E\_00319, SWS\_E2E\_00320, SWS\_E2E\_00321, SWS\_E2E\_00322, SWS\_E2E\_00323, SWS\_E2E\_00324, SWS\_E2E\_00325, SWS\_E2E\_00379, SWS\_E2E\_00380, SWS\_E2E\_00381, SWS\_E2E\_00382, SWS\_E2E\_00383, SWS\_E2E\_00384, SWS\_E2E\_00385, SWS\_E2E\_00386, SWS\_E2E\_00387, SWS\_E2E\_00388, SWS\_E2E\_00389, SWS\_E2E\_00390, SWS\_E2E\_00391, SWS\_E2E\_00392, SWS\_E2E\_00476, SWS\_E2E\_00477, SWS\_E2E\_00568, SWS\_E2E\_00570, SWS\_E2E\_00571, UC\_E2E\_00051, UC\_E2E\_00053, UC\_E2E\_00055, UC\_E2E\_00057, UC\_E2E\_00061, UC\_E2E\_00062, UC\_E2E\_00063, UC\_E2E\_00071, UC\_E2E\_00072, UC\_E2E\_00073, UC\_E2E\_00087, UC\_E2E\_00089, UC\_E2E\_00170, UC\_E2E\_00173, UC\_E2E\_00192, UC\_E2E\_00202, UC\_E2E\_00203, UC\_E2E\_00204, UC\_E2E\_00205, UC\_E2E\_00206, UC\_E2E\_00207, UC\_E2E\_00208, UC\_E2E\_00209, UC\_E2E\_00213, UC\_E2E\_00224, UC\_E2E\_00226, UC\_E2E\_00230, UC\_E2E\_00232, UC\_E2E\_00233, UC\_E2E\_00235, UC\_E2E\_00237, UC\_E2E\_00239, UC\_E2E\_00242, UC\_E2E\_00248, UC\_E2E\_00249, UC\_E2E\_00250, UC\_E2E\_00251, UC\_E2E\_00255, UC\_E2E\_00256, UC\_E2E\_00257, UC\_E2E\_00258, UC\_E2E\_00259, UC\_E2E\_00262, UC\_E2E\_00264, UC\_E2E\_00266, UC\_E2E\_00268, UC\_E2E\_00270, UC\_E2E\_00271, UC\_E2E\_00272, UC\_E2E\_00273, UC\_E2E\_00274, UC\_E2E\_00275, UC\_E2E\_00277, UC\_E2E\_00278, UC\_E2E\_00280, UC\_E2E\_00288, UC\_E2E\_00289, UC\_E2E\_00290, UC\_E2E\_00292, UC\_E2E\_00293, UC\_E2E\_00297, UC\_E2E\_00301, UC\_E2E\_00308, UC\_E2E\_00313, UC\_E2E\_00315, UC\_E2E\_00320, UC\_E2E\_00326,

30 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

SRS\_E2E\_08534 E2E library shall provide

separate error flags and error

UC\_E2E\_00465

SWS\_E2E\_00021, SWS\_E2E\_00022, SWS\_E2E\_00047, SWS\_E2E\_00154,

profiles, where each E2E profile completely defines a particular

safety protocol

SWS\_E2E\_00214, SWS\_E2E\_00336, SWS\_E2E\_00337, SWS\_E2E\_00437, SWS\_E2E\_00439, SWS\_E2E\_00441, SWS\_E2E\_00444, SWS\_E2E\_00542, SWS\_E2E\_00543, SWS\_E2E\_00563, SWS\_E2E\_00565, SWS\_E2E\_00568,

SWS\_E2E\_00334, SWS\_E2E\_00335, SWS\_E2E\_00336, SWS\_E2E\_00338, SWS\_E2E\_00339, SWS\_E2E\_00340, SWS\_E2E\_00342, SWS\_E2E\_00343, SWS\_E2E\_00344, SWS\_E2E\_00347, SWS\_E2E\_00349, SWS\_E2E\_00350, SWS\_E2E\_00351, SWS\_E2E\_00352, SWS\_E2E\_00353, SWS\_E2E\_00370, SWS\_E2E\_00371, SWS\_E2E\_00373, SWS\_E2E\_00377, SWS\_E2E\_00378, SWS\_E2E\_00393, SWS\_E2E\_00437, SWS\_E2E\_00438, SWS\_E2E\_00439, SWS\_E2E\_00440, SWS\_E2E\_00441, SWS\_E2E\_00443, SWS\_E2E\_00444, SWS\_E2E\_00445, SWS\_E2E\_00446, SWS\_E2E\_00447, SWS\_E2E\_00448, SWS\_E2E\_00449, SWS\_E2E\_00450, SWS\_E2E\_00451, SWS\_E2E\_00452, SWS\_E2E\_00453, SWS\_E2E\_00454, SWS\_E2E\_00455, SWS\_E2E\_00456, SWS\_E2E\_00457, SWS\_E2E\_00458, SWS\_E2E\_00459, SWS\_E2E\_00460, SWS\_E2E\_00461, SWS\_E2E\_00462, SWS\_E2E\_00542, SWS\_E2E\_00544, SWS\_E2E\_00545, SWS\_E2E\_00546, SWS\_E2E\_00547, SWS\_E2E\_00548, SWS\_E2E\_00549, SWS\_E2E\_00550, SWS\_E2E\_00551, SWS\_E2E\_00552, SWS\_E2E\_00553, SWS\_E2E\_00554, SWS\_E2E\_00555, SWS\_E2E\_00556, SWS\_E2E\_00557, SWS\_E2E\_00558, SWS\_E2E\_00559, SWS\_E2E\_00560, SWS\_E2E\_00561, SWS\_E2E\_00562, SWS\_E2E\_00563, SWS\_E2E\_00564, SWS\_E2E\_00565, SWS\_E2E\_00567, SWS\_E2E\_00572, SWS\_E2E\_00573, SWS\_E2E\_00574, SWS\_E2E\_00575, SWS\_E2E\_00576, SWS\_E2E\_00577, SWS\_E2E\_00578, SWS\_E2E\_00579, SWS\_E2E\_00580, SWS\_E2E\_00581, UC\_E2E\_00236, UC\_E2E\_00316

SWS\_E2E\_00569

UC\_E2E\_00170

31 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

SWS\_E2E\_NA\_00294

counters for each type of detected communication failure

SRS\_E2E\_08537 When using E2E Profiles 1/2,

SRS\_E2E\_08539 An E2E protection mechanism

SRS\_LIBS\_00001 The functional behavior of each

configurable

library functions shall not be

detected by E2E

SRS\_E2E\_08535 - SWS\_E2E\_NA\_00294

SW-Cs shall tolerate at least one received data element that is invalid/corrupted but not

for inter-ECU communication of large data shall be provided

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

32 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

SRS\_LIBS\_00002 A library shall be operational

SRS\_LIBS\_00003 A library shall be operational

SRS\_LIBS\_00004 Using libraries shall not pass

SRS\_LIBS\_00005 Each library shall provide one

interface

SRS\_LIBS\_00008 For a given function prototype

SRS\_LIBS\_00009 All library functions shall be reentrant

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

or memory usage

a large data block

SRS\_LIBS\_00017 Usage of macros should be avoided

SRS\_LIBS\_00016 A SW-C may use a non-

SRS\_LIBS\_00007 Using a library should be documented

application SW-Cs

until the shutdown

through a port interface

header file with its public

name, the behavior and the parameters shall not evolve once it is a part of an AUTOSAR final release

specific types in the library header file if and only if they are not yet defined by AUTOSAR

names shall start with "Library

check at runtime of the value of input parameters, shall be listed

the microcontroller so that the library code is shared between

AUTOSAR library available on

different calculation methods, optimizing either performance

step-by-step-wise calculation of

structure shall be allowed

before all BSW modules and

SWS\_E2E\_NA\_00294

SWS\_E2E\_NA\_00294

33 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

SRS\_LIBS\_08525 The CRC library shall support

polynomials

SRS\_LIBS\_08526 The CRC Library shall support

calculation

the standard generator

current standards of CRC

34 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

<span id="page-33-0"></span>**7 Functional specification**

document 849 "E2E Protocol Specification".

<span id="page-33-1"></span>collected in the following sub section(s).

**7.1 Error classification**

call RTE.⌋ (SRS\_BSW\_00339)

each other.

The main part of the functional specification is given in the AUTOSAR Foundation

Platform dependent functional specifications extending the protocol specifications are

Libraries have no configuration and therefore a tracing of development errors cannot be disabled or enabled. Thus, there is no possibility to classify errors detected by library-internal mechanisms as development or production errors. Moreover, Libraries

cannot call BSW modules (e.g. DEM or DET). Therefore, the errors detected by library-internal mechanisms are reported to callers synchronously. Note that both CRC Library and E2E Library are not BSW Modules; Libraries are allowed to call

**[SWS\_E2E\_00049]**⌈ The E2E library shall not contain library-internal mechanisms

**[SWS\_E2E\_00011]**⌈ The E2E Library shall report errors detected by library-internal mechanisms to callers of E2E functions through return value.⌋ (SRS\_E2E\_08528)

**[SWS\_E2E\_00216]**⌈ The E2E Library shall not call BSW modules for error reporting (in particular DEM and DET), nor for any other purpose. The E2E Library shall not

for error detectionto be traced as development errors.⌋ (SRS\_BSW\_00369)

**Related code Value** 

E2E\_E\_INPUTERR\_NULL 0x13

E2E\_E\_INPUTERR\_WRONG 0x17

E2E\_E\_INTERR 0x19

E2E\_E\_WRONGSTATE 0x1A

**[hex]**

35 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**[SWS\_E2E\_00047]**⌈ The following error flags for errors shall be used by all E2E

Development error or Integration error

Development error or Integration error

Development error or Integration error

integration error

Function completed successfully N/A E2E\_E\_OK 0x00

There is no need that there is Hamming distance between error codes, as the codes

SWS E2E does not provide any requirements on the extent of usage of program flow monitoring (e.g. quantity of checkpoints to use within). This is left to the implementer, which shall consider ISO 26262 requirements (e.g. table 4 from ISO 26262-6, which highly recommends control flow monitoring for ASIL C/D and recommends it for ASIL

E2E\_PXXCheckshallhandle the errors/stati defined in SWS\_E2E\_00047 according to

In other words, the E2E libary does not define any integration errors for itself, it does not call DEM nor DET. However, the caller of E2E library uses the return values of

The range 0x80..0xFE is foreseen only for extending the AUTOSAR profiles with

B). In case a specific implementation uses program flow monitoring, then the

**[UC\_E2E\_00313]**⌈ The caller of the E2E functions E2E\_PXXProtect() /

the column "How do caller of E2E shall handle it".⌋ (SRS\_E2E\_08528)

E2E functions and does the corresponding error handling.

**shall handle it**

**Type or error or status How do caller of E2E** 

Function executed in wrong state Development error or

⌋ (SRS\_BSW\_00337, SRS\_BSW\_00323, SRS\_E2E\_08534)

Library functions:

a NULL pointer

At least one pointer parameter is

At least one input parameter is erroneous, e.g. out of range

are not transmitted over the bus.

vendor specific return values.

E2E\_E\_INTERR is to be used.

An internal library error has occurred (e.g. error detected by program flow monitoring, violated

invariant or postcondition)

36 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

<span id="page-35-0"></span>**8 API specification**

**8.1 Imported types**

**[SWS\_E2E\_00017]** ⌈

<span id="page-35-2"></span>⌋ (SRS\_E2E\_08528)

the following rules:

1. The offset is in bits,

callers.

**8.2 Type definitions**

This chapter specifies the API of E2E Library.

<span id="page-35-1"></span>provided by table specification items (e.g. [SWS\_E2E\_00018]).

*Module Header File Imported Type* Std\_Types StandardTypes.h Std\_ReturnType

Moreover, different CPU-specific bit order is also irrelevant.

Example 1 - Counter with bit offset = 8 on MSB microcontroller:

Members of the configuration structures(e.g. in Figure 8-1) are in alphabetical order. However, for implementation, the sequence of members of this data structure is

In this chapter, all types and #defines included from the following files are listed:

StandardTypes.h Std\_VersionInfoType

This chapter defines the data types defined by E2E Library that are visible to the

Some attributes shown below define data offset. The offset is defined according to

2. Within a byte, bits are numbered from 0 upwards, with bit 0 being the least significant bit (regardless of the microcontroller or bus endianness).

Because CRC and counter fit to 1 byte, there is no issue of byte order (endianness).

**Data[0]** 7 6 5 4 3 2 1 0

**Data[1]** 15 14 13 12 11 10 9 8

**Data[2]** 23 22 21 20 19 18 17 16

**MSB LSB**

CRC with bit offset 0

User data with bit offset 20 User data with bit offset 16

User data with bit offset 12 Counter with offset 8

> «enumeration» E2E\_P01Types:: E2E\_P01DataIDMode E2E\_P01\_DATAID\_BOTH = 0 E2E\_P01\_DATAID\_ALT = 1 E2E\_P01\_DATAID\_LOW = 2 E2E\_P01\_DATAID\_NIBBLE = 3

first order.

CounterOffset shall be a multiple of 4. In variants 1A, 1B, and 1C, CounterOffset is 8.

\*Data) in MSB first order. The offset shall be a multiple of 8. In variants 1A, 1B, and 1C,

masquerading. There are some constraints on the selection of ID values, described in section "Configuration constraints on

the high byte of Data ID. This parameter is used by E2E Library only if DataIDMode = E2E\_P01\_DATAID\_NIBBLE (otherwise it is ignored by E2E

For DataIDMode different than E2E\_P01\_DATAID\_NIBBLE, DataIDNibbleOffset shall be

CRCOffset is 0.

Data IDs".

Library).

protection against

37 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

Note: Since AUTOSAR 4.1.1, type names were renamed. If an existing application using E2E Library requires compatibility of interfaces to previous release versions,

*Element:* uint16 CounterOffset Bit offset of Counter in MSB

uint16 CRCOffset Bit offset of CRC (i.e. since

uint16 DataID A unique identifier, for

uint16 DataIDNibbleOffset Bit offset of the low nibble of

then the header file E2E.h shall contain following type definitions: typedef E2E\_P01ProtectStateType E2E\_P01SenderStateType; typedef E2E\_P01CheckStateType E2E\_P01ReceiverStateType; typedef E2E\_P01CheckStatusType E2E\_P01ReceiverStatusType;

<span id="page-36-0"></span>**8.2.1 E2E Profile 1 types**

- CounterOffset: uint16 - CRCOffset: uint16 - DataID: uint16

- SyncCounterInit: uint8

**[SWS\_E2E\_00018]** ⌈

*Type:* Structure

- DataIDMode: E2E\_P01DataIDMode - DataIDNibbleOffset: uint16 - DataLength: uint16 - MaxDeltaCounterInit: uint8 - MaxNoNewOrRepeatedData: uint8

**Figure 8-1: E2E Profile 1 configuration**

*Name:* E2E\_P01ConfigType

**8.2.1.1 E2E\_P01ConfigType**

«structure» E2E\_P01Types::E2E\_P01ConfigType

E2E\_P01DataIDMode DataIDMode Inclusion mode of ID in CRC

uint16 DataLength Length of data, in bits. The

uint8 MaxDeltaCounterInit Initial maximum allowed gap

uint8 MaxNoNewOrRepeatedDataThe maximum amount of

uint8 SyncCounterInit Number of Data required for

initialized to 0 (even if it is ignored by E2E Library).

computation (both bytes, alternating, or low byte only of

value shall be a multiple of 8

between two counter values of two consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounterInit is 1, then at the next reception the receiver can accept Counters with values 2 and 3, but not 4.

Note that if the receiver does not receive new Data at a consecutive read, then the receiver increments the

missing or repeated Data which the receiver does not expect to

validating the consistency of the counter that must be received with a valid counter (i.e. counter within the allowed

tolerance by 1.

exceed under normal communication conditions.

lock-in range) after the detection of an unexpected behavior of a received counter.

configuration) This is used in E2E variant 1A.

is included. This is used in E2E variant 1B.

and low byte, depending on parity of the counter (alternating ID configuration). For an even counter, the low byte is included. For an odd counter, the high byte

E2E\_P01\_DATAID\_ALT 1One of the two bytes byte is included, alternating high

ID included).

and shall be ≤ 240.

38 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*Description:* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 1. For each transmitted Data, there is an instance of this typedef.

Note: The values for the enumeration constants are specified on the associated UML

*Range:* E2E\_P01\_DATAID\_BOTH 0 Two bytes are included in the CRC (double ID

*Available via:* E2E.h ⌋ (SRS\_E2E\_08528)

**[SWS\_E2E\_00200]** ⌈

diagram.

**8.2.1.2 E2E\_P01DataIDMode**

*Name:* E2E\_P01DataIDMode

*Type:* Enumeration

next Data. The initial value is 0, which means that the first Data will have the counter 0. After the protection by the Counter, the Counter is incremented modulo 0xF. The value 0xF is skipped (after 0xE the next is 0x0), as 0xF value represents the error value. The four high

«enumeration» E2E\_P01Types::E2E\_P01CheckStatusType

received. If no data has been yet

E2E\_P01STATUS\_OK = 0x00 E2E\_P01STATUS\_NONEWDATA = 0x01 E2E\_P01STATUS\_WRONGCRC = 0x02 E2E\_P01STATUS\_SYNC = 0x03 E2E\_P01STATUS\_INITIAL = 0x04 E2E\_P01STATUS\_REPEATED = 0x08 E2E\_P01STATUS\_OKSOMELOST = 0x20 E2E\_P01STATUS\_WRONGSEQUENCE = 0x40

used. This is applicable if the IDs in a particular system

the low nibble of the high byte is transmitted along with the data (i.e. it is explicitly included), the high nibble of the high byte is not used. This is applicable for the IDs

up to 12 bits. This is used in E2E variant 1C.

bits are always 0.

E2E\_P01\_DATAID\_LOW 2Only the low byte is included, the high byte is never

E2E\_P01\_DATAID\_NIBBLE 3 The low byte is included in the implicit CRC calculation,

are 8 bits.

*Description:* The Data ID is two bytes long in E2E Profile 1. There are four inclusion modes how the implicit two-byte Data ID is included in the one-byte CRC.

*Element:* uint8 Counter Counter to be used for protecting the

Note: The values for the enumeration constants are specified on the associated UML diagram. Note that in previous SWS E2E versions, E2E\_P01STATUS\_OK was equal

*Description:* State of the sender for a Data protected with E2E Profile 1.

*Available via:* E2E.h ⌋ (SRS\_E2E\_08528)

**[SWS\_E2E\_00020]** ⌈

*Type:* Structure

*Available via:* E2E.h ⌋ (SRS\_E2E\_08528)

to 0x10.

**8.2.1.4 E2E\_P01CheckStateType**

«structure» E2E\_P01Types::E2E\_P01CheckStateType

**Figure 8-2: E2E Profile 1 check state type**

*Name:* E2E\_P01CheckStateType

+ LastValidCounter: uint8 + LostData: uint8 + MaxDeltaCounter: uint8 + NewDataAvailable: boolean + NoNewOrRepeatedDataCounter: uint8 + Status: E2E\_P01CheckStatusType

+ SyncCounter: uint8 + WaitForFirstData: boolean

**[SWS\_E2E\_00021]** ⌈

*Type:* Structure

**8.2.1.3 E2E\_P01ProtectStateType**

*Name:* E2E\_P01ProtectStateType

39 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*Element:* uint8 LastValidCounter Counter value most recently

messages.

E2E Library.

function.

function.

was repeated.

according to communication medium, the

CRC is correct, the Counter is incremented by 1 with respect to the

uint8 MaxDeltaCounter MaxDeltaCounter specifies the

boolean WaitForFirstData If true means that no correct data

boolean NewDataAvailable Indicates to E2E Library that a new

uint8 LostData Number of data (messages) lost

E2E\_P01CheckStatusType Status Result of the verification of the

uint8 SyncCounter Number of Data required for

uint8 NoNewOrRepeatedDataCounterAmount of consecutive reception

received, then the value is 0x0. After each reception, the counter is updated with the value received.

maximum allowed difference between two counter values of consecutively received valid

(with correct Data ID and CRC) has been yet received after the receiver initialization or reinitialization.

data is available for Library to be checked. This attribute is set by the E2E Library caller, and not by the

since reception of last valid one. This attribute is set only if Status equals E2E\_P01STATUS\_OK or E2E\_P01STATUS\_OKSOMELOST. For other values of Status, the value of LostData is undefined. E2E\_P01CheckStatusType Status Result of the verification of the Data, determined by the Check

Data, determined by the Check

validating the consistency of the counter that must be received with a valid counter (i.e. counter within the allowed lock-in range) after the

cycles in which either (1) there was no new data, or (2) when the data

detection of an unexpected behavior of a received counter.

40 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*Range:* E2E\_P01STATUS\_OK 0x00 OK: The new data has been received

*Description:*State of the receiver for a Data protected with E2E Profile 1.

*Available via:*

E2E.h

*Type:* Enumeration

**[SWS\_E2E\_00022]** ⌈

⌋ (SRS\_E2E\_08528, SRS\_E2E\_08534)

*Name:* E2E\_P01CheckStatusType

**8.2.1.5 E2E\_P01CheckStatusType**

most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that no Data has been lost since

invoked but no new Data is not available

according to communication medium, but 1. the CRC is incorrect (applicable for all

2. the low nibble of the high byte of Data ID is incorrect (applicable only for E2E Profile 1 with E2E\_P01DataIDMode =

The two above errors can be a result of corruption, incorrect addressing or

received after detection of an unexpected behavior of counter. The data has a correct CRC and a counter within the expected range with respect to the most recent Data received, but the determined continuity check for the counter is not

according to communication medium, the CRC is correct, but this is the first Data since the receiver's initialization or reinitialization, so the Counter cannot be

according to communication medium, the

identical to the most recent Data received

according to communication medium, the

\_OKSOMELOST. This means that some

according to communication medium, the CRC is correct, but the Counter Delta is

MaxDeltaCounter) with respect to the

CRC is correct, but the Counter is

with Status \_INITIAL, \_OK, or

CRC is correct, the Counter is incremented by DeltaCounter (1 < DeltaCounter = MaxDeltaCounter) with respect to the most recent Data received

with Status \_INITIAL, \_OK, or

Data in the sequence have been probably lost since the last correct/initial reception, but this is within the configured

the last correct data reception.

since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed.

E2E Profile 1 configurations) or

E2E\_P01\_DATAID\_NIBBLE).

masquerade.

finalized yet.

verified yet.

\_OKSOMELOST.

tolerance range.

too big (DeltaCounter >

E2E\_P01STATUS\_NONEWDATA 0x01 Error: the Check function has been

E2E\_P01STATUS\_WRONGCRC 0x02 Error: The data has been received

E2E\_P01STATUS\_SYNC 0x03 NOT VALID: The new data has been

E2E\_P01STATUS\_INITIAL 0x04 Initial: The new data has been received

E2E\_P01STATUS\_REPEATED 0x08 Error: The new data has been received

E2E\_P01STATUS\_OKSOMELOST 0x20 OK: The new data has been received

E2E\_P01STATUS\_WRONGSEQUENCE 0x40 Error: The new data has been received

41 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This

sequence have been probably lost since

means that too many Data in the

the last correct/initial reception.

shall be a multiple of 8.

masquerading.

with counter 1 and

the tolerance by 1.

of a received counter.

but not 4.

Data IDs for protection against

consecutively received valid Data. For example, if the receiver gets Data

MaxDeltaCounterInit is 1, then at the next reception the receiver can accept Counters with values 2 and 3,

Note that if the receiver does not receive new Data at a consecutive read, then the receiver increments

repeated Data which the receiver does not expect to exceed under normal communication conditions.

validating the consistency of the counter that must be received with a valid counter (i.e. counter within the allowed lock-in range) after the detection of an unexpected behavior

two counter values of two

*Description:* Result of the verification of the Data in E2E Profile 1, determined by the Check

Since AUTOSAR 4.1.1, type names were renamed. If an existing application using E2E Library requires compatibility of interfaces to previous release versions, then the

*Element:* uint16 DataLength Length of Data, in bits. The value

uint8[16] DataIDList An array of appropriately chosen

uint8 MaxDeltaCounterInit Initial maximum allowed gap between

uint8 MaxNoNewOrRepeatedData The maximum amount of missing or

uint16 Offset Offset of the E2E header in the Data[]

uint8 SyncCounterInit Number of Data required for

function.

header file E2E.h shall contain following type definitions: typedef E2E\_P02ProtectStateType E2E\_P02SenderStateType; typedef E2E\_P02CheckStateType E2E\_P02ReceiverStateType; typedef E2E\_P02CheckStatusType E2E\_P02ReceiverStatusType;

**8.2.2 E2E Profile 2 types**

**8.2.2.1 E2E\_P02ConfigType**

*Name:* E2E\_P02ConfigType

**[SWS\_E2E\_00152]** ⌈

*Type:* Structure

<span id="page-41-0"></span>*Available via:* E2E.h ⌋ (SRS\_E2E\_08534)

42 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

0 ≤ Offset ≤ DataLength-(2\*8).

Data. The initial value is 0. As the counter is incremented before sending, the first Data will have the counter value

«enumeration» E2E\_P02Types::E2E\_P02CheckStatusType

> valid received message.

specifies the maximum allowed difference between two counter values of

E2E\_P02STATUS\_OK = 0x00 E2E\_P02STATUS\_NONEWDATA = 0x01 E2E\_P02STATUS\_WRONGCRC = 0x02 E2E\_P02STATUS\_SYNC = 0x03 E2E\_P02STATUS\_INITIAL = 0x04 E2E\_P02STATUS\_REPEATED = 0x08 E2E\_P02STATUS\_OKSOMELOST = 0x20 E2E\_P02STATUS\_WRONGSEQUENCE = 0x40

array in bits.

It shall be:

*Description:* Non-modifiable configuration of the data element sent over an RTE port, for E2E

The position of the counter and CRC is not configurable in profile 2.

*Element:* uint8 Counter Counter to be used for protecting the

Note that in previous SWS E2E versions, E2E\_P02STATUS\_OK was equal to 0x10.

*Description:* State of the sender for a Data protected with E2E Profile 2.

1

profile 2.

**8.2.2.2 E2E\_P02ProtectStateType**

*Name:* E2E\_P02ProtectStateType

*Available via:* E2E.h ⌋ (SRS\_E2E\_08528)

**[SWS\_E2E\_00153]** ⌈

*Type:* Structure

*Available via:* E2E.h ⌋ (SRS\_E2E\_08528)

**8.2.2.3 E2E\_P02CheckStateType**

«structure» E2E\_P02Types::E2E\_P02CheckStateType

**Figure 8-3: E2E Profile 2 check state**

*Type:* Structure

*Name:* E2E\_P02CheckStateType

+ LastValidCounter: uint8 + LostData: uint8 + MaxDeltaCounter: uint8 + NewDataAvailable: boolean + NoNewOrRepeatedDataCounter: uint8 + Status: E2E\_P02CheckStatusType

+ SyncCounter: uint8 + WaitForFirstData: boolean

**[SWS\_E2E\_00154]** ⌈

43 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*Element:* uint8 LastValidCounter Counter of last

uint8 MaxDeltaCounter MaxDeltaCounter

boolean WaitForFirstData If true means that

boolean NewDataAvailable Indicates to E2E

uint8 LostData Number of data

E2E\_P02CheckStatusType Status Result of the

uint8 SyncCounter Number of Data

uint8 NoNewOrRepeatedDataCounterAmount of

consecutively received valid messages.

no correct data (with correct Data ID and CRC) has been yet received after the receiver initialization or reinitialization.

Library that a new data is available for Library to be checked. This attribute is set by the E2E Library caller, and not by the E2E Library.

(messages) lost since reception of last valid one.

verification of the Data, determined by the Check function.

required for validating the consistency of the counter that must be received with a valid counter (i.e. counter within the allowed lockin range) after the detection of an unexpected behavior of a received counter.

consecutive reception cycles in which either (1) there was no new data, or (2) when the data was repeated.

44 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*Description:* State of the sender for a Data protected with E2E Profile 2.

*Available via:* E2E.h

⌋ (SRS\_E2E\_08528, SRS\_E2E\_08534)

according to communication medium, the

invoked but no new Data is not available

according to communication medium, but

received after detection of an unexpected behavior of counter. The data has a correct CRC and a counter within the expected range with respect to the most recent Data received, but the determined continuity check for the counter is not

according to communication medium, the CRC is correct, but this is the first Data since the receiver's initialization or reinitialization, so the Counter cannot be

according to communication medium, the

identical to the most recent Data received

according to communication medium, the

\_OKSOMELOST. This means that some

CRC is correct, but the Counter is

with Status \_INITIAL, \_OK, or

CRC is correct, the Counter is incremented by DeltaCounter (1 < DeltaCounter =MaxDeltaCounter) with respect to the most recent Data received

with Status \_INITIAL, \_OK, or

Data in the sequence have been probably lost since the last correct/initial reception, but this is within the configured

CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that no Data has been lost since

the last correct data reception.

since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed.

the CRC is incorrect.

finalized yet.

verified yet.

\_OKSOMELOST.

tolerance range.

45 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

Note: The values for the enumeration constants are specified on the associated UML

*Range:* E2E\_P02STATUS\_OK 0x00 OK: The new data has been received

E2E\_P02STATUS\_NONEWDATA 0x01 Error: the Check function has been

E2E\_P02STATUS\_WRONGCRC 0x02 Error: The data has been received

E2E\_P02STATUS\_SYNC 0x03 NOT VALID: The new data has been

E2E\_P02STATUS\_INITIAL 0x04 Initial: The new data has been received

E2E\_P02STATUS\_REPEATED 0x08 Error: The new data has been received

E2E\_P02STATUS\_OKSOMELOST 0x20 OK: The new data has been received

E2E\_P02STATUS\_WRONGSEQUENCE 0x40 Error: The new data has been received

**8.2.2.4 E2E\_P02CheckStatusType**

*Name:* E2E\_P02CheckStatusType

diagram.

**[SWS\_E2E\_00214]** ⌈

*Type:* Enumeration

according to communication medium, the CRC is correct, but the Counter Delta is

MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This

sequence have been probably lost since

header from the beginning of the Data (bit numbering: bit 0 is the least

Example: If Offset equals 8, then the high byte of the E2E Length (16 bit) is written to Byte 1, the low Byte is written

checks that Length is ≥ MinDataLength.

The value shall be ≤ 4096\*8 (4kB) and

The value shall be ≤ 4096\*8 (4kB) and it

checks that DataLength is ≤

important). The offset shall be a multiple of 8 and 0 ≤ Offset ≤ MaxDataLength-

means that too many Data in the

the last correct/initial reception.

too big (DeltaCounter >

46 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*Element:* uint32 DataID A system-unique identifier of the Data.

uint16 Offset Bit offset of the first bit of the E2E

uint16 MinDataLength Minimal length of Data, in bits. E2E

uint16 MaxDataLength Maximal length of Data, in bits. E2E

(12\*8).

to Byte 2.

shall be ≥ 12\*8

MinDataLength.

*Description:* Result of the verification of the Data in E2E Profile 2, determined by the Check

function.

<span id="page-45-0"></span>**8.2.3 E2E Profile 4 types**

**Figure 8-4: E2E Profile 4 configuration**

*Name:* E2E\_P04ConfigType

**8.2.3.1 E2E\_P04ConfigType**

*Type:* Structure

**[SWS\_E2E\_00334]** ⌈

*Available via:* E2E.h ⌋ (SRS\_E2E\_08534)

> «structure» E2E\_P04Types:: E2E\_P04ConfigType

+ DataID: uint32 + MaxDataLength: uint16 + MaxDeltaCounter: uint16 + MinDataLength: uint16 + Offset: uint16

counter values of two consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can accept Counters with values 2, 3 or 4.

next Data. The initial value is 0, which means that in the first cycle, Counter is 0. Each time E2E\_P04Protect() is called, it increments the counter up to 0xFF'FF. After the maximum value is reached, the next value is 0x0. The overflow is not

reported to the caller.

«type» E2E\_P04Types::E2E\_P04CheckStatusType

+ E2E\_P04STATUS\_OKSOMELOST = 0x20 + E2E\_P04STATUS\_REPEATED = 0x08 + E2E\_P04STATUS\_WRONGSEQUENCE = 0x40

Check function.

in this cycle, determined by the

+ E2E\_P04STATUS\_ERROR = 0x02 + E2E\_P04STATUS\_NONEWDATA = 0x01

+ E2E\_P04STATUS\_OK = 0x00

shall be ≥ MinDataLength

uint16 MaxDeltaCounter Maximum allowed gap between two

*Description:* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 4. For each transmitted Data, there is an instance of this typedef.

*Element:* uint16 Counter Counter to be used for protecting the

Note: The values for the enumeration constants are specified only on the associated

*Description:* State of the sender for a Data protected with E2E Profile 4.

*Available via:* E2E.h ⌋ (SRS\_E2E\_08539)

**[SWS\_E2E\_00335]** ⌈

*Type:* Structure

*Available via:* E2E.h ⌋ (SRS\_E2E\_08539)

**8.2.3.3 E2E\_P04CheckStateType**

UML diagram (not in the table).

«structure» E2E\_P04Types:: E2E\_P04CheckStateType

+ Status: E2E\_P04CheckStatusType

**Figure 8-5: E2E Profile 4check state**

*Name:* E2E\_P04CheckStateType

+ Counter: uint16

**[SWS\_E2E\_00336]** ⌈

*Type:* Structure

**8.2.3.2 E2E\_P04ProtectStateType**

*Name:* E2E\_P04ProtectStateType

47 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

uint16 Counter Counter of the data in previous cycle.

*Element:* E2E\_P04CheckStatusType Status Result of the verification of the Data

were successful (including counter check, which was incremented by 1).

since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed.

This may be considered similar to E2E\_P04STATUS\_REPEATED.

wrong options, wrong Data ID).

occurred (e.g. wrong crc, wrong length,

were successful, with the exception of

were successful, with the exception of counter jump, which changed more than

were successful (including counter check, which was incremented within the

allowed configured delta).

invoked but no new Data is not available

48 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*Description:* Status of the reception on one single Data in one cycle, protected with E2E Profile

Note that the status E2E\_P04STATUS\_ERROR is new (with respect to E2E Profiles

*Description:* State of the reception on one single Data protected with E2E Profile 4.

*Range:* E2E\_P04STATUS\_OK 0x00 OK: the checks of the Data in this cycle

E2E\_P04STATUS\_NONEWDATA 0x01Error: the Check function has been

E2E\_P04STATUS\_ERROR 0x02Error: error not related to counters

E2E\_P04STATUS\_REPEATED 0x08Error: the checks of the Data in this cycle

E2E\_P04STATUS\_OKSOMELOST 0x20 OK: the checks of the Data in this cycle

E2E\_P04STATUS\_WRONGSEQUENCE 0x40Error: the checks of the Data in this cycle

the repetition.

the allowed delta

*Available via:* E2E.h

**[SWS\_E2E\_00337]** ⌈

*Type:* --

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08534)

*Name:* E2E\_P04CheckStatusType

**8.2.3.4 E2E\_P04CheckStatusType**

4.

*Available via:* E2E.h ⌋ (SRS\_E2E\_08534)

1 and 2).

header from the beginning of the Data (bit numbering: bit 0 is the least

important). The offset shall be a multiple of 8 and 0 ≤ Offset ≤ DataLength-(3\*8). Example: If Offset equals 8, then the low byte of the E2E Crc (16 bit) is written to Byte 1, the high Byte is written to Byte 2.

The value shall be ≤ 4096\*8 (4kB) and

counter values of two consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can accept Counters with values 2, 3 or 4.

shall be ≥ 3\*8

uint16 DataID A system-unique identifier of the Data uint8 MaxDeltaCounter Maximum allowed gap between two

49 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*Element:* uint16 Offset Bit offset of the first bit of the E2E

uint16 DataLength Length of Data, in bits.

*Description:* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 5. For each transmitted Data, there is an instance of this typedef.

<span id="page-48-0"></span>**8.2.4 E2E Profile 5 types**

**8.2.4.1 E2E\_P05ConfigType**

**Figure 8-6: E2E Profile 5 configuration**

*Name:* E2E\_P05ConfigType

«structure» E2E\_P05Types:: E2E\_P05ConfigType

+ DataID: uint16 + DataLength: uint16 + MaxDeltaCounter: uint8

+ Offset: uint16

**[SWS\_E2E\_00437]** ⌈

*Type:* Structure

*Available via:* E2E.h

«structure» E2E\_P05Types:: E2E\_P05ProtectStateType

+ Counter: uint8

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08534)

**8.2.4.2 E2E\_P05ProtectStateType**

**Figure 8-7: E2E Profile 5 Protect state type**

next Data. The initial value is 0, which means that in the first cycle, Counter is 0. Each time E2E\_P05Protect() is called, it increments the counter up to 0xFF.

«type» E2E\_P05Types::E2E\_P05CheckStatusType

+ E2E\_P05STATUS\_OKSOMELOST = 0x20 + E2E\_P05STATUS\_REPEATED = 0x08 + E2E\_P05STATUS\_WRONGSEQUENCE = 0x40

in this cycle, determined by the

+ E2E\_P05STATUS\_ERROR = 0x07 + E2E\_P05STATUS\_NONEWDATA = 0x01

+ E2E\_P05STATUS\_OK = 0x00

Check function.

50 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**[SWS\_E2E\_00438]** ⌈

*Type:* Structure

*Available via:* E2E.h ⌋ (SRS\_E2E\_08539)

**8.2.4.3 E2E\_P05CheckStateType**

UML diagram (not in the table).

«structure» E2E\_P05Types:: E2E\_P05CheckStateType

+ Status: E2E\_P05CheckStatusType

**Figure 8-8: E2E Profile 5 Check state type**

*Name:* E2E\_P05CheckStateType

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08534)

+ Counter: uint8

**[SWS\_E2E\_00439]** ⌈

*Available via:* E2E.h

*Type:* Structure

*Name:* E2E\_P05ProtectStateType

*Element:* uint8 Counter Counter to be used for protecting the

Note: The values for the enumeration constants are specified only on the associated

*Element:* E2E\_P05CheckStatusType Status Result of the verification of the Data

*Description:* Description: State of the reception on one single Data protected with E2E Profile 5.

uint8 Counter Counter of the data in previous cycle.

*Description:* State of the sender for a Data protected with E2E Profile 5.

were successful (including counter check, which was incremented by 1).

since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed.

This may be considered similar to E2E\_P05STATUS\_REPEATED.

occurred (e.g. wrong crc, wrong length).

were successful, with the exception of

were successful, with the exception of counter jump, which changed more than

were successful (including counter check, which was incremented within the

allowed configured delta).

invoked but no new Data is not available

51 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**8.2.4.4 E2E\_P05CheckStatusType**

5.

*Available via:* E2E.h ⌋ (SRS\_E2E\_08539)

*Name:* E2E\_P05CheckStatusType

*Range:* E2E\_P05STATUS\_OK 0x00 OK: the checks of the Data in this cycle

E2E\_P05STATUS\_NONEWDATA 0x01Error: the Check function has been

E2E\_P05STATUS\_ERROR 0x07Error: error not related to counters

E2E\_P05STATUS\_REPEATED 0x08Error: the checks of the Data in this cycle

E2E\_P05STATUS\_OKSOMELOST 0x20 OK: the checks of the Data in this cycle

E2E\_P05STATUS\_WRONGSEQUENCE 0x40Error: the checks of the Data in this cycle

*Description:* Status of the reception on one single Data in one cycle, protected with E2E Profile

the repetition.

the allowed delta

**[SWS\_E2E\_00440]** ⌈

*Type:* --

header from the beginning of the Data (bit numbering: bit 0 is the least

Example: If Offset equals 8, then the high byte of the E2E Crc (16 bit) is written to Byte 1, the low Byte is written

(5\*8).

to Byte 2.

shall be => 5\*8.

uint16 MinDataLength Minimal length of Data, in bits. E2E

uint16 MaxDataLength The value shall be ≤ 4096\*8 (4kB) uint16 DataID A system-unique identifier of the Data uint8 MaxDeltaCounter Maximum allowed gap between two

important). The offset shall be a multiple of 8 and 0 ≤ Offset ≤ MaxDataLength-

checks that Length is => MinDataLength. The value shall be ≤ 4096\*8 (4kB) and

counter values of two consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can accept Counters with values 2, 3 or 4.

52 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*Description:* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 6. For each transmitted Data, there is an instance of this typedef.

*Element:* uint16 Offset Bit offset of the first bit of the E2E

<span id="page-51-0"></span>**8.2.5 E2E Profile 6 types**

**8.2.5.1 E2E\_P06ConfigType**

**Figure 8-9: E2E Profile 6 configuration**

*Type:* Structure

*Available via:* E2E.h

«structure» E2E\_P06Types:: E2E\_P06ProtectStateType

+ Counter: uint8

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08534)

**8.2.5.2 E2E\_P06ProtectStateType**

*Name:* E2E\_P06ConfigType

«structure» E2E\_P06Types:: E2E\_P06ConfigType

+ DataID: uint16 + MaxDataLength: uint16 + MaxDeltaCounter: uint8 + MinDataLength: uint16 + Offset: uint16

**[SWS\_E2E\_00441]** ⌈

next Data. The initial value is 0, which means that in the first cycle, Counter is 0. Each time E2E\_P06Protect() is called, it increments the counter up to 0xFF. After the maximum value is reached, the next value is 0x0. The overflow is not

reported to the caller.

53 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**Figure 8-10: E2E Profile 6 Protect state type**

*Name:* E2E\_P06ProtectStateType

*Element:* uint8 Counter Counter to be used for protecting the

*Description:* State of the sender for a Data protected with E2E Profile 6.

**[SWS\_E2E\_00443]** ⌈

*Type:* Structure

*Available via:* E2E.h ⌋ (SRS\_E2E\_08539)

«type» E2E\_P06Types::E2E\_P06CheckStatusType

+ E2E\_P06STATUS\_OKSOMELOST = 0x20 + E2E\_P06STATUS\_REPEATED = 0x08 + E2E\_P06STATUS\_WRONGSEQUENCE = 0x40

in this cycle, determined by the

+ E2E\_P06STATUS\_ERROR = 0x07 + E2E\_P06STATUS\_NONEWDATA = 0x01

Check function.

+ E2E\_P06STATUS\_OK = 0x00

54 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

Note: The values for the enumeration constants are specified only on the associated

*Element:* E2E\_P06CheckStatusType Status Result of the verification of the Data

*Description:* State of the reception on one single Data protected with E2E Profile 6.

uint8 Counter Counter of the data in previous cycle.

**8.2.5.3 E2E\_P06CheckStateType**

UML diagram (not in the table).

«structure» E2E\_P06Types:: E2E\_P06CheckStateType

+ Status: E2E\_P06CheckStatusType

**Figure 8-11: E2E Profile 6 Check state type**

*Name:* E2E\_P06CheckStateType

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08534)

+ Counter: uint8

**[SWS\_E2E\_00444]** ⌈

*Available via:* E2E.h

*Type:* Structure

were successful (including counter check, which was incremented by 1).

since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed.

This may be considered similar to E2E\_P06STATUS\_REPEATED.

occurred (e.g. wrong crc, wrong length).

were successful, with the exception of

were successful, with the exception of counter jump, which changed more than

were successful (including counter check, which was incremented within the

allowed configured delta).

invoked but no new Data is not available

55 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**8.2.5.4 E2E\_P06CheckStatusType**

6.

*Available via:* E2E.h ⌋ (SRS\_E2E\_08539)

*Name:* E2E\_P06CheckStatusType

*Range:* E2E\_P06STATUS\_OK 0x00 OK: the checks of the Data in this cycle

E2E\_P06STATUS\_NONEWDATA 0x01Error: the Check function has been

E2E\_P06STATUS\_ERROR 0x07Error: error not related to counters

E2E\_P06STATUS\_REPEATED 0x08Error: the checks of the Data in this cycle

E2E\_P06STATUS\_OKSOMELOST 0x20 OK: the checks of the Data in this cycle

E2E\_P06STATUS\_WRONGSEQUENCE 0x40Error: the checks of the Data in this cycle

*Description:* Status of the reception on one single Data in one cycle, protected with E2E Profile

the repetition.

the allowed delta

**[SWS\_E2E\_00445]** ⌈

*Type:* --

header from the beginning of the Data (bit numbering: bit 0 is the least

important). The offset shall be a multiple of 8 and 0 ≤ Offset ≤ MaxDataLength-

Example: If Offset equals 8, then the first byte of the E2E Length (32 bit) is written to byte 1, the next byte is written to byte

checks that Length is ≥ MinDataLength. The value shall be ≥ 20\*8 and ≤

56 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*Description:* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 7. For each transmitted Data, there is an instance of this typedef.

*Element:* uint32 DataID A system-unique identifier of the Data.

uint32 Offset Bit offset of the first bit of the E2E

uint32 MinDataLength Minimal length of Data, in bits. E2E

uint32 MaxDataLength Maximal length of Data, in bits. E2E

uint32 MaxDeltaCounter Maximum allowed gap between two

(20\*8).

2 and so on.

MaxDataLength..

MinDataLength.

checks that DataLength is ≤

The value shall be ≥ MinDataLength

counter values of two consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can accept Counters with values 2, 3 or 4.

<span id="page-55-0"></span>**8.2.6 E2E Profile 7 types**

**8.2.6.1 E2E\_P07ConfigType**

**Figure 8-12: E2E Profile 7 configuration**

*Name:* E2E\_P07ConfigType

«structure» E2E\_P07Types:: E2E\_P07ConfigType

+ DataID: uint32 + MaxDataLength: uint32 + MaxDeltaCounter: uint32 + MinDataLength: uint32 + Offset: uint32

**[SWS\_E2E\_00544]** ⌈

*Type:* Structure

*Available via:* E2E.h ⌋ (SRS\_E2E\_08539)

next Data. The initial value is 0, which means that in the first cycle, Counter is 0. Each time E2E\_P07Protect() is called,

it increments the counter up to

«type» E2E\_P07Types::E2E\_P07CheckStatusType

+ E2E\_P07STATUS\_OKSOMELOST = 0x20 + E2E\_P07STATUS\_REPEATED = 0x08 + E2E\_P07STATUS\_WRONGSEQUENCE = 0x40

Check function.

in this cycle, determined by the

+ E2E\_P07STATUS\_ERROR = 0x02 + E2E\_P07STATUS\_NONEWDATA = 0x01

+ E2E\_P07STATUS\_OK = 0x00

0xFF'FF'FF'FF.

57 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*Element:* E2E\_P07CheckStatusType Status Result of the verification of the Data

*Description:* State of the reception on one single Data protected with E2E Profile 7.

uint32 Counter Counter of the data in previous cycle.

*Element:* uint32 Counter Counter to be used for protecting the

Note: The values for the enumeration constants are specified only on the associated

*Description:* State of the sender for a Data protected with E2E Profile 7.

**8.2.6.2 E2E\_P07ProtectStateType**

**Figure 8-13: E2E Profile 7 Protect state type**

*Name:* E2E\_P07ProtectStateType

«structure» E2E\_P07Types:: E2E\_P07ProtectStateType

+ Counter: uint32

**[SWS\_E2E\_00545]** ⌈

*Type:* Structure

*Available via:* E2E.h ⌋ (SRS\_E2E\_08539)

**8.2.6.3 E2E\_P07CheckStateType**

UML diagram (not in the table).

«structure» E2E\_P07Types:: E2E\_P07CheckStateType

+ Status: E2E\_P07CheckStatusType

**Figure 8-14: E2E Profile 7 Check state type**

*Name:* E2E\_P07CheckStateType

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08534)

+ Counter: uint32

**[SWS\_E2E\_00542]** ⌈

*Available via:* E2E.h

*Type:* Structure

were successful (including counter check, which was incremented by 1).

since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed.

This may be considered similar to E2E\_P07STATUS\_REPEATED.

wrong options, wrong Data ID).

occurred (e.g. wrong crc, wrong length,

were successful, with the exception of

were successful, with the exception of counter jump, which changed more than

were successful (including counter check, which was incremented within the

allowed configured delta).

invoked but no new Data is not available

58 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**8.2.6.4 E2E\_P07CheckStatusType**

7.

*Available via:* E2E.h ⌋ (SRS\_E2E\_08534)

*Name:* E2E\_P07CheckStatusType

*Range:* E2E\_P07STATUS\_OK 0x00 OK: the checks of the Data in this cycle

E2E\_P07STATUS\_NONEWDATA 0x01Error: the Check function has been

E2E\_P07STATUS\_ERROR 0x02Error: error not related to counters

E2E\_P07STATUS\_REPEATED 0x08Error: the checks of the Data in this cycle

E2E\_P07STATUS\_OKSOMELOST 0x20 OK: the checks of the Data in this cycle

E2E\_P07STATUS\_WRONGSEQUENCE 0x40Error: the checks of the Data in this cycle

*Description:* Status of the reception on one single Data in one cycle, protected with E2E Profile

the repetition.

the allowed delta

**[SWS\_E2E\_00543]** ⌈

*Type:* --

shall be a multiple of 8 and shall be ≤

against masquerading. There are some constraints on the selection of ID values, described in section "Configuration constraints on Data

counter values of two consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can accept Counters with values 2, 3 or 4.

MSB first order. In variants 1A and 1B, CRCOffset is 0. The offset shall

order. In variants 1A and 1B, CounterOffset is 8. The offset shall

E2E\_P01\_DATAID\_NIBBLE (otherwise it is ignored by E2E

For DataIDMode different than E2E\_P01\_DATAID\_NIBBLE,

byte of Data ID. This parameter is used by E2E Library only if

be a multiple of 8.

be a multiple of 4.

DataIDMode =

Library).

«enumeration» E2E\_P11Types:: E2E\_P11DataIDMode E2E\_P11\_DATAID\_BOTH = 0 E2E\_P11\_DATAID\_NIBBLE = 3

240.

IDs".

59 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*Element:* uint16 DataLength Length of data, in bits. The value

E2E\_P11DataIDMode DataIDMode --

uint16 DataID A unique identifier, for protection

uint8 MaxDeltaCounter Maximum allowed gap between two

uint16 CRCOffset Bit offset of CRC (i.e. since \*Data) in

uint16 DataIDNibbleOffsetBit offset of the low nibble of the high

uint16 CounterOffset Bit offset of Counter in MSB first

<span id="page-58-0"></span>**8.2.7 E2E Profile 11 types**

**8.2.7.1 E2E\_P11ConfigType**

«structure» E2E\_P11Types::E2E\_P11ConfigType

+ DataIDMode: E2E\_P11DataIDMode + DataIDNibbleOffset: uint16 + DataLength: uint16 + MaxDeltaCounter: uint8

**Figure 8-15: E2E Profile 11 configuration**

*Name:* E2E\_P11ConfigType

+ CounterOffset: uint16 + CRCOffset: uint16 + DataID: uint16

**[SWS\_E2E\_00565]** ⌈

*Type:* Structure

next Data. The initial value is 0, which means that in the first cycle, Counter is 0. Each time E2E\_P05Protect() is called, it increments the counter up to 0xFF.

«type» E2E\_P11Types::E2E\_P11CheckStatusType

+ E2E\_P11STATUS\_OKSOMELOST = 0x20 + E2E\_P11STATUS\_REPEATED = 0x08 + E2E\_P11STATUS\_WRONGSEQUENCE = 0x40

Check function.

in this cycle, determined by the

+ E2E\_P11STATUS\_ERROR = 0x07 + E2E\_P11STATUS\_NONEWDATA = 0x01

+ E2E\_P11STATUS\_OK = 0x00

Library).

*Description:* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 11. For each transmitted Data, there is an instance of this typedef.

*Element:* uint8 Counter Counter to be used for protecting the

Note: The values for the enumeration constants are specified only on the associated

*Description:* State of the sender for a Data protected with E2E Profile 11.

*Available via:* E2E.h

«structure» E2E\_P11Types:: E2E\_P11ProtectStateType

+ Counter: uint8

**[SWS\_E2E\_00567]** ⌈

*Type:* Structure

*Available via:* E2E.h ⌋ (SRS\_E2E\_08539)

**8.2.7.3 E2E\_P11CheckStateType**

UML diagram (not in the table).

«structure» E2E\_P11Types:: E2E\_P11CheckStateType

+ Status: E2E\_P11CheckStatusType

**Figure 8-17: E2E Profile 11 Check state type**

*Name:* E2E\_P11CheckStateType

+ Counter: uint8

**[SWS\_E2E\_00563]** ⌈

*Type:* Structure

⌋ (SRS\_E2E\_08539,SRS\_E2E\_08534)

**8.2.7.2 E2E\_P11ProtectStateType**

**Figure 8-16: E2E Profile 11 Protect state type**

*Name:* E2E\_P11ProtectStateType

DataIDNibbleOffset shall be initialized to 0 (even if it is ignored by E2E

60 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*Element:* E2E\_P11CheckStatusType Status Result of the verification of the Data

uint8 Counter Counter of the data in previous cycle.

*Description:* Description: State of the reception on one single Data protected with E2E Profile 11.

*Available via:* E2E.h

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08534)

61 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

were successful (including counter check, which was incremented by 1).

since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed.

This may be considered similar to E2E\_P11STATUS\_REPEATED.

occurred (e.g. wrong crc, wrong length).

were successful, with the exception of

were successful, with the exception of counter jump, which changed more than

were successful (including counter check, which was incremented within the

allowed configured delta).

invoked but no new Data is not available

62 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**8.2.7.4 E2E\_P11CheckStatusType**

11.

*Available via:* E2E.h ⌋ (SRS\_E2E\_08539)

*Name:* E2E\_P11CheckStatusType

*Range:* E2E\_P11STATUS\_OK 0x00 OK: the checks of the Data in this cycle

E2E\_P11STATUS\_NONEWDATA 0x01Error: the Check function has been

E2E\_P11STATUS\_ERROR 0x07Error: error not related to counters

E2E\_P11STATUS\_REPEATED 0x08Error: the checks of the Data in this cycle

E2E\_P11STATUS\_OKSOMELOST 0x20 OK: the checks of the Data in this cycle

E2E\_P11STATUS\_WRONGSEQUENCE 0x40Error: the checks of the Data in this cycle

*Description:* Status of the reception on one single Data in one cycle, protected with E2E Profile

the repetition.

the allowed delta

**[SWS\_E2E\_00564]** ⌈

*Type:* --

63 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*Description:* Non-modifiable configuration of the data element sent over an RTE port, for E2E

The position of the counter and CRC is not configurable in profile 22.

*Element:* uint16 DataLength Length of Data, in bits. The value shall

be a multiple of 8.

IDs for protection against masquerading.

two counter values of two consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounterInit is 1, then at the next reception the receiver can accept Counters with values 2 and 3, but not 4.

Note that if the receiver does not receive new Data at a consecutive read, then the receiver increments the tolerance by 1.

0 ≤ Offset ≤ MaxDataLength-(2\*8).

uint8[16] DataIDList An array of appropriately chosen Data

uint8 MaxDeltaCounter Initial maximum allowed gap between

uint16 Offset Offset of the E2E header in the Data[]

array in bits.

It shall be:

<span id="page-62-0"></span>**8.2.8 E2E Profile 22 types**

**Figure 8-18: E2E Profile 22 configuration**

*Name:* E2E\_P22ConfigType

profile 22.

*Available via:* E2E.h ⌋ (SRS\_E2E\_08528)

**8.2.8.1 E2E\_P22ConfigType**

«structure» E2E\_P22Types:: E2E\_P22ConfigType + DataIDList: uint8[16] + DataLength: uint16 + MaxDeltaCounter: uint8

+ Offset: uint16

**[SWS\_E2E\_00571]** ⌈

*Type:* Structure

Data. The initial value is 0, which means that the first Data will have the counter 0. After the protection by the counter, the counter is incremented modulo 16.

«type» E2E\_P22Types::E2E\_P22CheckStatusType

+ E2E\_P22STATUS\_OKSOMELOST = 0x20 + E2E\_P22STATUS\_REPEATED = 0x08 + E2E\_P22STATUS\_WRONGSEQUENCE = 0x40

+ E2E\_P22STATUS\_ERROR = 0x07 + E2E\_P22STATUS\_NONEWDATA = 0x01

+ E2E\_P22STATUS\_OK = 0x00

message.

determined by the Check function.

E2E\_P22CheckStatusType Status Result of the verification of the Data,

64 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*Element:* uint8 Counter Counter of last valid received

*Description:* State of the sender for a Data protected with E2E Profile 22.

*Element:* uint8 Counter Counter to be used for protecting the

Note: The values for the enumeration constants are specified only on the associated

*Description:* State of the sender for a Data protected with E2E Profile 22.

**8.2.8.2 E2E\_P22ProtectStateType**

**Figure 8-19: E2E Profile 22 Protect state type**

*Name:* E2E\_P22ProtectStateType

«structure» E2E\_P22Types:: E2E\_P22ProtectStateType

+ Counter: uint8

**[SWS\_E2E\_00570]** ⌈

*Type:* Structure

*Available via:* E2E.h ⌋ (SRS\_E2E\_08528)

**8.2.8.3 E2E\_P22CheckStateType**

UML diagram (not in the table).

«structure» E2E\_P22Types::E2E\_P22CheckStateType

**Figure 8-20: E2E Profile 22 Check state type**

*Name:* E2E\_P22CheckStateType

⌋ (SRS\_E2E\_08528, SRS\_E2E\_08534)

+ Status: E2E\_P22CheckStatusType

+ Counter: uint8

**[SWS\_E2E\_00568]** ⌈

*Available via:* E2E.h

*Type:* Structure

according to communication medium, the

invoked but no new Data is not available

according to communication medium, but

according to communication medium, the

according to communication medium, the

\_OKSOMELOST. This means that some

according to communication medium, the CRC is correct, but the Counter Delta is

MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This

sequence have been probably lost since

means that too many Data in the

the last correct/initial reception.

CRC is correct, but the Counter is identical to the most recent Data received with Status \_INITIAL, \_OK, or

CRC is correct, the Counter is incremented by DeltaCounter (1 < DeltaCounter =MaxDeltaCounter) with respect to the most recent Data received

with Status \_INITIAL, \_OK, or

Data in the sequence have been probably lost since the last correct/initial

reception, but this is within the configured tolerance range.

too big (DeltaCounter >

CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that no Data has been lost since

the last correct data reception.

since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed.

the CRC is incorrect.

\_OKSOMELOST.

65 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*Description:* Result of the verification of the Data in E2E Profile 22, determined by the Check

**8.2.8.4 E2E\_P22CheckStatusType**

*Name:* E2E\_P22CheckStatusType

function.

*Available via:* E2E.h ⌋ (SRS\_E2E\_08534)

*Range:* E2E\_P22STATUS\_OK 0x00 OK: The new data has been received

E2E\_P22STATUS\_NONEWDATA 0x01Error: the Check function has been

E2E\_P22STATUS\_ERROR 0x07Error: The data has been received

E2E\_P22STATUS\_REPEATED 0x08Error: The new data has been received

E2E\_P22STATUS\_OKSOMELOST 0x20 OK: The new data has been received

E2E\_P22STATUS\_WRONGSEQUENCE 0x40Error: The new data has been received

**[SWS\_E2E\_00569]** ⌈

*Type:* --

successful (including counter check).

the check function was not OK.

successful, with the exception of counter jump, which changed more than the allowed delta.

crc, wrong length, wrong Data ID) or the return of

initialization). This is used as the initialization value for the buffer, it is not returned by any E2E profile.

reserved for runtime errors (shall not be used for

state machine.

E2E\_SM\_VALID.

E2E\_SM\_INIT).

E2E\_SM\_VALID.

ProfileStatus equal to E2E\_P\_OK was determined within the last WindowSize checks (for the state E2E\_SM\_INIT)

ProfileStatus equal to E2E\_P\_ERROR

ProfileStatus equal to E2E\_P\_OK was determined within the last WindowSize checks (for the state E2E\_SM\_VALID)

ProfileStatus equal to E2E\_P\_ERROR

was determined, within the last

required to change to state

was determined, within the last WindowSize checks (for the state

required to keep in state

66 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

<span id="page-65-0"></span>**8.2.9 E2E state machine types**

*Name:* E2E\_PCheckStatusType

*Range:* E2E\_P\_OK 0x00 OK: the checks of the Data in this cycle were

E2E\_P\_NONEWDATA 0x05 No new data is available.

0x0F

*Element:* uint8 WindowSize Size of the monitoring window for the

uint8 MinOkStateInit Minimal number of checks in which

uint8 MaxErrorStateInit Maximal number of checks in which

uint8 MinOkStateValid Minimal number of checks in which

uint8 MaxErrorStateValid Maximal number of checks in which

*Description:* Profile-independent status of the reception on one single Data in one cycle.

reserved 0x07,

E2E\_P\_REPEATED 0x01 Data has a repeated counter.

E2E\_P\_WRONGSEQUENCE 0x02 The checks of the Data in this cycle were

E2E\_P\_ERROR 0x03 Error not related to counters occurred (e.g. wrong

any status in future).

E2E\_P\_NOTAVAILABLE 0x04 No value has been received yet (e.g. during

**8.2.9.1 E2E\_PCheckStatusType**

**[SWS\_E2E\_00347]** ⌈

*Type:* --

*Available via:* E2E.h ⌋ (SRS\_E2E\_08539)

**[SWS\_E2E\_00342]** ⌈

**8.2.9.2 E2E\_SMConfigType**

*Type:* Structure

*Name:* E2E\_SMConfigType

WindowSize checks (for the state

E2E\_SM\_INVALID) required to change to state E2E\_SM\_VALID.

was determined, within the last WindowSize checks (for the state

ProfileStatus-es of the last E2E-

ProfileStatus is to be written.

The array size shall be WindowSize

ProfileStatus equal to E2E\_P\_OK was determined, within the last

E2E\_P\_ERROR was determined, within the last WindowSize checks.

machine. The value is not explicitly used in the pseudocode of the state

checks are stored.

WindowSize checks.

ProfileStatus equal to

ProfileStatus equal to E2E\_P\_OK was determined within the last WindowSize

ProfileStatus equal to E2E\_P\_ERROR

E2E\_SM\_VALID).

checks (for the state

E2E\_SM\_INVALID).

«type» E2E\_StateMachineTypes:: E2E\_SMStateType + E2E\_SM\_DEINIT = 0x01 + E2E\_SM\_INIT = 0x03 + E2E\_SM\_INVALID = 0x04 + E2E\_SM\_NODATA = 0x02 + E2E\_SM\_VALID = 0x00 + reserved = 0x07, 0x0F

uint8 MinOkStateInvalid Minimum number of checks in which

uint8 MaxErrorStateInvalid Maximal number of checks in which

*Description:* Configuration of a communication channel for exchanging Data.

Note: The values for the enumeration constants are specified only on the associated

*Element:* uint8\* ProfileStatusWindowPointer to an array, in which the

uint8 WindowTopIndex index in the array, at which the next

uint8 OkCount Count of checks in which

uint8 ErrorCount Count of checks in which

E2E\_SMStateType SMState The current state in the state

*Available via:* E2E.h ⌋ (SRS\_E2E\_08539)

**8.2.9.3 E2E\_SMCheckStateType**

UML diagram (not in the table).

«structure» E2E\_StateMachineTypes:: E2E\_SMCheckStateType

+ ProfileStatusWindow: uint8\* + SMState: E2E\_SMStateType + WindowTopIndex: uint8

**Figure 8-21: E2E SM check state**

*Type:* Structure

*Name:* E2E\_SMCheckStateType

+ ErrorCount: uint8 + OkCount: uint8

**[SWS\_E2E\_00343]** ⌈

67 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

machine, because it is expressed in

UML as UML states.

*Description:* State of the protection of a communication channel.

reserved 0x07,

then the data may be used.

0x0F

*Description:* Status of the communication channel exchanging the data. If the status is OK,

*Range:* E2E\_SM\_VALID 0x00 Communication functioning properly according to

E2E, data can be used. E2E\_SM\_DEINIT 0x01 State before E2E\_SMCheckInit() is invoked, data cannot be used. E2E\_SM\_NODATA 0x02 No data from the sender is available since the

E2E\_SM\_INIT 0x03 There has been some data received since startup,

E2E\_SM\_INVALID 0x04 Communication not functioning properly, data cannot be used.

any state in future)

initialization, data cannot be used.

but it is not yet possible use it, data cannot be used.

reserved for runtime errors (shall not be used for

*Available via:* E2E.h ⌋ (SRS\_E2E\_08539)

**[SWS\_E2E\_00344]** ⌈

*Type:* --

*Available via:* E2E.h ⌋ (SRS\_E2E\_08539)

**8.2.9.4 E2E\_SMStateType**

*Name:* E2E\_SMStateType

68 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

69 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

This chapter defines the routines provided by E2E Library. The provided routines can

const E2E\_P01ConfigType\* ConfigPtr, E2E\_P01ProtectStateType\* StatePtr,

StatePtr Pointer to port/data communication state.

E2E\_E\_INTERR E2E\_E\_OK

*Description:* Protects the array/buffer to be transmitted using the E2E profile 1. This includes checksum calculation, handling of counter and Data ID.

E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

DataPtr Pointer to Data to be transmitted.

Std\_ReturnType E2E\_E\_INPUTERR\_NULL

<span id="page-68-0"></span>**8.3 Routine definitions**

<span id="page-68-1"></span>**8.3.1 E2E Profile 1 routines**

*Service name:* E2E\_P01Protect

)

*Syntax:* Std\_ReturnType E2E\_P01Protect(

uint8\* DataPtr

*Parameters (in):* ConfigPtr Pointer to static configuration.

**8.3.1.1 E2E\_P01Protect**

**[SWS\_E2E\_00166]** ⌈

*Service ID[hex]:* 0x01

*Parameters (out):* None

*Available via:* E2E.h

⌋ (SRS\_E2E\_08528, SRS\_E2E\_08527)

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

be implemented as: 1. Functions 2. Inline functions

3. Macros

70 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**8.3.1.2 E2E\_P01ProtectInit**

*Service name:* E2E\_P01ProtectInit

)

None

*Description:* Initializes the protection state.

structure, setting Counter to 0.⌋ (SRS\_E2E\_08528)

*Syntax:* Std\_ReturnType E2E\_P01Check(

const uint8\* Data

*Parameters (in):* Config Pointer to static configuration.

handling of Counter and Data ID.

Data Pointer to received data.

Std\_ReturnType E2E\_E\_INPUTERR\_NULL

State Pointer to port/data communication state.

E2E\_E\_INTERR E2E\_E\_OK

*Description:* Checks the Data received using the E2E profile 1. This includes CRC calculation,

E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

⌋ (SRS\_E2E\_08528, SRS\_E2E\_08527)

*Syntax:* Std\_ReturnType E2E\_P01ProtectInit(

E2E\_P01ProtectStateType\* StatePtr

*Parameters (out):* StatePtr Pointer to port/data communication state.

*Return value:* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed E2E\_E\_OK

**[SWS\_E2E\_00386]**⌈ In case State is NULL, E2E\_P01ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall intialize the state

> const E2E\_P01ConfigType\* Config, E2E\_P01CheckStateType\* State,

**[SWS\_E2E\_00385]** ⌈

*Service ID[hex]:* 0x1b

*Available via:* E2E.h

**8.3.1.3 E2E\_P01Check**

*Service name:* E2E\_P01Check

)

**[SWS\_E2E\_00158]** ⌈

*Service ID[hex]:* 0x02

*Parameters (out):* None

*Available via:* E2E.h

⌋ (SRS\_E2E\_08528, SRS\_E2E\_08527)

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

71 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

CheckReturn Return value of the E2E\_P01Check function Status Status determined by E2E\_P01Check function profileBehavior FALSE: check has the legacy behavior, before

introduced in R4.2

TRUE: check behaves like new P4/P5/P6 profiles

R4.2

**8.3.1.4 E2E\_P01CheckInit**

*Service name:* E2E\_P01CheckInit

)

None

*Description:* Initializes the check state

⌋ (SRS\_E2E\_08528, SRS\_E2E\_08527)

6. Status = E2E\_P01STATUS\_NONEWDATA

to TRUE, therefore the value does not need to be set to 0xE.

*Syntax:* E2E\_PCheckStatusType E2E\_P01MapStatusToSM(

Std\_ReturnType CheckReturn, E2E\_P01CheckStatusType Status,

boolean profileBehavior

7. NoNewOrRepeatedDataCounter = 0 8. SyncCounter = 0.⌋ (SRS\_E2E\_08528)

*Syntax:* Std\_ReturnType E2E\_P01CheckInit(

E2E\_P01CheckStateType\* StatePtr

*Parameters (out):* StatePtr Pointer to port/data communication state.

*Return value:* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed E2E\_E\_OK

**[SWS\_E2E\_00389]**⌈ In case State is NULL, E2E\_P01CheckInit shall return

immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state

The LastValidCounter is ignored in the first cycle(s) because WaitForFirstData is set

**[SWS\_E2E\_00390]** ⌈

*Service ID[hex]:* 0x1c

*Available via:* E2E.h

5. LostData = 0

**[SWS\_E2E\_00382]** ⌈

*Service ID[hex]:* 0x1d

*Parameters (in):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

1. LastValidCounter = 0 2. MaxDeltaCounter = 0 3. WaitForFirstData = TRUE 4. NewDataAvailable = TRUE

**8.3.1.5 E2E\_P01MapStatusToSM**

*Service name:* E2E\_P01MapStatusToSM

)

structure, setting:

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

72 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*Parameters (inout):*

*Parameters (out):* None

*Available via:* E2E.h

E2E\_P01STATUS\_OK

**E2E\_P01STATUS\_SYNC**

**E2E\_P01STATUS\_INITIAL**

⌋ (SRS\_E2E\_08528)

**[SWS\_E2E\_00476]**⌈

E2E\_P01STATUS\_OK

**E2E\_P01STATUS\_INITIAL**

**E2E\_P01STATUS\_SYNC**

<span id="page-71-0"></span>Status).⌋ (SRS\_E2E\_08528)

**8.3.2.1 E2E\_P02Protect**

**[SWS\_E2E\_00160]** ⌈

**8.3.2 E2E Profile 2 routines**

⌋ (SRS\_E2E\_08528)

value of Status:

None

⌋ (SRS\_E2E\_08528, SRS\_E2E\_08527)

This represents the R4.2 behavior:

E2E\_P01STATUS\_OKSOMELOST

E2E\_P01STATUS\_WRONGSEQUENCE

This represents the pre-R4.2 behavior:

E2E\_P01STATUS\_OKSOMELOST

E2E\_P01STATUS\_WRONGSEQUENCE

*Return value:* E2E\_PCheckStatusType Profile-independent status of the reception on one

*Description:* The function maps the check status of Profile 1 to a generic check status, which

**[SWS\_E2E\_00383]**⌈ If CheckReturn == E2E\_E\_OK and ProfileBehavior == TRUE, then the function E2E\_P01MapStatusToSM shall return the values depending on the

**Status Return value**

E2E\_P01STATUS\_WRONGCRC E2E\_P\_ERROR E2E\_P01STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P01STATUS\_NONEWDATA E2E\_P\_NONEWDATA

If CheckReturn == E2E\_E\_OK and ProfileBehavior == FALSE, then the function E2E\_P01MapStatusToSM shall return the values depending on the value of Status:

**Status Return value**

E2E\_P01STATUS\_WRONGCRC E2E\_P\_ERROR E2E\_P01STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P01STATUS\_NONEWDATA E2E\_P\_NONEWDATA

**[SWS\_E2E\_00384]**⌈ If CheckReturn != E2E\_E\_OK, then the function

E2E\_P01MapStatusToSM() shall return E2E\_P\_ERROR (regardless of value of

single Data in one cycle.

E2E\_P\_OK

E2E\_P\_OK

E2E\_P\_WRONGSEQUENCE

E2E\_P\_WRONGSEQUENCE

can be used by E2E state machine check function. The E2E Profile 1 delivers a more fine-granular status, but this is not relevant for the E2E state machine.

73 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*Service name:* E2E\_P02Protect

*Service ID[hex]:* 0x03

*Parameters (out):* None

*Available via:* E2E.h

**[SWS\_E2E\_00387]** ⌈

*Service ID[hex]:* 0x1e

*Available via:* E2E.h

**8.3.2.3 E2E\_P02Check**

*Service name:* E2E\_P02Check

**[SWS\_E2E\_00161]** ⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

**8.3.2.2 E2E\_P02ProtectInit**

*Service name:* E2E\_P02ProtectInit

)

None

*Description:* Initializes the protection state.

structure, setting Counter to 0.⌋ (SRS\_E2E\_08528)

*Syntax:* Std\_ReturnType E2E\_P02Check(

⌋ (SRS\_E2E\_08528, SRS\_E2E\_08527)

*Syntax:* Std\_ReturnType E2E\_P02ProtectInit(

⌋ (SRS\_E2E\_08528, SRS\_E2E\_08527)

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

)

*Syntax:* Std\_ReturnType E2E\_P02Protect(

uint8\* DataPtr

*Parameters (in):* ConfigPtr Pointer to static configuration.

const E2E\_P02ConfigType\* ConfigPtr, E2E\_P02ProtectStateType\* StatePtr,

StatePtr Pointer to port/data communication state. DataPtr Pointer to the data to be protected.

> E2E\_E\_INTERR E2E\_E\_OK

*Description:* Protects the array/buffer to be transmitted using the E2E profile 2. This includes checksum calculation, handling of sequence counter and Data ID.

E2E\_P02ProtectStateType\* StatePtr

*Parameters (out):* StatePtr Pointer to port/data communication state.

*Return value:* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed E2E\_E\_OK

**[SWS\_E2E\_00388]**⌈ In case State is NULL, E2E\_P02ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall intialize the state

E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

Std\_ReturnType E2E\_E\_INPUTERR\_NULL

74 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

const E2E\_P02ConfigType\* ConfigPtr, E2E\_P02CheckStateType\* StatePtr,

StatePtr Pointer to port/data communication state.

E2E\_E\_INTERR E2E\_E\_OK

E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

Std\_ReturnType E2E\_E\_INPUTERR\_NULL

*Description:* Check the array/buffer using the E2E profile 2. This includes checksum calculation, handling of sequence counter and Data ID.

E2E\_P02CheckStateType\* StatePtr

*Parameters (out):* StatePtr Pointer to port/data communication state.

*Return value:* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed E2E\_E\_OK

**[SWS\_E2E\_00392]**⌈ In case State is NULL, E2E\_P02CheckInit shall return

immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state

const uint8\* DataPtr

*Parameters (in):* ConfigPtr Pointer to static configuration. DataPtr --

)

*Service ID[hex]:* 0x04

*Parameters (out):* None

*Available via:* E2E.h

**[SWS\_E2E\_00391]** ⌈

*Service ID[hex]:* 0x1f

*Available via:* E2E.h

1. LastValidCounter = 0 2. MaxDeltaCounter = 0 3. WaitForFirstData = TRUE 4. NewDataAvailable = TRUE

structure, setting:

5. LostData = 0

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

**8.3.2.4 E2E\_P02CheckInit**

*Service name:* E2E\_P02CheckInit

)

None

*Description:* Initializes the check state

⌋ (SRS\_E2E\_08528, SRS\_E2E\_08527)

6. Status = E2E\_P02STATUS\_NONEWDATA

7. NoNewOrRepeatedDataCounter = 0

*Syntax:* Std\_ReturnType E2E\_P02CheckInit(

⌋ (SRS\_E2E\_08528, SRS\_E2E\_08527)

*Parameters (inout):*

*Return value:*

TRUE: check behaves like new P4/P5/P6 profiles

75 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

8. SyncCounter = 0.⌋ (SRS\_E2E\_08528)

**8.3.2.5 E2E\_P02MapStatusToSM**

*Service name:* E2E\_P02MapStatusToSM

)

None

⌋ (SRS\_E2E\_08528, SRS\_E2E\_08527)

This represents the R4.2 behavior:

E2E\_P02STATUS\_OKSOMELOST

E2E\_P02STATUS\_WRONGSEQUENCE

This represents the pre-R4.2 behavior:

**[SWS\_E2E\_00379]** ⌈

*Service ID[hex]:* 0x20

*Parameters (out):* None

*Available via:* E2E.h

value of Status:

E2E\_P02STATUS\_OK

**E2E\_P02STATUS\_SYNC**

**E2E\_P02STATUS\_INITIAL**

⌋ (SRS\_E2E\_08528)

**[SWS\_E2E\_00477]**⌈

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

to TRUE, therefore the value does not need to be set to 0xF.

*Syntax:* E2E\_PCheckStatusType E2E\_P02MapStatusToSM(

Std\_ReturnType CheckReturn, E2E\_P02CheckStatusType Status,

boolean profileBehavior

The LastValidCounter is ignored in the first cycle(s) because WaitForFirstData is set

CheckReturn Return value of the E2E\_P02Check function Status Status determined by E2E\_P02Check function profileBehavior FALSE: check has the legacy behavior, before

introduced in R4.2

can be used by E2E state machine check function. The E2E Profile 2 delivers a more fine-granular status, but this is not relevant for the E2E state machine.

single Data in one cycle.

E2E\_P\_OK

E2E\_P\_WRONGSEQUENCE

R4.2

*Return value:* E2E\_PCheckStatusType Profile-independent status of the reception on one

*Description:* The function maps the check status of Profile 2 to a generic check status, which

**[SWS\_E2E\_00380]**⌈ If CheckReturn == E2E\_E\_OKand ProfileBehavior == 1, then the function E2E\_P02MapStatusToSM shall return the values depending on the

**Status Return value**

E2E\_P02STATUS\_WRONGCRC E2E\_P\_ERROR E2E\_P02STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P02STATUS\_NONEWDATA E2E\_P\_NONEWDATA

E2E\_P\_WRONGSEQUENCE

E2E\_P\_OK

76 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

If CheckReturn == E2E\_E\_OK and ProfileBehavior == 0, then the function

**Status Return value**

E2E\_P02STATUS\_WRONGCRC E2E\_P\_ERROR E2E\_P02STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P02STATUS\_NONEWDATA E2E\_P\_NONEWDATA

**[SWS\_E2E\_00381]**⌈ If CheckReturn != E2E\_E\_OK, then the function

E2E\_P02MapStatusToSM() shall return E2E\_P\_ERROR (regardless of value of

E2E\_P02STATUS\_OK

**E2E\_P02STATUS\_INITIAL**

**E2E\_P02STATUS\_SYNC**

Status).⌋ (SRS\_E2E\_08528)

⌋ (SRS\_E2E\_08528)

E2E\_P02STATUS\_OKSOMELOST

E2E\_P02STATUS\_WRONGSEQUENCE

E2E\_P02MapStatusToSM shall return the values depending on the value of Status:

77 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

<span id="page-76-0"></span>**8.3.3 E2E Profile 4 routines**

*Service name:* E2E\_P04Protect

)

*Syntax:* Std\_ReturnType E2E\_P04Protect(

uint8\* DataPtr, uint16 Length

*Parameters (in):* ConfigPtr Pointer to static configuration.

const E2E\_P04ConfigType\* ConfigPtr, E2E\_P04ProtectStateType\* StatePtr,

Length Length of the data in bytes.

Std\_ReturnType E2E\_E\_INPUTERR\_NULL

DataPtr Pointer to Data to be transmitted.

StatePtr Pointer to port/data communication state.

E2E\_E\_INTERR E2E\_E\_OK

*Description:* Protects the array/buffer to be transmitted using the E2E profile 4. This includes checksum calculation, handling of counter and Data ID.

E2E\_P04ProtectStateType\* StatePtr

*Parameters (out):* StatePtr Pointer to port/data communication state.

*Return value:* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed E2E\_E\_OK

E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

**8.3.3.1 E2E\_P04Protect**

**[SWS\_E2E\_00338]** ⌈

*Service ID[hex]:* 0x21

*Parameters (out):* None

*Available via:* E2E.h

**[SWS\_E2E\_00373]** ⌈

*Service ID[hex]:* 0x22

*Available via:* E2E.h

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

**8.3.3.2 E2E\_P04ProtectInit**

*Service name:* E2E\_P04ProtectInit

)

None

*Description:* Initializes the protection state.

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08527)

*Syntax:* Std\_ReturnType E2E\_P04ProtectInit(

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08527)

*Parameters (inout):*

*Return value:*

78 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

E2E\_P04CheckStateType\* StatePtr

*Parameters (out):* StatePtr Pointer to port/data communication state.

*Return value:* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed E2E\_E\_OK

**[SWS\_E2E\_00377]**⌈ In case State is NULL, E2E\_P04ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall intialize the state

> const E2E\_P04ConfigType\* ConfigPtr, E2E\_P04CheckStateType\* StatePtr,

ConfigPtr Pointer to static configuration. DataPtr Pointer to received data. Length Length of the data in bytes.

StatePtr Pointer to received data.

Std\_ReturnType E2E\_E\_INPUTERR\_NULL

handling of Counter and Data ID.

*Syntax:* Std\_ReturnType E2E\_P04CheckInit(

E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

*Description:* Checks the Data received using the E2E profile 4. This includes CRC calculation,

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link.

const uint8\* DataPtr,

uint16 Length

structure, setting Counter to 0.⌋ (SRS\_E2E\_08539)

*Syntax:* Std\_ReturnType E2E\_P04Check(

**8.3.3.3 E2E\_P04Check**

*Service name:* E2E\_P04Check

)

**[SWS\_E2E\_00339]** ⌈

*Service ID[hex]:* 0x23

*Parameters (out):* None

*Available via:* E2E.h

**[SWS\_E2E\_00350]** ⌈

*Service ID[hex]:* 0x24

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

**8.3.3.4 E2E\_P04CheckInit**

*Service name:* E2E\_P04CheckInit

)

None

*Description:* Initializes the check state

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08527)

*Parameters (in):*

*Parameters (inout):*

*Return value:*

79 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*Available via:* E2E.h

structure, setting:

**[SWS\_E2E\_00349]** ⌈

*Service ID[hex]:* 0x25

*Parameters (out):* None

*Available via:* E2E.h

⌋ (SRS\_E2E\_08539)

Status).⌋ (SRS\_E2E\_08539)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08527)

1. Counter to 0xFF'FF.

**8.3.3.5 E2E\_P04MapStatusToSM**

*Service name:* E2E\_P04MapStatusToSM

)

None

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08527)

**[SWS\_E2E\_00378]**⌈ In case State is NULL, E2E\_P04CheckInit shall return

2. Status to E2E\_P04STATUS\_ERROR.⌋ (SRS\_E2E\_08539)

*Syntax:* E2E\_PCheckStatusType E2E\_P04MapStatusToSM(

Std\_ReturnType CheckReturn, E2E\_P04CheckStatusType Status

*Parameters (in):* CheckReturn Return value of the E2E\_P04Check function

*Return value:* E2E\_PCheckStatusType Profile-independent status of the reception on one

*Description:* The function maps the check status of Profile 4 to a generic check status, which

E2E\_P04MapStatusToSMshall return the values depending on the value of Status:

**[SWS\_E2E\_00351]**⌈ If CheckReturn = E2E\_E\_OK, then the function

**Status Return value** E2E\_P04STATUS\_OK or E2E\_P04STATUS\_OKSOMELOST E2E\_P\_OK E2E\_P04STATUS\_ERROR E2E\_P\_ERROR E2E\_P04STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P04STATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P04STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

**[SWS\_E2E\_00352]**⌈ If CheckReturn != E2E\_E\_OK, then the function

E2E\_P04MapStatusToSM() shall return E2E\_P\_ERROR (regardless of value of

Status Status determined by E2E\_P04Check function

can be used by E2E state machine check function. The E2E Profile 4 delivers a more fine-granular status, but this is not relevant for the E2E state machine.

single Data in one cycle.

immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state

80 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

<span id="page-79-0"></span>**8.3.4 E2E Profile 5 routines**

*Service name:* E2E\_P05Protect

)

*Syntax:* Std\_ReturnType E2E\_P05Protect(

uint8\* DataPtr, uint16 Length

*Parameters (in):* ConfigPtr Pointer to static configuration.

Length Length of the data in bytes

Std\_ReturnType E2E\_E\_INPUTERR\_NULL

checksum calculation, handling of counter.

*Parameters (out):* StatePtr Pointer to port/data communication state.

*Return value:* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed E2E\_E\_OK

DataPtr Pointer to Data to be transmitted.

StatePtr Pointer to port/data communication state.

E2E\_E\_INTERR E2E\_E\_OK

*Description:* Protects the array/buffer to be transmitted using the E2E profile 5. This includes

E2E\_P05ProtectStateType\* StatePtr

E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

const E2E\_P05ConfigType\* ConfigPtr, E2E\_P05ProtectStateType\* StatePtr,

**8.3.4.1 E2E\_P05Protect**

**[SWS\_E2E\_00446]** ⌈

*Service ID[hex]:* 0x26

*Parameters (out):* None

*Available via:* E2E.h

**[SWS\_E2E\_00447]** ⌈

*Service ID[hex]:* 0x27

*Available via:* E2E.h

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

**8.3.4.2 E2E\_P05ProtectInit**

*Service name:* E2E\_P05ProtectInit

)

None

*Description:* Initializes the protection state.

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08527)

*Syntax:* Std\_ReturnType E2E\_P05ProtectInit(

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08527)

*Parameters (inout):*

*Return value:*

81 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

E2E\_P05CheckStateType\* StatePtr

*Parameters (out):* StatePtr Pointer to port/data communication state.

*Return value:* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed E2E\_E\_OK

**[SWS\_E2E\_00448]**⌈ In case State is NULL, E2E\_P05ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall intialize the state

> const E2E\_P05ConfigType\* ConfigPtr, E2E\_P05CheckStateType\* StatePtr,

ConfigPtr Pointer to static configuration. DataPtr Pointer to received data. Length Length of the data in bytes.

Std\_ReturnType E2E\_E\_INPUTERR\_NULL

StatePtr Pointer to port/data communication state.

E2E\_E\_INTERR E2E\_E\_OK

*Description:* Checks the Data received using the E2E profile 5. This includes CRC calculation,

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link.

E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

const uint8\* DataPtr,

uint16 Length

structure, setting Counter to 0.⌋ (SRS\_E2E\_08539)

*Syntax:* Std\_ReturnType E2E\_P05Check(

handling of Counter.

*Syntax:* Std\_ReturnType E2E\_P05CheckInit(

**8.3.4.3 E2E\_P05Check**

*Service name:* E2E\_P05Check

)

**[SWS\_E2E\_00449]** ⌈

*Service ID[hex]:* 0x28

*Parameters (out):* None

*Available via:* E2E.h

**[SWS\_E2E\_00450]** ⌈

*Service ID[hex]:* 0x29

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

**8.3.4.4 E2E\_P05CheckInit**

*Service name:* E2E\_P05CheckInit

)

None

*Description:* Initializes the check state

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08527)

*Parameters (in):*

*Parameters (inout):*

*Return value:*

82 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*Available via:* E2E.h

1. Counter to 0xFF

**8.3.4.5 E2E\_P05MapStatusToSM**

*Service name:* E2E\_P05MapStatusToSM

)

None

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08527)

structure, setting:

**[SWS\_E2E\_00452]** ⌈

*Service ID[hex]:* 0x2a

*Parameters (out):* None

*Available via:* E2E.h

⌋ (SRS\_E2E\_08539)

Status).⌋ (SRS\_E2E\_08539)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08527)

**[SWS\_E2E\_00451]**⌈ In case State is NULL, E2E\_P05CheckInit shall return

2. Status to E2E\_P05STATUS\_ERROR.⌋ (SRS\_E2E\_08539)

*Syntax:* E2E\_PCheckStatusType E2E\_P05MapStatusToSM(

Std\_ReturnType CheckReturn, E2E\_P05CheckStatusType Status

*Parameters (in):* CheckReturn Return value of the E2E\_P05Check function

*Return value:* E2E\_PCheckStatusType Profile-independent status of the reception on one

*Description:* The function maps the check status of Profile 5 to a generic check status, which

E2E\_P05MapStatusToSM shall return the values depending on the value of Status:

**[SWS\_E2E\_00453]**⌈ If CheckReturn = E2E\_E\_OK, then the function

**Status Return value** E2E\_P05STATUS\_OK or E2E\_P05STATUS\_OKSOMELOST E2E\_P\_OK E2E\_P05STATUS\_ERROR E2E\_P\_ERROR E2E\_P05STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P05STATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P05STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

**[SWS\_E2E\_00454]**⌈ If CheckReturn != E2E\_E\_OK, then the function

E2E\_P05MapStatusToSM() shall return E2E\_P\_ERROR (regardless of value of

Status Status determined by E2E\_P05Check function

can be used by E2E state machine check function. The E2E Profile 5 delivers a more fine-granular status, but this is not relevant for the E2E state machine.

single Data in one cycle.

immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state

83 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

<span id="page-82-0"></span>**8.3.5 E2E Profile 6 routines**

*Service name:* E2E\_P06Protect

)

*Syntax:* Std\_ReturnType E2E\_P06Protect(

uint8\* DataPtr, uint16 Length

*Parameters (in):* ConfigPtr Pointer to static configuration.

const E2E\_P06ConfigType\* ConfigPtr, E2E\_P06ProtectStateType\* StatePtr,

Length Length of the data in bytes.

Std\_ReturnType E2E\_E\_INPUTERR\_NULL

checksum calculation, handling of counter.

*Parameters (out):* StatePtr Pointer to port/data communication state.

*Return value:* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed E2E\_E\_OK

DataPtr Pointer to Data to be transmitted.

StatePtr Pointer to port/data communication state.

E2E\_E\_INTERR E2E\_E\_OK

*Description:* Protects the array/buffer to be transmitted using the E2E profile 6. This includes

E2E\_P06ProtectStateType\* StatePtr

E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

**8.3.5.1 E2E\_P06Protect**

**[SWS\_E2E\_00393]** ⌈

*Service ID[hex]:* 0x2b

*Parameters (out):* None

*Available via:* E2E.h

**[SWS\_E2E\_00455]** ⌈

*Service ID[hex]:* 0x2c

*Available via:* E2E.h

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

**8.3.5.2 E2E\_P06ProtectInit**

*Service name:* E2E\_P06ProtectInit

)

None

*Description:* Initializes the protection state.

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08527)

*Syntax:* Std\_ReturnType E2E\_P06ProtectInit(

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08527)

*Parameters (inout):*

*Return value:*

84 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

E2E\_P06CheckStateType\* StatePtr

*Parameters (out):* StatePtr Pointer to port/data communication state.

*Return value:* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed E2E\_E\_OK

**[SWS\_E2E\_00456]**⌈ In case State is NULL, E2E\_P06ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall intialize the state

> const E2E\_P06ConfigType\* ConfigPtr, E2E\_P06CheckStateType\* StatePtr,

ConfigPtr Pointer to static configuration. DataPtr Pointer to received data. Length Length of the data in bytes.

Std\_ReturnType E2E\_E\_INPUTERR\_NULL

StatePtr Pointer to port/data communication state.

E2E\_E\_INTERR E2E\_E\_OK

*Description:* Checks the Data received using the E2E profile 6. This includes CRC calculation,

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link.

E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

const uint8\* DataPtr,

uint16 Length

structure, setting Counter to 0.⌋ (SRS\_E2E\_08539)

*Syntax:* Std\_ReturnType E2E\_P06Check(

handling of Counter.

*Syntax:* Std\_ReturnType E2E\_P06CheckInit(

**8.3.5.3 E2E\_P06Check**

*Service name:* E2E\_P06Check

)

**[SWS\_E2E\_00457]** ⌈

*Service ID[hex]:* 0x2d

*Parameters (out):* None

*Available via:* E2E.h

**[SWS\_E2E\_00458]** ⌈

*Service ID[hex]:* 0x2e

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

**8.3.5.4 E2E\_P06CheckInit**

*Service name:* E2E\_P06CheckInit

)

None

*Description:* Initializes the check state

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08527)

*Parameters (in):*

*Parameters (inout):*

*Return value:*

85 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*Available via:* E2E.h

1. Counter to 0xFF

**8.3.5.5 E2E\_P06MapStatusToSM**

*Service name:* E2E\_P06MapStatusToSM

)

None

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08527)

structure, setting:

**[SWS\_E2E\_00460]** ⌈

*Service ID[hex]:* 0x2f

*Parameters (out):* None

*Available via:* E2E.h

⌋ (SRS\_E2E\_08539)

Status).⌋ (SRS\_E2E\_08539)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08527)

**[SWS\_E2E\_00459]**⌈ In case State is NULL, E2E\_P06CheckInit shall return

2. Status to E2E\_P06STATUS\_ERROR.⌋ (SRS\_E2E\_08539)

*Syntax:* E2E\_PCheckStatusType E2E\_P06MapStatusToSM(

Std\_ReturnType CheckReturn, E2E\_P06CheckStatusType Status

*Parameters (in):* CheckReturn Return value of the E2E\_P06Check function

*Return value:* E2E\_PCheckStatusType Profile-independent status of the reception on one

*Description:* The function maps the check status of Profile 6 to a generic check status, which

E2E\_P06MapStatusToSM shall return the values depending on the value of Status:

**[SWS\_E2E\_00461]**⌈ If CheckReturn = E2E\_E\_OK, then the function

**Status Return value** E2E\_P06STATUS\_OK or E2E\_P06STATUS\_OKSOMELOST E2E\_P\_OK E2E\_P06STATUS\_ERROR E2E\_P\_ERROR E2E\_P06STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P06STATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P06STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

**[SWS\_E2E\_00462]**⌈ If CheckReturn != E2E\_E\_OK, then the function

E2E\_P06MapStatusToSM() shall return E2E\_P\_ERROR (regardless of value of

Status Status determined by E2E\_P06Check function

can be used by E2E state machine check function. The E2E Profile 6 delivers a more fine-granular status, but this is not relevant for the E2E state machine.

single Data in one cycle.

immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state

86 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

<span id="page-85-0"></span>**8.3.6 E2E Profile 7 routines**

*Service name:* E2E\_P07Protect

)

*Syntax:* Std\_ReturnType E2E\_P07Protect(

uint8\* DataPtr, uint32 Length

*Parameters (in):* ConfigPtr Pointer to static configuration.

const E2E\_P07ConfigType\* ConfigPtr, E2E\_P07ProtectStateType\* StatePtr,

Length Length of the data in bytes.

Std\_ReturnType E2E\_E\_INPUTERR\_NULL

DataPtr Pointer to Data to be transmitted.

StatePtr Pointer to port/data communication state.

E2E\_E\_INTERR E2E\_E\_OK

*Description:* Protects the array/buffer to be transmitted using the E2E profile 7. This includes checksum calculation, handling of counter and Data ID.

E2E\_P07ProtectStateType\* StatePtr

E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

**8.3.6.1 E2E\_P07Protect**

**[SWS\_E2E\_00546]** ⌈

*Service ID[hex]:* 0x21

*Parameters (out):* None

*Available via:* E2E.h ⌋ (SRS\_E2E\_08539)

**[SWS\_E2E\_00547]** ⌈

*Service ID[hex]:* 0x22

*Available via:* E2E.h ⌋ (SRS\_E2E\_08539)

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

**8.3.6.2 E2E\_P07ProtectInit**

*Service name:* E2E\_P07ProtectInit

)

None

*Description:* Initializes the protection state.

*Syntax:* Std\_ReturnType E2E\_P07ProtectInit(

*Parameters (out):* StatePtr Pointer to port/data communication state.

Std\_ReturnType E2E\_E\_INPUTERR\_NULL

E2E\_E\_INTERR E2E\_E\_OK

*Parameters (inout):*

*Return value:*

87 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

E2E\_E\_INTERR

E2E\_E\_INPUTERR\_WRONG

E2E\_P07CheckStateType\* StatePtr

*Parameters (out):* StatePtr Pointer to port/data communication state.

Std\_ReturnType E2E\_E\_INPUTERR\_NULL

**[SWS\_E2E\_00551]**⌈ In case State is NULL, E2E\_P07ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall intialize the state

> const E2E\_P07ConfigType\* ConfigPtr, E2E\_P07CheckStateType\* StatePtr,

ConfigPtr Pointer to static configuration. DataPtr Pointer to received data. Length Length of the data in bytes.

StatePtr Pointer to received data.

Std\_ReturnType E2E\_E\_INPUTERR\_NULL

handling of Counter and Data ID.

*Syntax:* Std\_ReturnType E2E\_P07CheckInit(

E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

*Description:* Checks the Data received using the E2E profile 7. This includes CRC calculation,

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link.

const uint8\* DataPtr,

uint32 Length

structure, setting Counter to 0.⌋ (SRS\_E2E\_08539)

*Syntax:* Std\_ReturnType E2E\_P07Check(

**8.3.6.3 E2E\_P07Check**

*Service name:* E2E\_P07Check

)

**[SWS\_E2E\_00548]** ⌈

*Service ID[hex]:* 0x23

*Parameters (out):* None

*Available via:* E2E.h ⌋ (SRS\_E2E\_08539)

**[SWS\_E2E\_00549]** ⌈

*Service ID[hex]:* 0x24

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

**8.3.6.4 E2E\_P07CheckInit**

*Service name:* E2E\_P07CheckInit

)

None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

For definitions for return values, see SWS\_E2E\_00047.

return Profile-independent status of the reception on one single Data in one cycle.

single Data in one cycle.

Status Status determined by E2E\_P07Check function

can be used by E2E state machine check function. The E2E Profile 7 delivers a more fine-granular status, but this is not relevant for the E2E state machine.

*Return value:* E2E\_PCheckStatusType Profile-independent status of the reception on one

*Description:* The function maps the check status of Profile 7 to a generic check status, which

E2E\_P07MapStatusToSM shall return the values depending on the value of Status:

**[SWS\_E2E\_00553]**⌈ If CheckReturn = E2E\_E\_OK, then the function

**Status Return value** E2E\_P07STATUS\_OK or E2E\_P07STATUS\_OKSOMELOST E2E\_P\_OK E2E\_P07STATUS\_ERROR E2E\_P\_ERROR E2E\_P07STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P07STATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P07STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

**[SWS\_E2E\_00554]**⌈ If CheckReturn != E2E\_E\_OK, then the function

88 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

E2E\_P07MapStatusToSM() shall return E2E\_P\_ERROR (regardless of value of

E2E\_E\_OK

**[SWS\_E2E\_00552]**⌈ In case State is NULL, E2E\_P07CheckInit shall return

2. Status to E2E\_P07STATUS\_ERROR.⌋ (SRS\_E2E\_08539)

*Syntax:* E2E\_PCheckStatusType E2E\_P07MapStatusToSM(

E2E\_PCheckStatusType return, E2E\_P07CheckStatusType Status

immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state

*Description:* Initializes the check state

1. Counter to 0xFF'FF'FF'FF

**8.3.6.5 E2E\_P07MapStatusToSM**

*Service name:* E2E\_P07MapStatusToSM

)

None

*Available via:* E2E.h ⌋ (SRS\_E2E\_08539)

structure, setting:

**[SWS\_E2E\_00550]** ⌈

*Service ID[hex]:* 0x25

*Parameters (out):* None

*Available via:* E2E.h ⌋ (SRS\_E2E\_08539)

⌋ (SRS\_E2E\_08539)

Status).⌋ (SRS\_E2E\_08539)

*Parameters (in):*

*Parameters (inout):*

89 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**[SWS\_E2E\_00555]**⌈ In case State is NULL, E2E\_P11ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall intialize the state

<span id="page-88-0"></span>**8.3.7 E2E Profile 11 routines**

*Service name:* E2E\_P11Protect

*Syntax:* void E2E\_P11Protect(

)

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08527)

uint8 DataPtr, uint16 Length

*Parameters (in):* ConfigPtr Pointer to static configuration.

Length Length of the data in bytes

checksum calculation, handling of counter.

*Parameters (out):* StatePtr Pointer to port/data communication state.

DataPtr Pointer to Data to be transmitted.

const E2E\_P11ConfigType\* ConfigPtr, E2E\_P11ProtectStateType StatePtr,

StatePtr Pointer to port/data communication state.

*Description:* Protects the array/buffer to be transmitted using the E2E profile 11. This includes

E2E\_P11ProtectStateType\* StatePtr

**8.3.7.1 E2E\_P11Protect**

**[SWS\_E2E\_00575]** ⌈

*Service ID[hex]:* 0x3b

*Parameters (out):* None *Return value:* None

*Available via:* E2E.h

**[SWS\_E2E\_00576]** ⌈

*Service ID[hex]:* 0x3c

*Return value:* None

*Available via:* E2E.h

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

**8.3.7.2 E2E\_P11ProtectInit**

*Service name:* E2E\_P11ProtectInit

)

None

*Description:* Initializes the protection state.

structure, setting Counter to 0.⌋ (SRS\_E2E\_08539)

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08527)

*Syntax:* void E2E\_P11ProtectInit(

*Parameters (inout):*

90 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**[SWS\_E2E\_00556]**⌈ In case State is NULL, E2E\_P11CheckInit shall return

2. Status to E2E\_P11STATUS\_ERROR.⌋ (SRS\_E2E\_08539)

immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state

**8.3.7.3 E2E\_P11Check**

*Service name:* E2E\_P11Check

*Syntax:* void E2E\_P11Check(

)

const E2E\_P11ConfigType\* ConfigPtr, E2E\_P11CheckStateType StatePtr,

StatePtr Pointer to port/data communication state.

*Description:* Checks the Data received using the E2E profile 11. This includes CRC calculation,

E2E\_P11CheckStateType\* StatePtr

*Parameters (out):* StatePtr Pointer to port/data communication state.

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link.

const uint8\* DataPtr,

ConfigPtr Pointer to static configuration. DataPtr Pointer to received data. Length Length of the data in bytes.

uint16 Length

handling of Counter.

**[SWS\_E2E\_00572]** ⌈

*Service ID[hex]:* 0x38

*Parameters (out):* None *Return value:* None

*Available via:* E2E.h

**[SWS\_E2E\_00573]** ⌈

*Service ID[hex]:* 0x39

*Return value:* None

*Available via:* E2E.h

1. Counter to 0xE

structure, setting:

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

**8.3.7.4 E2E\_P11CheckInit**

*Service name:* E2E\_P11CheckInit

)

None

*Description:* Initializes the check state

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08527)

*Syntax:* void E2E\_P11CheckInit(

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08527)

*Parameters (in):*

*Parameters (inout):*

91 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**8.3.7.5 E2E\_P11MapStatusToSM**

*Service name:* E2E\_P11MapStatusToSM

)

None

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08527)

*Syntax:* void E2E\_P11MapStatusToSM(

Std\_ReturnType CheckReturn, E2E\_P11CheckStatusType Status

*Parameters (in):* CheckReturn Return value of the E2E\_P11Check function

**[SWS\_E2E\_00557]**⌈ If CheckReturn = E2E\_E\_OK, then the function

**Status Return value** E2E\_P11STATUS\_OK or E2E\_P11STATUS\_OKSOMELOST E2E\_P\_OK E2E\_P11STATUS\_ERROR E2E\_P\_ERROR E2E\_P11STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P11STATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P11STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

**[SWS\_E2E\_00558]**⌈ If CheckReturn != E2E\_E\_OK, then the function

E2E\_P11MapStatusToSM() shall return E2E\_P\_ERROR (regardless of value of

Status Status determined by E2E\_P11Check function

can be used by E2E state machine check function. The E2E Profile 11 delivers a more fine-granular status, but this is not relevant for the E2E state machine.

*Description:* The function maps the check status of Profile 11 to a generic check status, which

E2E\_P05MapStatusToSM shall return the values depending on the value of Status:

**[SWS\_E2E\_00574]** ⌈

*Service ID[hex]:* 0x3a

*Parameters (out):* None *Return value:* None

*Available via:* E2E.h

⌋ (SRS\_E2E\_08539)

Status).⌋ (SRS\_E2E\_08539)

*Parameters (inout):*

92 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**[SWS\_E2E\_00559]**⌈ In case State is NULL, E2E\_P22ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall intialize the state

<span id="page-91-0"></span>**8.3.8 E2E Profile 22 routines**

*Service name:* E2E\_P22Protect

*Syntax:* void E2E\_P22Protect(

)

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08527)

uint8 DataPtr, uint16 Length

*Parameters (in):* ConfigPtr Pointer to static configuration.

Length Length of the data in bytes

checksum calculation, handling of counter.

*Parameters (out):* StatePtr Pointer to port/data communication state.

DataPtr Pointer to Data to be transmitted.

const E2E\_P22ConfigType\* ConfigPtr, E2E\_P22ProtectStateType StatePtr,

StatePtr Pointer to port/data communication state.

*Description:* Protects the array/buffer to be transmitted using the E2E profile 22. This includes

E2E\_P22ProtectStateType\* StatePtr

**8.3.8.1 E2E\_P22Protect**

**[SWS\_E2E\_00580]** ⌈

*Service ID[hex]:* 0x40

*Parameters (out):* None *Return value:* None

*Available via:* E2E.h

**[SWS\_E2E\_00581]** ⌈

*Service ID[hex]:* 0x41

*Return value:* None

*Available via:* E2E.h

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

**8.3.8.2 E2E\_P22ProtectInit**

*Service name:* E2E\_P22ProtectInit

)

None

*Description:* Initializes the protection state.

structure, setting Counter to 0.⌋ (SRS\_E2E\_08539)

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08527)

*Syntax:* void E2E\_P22ProtectInit(

*Parameters (inout):*

93 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**[SWS\_E2E\_00560]**⌈ In case State is NULL, E2E\_P22CheckInit shall return

4. Status to E2E\_P22STATUS\_ERROR.⌋ (SRS\_E2E\_08539)

immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state

**8.3.8.3 E2E\_P22Check**

*Service name:* E2E\_P22Check

*Syntax:* void E2E\_P22Check(

)

const E2E\_P22ConfigType\* ConfigPtr, E2E\_P22CheckStateType StatePtr,

StatePtr Pointer to port/data communication state.

*Description:* Checks the Data received using the E2E profile 22. This includes CRC calculation,

E2E\_P22CheckStateType\* StatePtr

*Parameters (out):* StatePtr Pointer to port/data communication state.

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link.

const uint8\* DataPtr,

ConfigPtr Pointer to static configuration. DataPtr Pointer to received data. Length Length of the data in bytes.

uint16 Length

handling of Counter.

**[SWS\_E2E\_00577]** ⌈

*Service ID[hex]:* 0x3d

*Parameters (out):* None *Return value:* None

*Available via:* E2E.h

**[SWS\_E2E\_00578]** ⌈

*Service ID[hex]:* 0x3e

*Return value:* None

*Available via:* E2E.h

3. Counter to 0xF

structure, setting:

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

**8.3.8.4 E2E\_P22CheckInit**

*Service name:* E2E\_P22CheckInit

)

None

*Description:* Initializes the check state

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08527)

*Syntax:* void E2E\_P22CheckInit(

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08527)

*Parameters (in):*

*Parameters (inout):*

94 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**8.3.8.5 E2E\_P22MapStatusToSM**

*Service name:* E2E\_P22MapStatusToSM

)

None

⌋ (SRS\_E2E\_08539, SRS\_E2E\_08527)

*Syntax:* void E2E\_P22MapStatusToSM(

Std\_ReturnType CheckReturn, E2E\_P22CheckStatusType Status

*Parameters (in):* CheckReturn Return value of the E2E\_P22Check function

**[SWS\_E2E\_00561]**⌈ If CheckReturn = E2E\_E\_OK, then the function

**Status Return value** E2E\_P22STATUS\_OK or E2E\_P22STATUS\_OKSOMELOST E2E\_P\_OK E2E\_P22STATUS\_ERROR E2E\_P\_ERROR E2E\_P22STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P22STATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P22STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

**[SWS\_E2E\_00562]**⌈ If CheckReturn != E2E\_E\_OK, then the function

E2E\_P22MapStatusToSM() shall return E2E\_P\_ERROR (regardless of value of

Status Status determined by E2E\_P22Check function

can be used by E2E state machine check function. The E2E Profile 22 delivers a more fine-granular status, but this is not relevant for the E2E state machine.

*Description:* The function maps the check status of Profile 22 to a generic check status, which

E2E\_P22MapStatusToSM shall return the values depending on the value of Status:

**[SWS\_E2E\_00579]** ⌈

*Service ID[hex]:* 0x3f

*Parameters (out):* None *Return value:* None

*Available via:* E2E.h

⌋ (SRS\_E2E\_08539)

Status).⌋ (SRS\_E2E\_08539)

*Parameters (inout):*

95 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

<span id="page-94-0"></span>**8.3.9 E2E State machine routines**

*Syntax:* Std\_ReturnType E2E\_SMCheck(

E2E\_PCheckStatusType ProfileStatus, const E2E\_SMConfigType\* ConfigPtr, E2E\_SMCheckStateType\* StatePtr

Data in one cycle

E2E\_E\_INTERR E2E\_E\_OK

*Description:* Checks the communication channel. It determines if the data can be used for

Else, the function E2E\_SMCheck shall perform the logic according to the specified

E2E\_SMCheckStateType\* StatePtr, const E2E\_SMConfigType\* ConfigPtr

*Parameters (in):* ConfigPtr Pointer to configuration of the state machine

StatePtr Pointer to port/data communication state.

ConfigPtr Pointer to static configuration.

Std\_ReturnType E2E\_E\_INPUTERR\_NULL

corresponding E2E\_P0XCheck() function.

**[SWS\_E2E\_00371]**⌈ In case State is NULL or Config is NULL, the function E2E\_SMCheck shall return immediately with E2E\_E\_INPUTERR\_NULL.

ProfileStatus Profile-independent status of the reception on one single

E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_WRONGSTATE

safety-related application, based on history of checks performed by a

**8.3.9.1 E2E\_SMCheck**

*Service name:* E2E\_SMCheck

)

**[SWS\_E2E\_00340]** ⌈

*Service ID[hex]:* 0x30

*Parameters (out):* None

*Available via:* E2E.h ⌋ (SRS\_E2E\_08539)

state machine.⌋ (SRS\_E2E\_08539)

*Service name:* E2E\_SMCheckInit

)

None

*Syntax:* Std\_ReturnType E2E\_SMCheckInit(

**8.3.9.2 E2E\_SMCheckInit**

**[SWS\_E2E\_00353]** ⌈

*Service ID[hex]:* 0x31

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (in):*

*Parameters (inout):*

*Return value:*

96 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*Parameters (out):* StatePtr Pointer to port/data communication state.

*Description:* Initializes the state machine.

*Available via:* E2E.h ⌋ (SRS\_E2E\_08539)

the State structure, setting:

2. WindowTopIndex to 0

**8.3.10 Auxiliary Functions**

**8.3.10.1 E2E\_GetVersionInfo**

*Service name:* E2E\_GetVersionInfo

)

None

*Syntax:* void E2E\_GetVersionInfo(

5. SMState to E2E\_SM\_NODATA

<span id="page-95-0"></span>and it shall return with E2E\_E\_OK.⌋ (SRS\_E2E\_08539)

*Description:* Returns the version information of this module.

information of this module. The version information includes:

sw\_patch\_version⌋ (SRS\_E2E\_08528)

array

3. OKCount to 0 4. ERRORCount to 0

**[SWS\_E2E\_00032]** ⌈

*Service ID[hex]:* 0x14

*Return value:* None

*Available via:* E2E.h ⌋ (SRS\_BSW\_00003)

> vendor ID module ID

 sw\_major\_version sw\_minor\_version

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

*Return value:* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed E2E\_E\_OK

**[SWS\_E2E\_00370]**⌈ In case State is NULL or Config is NULL, the function E2E\_SMCheckInit shall return immediately with E2E\_E\_INPUTERR\_NULL.

Else (i.e. both pointers arenot NULL), the function E2E\_SMCheckInit shall initialize

1. ProfileStatusWindow[] to E2E\_P\_NOTAVAILABLE on each element of the

Std\_VersionInfoType\* VersionInfo

*Parameters (out):* VersionInfo Pointer to where to store the version information of this module.

**[SWS\_E2E\_00033]**⌈ The function E2E\_GetVersionInfo shall return the version

97 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

Crc\_CalculateCRC8 Crc\_CalculateCRC16 Crc\_CalculateCRC32P4 Crc\_CalculateCRC8H2F Crc\_CalculateCRC64

«mandatory» «mandatory» «mandatory» «mandatory» «mandatory»

<span id="page-96-0"></span>**8.4 Call-back notifications**

**8.5 Scheduled functions**

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

<span id="page-96-3"></span>(SRS\_E2E\_08528)

of the module.

<span id="page-96-1"></span>None. The E2E library does not have call-back notifications.

<span id="page-96-2"></span>None. The E2E library does not have scheduled functions.

below. In particular, E2E library does not call RTE.

**Figure 8-22: Expected mandatory interfaces by E2E library**

In this chapter, all interfaces required from other modules are listed. The functions of the E2E Library are not allowed to call any other external functions than the listed

This chapter defines the interfaces, which are required to fulfill the core functionality

«module» E2E

**[SWS\_E2E\_00110]**⌈ The E2E library shall not call any functions from external

modules apart from explicitly listed expected interfaces of E2E Library.⌋

98 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

<span id="page-97-0"></span>**9 Sequence Diagrams for invoking E2E Library**

<span id="page-97-1"></span>It shows how the E2E Library is used to protect data elements and I-PDUs.

**[UC\_E2E\_00203]**⌈ During its initialization, the Sender shall initialize the

**9.1 Sender**

⌋ (SRS\_E2E\_08528)

⌋ (SRS\_E2E\_08528)

<span id="page-97-2"></span>(SRS\_E2E\_08528)

elements.

Counter = 0.⌋ (SRS\_E2E\_08528)

**9.1.1 Sender of data elements**

Rte\_Send\_<p>\_<o>() or PduR\_ComTransmit()).

This chapter describes how the E2E library is supposed to be invoked by the callers.

**[UC\_E2E\_00202]**⌈ During its initialization, the Sender shall instantiate the structures PXXConfigType and PXXProtectStateType, separately for each Data to be protected.

PXXConfigType with the required configured settings, for each Data to be protected.

Settings for each instance of PXXConfigType are different for each Data; they are

E2E\_PXXProtectStateType for each Data, with the configured following values:

**[UC\_E2E\_00205]**⌈ In every send cycle, the Sender shall invoke once the function

This means that is not allowed e.g. to call E2E\_PXXProtect() twice without having

The diagram below specifies the overall sequence involving the E2E Library called by

the Sender of data elements. The Sender itself can be realized by one or more modules/files. After the diagram, there are requirements specific to Sender of data

PduR\_ComTransmit() twice without having E2E\_PXXProtect() in between.⌋

defined in Software Component template in the class EndToEndDescription.

**[UC\_E2E\_00204]**⌈ During its initialization, the Sender shall initialize the

E2E\_PXXProtect() and then once the function to transmit the data (e.g.

Rte\_Send\_<p>\_<o>() in between. It is also not allowed e.g. to call

Rte

E2E Library CRC Library «module»

[in case E2E Profile 1 and 2]:Use Crc\_CalculateCRCx() to calculate CRC over DataID and Data

Execute library logic, e.g. increment

Write updated control fields in Data, e.g. CRC and

99 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

Note that there can be several protected signal groups in an I-PDU.

After the new data element is available, before calling E2E\_PXXProtect(), the Sender

**[UC\_E2E\_00230]**⌈ In case the data element communication is inter-ECU and the data element is not an opaque uint8 array, then the user of the E2E Library shall serialize the data element into the array Data. The content of the array Data shall be the equal to the content of the serialized representation of corresponding signal

Sender of Data Elements

[allowed for any Data Element]

[for opaque arrays the implementer is allowed to use casting]

Data = (uint8\*) DataElement

Data)

E2E\_PXXProtect(Config, State,

values

State structures

Update DataElements with fresh

[At Sender startup]:Instantiate and initialize Config and

create array Data from DataElements. Data must have the same layout as corresponding I-PDU

[inter-ECU communication and DataElement is not uint8 array]

DataElements

errors

ret0

Evaluate ret0 and handle library internal

Counter

Counter

Copy control fields from array Data to

DataElement)

RTE\_Write\_<p>\_<o>(Instance,

alt

alt

**Figure 9-1: Sender of data elements**

group in an I-PDU.⌋ (SRS\_E2E\_08528)

of data elements, shall:

100 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

To fulfill the above requirement, the user of E2E library needs to know how safetyrelated data elements are mapped by RTE to signals and then by COM to areas in I-PDUs so that it can replay this step. This is quite a complex activity because this

**[UC\_E2E\_00232]**⌈ For sending of data elements different from opaque arrays, the caller of E2E Library shall serialize the data element to Data, then it shall call the E2E\_PXXProtect() routine and then it shall copy back the control fields from Data to

By its nature, the serialization involves data copying. If a data element is an opaque array, then there is no need for data serialization to array and the caller can cast adata elementto uint8\*. However, to avoid a special treatment of opaque arrays with respect to other data types, an implementer may decide to apply serialization of data

The offsets of control fields in Data are defined in Software Component Template

The diagram below species the overall sequence involving the E2E Library by the Sender at the signal group level. The Sender itself can be realized by one or more

The diagram shows the example when there is only one E2E-protected signal group

modules/files (e.g. COM plus callouts, or COM plus complex device driver).

in the I-PDU, but in general it is possible to have several of them (0 or 1 E2Eprotections persignal group). In such case, the sender of I-PDUs invokes

means that the Sender needs to do a "user-level" COM.

data element.⌋ (SRS\_E2E\_08528)

element to Data also for opaque arrays.

**9.1.2 Sender atsigal group level**

E2E\_PXXProtect on each E2E-protected signalgroup.

<span id="page-99-0"></span>metaclass EndToEndDescription.

PduR

Sender of I-PDUs E2E Library CRC Library «module»

[At Sender startup]:Instantiate and initialize Config and State

Update I-PDU with fresh values from signals

PduR\_ComTransmit

Execute library logic, e.g. increment

calculate CRC over DataID and Data

Write updated control fields in Data, e.g. CRC and Counter

[in case E2E Profile 1 and 2]:Use Crc\_CalculateCRCx() to

Counter

ret

<span id="page-100-0"></span>**Figure 9-2: Sender of I-PDUs**

**9.2 Receiver**

structures

Data = (uint8\*) I-PDU

E2E\_PXXProtect(Config, State, Data)

Evaluate ret and handle library internal errors, e.g. report to DEM

**[UC\_E2E\_00206]**⌈ During its initialization, the Receiver shall instantiate the

Note: When selecting the following initialization and configuration parameters the functional behaviour of the enhanced E2E\_PXXCheck()-functions (introduced in AUTOSAR R4.0.4 and R3.2.2) is application-wise backward compatible to the

structures PXXConfigType and PXXReceiverType.⌋ (SRS\_E2E\_08528)

E2E\_PxxCheck()-function of the earlier AUTOSAR releases:

State → SyncCounter := 0;

101 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

102 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

Status = E2E\_PXXSTATUS\_NONEWDATA⌋ (SRS\_E2E\_08528)

Config → MaxNoNewOrRepeatedData := 14 (when using Profile 1); Config → MaxNoNewOrRepeatedData := 15 (when using Profile 2);

Config <sup>→</sup> MaxDeltaCounterInit <sup>=</sup> 2 (i.e. tolerance interval for initial counter differences) Config <sup>→</sup> MaxNoNewOrRepeatedData= 3 (i.e. tolerance interval for maxium counter differences)

Timout interval monitored by receiver

Config <sup>→</sup> SyncCounterInit <sup>=</sup> 2 (i.e. duration of counter continuity check)

**Exemplary configuration parameters and resulting behaviour of the E2E\_PxxCheck function:**

<span id="page-101-0"></span>**Figure 9-3: Configuration parameters of the E2E\_PxxCheck() function and their effects**

**[UC\_E2E\_00207]**⌈ During its initialization, the Receiver shall initialize the PXXConfigType with the required configured settings, for each Data.⌋

trustable anymore since the NoNewOrRepeatedData exceeds

spans from cycle 10-11.

(SRS\_E2E\_08528)

counter

E2E\_PxxConfigType:

Clarification regarding SYNC states in [Figure 9-3:](#page-101-0) In cycle 9, the counter value is not

E2ELib-State Invalid message, counter continuity check running (with E2E-Lib return value) Tolerance interval for counter values Expected value of next counter E2ELib-State E2ELib-State Valid message (with corresponding E2E-Lib return value) Initial message (with corresponding E2E-Lib return value) E2ELib-State Missing message (with corresponding E2E-Lib return value **Explanation:**

<sup>0</sup> <sup>1</sup> <sup>2</sup> <sup>3</sup> cycle LastValidCounter <sup>=</sup> <sup>4</sup>

OK OK OK OK OK OK INITIAL OKSOME LOST *Parameter: MaxNoNewOrRepeatedData*

*Parameter: SyncCounterInit*

4 5 6 7 8 9 10 11 12 13 14 15 16 17 18

SYNC OK OK SYNC SYNC OK OK LastValidCounter <sup>=</sup> <sup>9</sup>

MaxNoNewOrRepeatedData. The resulting behavior is similar to as if an "unexpected behavior of the counter" is detected in cycle 9. Thus, the "counter continuity check"

Settings for each instance of PXXConfigType are different for each Data; they are

defined in Software Component template in the class EndToEndDescription.

**[UC\_E2E\_00208]**⌈ During its initialization, the Receiver shall initialize the

E2E\_PXXCheckStateType with the following values:

NoNewOrRepeatedDataCounter = 0

LastValidCounter = 0 MaxDeltaCounter = 0 SyncCounter = 0

LostData = 0

WaitForFirstData = TRUE NewDataAvailable = FALSE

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

103 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

The diagram below species the overall sequence involving the E2E Library called by the Receiver atdata element level. The Sender itself can be realized by one or more

**[UC\_E2E\_00209]**⌈ In every receive cycle, the Receiver shall:

3. Update Data, using received data element or I-PDU.

1. Invoke once the function Rte\_IsUpdated\_<p>\_<o>().

b) If Rte\_IsUpdated\_<p>\_<o>() returned TRUE :

4. Call once the function E2E\_PXXCheck().

E2E\_PXXCheck().⌋ (SRS\_E2E\_08528)

FALSE 3. Steps 3.-5. as stated in [UC\_E2E\_00209].

received without any errors:

way:

masked.

2. Distinguish

1. Invoke once the reception function Rte\_Read\_<p>\_<o>().

(retRteRead == RTE\_E\_OK) ? TRUE : FALSE;

5. Handle results (return value and State parameter) returned by

2. Set the attribute State->NewDataAvailable to TRUE if new data has been

a. In case of single channel or channel 1: State->NewDataAvailable =

b. In case of channel 2: State->NewDataAvailable = TRUE; (note: the

a) If Rte\_IsUpdated\_<p>\_<o>() returned FALSE : Set the attribute State- >NewDataAvailable to FALSE and retRteRead to RTE\_E\_OK

i. Invoke once the reception function Rte\_Read\_<p>\_<o>() ii. Set the attribute State->NewDataAvailable to TRUE if

This resembles the optional functionality of E2EPW\_Read\_<p>\_<o>() as specified in

provide a reliable reception indication (callback). Otherwise, corrupted data might be

parameter State. Within the State (structure E2E\_PXXCheckStateType), there is the

**[UC\_E2E\_00233]**⌈ If the return from the function E2E\_PXXCheck() is different than E2E\_PXXSTATUS\_OK and E2E\_PXXSTATUS\_OKSOMELOST, then the caller shall

AR 3.2.1 – 3.2.2 / AR 4.0.1 – AR 4.1.1. It was changed as the functionality of RTE\_IsUpdated\_<p>\_<o>() strongly depends on the underlying Com stack to

The Functions E2E\_PXXCheck() return the results of verification, by means of

attribute LostData, which is has a defined value and makes sense only for the following states: E2E\_PXXSTATUS\_OK and E2E\_PXXSTATUS\_OKSOMELOST.

<span id="page-102-0"></span>not evaluate the attribute State->LostData.⌋ (SRS\_E2E\_08528)

**9.2.1 Receiver atdata element level**

Rte\_Read\_<p>\_<o>() returned RTE\_E\_OK, otherwise set it to

second channel has no access to Rte\_Read return value).

**Note:** In case of single channel only, the NewDataAvailable flag may additionally incorporate the return value of the Rte\_IsUpdated() API (if available) in the following

Rte

E2E Library CRC Library «module»

[At Receiver startup]:Instantiate and initialize Config

State.NewDataAvailable = Rte\_IsUpdated\_<p>\_<o>(Instance)

create array Data from DataElement. Data must have the

Verify that in DataElement all unused "high" bits are

[State.NewDataAvailable == TRUE]:Rte\_Read\_<p>\_<o>(Instance, DataElement) :

104 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

To fulfill the above requirement, the Receiver needs to know how safety-related data elements are mapped by RTE to signals and then by COM to I-PDUs so that it can replay this step. This is quite a complex activity because this means that the Sender

Consume DataElement

**[UC\_E2E\_00277]**⌈ In case the data element communication is inter-ECU and the data element is not an opaque uint8 array, then the Receiver shall serialize the data element into the array Data. The layout (content) of Data shall be the same as the layout of the corresponding I-PDU over which the data element is sent. Moreover, the Receiver shall also verify that all bits that are not transmitted in I-PDU (i.e. which are

Evaluate ret and handle library internal

ret

errors

**Figure 9-4: Receiver ofdata elements**

needs to do a "user-level" COM.

not present in Data) are equal to 0.⌋ (SRS\_E2E\_08528)

modules/files. After the diagram, there are requirements specific to Sender of data

and State structures

Receiver of Data Elements

alt

[allowed for any Data Element]

0s.

ret0

[for opaque arrays the implementer is allowed to use casting]

same layout as corresponding I-PDU

Data = (uint8\*)DataElement

E2E\_P01Check(Config, State, Data)

update State depending on checks

all control fields

[In case E2E Profile 1 and 2]:Use Crc\_CalculateCRCx to calculate CRC

Execute library logic, e.g. check

elements.

105 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

An example of bit verification: Assuming that 10 bits in I-PDU are expanded by COM into 16-bit signal and then by RTE into a 16-bit data element. In this case, the 6 most significant bits of the data element shall be 0. This shall be verified by the Receiver.

**[UC\_E2E\_00278]**⌈ For reception of data elements different from opaque arrays, the caller of E2E Library shall serialize the data element to Data, then it shall call the

The diagram below summarizes the sequence involving the E2E Library by the

in the I-PDU, but in general, it is possible to have several of them (0 or 1 E2Eprotections per signal group). In such case, the receiverof I-PDUs invokes

This applies only for channel 2. For channel 1 and single channel, the step is

"State.NewDataAvailable = (ret0 == RTE\_E\_OK) ? TRUE : FALSE".

The diagram shows the example when there is only one E2E-protected signal group

check routine.⌋ (SRS\_E2E\_08528)

Receiver at signal group level.

<span id="page-104-0"></span>**9.2.2 Receiver atsignal group level**

Diagram below shows the step "State.".

E2E\_PXXCheck on each E2E-protected signal group.

read I-PDU: Read\_Status

PduR

Receiver of I-PDUs E2E Library CRC Library «module»

update State depending on checks

Update signals with the content from I-PDU

Evaluate ret and handle library internal errors, e.g. report to DEM

[In case E2E Profile 1 and 2]:Use Crc\_CalculateCRCx to calculate CRC

control fields

Execute library logic, e.g. check all

106 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

ret

**Figure 9-5: Receiver of I-PDUs** 

Data = (uint8\*) I-PDU

E2E\_P01Check(Config, State, Data)

[At Receiver startup]:Instantiate and initialize Config and State structures

State->NewDataAvailable = TRUE

107 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

<span id="page-106-0"></span>**10 Configuration specification**

**10.1Published Information**

E2E Library, like all AUTOSAR libraries, has no configuration options. All the

parameters is Config, which contains the options for the protection of Data.

<span id="page-106-1"></span>SRS\_BSW\_00171, SRS\_BSW\_00170, SRS\_BSW\_00101)

**[SWS\_E2E\_00037]**⌈ The E2E library shall not have any configuration options.⌋ (SRS\_BSW\_00344, SRS\_BSW\_00345, SRS\_BSW\_00159, SRS\_BSW\_00167,

**[SWS\_E2E\_00038]**⌈ The standardized common published parameters as required

Module[s\[3\]s](#page-11-3)hall be published within the header file of this module and need to be provided in the BSW Module Description. The according module abbreviation can be

Additional module-specific published parameters are listed below if applicable.

by SRS\_BSW\_00402 in the General Requirements on Basic Software

found in the List of Basic Software Modules [\[1\].](#page-11-4)⌋ (SRS\_BSW\_00004)

information needed for execution of Library functions is passed at runtime by function parameters. For the functions E2E\_PXXProtect() and E2E\_PXXCheck(), one of the

108 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

The length of the message and the achieved hamming distance for a given CRC are related. To ensure the required diagnostic coverage the maximum length of data

The E2E profiles are intended to protect inter-ECU communication with lengths as

**E2E Profile Max applicable length including control fields for inter-ECU** 

<span id="page-107-0"></span>**11 Annex A: Safety Manual for usage of E2E Library**

<span id="page-107-1"></span>The description how toinvoke/call of E2E Library API is definedin Chapter [9.](#page-97-0)

**11.1E2E profiles and their standard variants**

<span id="page-107-2"></span>defined E2E variants.⌋ (SRS\_E2E\_08528)

callers (e.g.SW-Cs), which haveto react appropriately.

**11.2E2E error handling**

communication.

communication.

possible.

<span id="page-107-3"></span>(SRS\_E2E\_08528)

This chapter contains requirements on usage of E2E Library when designing and implementing safety-related systems, which are depending on E2E Protection of

E2E Library provides two E2E Profiles. They can be used for inter and intra ECU

Because E2E Profile 1 has several configuration options, the recommended/default

The E2E library itselfdoes not handle detected communication errors. It only detects such errors for single received data elements and returns this information to the

**[UC\_E2E\_00235]**⌈ The user (caller) of E2E Library, in particular the receiver, shall provide the error handling mechanisms for the faults detected by the E2E Library.⌋

A general standardization of the error handing of an application is usually not

**11.3Maximal lengths of Data, communication buses**

elements protected by a CRC needs to be selected appropriately.

listed in the table below (see [Figure 11-1\)](#page-108-0).

**communication**

**[UC\_E2E\_00053]**⌈ Any user of E2E Profile 1 shall use whenever possible the

values for the options are defined asstandard E2E profile 1 variants.

109 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

considered to claim high detection capabilities of the used communication protection

<span id="page-108-1"></span>In E2E Profiles 1 and 2, the Hamming Distance is 2, up to the given lengths. Due to 8

**[UC\_E2E\_00051]**⌈ In case of inter-ECU communication over FlexRay, the length of the complete Data (including application data, CRC and counter) protected by E2E

This requirement only contains a reasonable maximum length evaluated during the

<span id="page-108-2"></span>**[UC\_E2E\_00061]**⌈ In case of CAN or LIN the length of the complete data element (including application data, CRC and counter) protected by E2E Profile 1 should not

<span id="page-108-3"></span>**[UC\_E2E\_00315]**⌈ In case of inter-ECU, the length of the complete Data (including application data and E2E header) protected by E2E Profile 4, 5 or 6 shall not exceed

The requirement[sUC\\_E2E\\_00051](#page-108-1)[,UC\\_E2E\\_00061a](#page-108-2)nd [UC\\_E2E\\_00315o](#page-108-3)nly contain a reasonable maximum length evaluated during the design of the E2E profiles.

Thus, the specific maximum lengths for a particular system may be shorter (or maybe in some rare cases even longer) than the recommended maximum applicable lengths

If the protected data length exceeds the network bus frame limit (or payload limit), the

happening during segmentation/desegmentation can be considered as "corruption of

**[UC\_E2E\_00236]**⌈ When using E2E Library, the designer of the functional or technical safety concept of a particular system using E2E Library shall evaluate the

maximum permitted length of the protected Data in that system, to ensure an

data can be segmented on the sender side after the E2E protection, and be assembled on the receiver side before the E2E evaluation. The possible faults

The failure modes of the underlying communication infrastructure must be

appropriate error detection capability.⌋ (SRS\_E2E\_08539)

implemented E2E protection using E2E Library for a particular system remains by the

Profile 1 or E2E Profile 2 should not exceed 32 bytes.⌋ (SRS\_E2E\_08528)

design of the E2E profiles. The responsibility to ensure the adequacy of the

E2E Profile 1 32 E2E Profile 2 32 E2E Profile 4 4kB E2E Profile 5 4 kB E2E Profile 6 4 kB E2E Profile 7 4 MB

user.

<span id="page-108-0"></span>**Figure 11-1: Maximum lengths**

bit CRC, the burst error detection is up to 8 bits.

exceed 8 bytes.⌋ (SRS\_E2E\_08528)

4kB.⌋ (SRS\_E2E\_08528)

defined for the E2E Profiles.

information".

110 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

mechanisms. E.g. the bit error rate (BER) in combination with favourable properties of the used CRC and considering the message rate of safety-related messages can

**[UC\_E2E\_00170]**⌈ When designing the functional or technical safety concept of a particular system any user of E2E Library shall ensure that the transmission of one undetected erroneous data element in a sequence of data elements between sender

In other words, SW-C shall be able to tolerate the reception of one erroneous data element, which error was not detected by the E2E library. What is *not* requiredis that an SW-C tolerates two consecutive undetected erroneous data elements, because it is enough unlikely that two consecutive Data are wrong AND that for both Data the error remains undetected by the E2E library.⌋ (SRS\_E2E\_08528, SRS\_E2E\_08537)

When using LIN as the underlying communication network the residual error rate on protocol level is several orders of magnitude higher (compared to FlexRay and CAN) for the same bit error rate on the bus. The LIN checksum compared to the protocol

hamming distance) resulting in a higher number of undetected errors coming from the bus (e.g. due to EMV). In order to achieve a maximum allowed residual error rate on application level, different error detection capabilities of the application CRC may be necessary, depending on the strength of the protection on the bus protocol level.

This section summarizes the steps needed to use the E2E Library. In AUTOSAR R4.0 the usage of E2E Library is not defined by AUTOSAR methodology. There are

In the first step, the user selects the architectural approach how E2E Library is used in a given system (through COM callouts, through E2E Protection wrapper etc). There are several architectural solutions of usage of E2E Library described in

In the second step, the user selects which data elements or signal groups need to be protected and with which E2E Profile.In principle, all transmitted data identified as

In the third step, the user determines the settings for each selected data element or

Template metaclass EndToEndDescription. The settings include e.g. Data ID, CRC

signal group to be protected. The settings are stored in Software Component

1. For each signal group to be protected, there is a separate instance of EndToEndDescription, associated in System Template to ISignalIPdu

CRC of FlexRay (CRC-24) and CAN (CRC-15) has different properties (e.g.

and receiver will not directly lead to the violation of a safety goal of this system.

be used to argue for a high diagnostic coverage.

<span id="page-109-0"></span>**11.4Methodology of usage of E2E Library**

safety-related are those that need to be protected.

four main steps, as described below.

Chapter [11.9.](#page-118-0)

offset.

metaclass.

111 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

example that a gateway incorrectly routes a safety-related signal DE1 to the receiver

2. For each data element to be protected, there is a separate instance of EndToEndDescription, associated indirectly to VariableDataPrototype,

In the fourth and last step, the user generates (or otherwise develops) the necessary glue code (e.g. E2E Protection Wrapper, COM callouts), responsible for invocation of

To be able to verify the identity of the data elements or signal groups, noneof two are allowed to have the same Data ID (E2E Profiles 1, 4, 5, 6, 7) or same DataIDList[]

It is recommended that the value of the Data ID be assigned by a central authority rather than by the developer of the software-component. The Data IDs are defined in Software Component Template, and then realized in E2E\_PXXConfig structures.

implementation of a communication network every safety-related data element, protected by E2E Library, has a unique Data ID (E2E Profiles 1, 4, 5, 6, 7) or a

implementation of a communication network every safety-related Data, protected by E2E Library, has a unique Data ID (E2E Profiles 1, 4, 5, 6, 7) or a unique DataIDList[]

Note: For Profile 1 requirement (UC\_E2E\_00071) may not be sufficient in some

requirements [UC\\_E2E\\_00072](#page-111-1) and [UC\\_E2E\\_00073.](#page-111-2) In Case of Profile 1 the ID can be encoded in CRC by double Data ID configuration (both bytes of Data ID are

included in CRC every time), or in alternating Data ID configuration (high byte or low byte of Data ID are put in CRC alternatively, depending of parity of Counter), there are different additional requirements/constraints described in the sections below.

In E2E Profile 1, the CRC is 8 bits, whereas Data ID is 16bits. In the double Data ID configuration (both bytes of Data ID are included in CRC every time), like it is in the

consequence, two different 16 bit Data IDs DI1 and DI2 of data elements DE1 and DE2 may have the same 8 bit CRC value. Now, a possible failure mode is for

**[UC\_E2E\_00071]**⌈ Any user of E2E Library shall ensure that within one

**[UC\_E2E\_00237]**⌈ Any user of E2E Library shall ensure, that within one

cases, because Data ID is longer than CRC, which results with additional

E2E variant 1A, all 16 bits are always included in the CRC calculation. In

SenderComSpec and ReceiverComSpec metaclasses.

E2E Library functions. The glue code serves as an adapter between the

<span id="page-110-0"></span>communication modules (e.g. COM, RTE) and E2E Library.

(E2E Profile 2) within one system of communicating ECUs.

unique DataIDList[] (forE2eProfile 2).⌋ (SRS\_E2E\_08528)

<span id="page-110-2"></span>**11.5.2 Double Data ID configuration of E2E Profile 1**

**11.5Configuration constraints on Data IDs**

<span id="page-110-1"></span>**11.5.1 Data IDs**

(Profile 2).⌋ (SRS\_E2E\_08528)

112 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

reliability of the checksum or software, but really the algorithm constraint, as on every single Data only a single byte of the Data ID is transmitted and therefore it requires

In the alternating Data ID configuration, either high byte or low byte of Data ID is put

in CRC alternatively, depending of parity of Counter. In this configuration, two consecutive Data are needed to verify the data identity. This is not about the

of DE2. The receiver of DE2 receives DE1, but because the DI1 and DI2 are

DE2).

where:

⌋ (SRS\_E2E\_08528)

⌋ (SRS\_E2E\_08528)

within the 16-bit naming space.

of the same lengthas DE1, where

<span id="page-111-0"></span>then CRC(DI1) = CRC(DI2) is allowed.

**=** 

**=** 

a given data element/signal length.

identical, the receiver might accept the message (this assumes that by accident the counter was also correct and that possibly data length was the same for DE1 and

To resolve this, there are additional requirements limiting the usage of ID space. Data elements with ASIL B and above shall have unique CRC over their Data ID, and signals having ASIL A requirementsshall have a unique CRC over their Data IDs for

<span id="page-111-1"></span>**[UC\_E2E\_00072]**⌈ Any user of Profile 1 in Double Data ID configuration shall ensure that assuming two data elements DE1 and DE2 on the same system (vehicle): for any data element DE1 having ASIL B, ASIL C or ASIL D requirements with Data ID DI1, there shall not exist any other data element DE2 (of any ASIL) with Data ID DI2,

**Crc\_CalculateCRC8( start value: 0x00, data[2}: {lowbyte (DI1),highbyte(DI1)} )** 

**Crc\_CalculateCRC8( start value: 0x00, data[2}: {lowbyte (DI2),highbyte(DI2)} ).**

The above requirement limits the usage of Data IDs of data having ASIL B, C, D to 255 distinct values in a given ECU, but gives the flexibility to define the Data IDs

<span id="page-111-2"></span>**[UC\_E2E\_00073]**⌈ Any user of Profile 1 in Double Data ID configuration shall ensure, that assuming two data elements DE1 and DE2, on the same system (vehicle): for any data element DE1 having ASIL A requirements with Data ID DI1, there shall not exist any other data element DE2 (having ASIL A requirements) with Data ID DI2 and

**Crc\_CalculateCRC8( start value: 0x00, data[2]: {lowbyte (DI1),highbyte(DI1)} )** 

**Crc\_CalculateCRC8( start value: 0x00, data[2]: {lowbyte (DI2),highbyte(DI2)} ).** 

The above two requirements [UC\\_E2E\\_00072](#page-111-1) and [UC\\_E2E\\_00073](#page-111-2) assume that DE1 and DE2 are on the same system. If DE1 and DE2 are exclusive (i.e. either DE1 or DE2 are used, but never both together in the same system / vehicle configuration, e.g. DI is available in coupe configuration and DI2 in station wagon configuration),

**11.5.3 Alternating Data ID configuration of E2E Profile 1**

two consecutive receptions to verify the Data ID of received Data.

For data elements having ASIL A requirements, the requirement is weaker – it requires that there are no CRC collisions for the ASIL A signals of the same length:

113 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

<span id="page-112-0"></span>**11.5.4 Nibble configuration of E2E Profile 1**

1. the high nibble of high byte of Data ID is equal to 0

and < 4`096 (0x10'00 - it means they fit to 12 bits).

and to exclude the invalid value 0xF).

different CRC over the Data ID low byte.

(SRS\_E2E\_08528)

ID.⌋ (SRS\_E2E\_08527)

is excluded by the above requirement.

**11.6Building custom E2E protocols**

<span id="page-112-1"></span>(256-200)\*15 = 840 Data IDs.

(SRS\_E2E\_08528)

following shall be respected:

0)

that:

In the nibble Data ID configuration of E2E Profile 1, the low byte is not transmitted, but incluced in the CRC. Because the low byte has the length of 8 bits, it is the same as the CRC.Therefore, if two Data IDs are different in the low byte, this results with a

**[UC\_E2E\_00308]**⌈ Any user of Profile 1 in Nibble Data ID configuration shall ensure

2. the low nibble of high byte of Data ID is within the range 0x1..0xE (to avoid

3. The low byte of Data ID is different to low byte of any Data ID present in the

1. 1A data shall use IDs that are < 256 (this means high byte shall be always =

2. 1C data shall use IDs that are >= 256 (this means high byte is always != 0)

3. Any low byte of 1C data id shall be different to any low byte of 1A data

Thanks to the Data ID distribution according to the above requirement, addressing errors can be detected: in particular, it can be detected when 1C message arrives to 1A destination. If 1C message receives to a 1A destination, then the CRC check will pass if low byte of the sent 1C message equals to the expected 1A address - and this

Example: 1A may use addresses 0 to 199, while 1C may use addresses where low byte is 200 to 255 and high byte is between 1 and 15. This allows to use additional

E2E Library offers elementary functions (e.g. for handling CRC and alive counters), from which non-standard protocols can be built. It is within the responsibility of the integrator/application developer to come up with a correct protocol. A custom E2E protocol can be built as an SW-C or as a custom (non-standard) BSW library.

**[UC\_E2E\_00259]**⌈ Any developer of acustom-built E2E Profile using elementary mechanisms provided by E2E Library shall ensure that this custom built E2E Profile

is adequate for safety-related communications within the automotive domain.⌋

same bus thatuses E2E Profile in Double Data ID configuration.⌋

**[UC\_E2E\_00317]**⌈ When using E2E Profiles 1A and 1C in one bus/system, the

collisions with other E2E Profile 1 configurations that have 0x0 on this nibble,

114 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

It can happen that some bits in a protected data structure (e.g. signal group or I-PDU transmitted over a communication bus) are unused. In such a case, the sender does

A list of CRC routines is provided by E2E Library. CRC should be calculated on the bytes and bits of the data elements in the same order as in which it is transmitted on hardware bus. To be able to do this, the microcontroller Endianness and the used bus must be known. Once it is known, the corresponding E2E Library CRC routines

This chapter provides some requirements and recommendations on how safetyrelated I-PDUs shall or should be defined. These recommendations can be also

This chapter provides some requirements and recommendation on how safetyrelated data structures (e.g. signal-groups or I-PDUs) shall or can be defined. They could also be extended to non-safety-related data structures iffound adequate.

be allocated to one byte of an I-PDU, i.e. they should not span over two bytes.⌋

**[UC\_E2E\_00063]**⌈ When using E2E Profiles, signals that have length >= 8 bits

**[UC\_E2E\_00320]**⌈ When using E2E Profiles, the length of the data to be protected

The previous recommendations cause that signals of type uint8, uint16 and uint32 fit

These recommendations also cause that for uint8, uint16 and uint32, the bit offsets

The figure is an example of signals (CRC, Alive and Sig1) that are not aligned to I-

should start or finish at the byte limit of an I-PDU.⌋ (SRS\_E2E\_08528)

**[UC\_E2E\_00062]**⌈ When using E2E Profiles, signals that have length < 8 bits should

<span id="page-113-0"></span>should be used.

**11.7I-PDU Layout**

(SRS\_E2E\_08528)

are a multiple of 8.

PDU byte limits:

**11.7.2 Unused bits**

<span id="page-113-1"></span>extended to non-safety-related I-PDUs.

**11.7.1 Alignment of signals to byte limits**

shall be multiple of 8 bits.⌋ (SRS\_E2E\_08528)

exactly to respectively one, two or four byte(s) of an I-PDU.

<span id="page-113-2"></span>**Figure 11-2: Example for alignment not following recommendations**

115 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

not send signals represented by these bits, and the receiver does not expect to receive signals represented by these bits. In order to have a systematically defined data structure and sender-receiver behavior, the unused bits are set to the defined

group (sytem template parameter ISignalIPdu.unusedBitPattern).⌋

group that use the E2E Protection Wrapper need to be updated.

serializer transformer shall set all unused bits/bytes, if any, to any

**[UC\_E2E\_00173]**⌈ Any caller of the E2E libary at the sender side shall fill all unused areas in a signal group (i.e. bits for which no explicitly defined signals exist within the signal group) to a default value configured for the I-PDU associated to the signal

The attribute unusedBitPattern is actually an 8-bit byte pattern. It can take any value

If unused bits are replaced in a later point by a signal, then all receivers of that signal

This means that replacing unused bits with a signal instead requires an update of all receiver ECUs that use E2E Protection Wrapper approach. As an alternative, one may define dummy signals (and corresponding data elements) for all unused areas

**[UC\_E2E\_00465]**⌈ In case E2E Library is invoked by E2E Transformer, then the

For each signal that is longer than 1 byte (e.g. uint16, uint32), the bytes of the signal

*increases* with the increasing byte significance. This is called little Endian

*decreases* with the increasing byte significance. This is called big Endian

1. start with the *least* significant byte first – the significance of the byte

2. start with the *most* significant byte first - the significance of the byte

For primitive data elements, RTE simply maps application data elements to COM signals, which means that RTE just copies/maps one variable to another one, both

COM in contrary is responsible for copying each signal into/from an I-PDU (i.e. for serialization of set of variables into an array). An I-PDU is transmitted over a network without any alteration. Before placing a signal in an I-PDU, COM can, if needed,

need to be placed in the I-PDU in a sequence. There are two ways to do it:

default value before calculation of the CRC.

from 0x00 to 0xFF. Often 0xFF is used.

(SRS\_E2E\_08528)

within a signal group.

<span id="page-114-0"></span>⌋ (SRS\_E2E\_08528)

determined/deterministic value.

**11.7.3 Byte order (Endianness)**

(i.e. little end first),

(i.e. big end first).

change the byte Endianness the value:

having the same data type.

116 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

1. Sender COM converts the byte Endianness of the signals (if

byte array unaltered by lower layers of the network stack),

(if configured). It may also do the sign extension (if configured),

while copying only used bits from the signals,

5. Receiver COM returns the converted signals.

FlexRay Little Endian CAN Little Endian LIN Little Endian

TCP/IP Big Endian Byteflight (not supported by AUTOSAR) Big Endian MOST (not supported by AUTOSAR) Big Endian

2. Sender COM copies the converted signal on I-PDU (serializes the signal),

3. Sender COM delivers unaltered I-PDU to receiver COM (an I-PDU is just a

4. Receiver COM converts the Endianness of the signals in the received I-PDU

Both sender and receiver COM can do byte Endianness conversion. Moreover, only

**Network Byte order**

The networks that have been initially targeted by E2E, which have been FlexRay,

**[UC\_E2E\_00055]**⌈ Any user of E2E Profile 1, 2 and5shall place multibyte data in

However, the TCP/IP stack is Big Endian. The E2E Profile 4, 6 and 7 can be used for FlexRay TP and CAN TP, but the main use case is TCP/IP. Moreover, TCP/IP can be considered as more future ordiented, therefore Big Endian is foreseen for E2E

**[UC\_E2E\_00316]**⌈ Any user of E2E Profile 4, 6 and 7 shall place multibyte data in

AUTOSAR has two categories of data types: "normal" ones, which Endianness is/can

opaque uint8 array is mapped one-to-one to an I-PDU. This results with the following

The below requirement simply says that either the signal is on both sides opaque, or

be converted, and "opaque", for which COM does not do any conversions. An

CAN and LIN are Little Endian, which results with the following requirement:

To achieve high level of interoperability, the automotive networks recommend a

configured/needed),

receiver COM can do sign extension.

**Table 11-1: Networks and their byte order**

Little Endian order.⌋ (SRS\_E2E\_08528)

Big Endian order.⌋ (SRS\_E2E\_08539)

Profile 4 and 6:

requirements:

on both sides non-opaque:

particular byte order, which is as follows:

117 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

The bit order of the microcontroller is independent from the bit order of the network, but in all cases (combinations of different bit endianness of network sender and receiver microcontrollers) there is no impact on the user of E2E due to bit order.

To summarize above table, all listed networks apart from LIN are MSB first.

**[UC\_E2E\_00057]**⌈ Any user of E2E Library shall ensure that a signal/data element is either opaque or non-opaque on both sides (i.e. the sender and the receiver side).

For example, a signal/data element as non-opaque on sender side and opaque on

At the level of software, the microcontroller bit order is not visible. For example, a software module, accessing a bit 3 (of value 2^3) does not care or know if the bit is

rd stored by microcontroller as 3rd from "left" (for LSB first) or 3rd from "right" (for MSB first). Another important example is the CRC calculation: a CRC8 operates over

microcontroller bit order. Well the values val1, val2, prev are the same in both cases,

However, the bit order is in contrary relevant if a value is transmitted over a network, because the bit order determines in which network bit order determines in which

**Network Bit order**

MSB first

MSB first

values (e.g. looks up a value from lookup table at a given index). A function CRC8(val1, prev): val2 returns always the same value, regardless of the

but they are stored inversely depending if it is MSB first or LSB first.

microcontroller bit order is different from the network bit order. Each network transmits a given byte in a particular bit order:

FlexRay MSB first CAN MSB first LIN LSB first

Ethernet LSB first

Byteflight (not supported by AUTOSAR

MOST (not supported by AUTOSAR up

**Table 11-2: Networks and their bit order**

up to Release 4.0)

to Release 4.0)

order the bits are transmitted on the network. When data is copied from microcontroller memory to network hardware, the bit order takes place if

<span id="page-116-0"></span>receiver side or vice versa are not allowed.⌋ (SRS\_E2E\_08528)

There are two typical ways to store the bits of a byte:

1. most significant bit first (MSB first) 2. or least significant bit first (LSB first).

**11.7.4 Bit order**

3

118 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

E2E Profile 1 and 2 together with the proposed E2E protection wrapper provide timeout detection (which is one of the failure modes to handle – e.g. message loss). This is achieved by having the receiver executing independently from the reception of the data, and by the usage of a counter within E2E Profiles. By this means, if e.g. a data element is lost, it is seen by the receiver that every time the read data element

<span id="page-117-0"></span>**11.8RTE configuration constraints for SW-C level protection**

**11.8.1 Communication model for SW-C level protection**

the protection is realized at the level of data elements.

**11.8.2 Multiplicities for SW-C level protection**

<span id="page-117-3"></span>selected multiplicity shall be 1:N or 1:1.⌋ (SRS\_E2E\_08528)

<span id="page-117-2"></span>related communication.⌋ (SRS\_E2E\_08528)

**11.8.3 Explicit access**

the execution of the sender.

AUTOSAR, which is configurable in RTE:

and "activation of Runnable entity")

and "Explicit data read access")

how RTE needs to be configured.

<span id="page-117-1"></span>the side of E2E on RTE configuration.

In case the E2E Library is used to protect data elements, there are a few constraints

If the protection takes place at the level of I-PDUs, then there are no constraints from

AUTOSAR RTE supports different communication models, like client-server, senderreceiver, mode switch etc. However, only the sender-receiver model is supported if

**[UC\_E2E\_00087]**⌈ In case the E2E Library is used to protect data elements, then the user of E2E Library shall use the Sender-receiver communication model for safety-

The E2E Library is not intended to be used for N:1 sender-receiver multiplicities.

**[UC\_E2E\_00258]**⌈ In case the E2E Library is used to protect data elements, then the

Sender-receiver SW-C communication is asynchronous in the sense that the sender does not wait for the receiver. It means that the sender passes the data element to RTE and continues the execution – it does not wait for the receiver to receive the data – this is not configurable. RTE transmits the data to the receiver concurrently to

Now, the question is how the receiver gets the data. There are two ways to do it in

1. The receiver waits for new data: it is blocked/waiting until new data element from the sender arrives (RTE communication modes "wake up of wait point"

2. The receiver gets the currently available data element from RTE, i.e. the most recent data element (RTE communication modes "Implicit data read access"

use case dependent

use case dependent

119 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

[SRS\_Com\_02089] two configurable options to handle signal timeouts use case dependent

[SRS\_Com\_02088] Value substitution in case of a signal timeout use case dependent

has the same counter. This however requires that the receiver is not solely executed

In case the receiver is event-driven, then a timeout mechanism at the receiver needs

**[UC\_E2E\_00089]**⌈ In case the E2E Library is used to protect data elements, data elements accessed with E2E Protection Wrapper shall use the activation "Explicit

to be used. The timeout mechanism is not a part of E2E Library.

**11.9Restrictions on the use of COM features**

protection as described in this document.

is used above the BSW module LdCom.

requirements has to be analysed.

The restriction classes are as follows:

feature.

serialized data

request

data read access" (i.e. it shall not use the activations "Implicit data read

The following table lists COM features with a brief description and provides a classification of restriction of use in combination with End-to-End communication

**Note:** This list only covers features of the BSW module COM in combination with E2E Library and E2E Protection Wrapper. It does not address features of above

"**use case dependent**" means that the feature might be used/usable

**COM Feature / brief description Classification** [SRS\_Com\_02078] Support of endianess conversion supported [SRS\_Com\_02086] Support of Sign-Extension for received signals supported [SRS\_Com\_02042] Initialization of unused areas/ bits of an I-PDU supported

[SRS\_Com\_02046] Configuration of signal notification supported [SRS\_Com\_02089] Timeout indication mechanism on receiver-side supported

[SRS\_Com\_02113] Signal data based transmission modes for configured

[SRS\_Com\_02080] Cancelation outstanding repetitions in case of a new send

[SRS\_Com\_02083] Transmission Modes use case dependent [SRS\_Com\_02082] Two different Transmission Modes use case dependent [SRS\_Com\_02084] Signal data based selection of Transmission Mode use case dependent

layers (e.g. RTE) or use-cases where the E2E Transformer is used. The latter usually

"**supported**" means that both (E2E COM Callout and E2EPW) do support this

depending on the actual use case and configuration on sender and receiver side. However, suitability for an actual system and its influence on the safety

 "**not supported**" means that at least one variant (either E2E COM Callout or E2EPW) does not support this feature or a failure mode can be masked.

uponthe arrival of data.

<span id="page-118-0"></span>access").⌋ (SRS\_E2E\_08528)

use case dependent

use case dependent

not supported

use case dependent

120 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

An E2E protection concept is more than only adding adequate safety mechanisms to

**11.10Examples for the implementation of E2E protection concepts** 

In the following chapter exemplary principles and approaches for E2E protection

**COM Feature / brief description Classification**

[SRS\_Com\_00218] Starting/ Stopping communication of I-PDU groups supported

[SRS\_Com\_02041] Consistent transfer of complex data types supported [SRS\_Com\_02091] Placement of large or dynamical length signals not supported [SRS\_Com\_02092] Support only one dynamic length signal per I-PDU not supported [SRS\_Com\_02093] Dynamic length signal must be placed last in I PDU not supported [SRS\_Com\_02094] Dynamic length signals must be of type UINT8[n] not supported

[SRS\_Com\_02030] Identify if a signal/signal group is updated by the sender use case dependent

[SRS\_Com\_02099] I-PDU Counter mechanism use case dependent [SRS\_Com\_02100] I-PDU Counter configuration use case dependent [SRS\_Com\_02101] Transmission and reception using I-PDU Counter use case dependent [SRS\_Com\_02102] I-PDU Counter error handling use case dependent [SRS\_Com\_02103] I-PDU Replication mechanism use case dependent [SRS\_Com\_02104] I-PDU replication configuration use case dependent [SRS\_Com\_02105] Transmission and reception using I-PDU Replication use case dependent [SRS\_Com\_02106] I-PDU Replication error handling use case dependent Minimum Delay Time use case dependent Filtering at receiver side (e.g. COM273) use case dependent Filtering at sender side use case dependent Multiple Signal groups within an I-PDU use case dependent

[SRS\_Com\_2088] Substitution of the last received value by the init value in

[SRS\_Com\_00192] Enabling/ disabling reception deadline monitoring of I-

[SRS\_Com\_02095] TP shall be used to fragment and reassemble large

[SRS\_Com\_02058] Deadline monitoring of receiving updated signals/signal

case of signal timeout

signals and dynamical signals

<span id="page-119-0"></span>**Table 11-3: Classification of COM features**

**based on E2E-Library- Branch**

Note: this has been moved from chapter 12.

concepts based on E2E-Library are provided.

data elements (e.g. using E2E Profile 1 or 2).

PDU groups

groups

[SRS\_Com\_02077] Signal invalidation mechanism on sender-side use case dependent [SRS\_Com\_02079] Signal invalidation mechanism on receiver-side use case dependent [SRS\_Com\_02087] Substitution of invalid value by configurable data value use case dependent

121 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

communication faults within its determined time interval by evaluating the

realizes the necessary reactions to mitigate the detected communication fault within its determined time interval in compliance with the functional safety concept of the system (i.e. fail-safe respective fail-silent behavior of receiver)

protection mechanisms of the received data and its internal timeout

In case of an detected communication fault, the receiver autonomously

To ensure the integrity of a communication channel with the required safety integrity level the E2E protection concept needs to consider the safety-related properties of the data transmitted from the sender to the receiver(s) that require protection (e.g.

In order to implement an E2E protection concept that focuses on the protection of correctness, consistency, completeness, timeliness and the detection of non-

*Note: For an E2E protection concept that focuses on ensuring the availability of data an implementation of the communication channel, with a sufficient fault tolerance is needed (e.g. using independent redundant channels). The usage of redundant* 

*communication channels may create a need for additional safety mechanisms e.g. to* 

In normal operation mode, the sender ensures that it sends out valid data on a

o Data fully complying with their required safety-related properties; o Data complying with their required safety-related properties to the extent signaled by an additionally provided qualifier (i.e. signal

 In normal operation mode, the sender groups the data as pre-determinded (e.g. to ensure consistency for a set of data) and protects the grouped data with suitable protection mechanisms (e.g. by using the protect functions

 In case of an internal fault, the sender ensures that it sends out either data explicitly labeled as invalid (i.e. only the specific data elements that are

possibly affected by this internal fault) or else no data (i.e. fail-safe respective

 The infrastructure used for data transmission from a sender to the receiver(s) (e.g. BSWM, Buses, Gateways, etc.) is designed and implemented in such way that it cannot systematically interfere with the used E2E-protection (e.g.

by unpacking protected data including the re-calculation of their CRC). In normal operation mode, the receiver monitors whether new data has arrived on a regular basis (e.g. cyclic) independently from an external trigger condition coming from elements to which it wants to achieve freedom from interference

In normal operation mode, the receiver is able to detect relevant

o Data explicitly labeled as invalid data (e.g. using an signal invalid value)

<span id="page-120-0"></span>*ensure the consistency of the data streams when transmitted independently.*

correctness, consistency, completeness, timeliness or availability of data).

availability of data, its priciples are provided in this chapter.

Typical basic priciples for effective E2E protection concepts are:

provided by E2E-Library) prior to their transmission.

fail-silent behavior of sender in case of a severe fault).

**11.10.1 Basic principles**

regular basis (e.g. cyclic). In this context valid data can be:

qualifier);

(e.g. COM).

monitoring.

 The fault tolerance time interval of the respective safety-related system is not violated when adding up the allowed time interval for the detection and mitigation of faults at the sender, the time interval required for robustness of data transmission during normal operation (e.g. to compensate gateways) and

the allowed time interval for the detection and mitigation of faults at the

**Note:** the transition to "Startup" involves proper initialization of the E2EPW, either by calling E2EPW\_ReadInit\_<p>\_<o> or by ensuring that the data structures were initialized by the startup code. By choosing initial values for received data elements that result in a CRC error, the state machine remains in state "Startup" and the

<span id="page-121-0"></span>E2EPW\_STATUS\_INITIAL and the state machine changes its state to "Initialized".

To determine the integrity of communication and to distinguish if the received data

evaluate each received protected data (e.g. by using the check functions

 evaluate all protected data it received within its determined time interval for error detection and qualification tEDQ up to the data it received at last. To evaluate both aspects for the determination of communication integrity a receiver

**11.10.2 Determination of the integrity of a communication channel within** 

E2EPW is reset until valid data is received. Then, E2EPW will return

can implement a monitoring function as shown in [Figure 11-3:](#page-122-0)

receiver.

**the receiver**

are valid the receiver (e.g. a SWC) can:

provided by E2E-Libray)

122 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

> **CALL** E2EPW\_Read\_<p>\_<o> **IF** return <sup>=</sup> E2EPW\_STATUS\_WRO NGCRC increment crc\_error provide return

> > **Permanent**

crc\_error <sup>&</sup>gt; 1

crc\_error <sup>&</sup>gt; 1

**SafeState Normal**

crc\_error <sup>&</sup>gt; 1

**IF** allowed by safety concept **AND** at least 2 validated messages within tEDQ

**Initialised**

**Monitoring active**

at least 2 validated messages within tEDQ

**SafeState**

123 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

<span id="page-122-0"></span>**Figure 11-3: Example for a monitoring function to determine the integrity of communication** 

tEDQ <sup>=</sup> Time interval for error detection and qualification

**IF** less than 2 validated messages within tEDQ **OR** CRC-error detected and crc\_error <sup>&</sup>lt; 2

To implement this monitoring function the receiver creates a history of the data it

Received valid data (i.e. status of check function is e.g. E2EPW\_STATUS\_OK or

To do so, each recently received valid message is stored as Generation 0 having a

Every time the receiver checks for the arrival of new data it increments the age of its already received data by 1. Stored data can be used as basis for a safety-related functionality provided by the receiver as long as its age reference value is less a determined boundary value N. The parameter N can be derived by dividing the determined time interval for error detection and qualification tEDQ with the cycle time

E2EPW\_STATUS\_OKSOMELOST) is stored with a history as follows: Generation 0 is the latest (up to date) received valid data Generation 1 is the second-latest received valid data Generation 2 is the third-latest received valid data

**Monitoring passive**

(e.g. terminal <sup>15</sup> "On") Shutdown (e.g. terminal <sup>15</sup> "Off")

**IF** CRC-error detected and crc\_error <sup>&</sup>lt; 2

default

Startup resp. restart

**IF** return is E2EPW\_STATUS\_INITIAL

**within a receiver**

default

**Startup**

**IF** return is not E2EPW\_STATUS\_INITIAL **INVOKE** E2EPW\_ReadInit\_<p>\_<o> **AND SET** crc\_error <sup>=</sup> 0

etc.

reference value indicating its age set to 0.

received.

124 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

used for its regular transmission (e.g. for a receiver having a tEDQ = 160ms and a

In case that sufficiently up to date data is no longer available, the receiver carries out the reaction determined in the safety concept. Such reaction can be a temporary or a permanent invalid. Depending on the systems functional needs or it safety-related properties to be protected a different condition to enable switching from Initialised to

In contrast to errors indicated based on the evaluation of the counter - CRC-errors are unlikely to be a "false alarm" (e.g. when using a good CRC-polynomial a detected

Considering this fact, it is implausible that a stream of data transmitted from a sender

Due to this a more stringent reaction upon CRC-errors is adequate, because from the

Without any limitation of the maximum number of CRC-errors a receiver will tolerate before reacting upon such a questionable overall integrity of its used communication

to a receiver without any detected CRC-error contains a significant number of

detection of the first CRC-error on the subsequent data stream may contain a significant number of undetected corrupted data if it continues to also contain a

channel (e.g. transistion into a permanent invalid if the second CRC-error is detected), the probability that more than one undetected errouneous data will be received within its time interval for error detection and qualification (tEDQ) cannot be

The fault tolerance designed into the receiver (see UC\_E2E\_00170) may be

regular cycle time of 20ms the value N = 160ms/20ms = 8).

Normal or SafeState instead of "less than 2" may be adequate.

CRC-error indicates that a data corruption occured).

undetected corrupted data.

significant number of CRC-errors.

neglected in general any more.

exceeded as a possible consequence.

125 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

All necessary options, enabling to generate the code for the described solutions are available in AUTOSAR configuration, defined in System Template [\[12\]](#page-11-5) and Software Component Template [\[11\].](#page-11-6) This contains e.g. association of I-PDUs with Data IDs.

<span id="page-124-0"></span>**12 Annex B:Application hints on usage of E2E Library**

The user is responsible for selecting the solution for usage of E2E Library that is

Each particular implementation based on solutions described in this chapter needs to

The E2E Library can be used in different ways (each explained in a separate section

1. E2E Protection Wrapper – non-standard integrator software to protect data,

1. For a particular data element, a sender using E2E Protection Wrapper and

2. In a given ECU network or one ECU: some data elements protected with E2E

The first scenario is useful for network diagnostic (e.g. when a monitoring device without RTE checks messages), or when one of the communication partners does

transmitting/converting safety-related data can be guaranteed. In short, we call this

invoked. First, this is by means of a dedicated sub-layer for a SW-C or several SW-Cs (which is called E2E Protection Wrapper, see Chapter [12.1\)](#page-125-0). Secondly, this can be done by means of dedicated COM Callouts invoking E2E Library to protect signal groups representing data elements (which is called COM E2E Callouts, see Chapter

2. COM callouts – non-standard integrator code to protect I-PDUs (sectio[n12.2\)](#page-182-0).

well as the usage of other SW/HW mechanisms (e.g. memory partitioning).

fulfilling safety requirements of his particular safety-related system.

be evaluated with regard to functional safety prior to their use.

4. Out-of-box protection at RTE level (section [12.4\)](#page-189-1)

receiver using COM E2E callouts (or reverse)

protection Wrapper and some with COM E2E callouts.

The best situation is when the integrity of operation of RTE and COM for

This annex describes two exemplary,basic solutions how E2E Library can be

Chapter 12.3 shows how a component which requires the Protection Wrapper interfaces (Chapter 12.1) can be integrated on a ECU providing the COM Callout

of this chapter):

not have RTE.

[12.2\)](#page-182-0).

safe RTE and safe COM.

solution (Chapter 12.2).

above RTE (sectio[n12.1\)](#page-125-0)

3. hybrid / unused (section [12.3\)](#page-189-0)

It is also possible to have mixed scenarios, e.g.:

To enable the proper usage of the E2E Library different solutions are possible. They may depend e.g. on the integrity of RTE, COM or other basic software modules as

126 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

To generate the wrapper, the user defines EndToEnd\* metaclasses and associates them to VariableDataPrototypes (representing complex data elements). To generate the COM E2E callouts for an I-PDU, the user defines EndToEnd\* metaclasses and

There are a few E2E mechanisms in which an I-PDU can be protected. There is a new standard mechanism: E2E Transformer, and there are two de-facto-standard

**[UC\_E2E\_00271]**⌈ A given I-PDU, if protected by E2E, shall be protected by only

In this approach, every safety-related SW-C has its own additional sub-layer (which

marshalling of complex data elements into the layout identical to the corresponding I-PDUs (for inter-ECU communication), and for correct invocation of E2E Library and

, without the need of further measures to ensure VFB's integrity.

is a .h/.c file pair) called E2E Protection Wrapper, which is responsible for

The usage of E2E Protection Wrapper allows the use of VFB communication

The end-to-end protection is a systematic solution for protecting SW-C

The usage of E2E Protection Wrapper can be optimized by appropriate

The term SW-C includes any software module that has an RTE interface, i.e. a sensor/actuator/application SW-C, an AUTOSAR service, or a Complex Driver.

The communication between such SW-Cs can be within an ECU (which means on the same or different cores or within the same or different memory partitions of a microcontroller) or across ECUs (SW-Cs connected by a VFB also using a network).

communication, regardless of the communication resources used (e.g. COM and network, OS/IOC or internal communication within the RTE). Relocation of SW-Cs may only require selection of other protection parameters, but no changes on SW-C

The E2E Protection Wrapper does not support multiple instantiation of the SW-Cs. This means, if an SW-C is supposed to use E2E Protection Wrapper, then this SW-C

integrators use their own mechanisms like safe COM module. It makes only sense to

mechanisms COM E2E callouts and E2E Protection Wrapper. Finally, some

associates them to ISignalIPdu metaclass (representing the I-PDU).

use one of the mechanism for a given I-PDU.

<span id="page-125-0"></span>one E2E mechanism.⌋ (SRS\_E2E\_08528)

**12.1E2E Protection Wrapper**

of RTE.

between SW-Cs<sup>1</sup>

application code.

 1

software/memory partitioning.

must be single-instantiated.

127 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

[Figure 12-1](#page-127-1) shows the overall flow of usage of E2E Library and E2E Protection Wrapper from SW-Cs (the 1st number on the labels defines the order of execution):

The functions E2EPW\_Write\_<p>\_<o>() and E2EPW\_Read\_<p>\_<o>() return 32-bit

**[UC\_E2E\_00292]**⌈ If the E2E Library is invoked from E2E Protection Wrapper (at the level of data elements), then multiple instantiation is not allowed. For an AUTOSAR

The E2E Protection Wrapper itself is not a part of E2E Library. However, its options are standardized. Most of the options for E2E Protection Wrapper are in System Template [\[12\]](#page-11-5) and some of them are in Software Component Template [\[11\].](#page-11-6)⌋

**[UC\_E2E\_00249]**⌈ The integrity of the operation of E2E Protection Wrapper (for

**[UC\_E2E\_00288]**⌈ Each E2E Protection Wrapper function shall not be called

To implement the above requirement, it is recommended to design the SW-Cs and the E2E ports in the way that one particular E2E Protection Wrapper function is

Note: The caller of E2EPW API functions shall make sure that internal status data structures of E2EPW are initialized correctly. Initialization can be done by ECU start-

The E2E Protection Wrapper functions as a wrapper over the Rte\_Write and

The E2E Protection Wrapper functions are responsible for instantiation and

Rte\_Read functions, offered to SW-Cs. The E2E Protection Wrapper encapsulates the Rte\_Read/Write invocations and protection of data exchange using E2E Library.

For a data element to transmit, there is a set of wrapper functions (Read/Write/Init)

initialization of data structures required for calling the E2E Library, for invocation of E2E Library and invocation of Rte\_Read/Rte\_Write functions and for serialization of data elements. The initialization of data structures depend on specific data element,

called from one Runnable only, i.e. one E2E Protection Wrapper should "belong" to a

transmitting/converting safety-related data) shall be guaranteed.⌋ (SRS\_E2E\_08528)

The functions of the E2E Protection Wrapper are not reentrant, therefore they are not

software component which uses the E2E Protection Wrapper the value of the attribute supportsMultipleInstantiation of the SwcInternalBehavior shall be set to

FALSE in the AUTOSAR software component description.

(SRS\_E2E\_08528)

to be called concurrently.

particular Runnable.

concurrently.⌋ (SRS\_E2E\_08528)

**12.1.1 Functional overview**

<span id="page-126-0"></span>up code or explicitly via E2EPW init functions.

generated for Sender and for the Receiver.

e.g. the Data ID, or E2E Profile to be used.

integers that represent the status.

9/R8. Consume safe data elements

6/R1. Invoke safe read do get the data element - E2EPW\_Read\_<p>\_<o>()

8/R4. Call E2E check on array - E2E\_P0xCheck()

**OS-Application 2**

**AUTOSAR Runtime Environment (RTE)**

7/R2.1. Invoke RTE read - RTE\_Read\_<p>\_<o>() to get the data element

Receiver 1

**Libraries**

E2E Lib

128 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

<span id="page-127-1"></span><span id="page-127-0"></span>**Figure 12-1: Example E2E Protection Wrapper - overall flow**

4/S7. Invoke RTE - RTE\_Write\_<p>\_<o>() to transmit the data element

**AUTOSAR Runtime Environment (RTE)**

**OS-Application 1**

Sender 1

3/S4: Call E2E protect on array – E2E\_P0x\_Protect()

**Libraries**

E2E Lib

reverse steps for the reception of such data.

element to RTE.

AUTOSAR.

**12.1.2 Application scenario with Transmission Manager**

E2E protection wrapper E2E protection wrapper

Application logic Application logic

2/S1: Invoke safe transmission request - E2EPW\_Write\_<p>\_<o>()

1/S0: Produce safe data elements

Cs on a given ECU to transmit them combined through a network.

It is possible to have one central SW-C to collect safety-related data of severalSW-

5: RTE communication (intra or inter ECU), either through COM, IOC, or local in RTE

On thesender ECU, there is a dedicated SW-C called Transmission Manager, containing E2E Protection Wrapper. The Transmission Manager collects safetyrelated data from related SW-Cs, combines them and protects them using E2E Protection Wrapper. Finally, it provides the combined and protected Data as data

On the receiver ECU there may also be a Transmission Manager, which does the

The Transmission Manager SW-C modules are not part of E2E Library nor part of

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

129 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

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

E2EPW\_Write\_<p>\_<o>(data3)

Merge, selection and conversion of data elements(data1, data2): data3

SWC3

130 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

SWC1 SWC2 RTE «transmissio... E2E

In this example, for SW-C1 and SW-C2 it is not visible that the communication is going through such a Transmission Manager, which can support the portability and optimize resource usage of communication network. It is only through AUTOSAR configuration where it is visible that the receiver of SW-C1 and of SW-C2 is SW-C3.

**[UC\_E2E\_00213]**⌈ The implementation of the Transmission Manager (as a safety-

<span id="page-129-0"></span>development of safety-related software for automotive domain.⌋ (SRS\_E2E\_08528)

**12.1.3 Application scenario with E2E Manager and Conversion Manager**

This application scenario is similar to the previous one, where the Transmission Manager is split into two separate SW-Cs (E2E Manager and Conversion Manager).

The Conversion Manager is an SW-C responsible for data conversion, e.g. float-tointeger conversion. On sender ECU, the E2E Manager is responsible for assembling all data elements to be transmitted and protecting them through E2E Protection Wrapper. On receiver ECU, the Conversion Manager is responsible for checking the data through E2E Protection Wrapper and then by filtering out the data that is not

The E2E Manager and Conversion Manager SW-C modules are not part of E2E

The advantage of the scenario is that the E2E Manager can be automatically generated and that Conversion Manager is independent completely from E2E

related Software Component), shall comply with the requirements for the

Rte\_Write\_<p>\_<o>(data2)

**Figure 12-4: Example Transmission Manager –sender ECU sequence**

Rte\_Write\_<p>\_<o>(data1)

protection.

needed by receiver Conversion Manager.

Library nor part of AUTOSAR.

Rte\_Read\_<p>\_<o>(data2)

Rte\_Read\_<p>\_<o>(data1)

Rte\_Write\_<p>\_<o>(data3)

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

5: E2E\_Protect(…)

**E2E Library**

**CRC Library**

**E2E Library**

5: E2E\_Check(…)

**CRC Library**

131 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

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

> **SW-C 7 (Conversion Manager)**

{dataEl1, dataEl2}

dataEl1

**SW-C 5**

**SW-C 6**

132 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

In the above example, the SW-Cs of sender ECU generate three data elements (dataEl1, dataEl2 and dataEl3) but the SW-Cs of receiver ECU use only two data elements (dataEl1 and dataEl2). The unused DataEl3c is not delivered to Conversion Manager. Thanks to this, if due to e.g. system evolution, the definition of DataEl3 changes, then the receiver SW-Cs (SW-C 5, SW-C 6 and SW-C 7 Conversion

The corresponding system configuration description looks as shown by [Figure 12-7.](#page-131-0) Note that the SW-C 7 has as input only the required data elements. The unused data

> {dataEl1c, dataEl2c, dataEl3c, crc, counter}

**ECU1 ECU2**

**S W-C 8 (E2E Manager)** {dataEl1c, dataEl2c}

Manager) do not need to be changed.

**S W-C 3 (Conversion Manager)**

described in [0.](#page-152-0)

**SW-C 2**

**SW-C 1**

dataEl1

{dataEl2, dataEl3}

as follows:

**typedef struct { uint8 crc; uint8 counter; uint16 dataEl1c; uint16 dataEl2c; uint16 dataEl3c;**

**} Inputswc8Type;**

**typedef struct {**

**uint16 dataEl1c; uint16 dataEl2c;**

**} Outputswc8DataType;**

**Inputswc8Type Inputswc8; Outputswc8Type Outputswc8;**

elements (CRC, counter, dataEl3c) are not provided:

{dataEl1c, dataEl2c, dataEl3c}

 **unused by other SW-Cs of the ECU \*/**

**data used by other SW-Cs of the ECU \*/**

<span id="page-131-0"></span>**Figure 12-7: E2E Manager and Conversion Manager - system configuration**

**S W-C 4 (E2E Manager)**

The E2E protection wrapper of E2E manager can be automatically generated, as

The application code of E2E manager is responsible only for "routing" of the input data elements into output data elements, which is also straightforward and can be generated. For the example above, the application code of E2E Manager may look

**/\* the input complex data element contains primitive data elements** 

**/\* the output complex data element is a subset of input, with the**

133 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**/\* copy from Inputswc8 the primitive data elements that are also in** 

**[UC\_E2E\_00274]**⌈ E2E Manager shall have complex data elements with prefix Input or with prefix Output. There is one-to-one relationship between the data element with

**[UC\_E2E\_00275]**⌈ The output data element shall contain the subset of primitive data elements of those of the corresponding input data element (in particular, they may be

In the example above, Outputswc8 contains the subset of attributes of Inputswc8. It

For each primitive data element of output complex data element, the (generated)

In the example above, the application code of E2E manager copies dataEl1c and

requirements for the development of safety-related software for automotive domain.

**[UC\_E2E\_00273]**⌈ The E2E Manager SW-C at receiver ECU shall filter out the data elements that are not used by the SW-Cs of the ECU. The E2E Manager SW-C at receiver ECU shall forward to Conversion Manager SW-C only the data elements

**[UC\_E2E\_00239]**⌈ The E2E Protection Wrapper, for the given SW-C identified with <SWC-Type-short name>, shall be made of two files: E2EPW\_<SWC-Type-short

**[UC\_E2E\_00272]**⌈ The implementation of the Conversion Manager and E2E Manager (as a safety-related Software Component), shall comply with the

<span id="page-132-0"></span>that are used by Conversion Manager SW-C.⌋ (SRS\_E2E\_08528)

name>.c and E2EPW\_<SWC-Type-short name>.h.⌋ (SRS\_E2E\_08528)

Wrapper functions shall include E2EPW\_<SWC-Type-short

**[UC\_E2E\_00242]**⌈ The SW-C implementation files that invoke E2E Protection

application code of E2E manager shall write it with the value read from the corresponding primitive data element of the input complex data element.

In the example above, there is Inputswc8 and the corresponding Outputswc8.

**Outputswc8Type.dataEl1c = Inputswc8Type.dataEl1c; Outputswc8Type.dataEl2c = Inputswc8Type.dataEl2c;**

input prefix and data element with output prefix⌋ (SRS\_E2E\_08528)

**...**

**outputswc8 \*/**

equal).⌋ (SRS\_E2E\_08528)

⌋ (SRS\_E2E\_08528)

**12.1.4 File structure**

name>.h⌋ (SRS\_E2E\_08528)

does not contain dataEl3c, crc, nor counter.

dataEl2c from **Inputswc8** to **Outputswc8**.

134 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**[UC\_E2E\_00256]**⌈ The E2E Protection Wrapper shall ensure the integrity of the

**[UC\_E2E\_00257]**⌈ The implementation of the E2E Protection Wrapper (as a safety-

Note: Different releases of AUTOSAR have different names for COM classes. The text description below is generalized to fit to different releases, but the diagrams are

During the RTE contract phase (i.e. when SW-C interface files are generated), the standard AUTOSAR RTE generator generates, for an SW-C, the SW-C interface file Rte\_<SWC-Type-short name>.h. This file contains the RTE's generated functions like Rte\_Write\_<p>\_<o>(). For each function in this file used to transmit safety-

related data, there is the corresponding function in Rte\_<SWC-Type-short name>.h.

generate the E2E Protection Wrapper can be configured using AUTOSAR templates

The generation of the E2E protection wrapper can be done along the execution the

**[UC\_E2E\_00248]**⌈ The E2E Protection Wrapper shall be generated for the complex data elements (represented by VariableDataPrototype metaclass) for which the

EndToEndProtectionISignalIPdu and EndToEndProtectionVariablePrototype shall be

generated/configuredfrom its description. All necessary information required to

step "Generate Component API", which step generates "Component API".

corresponding EndToEnd\* metaclasses are defined.⌋ (SRS\_E2E\_08528)

**[UC\_E2E\_00289]**⌈ If the E2EProtection is done in the E2E Wrapper then both

Most of the settings are defined under Software Component Template [\[11\].](#page-11-6)

slightly different (main differences are different names of classes and objects).

The E2E protection wrapper can be implemented manually, or can be

(system template, SW-C template, ECU configuration).

related Software Component) shall comply with the requirements for the

development of safety-related software for the automotive domain.⌋

safety-related data elements.⌋ (SRS\_E2E\_08528)

<span id="page-133-0"></span>(SRS\_E2E\_08528)

**12.1.5 Methodology**

defined.⌋ (SRS\_E2E\_08528)

EndToEndDescription

VariableDataPrototypeInSystemInstanceRef

VariableDataPrototype

1 {redefines atpTarget}

+targetDataPrototype

*AtpInstanceRef*

*AutosarDataPrototype*

+ category: NameToken + counterOffset: PositiveInteger [0..1] + crcOffset: PositiveInteger [0..1] + dataId: PositiveInteger [0..\*] {ordered} + dataIdMode: PositiveInteger [0..1] + dataIdNibbleOffset: PositiveInteger [0..1] + dataLength: PositiveInteger [0..1] + maxDeltaCounterInit: PositiveInteger [0..1] + maxNoNewOrRepeatedData: PositiveInteger [0..1] + syncCounterInit: PositiveInteger [0..1]

135 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

«instanceRef»

**Figure 12-8: Release R4.0.1 and newer: E2E Protection Wrapper configuration (hardcopy from** 

Apart from configuring EndToEndProtectionVariablePrototype,further settings involve the mapping signal groups to I-PDUs, which is done according to System Template

The metaclass EndToEndProtectionVariablePrototype defines that a particular (complex) data element shall be protected. This data element has at most onespecific sender and any quantity of receivers (VariableDataPrototype). The specific settings how the data element shall be protected are defined in the class EndToEndDescription (these settings can be reused by different data prototypes).

«instanceRef»

«atpSplitable»

+endToEndProfile

+receiver 0..\*

+sender 0..1

+sender 0..1

1

+receiver 0..\*

*ARElement*

*Identifiable*

0..\* +endToEndProtection

EndToEndProtectionSet

EndToEndProtection

«atpVariation,atpSplitable»

EndToEndProtectionVariablePrototype + shortLabel: Identifier [0..1]

«atpVariation,atpSplitable»

+endToEndProtectionVariablePrototype 0..\*

**DOC\_EndtoEndProtection)**

[\[12\]:](#page-11-5)

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

EndToEndDescription

+ category: NameToken

+ counterOffset: PositiveInteger [0..1] + crcOffset: PositiveInteger [0..1] + dataId: PositiveInteger [0..\*] {ordered} + dataIdMode: PositiveInteger [0..1] + dataIdNibbleOffset: PositiveInteger [0..1] + dataLength: PositiveInteger [0..1] + maxDeltaCounterInit: PositiveInteger [0..1] + maxNoNewOrRepeatedData: PositiveInteger [0..1]

+ syncCounterInit: PositiveInteger [0..1]

136 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*FibexElement*

*Identifiable*

**Figure 12-9: Release R4.0.1 and newer: E2E Protection Wrapper configuration (hardcopy from** 

a. ISignalIPdu.unusedBitPattern:bits that are not used in an I-PDU,

3. EndToEndProtectionISignalIPdu: association of one E2E protection to a one I-

a. ISignalToIPduMapping.startPosition: offset in bits of a signal in the I-

a. EndToEndProtectionISignalIPdu.dataOffset: offset in bits of the signal

2. ISignalToIPduMapping: describes the mapping of signals to I-PDUs,

ISignalGroup

+iSignalGroup 0..1

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

«atpSplitable»

+endToEndProfile

1

*ARElement*

*Identifiable*

«atpVariation,atpSplitable»

EndToEndProtectionISignalIPdu

*IPdu*

+iSignalIPdu <sup>1</sup> +iSignalGroup <sup>1</sup>

ISignalToIPduMapping

+ packingByteOrder: ByteOrderEnum [0..1]

1. ISignalIPdu (represents an I-PDU)

PDU and to one signal group,

group in the I-PDU.

+ transferProperty: TransferPropertyEnum [0..1] + updateIndicationBitPosition: Integer [0..1]

+ startPosition: Integer [0..1]

«atpVariation»

+iSignalToPduMapping 0..\*

**DOC\_PduEndToEndProtection)**

The important settings are:

PDU,

EndToEndProtectionSet

EndToEndProtection

«atpVariation,atpSplitable»

+ dataOffset: Integer

+endToEndProtectionISignalIPdu 0..\*

+endToEndProtection 0..\*

ISignalIPdu + unusedBitPattern: Integer

137 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*ValueSpecification*

NonqueuedSenderComSpec

VariableDataPrototype

*DataPrototype AutosarDataPrototype*

+dataElement 0..1

0..\* +compositeNetworkRepresentation

+ shortLabel: Identifier [0..1]

+initValue 1

It is possible to add several signal groups into one I-PDU using several

It is also necessary to configure SenderComSpec and ReceiverComSpec.

ReceiverComSpec may override maxDeltaCounterInit provided by EndToEndDescription (by means of attribute ReceiverComSpec.

The ISignalIPdu.unusedBitPattern is used by COM to create the final I-PDU and by E2E Protection Wrapper, to create a correct I-PDU representation of the protected

maxDeltaCounterInit). This may be useful if different receivers of one data element

*SenderComSpec*

«atpVariation» SwDataDefProps

0..1 +networkRepresentation

+networkRepresentation 1

CompositeNetworkRepresentation

«instanceRef»

+leafElement 1

*ApplicationCompositeElementDataPrototype*

*DataPrototype*

+ handleOutOfRange: HandleOutOfRangeEnum

*PortPrototype*

+ usesEndToEndProtection: Boolean [0..1]

QueuedSenderComSpec

**Figure 12-10: Release R4.0.1 and newer: SenderComSpec (hardcopy from** 

EndToEndProtectionISignalIPdu elements.

data (on which a correct CRC can be computed).

(for the same sender) require different settings.

*PPortComSpec*

+providedComSpec 0..\*

*AbstractProvidedPortPrototype*

«atpVariation»

TransmissionAcknowledgementRequest

+ timeout: TimeValue

+transmissionAcknowledge 0..1

«enumeration» HandleOutOfRangeEnum

externalReplacement

**DOC\_SenderComSpec)**

none ignore saturate default invalid

*DataPrototype*

*Describable*

*TransformationComSpecProps*

+compositeNetworkRepresentation 0..\*

+networkRepresentation 0..1 0..\* +transformationComSpecProps

QueuedReceiverComSpec + q u e u e L e n g th : Po si ti ve In te g e r

DataFilter + dataFilterType: DataFilterTypeEnum + mask: UnlimitedInteger [0..1] + max: UnlimitedInteger [0..1] + min: UnlimitedInteger [0..1] + offset: PositiveInteger [0..1] + period: PositiveInteger [0..1]

138 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

The wrapper uses the standard E2E error codes of E2E library functions, which are

*RPortComSpec*

+requiredComSpec 0..\*

*AbstractRequiredPortPrototype*

*PortPrototype*

*ReceiverComSpec*

«atpVariation» SwDataDefProps

+networkRepresentation 1

CompositeNetworkRepresentation

«instanceRef»

+leafElement 1

*ApplicationCompositeElementDataPrototype*

+ handleOutOfRangeStatus: HandleOutOfRangeStatusEnum [0..1]

+filter 0..1

+ handleOutOfRange: HandleOutOfRangeEnum

+ maxDeltaCounterInit: PositiveInteger [0..1] + usesEndToEndProtection: Boolean [0..1]

«atpVariation»

NonqueuedReceiverComSpec

+timeoutSubstitutionValue 0..1

*ValueSpecification*

+ aliveTimeout: TimeValue + enableUpdate: Boolean + handleDataStatus: Boolean [0..1] + handleNeverReceived: Boolean + handleTimeoutType: HandleTimeoutEnum

+ shortLabel: Identifier [0..1]

«enumeration» HandleOutOfRangeStatusEnum

**Figure 12-11: Release R4.0.1 and newer: ReceiverComSpec (hardcopy from** 

silent indicate

+initValue 0..1

HandleTimeoutEnum

*AbstractAccessPoint AtpStructureElement Identifiable*

*DataPrototype*

+dataElement 0..1

+replaceWith 0..1

VariableAccess + scope: VariableAccessScopeEnum [0..1]

*AutosarDataPrototype*

VariableDataPrototype

replaceByTimeoutSubstitutionValue

**12.1.6 Error classification**

extended with additional error codes.

<span id="page-137-0"></span>**DOC\_ReceiverComSpec)**

replace none

none ignore saturate default invalid

«enumeration» HandleOutOfRangeEnum

externalReplacement

+ x: UnlimitedInteger [0..1] «enumeration»

+ maxNoNewOrRepeatedData: PositiveInteger [0..1] + syncCounterInit: PositiveInteger [0..1]

Production E2EPW\_STATUS\_OK 0x0

Production E2EPW\_STATUS\_NONEW

Production E2EPW\_STATUS\_WRONG

Production E2EPW\_STATUS\_SYNC 0x3

Production E2EPW\_STATUS\_INITI

Production E2EPW\_STATUS\_REPEA

Production E2EPW\_STATUS\_OKSOM

Production E2EPW\_STATUS\_WRONG

Integration or production E2EPW\_E\_DESERIALIZ ATION

**Related code Value** 

DATA 0x1

CRC 0x2

AL 0x4

TED 0x8

ELOST 0x20

SEQUENCE 0x40

**Related code Value** 

**[hex]**

0x3

**[hex]**

**E2E Wrapper handle it**

139 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

The control fields computed by Write1 and Write2 are not equal, i.e. Integration or production E2EPW\_E\_REDUNDAN 0x5

**E2E Wrapper handle it**

**Table 12-1: Error codes of E2E Wrapper functions (in addition to E2E Library error codes)**

Note that the previous versions of E2E Library (R3.2.1, R4.0.1, R4.0.2) returned the value 0x10 as E2EPW\_STATUS\_OK, so in case of upgrade of E2E libraries from

Where applicable, the following error flags shall be used by E2E Wrapper functions on byte 1 of the return value, in addition to the error codes already defined by

**Type or error or status How should the caller of** 

**[UC\_E2E\_0302]**:

since the last correct data reception.

consequently executed.

by addressing faults.

is not finalized yet

Counter cannot be verified yet.

\_OK, or \_OKSOMELOST.

**[UC\_E2E\_0303]**:

defined by [SWS\_E2E\_00047] (chapter [7.1\)](#page-33-1):

OK: The new data has been received according to communication medium, the CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that no Data has been lost

Error: the Check function has been invoked but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been

Error: The data has been received according to communication

incorrect/corrupted.This may be caused by corruption, insertion or

NOT VALID: The new data has been received after detection of an unexpected behaviour of counter. The data has a correct CRC and a counter within the expected range with respect to the most recent Data received, but the determined continuity check for the counter

communication medium, the CRC is correct, but this is the first Data since the receiver's initialization or reinitialization, so the

communication medium, the CRC is correct, but the Counter is identical to the most recent Data received with Status \_INITIAL,

OK: The new data has been received according to communication medium, the CRC is correct, the Counter is incremented by DeltaCounter (1 < DeltaCounter ≤ MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that some Data in the sequence have been probably lost since the last correct/initial reception, but

communication medium, the CRC is correct, but the Counter Delta is too big (DeltaCounter > MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that too many Data in the sequence have been probably lost since the last correct/initial reception.

those versions, the SW-Cs need an update.

[SWS\_E2E\_00047] (chapter [7.1\)](#page-33-1):

Extension/expansion error(s) occurred. It is the status if bit extension (conversion of shortened I-PDU representation into data elements) is correct. For example, if 12 bits from I-PDU are expanded into 16-bit uint, then the top most 4 bits shall be 0.

medium, but the CRC or Data or part of Data is

Error: The new data has been received according to

Error: The new data has been received according to

this is within the configured tolerance range.

Error: The new data has been received according to

Where applicable, the following error status shall be used by E2E Wrapper functionswithin byte 3 of the return value, in addition to the error codes already

**Type or error or status How should the caller of** 

140 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

status of voting between Write1 and Write2 failed CY

"How do caller of E2E shall handle it".⌋ (SRS\_E2E\_08528)

<span id="page-139-0"></span>E2E functions and does the corresponding error handling.

**12.1.7 E2E Protection Wrapper routines**

of RTE, the optional parameter <instance> is kept.

channel or redundant function sets.

AUTOSAR use and proprietary use.

functions shall be used as follows:

specifications.

AUTOSAR specifications.

value..⌋ (SRS\_E2E\_08527)

reserved for future use by AUTOSAR.

**Table 12-2: Error codes of E2E Wrapper functions (in addition to E2E Library error codes)**

**[SWS\_E2E\_00314]**⌈ The caller of the E2E Wrapper functions *should* handle the errors/stati defined in UC\_E2E\_0302 and UC\_E2E\_0303 according to the column

In other words, the E2E libary does not define any integration errors for itself, it does not call DEM nor DET. However, the caller of E2E library uses the return values of

There are two ways how the wrapper is generated. The first way is to have single channel functions Read and Write. The second way is to have redundant functions Write1, Write2, Read1 and Read2. Typically, the user should use either single

**[UC\_E2E\_00293]**⌈ The parameter <instance> of the E2E Protection Wrapper routines shall be present if and only if the calling software component is multiply instantiated. Because in the current release multiple instantiation of software components is not supported by E2E Proteciton wrapper, this means that the optional parameter <instance> shall never be present.⌋ (SRS\_E2E\_08528)

Because the above may change in future (the support for multiple instances may be introduced), and because of the goal to have the same API as the corresponding API

To support future protocol and wrapper extensions on one side and the proprietary extensionson the other side, the set of return values are divided (for each byte) into

 For byte 1, 2 and 3 the set of return values ranging from 0x00 to 0x7F (i.e. decimal 0 to 127) is restrictedfor usage within AUTOSAR specifications only

and shall not be used for proprietary return values that are not part of

 For byte 1, 2 and 3 the set of return values ranging from 0x80 to 0xFE (i.e. decimal 128 to 254) is not restricted and shall be used for proprietary implementation specific return values that are not part of AUTOSAR

For byte 1, 2 and 3 the value 0xFF (i.e. decimal 255) represents the invalid

Only a subset of return values out of the set of restricted return values (i.e. 0x00 to

0x7F) is used within AUTOSAR specifications today, the remaining ones are

**[UC\_E2E\_00304]**⌈ The return values returned by the E2E Wrapperread/write

141 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

E2E\_PXXProtect is a NULL pointer

**[UC\_E2E\_00328]**⌈ Redundant wrapper routines shall use separate configuration and state data structures for each of the redundant channels.⌋ (SRS\_E2E\_08527)

config2\_<p>\_<o>/state2\_<p>\_<o> for channel 2, as indicated in the code example in

<instance>SW-C instance. This parameter is passed to the corresponding

<data> Data element to be protected and sent. The parameter is inout,

same as in the corresponding Rte\_Write function.

uint32 The byte 0 (lowest byte) is the status of Rte\_Write function:

corresponding Rte\_Write function.

Rte\_Write function, and apart from that the parameter is unused by E2E Protection Wrapper. This means that the wrapper ignores the instance of SW-C. The name and data type are the same as in the

because this function invokes E2E\_PXXProtect function, which updates the values of control fields. The name and data type are the

RTE\_E\_COM\_STOPPED - the RTE could not perform the operation because the COM service is currently not available (inter ECU

RTE\_E\_SEG\_FAULT - a segmentation violation is detected in the handed over parameters to the RTE API. No transmission is executed RTE\_E\_OK - data passed to communication service successfully

The byte 1 is the status of runtime checks done within E2E Protection

E2E\_E\_INTERR - An internal error has occurred in E2EPW\_Write (e.g.

E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of

error detected by program flow monitoring, violated invariant or

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of

E2E\_E\_INTERR - An internal error has occurred in E2E\_PXXProtect

E2E\_E\_OK - Function E2EPW\_Write completed successfully

The byte 2 is the return value of E2E\_PXXProtect function: E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of

E.g. use config1\_<p>\_<o>/state1\_<p>\_<o> for channel 1 and

**12.1.7.1 Single channel wrapper routines and init routines**

Rte\_Instance <instance>,

communication only)

Wrapper function:

postcondition)

E2EPW\_Write is a NULL pointer

E2EPW\_Write is erroneous, e.g. out of range

E2E\_PXXProtect is erroneous, e.g. out of range

[12.1.9.1.](#page-164-0)

**12.1.7.1.1E2EPW\_Write\_<p>\_<o>**

*Service name:* E2EPW\_Write\_<p>\_<o>

)

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* uint32 E2EPW\_Write\_<p>\_<o>(

-- <data>

**[UC\_E2E\_00279]** ⌈

*Service ID[hex]:* 0

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Parameters (out):* None

(e.g. error detected by program flow monitoring, violated invariant or

E2E\_E\_OK - Function E2E\_PXXProtect completed successfully

The byte 3 is a placeholder for future use and takes the following

element with data semantic. It protects data with E2E Library function E2E\_PXXProtect and then it calls the corresponding RTE\_Write function.

1. If this communication is inter-ECU and the Data element is not an opaque

3. If this communication is inter-ECU and the Data element is not an opaque uint8 byte array , store the computed CRC/Counter in the data element

See also [Figure 12-12: E2EPW\\_Write sequence diagram](#page-155-0) and [Figure 12-17:](#page-160-0) 

uint8 byte array, then serialize the data element into the layout identical to the

postcondition)

E2E\_E\_OK - default case *Description:* Initiates a safe explicit sender-receiver transmission of a safety-related data

values

**[UC\_E2E\_00280]**⌈ The function E2EPW\_Write\_<p>\_<o>() shall:

one of the corresponding area in I-PDU 2. Invoke E2E Library function E2E\_PXXProtect()

4. Invoke Rte\_Write\_<p>\_<o>()⌋ (SRS\_E2E\_08528)

*Syntax:* Std\_ReturnType E2EPW\_WriteInit\_<p>\_<o>(

Rte\_Instance <instance>

Std\_ReturnType Status of runtime checks:

*Parameters (in):* <instance> SW-C instance. This parameter is not used (it is ignored).

or postcondition)

**[UC\_E2E\_00301]**⌈ The function E2EPW\_WriteInit\_<p>\_<o>shall initialize the

E2E\_PXXProtectStateType\_<p>\_<o> with the following values:

E2E\_E\_INTERR - An internal error has occurred in the function (e.g. error detected by program flow monitoring, violated invariant

E2E\_E\_OK - Function completed successfully

*Available via:* E2E.h ⌋ (SRS\_E2E\_08528)

[E2EPW\\_Write activity diagram.](#page-160-0)

**[UC\_E2E\_00300]** ⌈

*Service ID[hex]:* 0x15

*Parameters (out):* None

*Available via:* E2E.h ⌋ (SRS\_E2E\_08528)

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**12.1.7.1.2E2EPW\_WriteInit\_<p>\_<o>**

)

None

at startup.

Counter = 0⌋ (SRS\_E2E\_08528)

*Service name:* E2EPW\_WriteInit\_<p>\_<o>

142 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*Description:* The function reinitializes the corresponding data structure after a detected error or

143 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

E2E\_PXXCheck is a NULL pointer

E2E\_PXXCheck is erroneous, e.g. out of range

**12.1.7.1.3E2EPW\_Read\_<p>\_<o>**

*Service name:* E2EPW\_Read\_<p>\_<o>

)

None

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* uint32 E2EPW\_Read\_<p>\_<o>(

-- <data>

Rte\_Instance <instance>,

partition restart

connected.

postcondition)

shall be 0.

postcondition)

<instance>SW-C instance. This parameter is passed to the corresponding

uint32 The byte 0 (lowest byte) is the status of Rte\_Read function:

corresponding Rte\_Read function.

*Parameters (out):* <data> Parameter to pass back the received data. The pointer to the OUT.

RTE\_E\_INVALID - data element invalid

RTE\_E\_OK - data read successfully

E2EPW\_Read is a NULL pointer

Rte\_Read function, and apart from that the parameter is unused by E2E Protection Wrapper. This means that the wrapper ignores the instance of SW-C. The name and data type are the same as in the

parameter <data> must remain valid until the function call returns.

RTE\_E\_UNCONNECTED - Indicates that the receiver port is not

RTE\_E\_NEVER\_RECEIVED - No data received since system start or

The byte 1 is the status of runtime checks done within E2E Protection

RTE\_E\_MAX\_AGE\_EXCEEDED - data element outdated

Wrapper function, plus including bit extension checks:

E2EPW\_Read is erroneous, e.g. out of range

E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of

E2EPW\_E\_DESERIALIZATION - extension/expansion error(s) occurred. It is the status if bit extension (conversion of shortened I-PDU representation into data elements) is correct. For example, if 12 bits from I-PDU are expanded into 16-bit uint, then the top most 4 bits

E2E\_E\_OK - Function E2EPW\_Read completed successfully

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of

E2E\_E\_OK - Function E2E\_PXXCheck completed successfully

E2E\_E\_INTERR - An internal error has occurred in E2E\_PXXCheck (e.g. error detected by program flow monitoring, violated invariant or

The byte 2 is the return value of E2E\_PXXCheck function: E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of

E2E\_E\_INTERR - An internal error has occurred in E2EPW\_Read (e.g. error detected by program flow monitoring, violated invariant or

**[UC\_E2E\_00165]** ⌈

*Service ID[hex]:* 0

*Parameters (in):*

*Parameters (inout):*

*Return value:*

The byte 3 is the value of E2E\_PXXCheckStatusType Enumeration, representing the result of the verification of the Data in E2E Profile XX,

E2EPW\_STATUS\_NONEWDATA - Error: the Check function has been invoked but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E

E2EPW\_STATUS\_WRONGCRC - Error: The data has been received according to communication medium, but the CRC or Data or part of Data is incorrect/corrupted. This may be caused by corruption,

E2EPW\_STATUS\_INITIAL - Error: The new data has been received according to communication medium, the CRC is correct, but this is the first Data since the receiver's initialization or reinitialization, so the

E2EPW\_STATUS\_REPEATED - Error: The new data has been received according to communication medium, the CRC is correct, but the Counter is identical to the most recent Data received with Status

E2EPW\_STATUS\_OK - OK: The new data has been received

has been lost since the last correct data reception.

according to communication medium, the CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that no Data

E2EPW\_STATUS\_OKSOMELOST - OK: The new data has been received according to communication medium, the CRC is correct, the

MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that some Data in the sequence have been probably lost since the last

correct/initial reception, but this is within the configured tolerance range E2EPW\_STATUS\_WRONGSEQUENCE - Error: The new data has been received according to communication medium, the CRC is

MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that too many

Counter is incremented by DeltaCounter (1 < DeltaCounter =

correct, but the Counter Delta is too big (DeltaCounter >

Data in the sequence have been probably lost since the last

data element with data semantics. The function calls the corresponding function

E2EPW\_STATUS\_SYNC - NOT VALID: The new data has been received after detection of an unexpected behaviour of counter. The data has a correct CRC and a counter within the expected range with respect to the most recent Data received, but the determined continuity

determined by the Check function.

insertion or by addressing faults.

Counter cannot be verified yet.

correct/initial reception.

**[UC\_E2E\_00192]**⌈ The function E2EPW\_Read\_<p>\_<o>() shall:

*Available via:* E2E.h ⌋ (SRS\_E2E\_08528)

1. Invoke Rte\_Read\_<p>\_<o>()

one of the corresponding area in I-PDU 3. Invoke E2E Library function E2E\_PXXCheck() 4. Do the deserialization check.⌋ (SRS\_E2E\_08528)

check for the counter is not finalized yet. *Description:* Performs a safe explicit read on a sender-receiver safety-related communication

RTE\_Read, and then checks received data with E2E\_PXXCheck.

\_INITIAL, \_OK, or \_OKSOMELOST.

checks of Data have been consequently executed.

144 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

2. If this communication is inter-ECU and the Data element is not an opaque

uint8 byte array, then serialize the data element into the layout identical to the

145 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

Rte\_Instance <instance>,

See also [Figure 12-13: E2EPW\\_Read sequence diagram](#page-156-0) and [Figure 12-14:](#page-158-0) 

[E2EPW\\_Read activity diagram.](#page-158-0)

**[UC\_E2E\_00296]** ⌈

*Service ID[hex]:* 0x16

*Parameters (out):* None

*Available via:* E2E.h ⌋ (SRS\_E2E\_08528)

LostData = 0

LastValidCounter = 0 MaxDeltaCounter = 0 WaitForFirstData = TRUE NewDataAvailable = FALSE

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**12.1.7.1.4E2EPW\_ReadInit\_<p>\_<o>**

)

None

at startup.

*Service name:* E2EPW\_ReadInit\_<p>\_<o>

*Syntax:* Std\_ReturnType E2EPW\_ReadInit\_<p>\_<o>(

Rte\_Instance <instance>

Std\_ReturnType Status of runtime checks:

*Parameters (in):* <instance> SW-C instance. This parameter is not used (it is ignored).

or postcondition)

**[UC\_E2E\_00297]**⌈ The functionE2EPW\_ReadInit\_<p>\_<o>shall initialize the

E2E\_PXXCheckStateType\_<p>\_<o> with the following values:

Status = E2E\_PXXSTATUS\_NONEWDATA

NoNewOrRepeatedDataCounter = 0 SyncCounter = 0⌋ (SRS\_E2E\_08528)

**12.1.7.2 Redundant wrapper routines**

*Service name:* E2EPW\_Write1\_<p>\_<o>

)

*Sync/Async:* Synchronous

*Syntax:* uint32 E2EPW\_Write1\_<p>\_<o>(

-- <data>

**12.1.7.2.1E2EPW\_Write1\_<p>\_<o>**

**[UC\_E2E\_00261]** ⌈

*Service ID[hex]:* 0

*Description:* The function reinitializes the corresponding data structure after a detected error or

E2E\_E\_INTERR - An internal error has occurred in the function (e.g. error detected by program flow monitoring, violated invariant

E2E\_E\_OK - Function completed successfully

<instance>SW-C instance. This parameter is passed to the corresponding

<data> Data element to be protected and sent. The parameter is inout,

same as in the corresponding Rte\_Write function.

corresponding Rte\_Write function.

E2EPW\_Write is a NULL pointer

E2E\_PXXProtect is a NULL pointer

E2EPW\_Write is erroneous, e.g. out of range

E2E\_PXXProtect is erroneous, e.g. out of range

not invoked)

Wrapper function:

postcondition)

postcondition)

E2E\_E\_OK - default case

*Description:* It protects data with E2E Library function E2E\_PXXProtect. it does not call the

1. If this communication is inter-ECU and the Data element is not an opaque

3. If this communication is inter-ECU and the Data element is not an opaque

uint8 byte array, store the computed CRC/Counter in the data

uint8 byte array, then serialize the data element into the layout identical to the

values:

corresponding RTE\_Write function.

**[UC\_E2E\_00262]**⌈ The function E2EPW\_Write1\_<p>\_<o>() shall:

one of the corresponding area in I-PDU. 2. Invoke E2E Library function E2E\_PXXProtect()

See also [Figure 12-18: E2EPW\\_Write1 activity diagram.](#page-161-0)

element.⌋ (SRS\_E2E\_08528)

**12.1.7.2.2E2EPW\_Write2\_<p>\_<o>**

Rte\_Write function, and apart from that the parameter is unused by E2E Protection Wrapper. This means that the wrapper ignores the instance of SW-C. The name and data type are the same as in the

because this function invokes E2E\_PXXProtect function, which updates the values of control fields. The name and data type are the

uint32 The byte 0 (lowest byte) is equal to E2E\_E\_OK (because Rte\_Write is

E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of

error detected by program flow monitoring, violated invariant or

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of

E2E\_E\_OK - Function E2E\_PXXProtect completed successfully

The byte 3 is a placeholder for future use and takes the following

E2E\_E\_INTERR - An internal error has occurred in E2E\_PXXProtect (e.g. error detected by program flow monitoring, violated invariant or

E2E\_E\_OK - Function E2EPW\_Write completed successfully

The byte 2 is the return value of E2E\_PXXProtect function: E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of

The byte 1 is the status of runtime checks done within E2E Protection

E2E\_E\_INTERR - An internal eror has occurred in E2EPW\_Write (e.g.

146 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*Reentrancy:* Non Reentrant

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Available via:* E2E.h ⌋ (SRS\_E2E\_08528)

*Parameters (out):* None

147 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

E2E\_E\_OK - default case

E2E\_PXXProtect is a NULL pointer

E2E\_PXXProtect is erroneous, e.g. out of range

**[UC\_E2E\_00263]** ⌈

*Service ID[hex]:* 0

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Parameters (out):* None

*Service name:* E2EPW\_Write2\_<p>\_<o>

)

None

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* uint32 E2EPW\_Write2\_<p>\_<o>(

-- <data>

Rte\_Instance <instance>,

Rte\_Write function.

communication only)

Wrapper function:

postcondition)

Write2 failed

postcondition)

values:

E2EPW\_Write is a NULL pointer

E2EPW\_Write is erroneous, e.g. out of range

<instance>SW-C instance. This parameter is passed to the corresponding

uint32 The byte 0 (lowest byte) is the status of Rte\_Write function:

<data> Data element to be protected and sent. The parameter is IN, because this function compares the calculated protection fields from E2EPW\_Write1 with independently calculated fields from invoking E2E\_PXXProtect. Nothing is changed in <data> in case of success. The name and data type are the same as in the corresponding

corresponding Rte\_Write function.

Rte\_Write function, and apart from that the parameter is unused by E2E Protection Wrapper. This means that the wrapper ignores the instance of SW-C. The name and data type are the same as in the

RTE\_E\_COM\_STOPPED - the RTE could not perform the operation because the COM service is currently not available (inter ECU

RTE\_E\_SEG\_FAULT - a segmentation violation is detected in the handed over parameters to the RTE API. No transmission is executed RTE\_E\_OK - data passed to communication service successfully

E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of

error detected by program flow monitoring, violated invariant or

E2E\_E\_OK - Function E2EPW\_Write completed successfully

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of

E2E\_E\_OK - Function E2E\_PXXProtect completed successfully

The byte 3 is a placeholder for future use and takes the following

E2E\_E\_INTERR - An internal error has occurred in E2E\_PXXProtect (e.g. error detected by program flow monitoring, violated invariant or

The byte 2 is the return value of E2E\_PXXProtect function: E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of

The byte 1 is the status of runtime Protects done within E2E Protection

E2E\_E\_INTERR - An internal error has occurred in E2EPW\_Write (e.g.

E2EPW\_E\_REDUNDANCY - The control fields computed by Write1 and Write2 are not equal, i.e. status of voting between Write1 and

148 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*Description:* Initiates a safe explicit sender-receiver transmission of a safety-related data

1. If this communication is inter-ECU and the Data element is not an opaque

**[UC\_E2E\_00264]**⌈ The function E2EPW\_Write2\_<p>\_<o>() shall:

3. Execute voting on control fields between Write1 and Write2

Rte\_Instance <instance>

postcondition)

*Parameters (in):* <instance>SW-C instance. This parameter is not used (it is ignored).

uint8 The byte 0 is the status of runtime checks:

E2E\_E\_OK - Function completed successfully

*Description:* The function reinitializes the corresponding data structure after a detected error or

**[SWS\_E2E\_00322]**⌈ The function E2EPW\_WriteInit1\_<p>\_<o> shall initialize the E2E\_PXXProtectStateType\_<p>\_<o> related to redundant channel 1 with the

E2E\_E\_INTERR - An internal error has occurred in the function (e.g. error detected by program flow monitoring, violated invariant or

4. Invoke Rte\_Write\_<p>\_<o>() .⌋ (SRS\_E2E\_08528)

See also [Figure 12-19: E2EPW\\_Write2 activity diagram.](#page-162-0)

*Syntax:* uint8 E2EPW\_WriteInit1\_<p>\_<o>(

**12.1.7.2.3E2EPW\_WriteInit1\_<p>\_<o>**

)

None

at startup.

Counter = 0.⌋ (SRS\_E2E\_08528)

**12.1.7.2.4E2EPW\_WriteInit2\_<p>\_<o>**

*Service name:* E2EPW\_WriteInit2\_<p>\_<o>

*Service name:* E2EPW\_WriteInit1\_<p>\_<o>

**[SWS\_E2E\_00318]** ⌈

*Service ID[hex]:* 0x17

*Parameters (out):* None

*Available via:* E2E.h ⌋ (SRS\_E2E\_08528)

following values:

**[SWS\_E2E\_00319]** ⌈

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

one of the corresponding area in I-PDU 2. Invoke E2E Library function E2E\_PXXProtect()

*Available via:* E2E.h ⌋ (SRS\_E2E\_08528)

element with data semantic. It protects data with E2E Library function

by Write1, and then it calls the corresponding RTE\_Write function.

uint8 byte array, then serialize the data element into the layout identical to the

E2E\_PXXProtect, compares the computed control fields with the ones computed

149 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

partition restart

connected.

corresponding Rte\_Read function.

*Parameters (out):* <data> Parameter to pass back the received data. The pointer to the OUT.

RTE\_E\_INVALID - data element invalid

<instance>SW-C instance. This parameter is passed to the corresponding

uint32 The byte 0 (lowest byte) is the status of Rte\_Read function:

Rte\_Read function, and apart from that the parameter is unused by E2E Protection Wrapper. This means that the wrapper ignores the instance of SW-C. The name and data type are the same as in the

parameter <data> must remain valid until the function call returns.

RTE\_E\_UNCONNECTED - Indicates that the receiver port is not

RTE\_E\_NEVER\_RECEIVED - No data received since system start or

RTE\_E\_MAX\_AGE\_EXCEEDED - data element outdated

*Syntax:* uint8 E2EPW\_WriteInit2\_<p>\_<o>(

)

None

at startup.

Counter = 0.⌋ (SRS\_E2E\_08528)

*Syntax:* uint32 E2EPW\_Read1\_<p>\_<o>(

-- <data>

**12.1.7.2.5E2EPW\_Read1\_<p>\_<o>**

*Service name:* E2EPW\_Read1\_<p>\_<o>

)

None

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service ID[hex]:* 0x18

*Parameters (out):* None

*Available via:* E2E.h ⌋ (SRS\_E2E\_08528)

following values:

**[UC\_E2E\_00265]** ⌈

*Service ID[hex]:* 0

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

Rte\_Instance <instance>

postcondition)

*Parameters (in):* <instance>SW-C instance. This parameter is not used (it is ignored).

uint8 The byte 0 is the status of runtime checks:

E2E\_E\_OK - Function completed successfully

*Description:* The function reinitializes the corresponding data structure after a detected error or

**[SWS\_E2E\_00323]**⌈ The function E2EPW\_WriteInit2\_<p>\_<o> shall initialize the E2E\_PXXProtectStateType\_<p>\_<o> related to redundant channel 2 with the

Rte\_Instance <instance>,

E2E\_E\_INTERR - An internal error has occurred in the function (e.g. error detected by program flow monitoring, violated invariant or

Specification of SW

The byte 1 is the status of runtime checks done within E2E Protection

(e.g. error detected by program flow monitoring, violated invariant or

occurred. It is the status if bit extension (conversion of shortened I

The byte 2 is the return value of E2E\_PXXCheck function:

PDU representation into data elements) is correct. For example, if 12

(e.g. error detected by program flow monitoring, violated invariant or

The byte 3 is the value of E2E\_PXXCheckStatusType Enumeration, representing the result of the verification of the Data in E2E Profile XX,

invoked but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E

according to communication medium, but the CRC or Data or part of Data is incorrect/corrupted. This may be caused by corruption,

according to communication medium, the CRC is correct, but this is the first Data since the receiver's initialization or reinitialization, so the

received according to communication medium, the CRC is correct, but the Counter is identical to the most recent Data received with Status

according to communication medium, the CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that no Data

received according to communication medium, the CRC is correct, the

MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that some Data in the sequence have been probably lost since the last correct/initial reception, but this is within the configured tolerance

- Function E2E\_PXXCheck completed successfully

- Function E2EPW\_Read completed successfully

150 of 205 Document ID 428

range.

RTE\_E\_OK

Wrapper function:

E2E\_E\_INTERR

postcondition)

bits from I

shall be 0. E2E\_E\_OK

E2E\_E\_INPUTERR\_NULL

E2EPW\_Read is a NULL pointer E2E\_E\_INPUTERR\_WRONG

E2EPW\_E\_DESERIALIZATION

E2E\_E\_INPUTERR\_NULL

E2E\_E\_INTERR

postcondition) E2E\_E\_OK

E2E\_PXXCheck is a NULL pointer E2E\_E\_INPUTERR\_WRONG

determined by the Check function. E2EPW\_STATUS\_NONEWDATA

E2EPW\_STATUS\_WRONGCRC

insertion or by addressing faults. E2EPW\_STATUS\_INITIAL

Counter cannot be verified yet. E2EPW\_STATUS\_REPEATED

E2EPW\_STATUS\_OK

\_INITIAL, \_OK, or \_OKSOMELOST.

E2EPW\_STATUS\_OKSOMELOST

- data read successfully

E2EPW\_Read is erroneous, e.g. out of range

-PDU are expanded into 16

E2E\_PXXCheck is erroneous, e.g. out of range

checks of Data have been consequently executed.

has been lost since the last correct data reception.

- AUTOSAR confidential

-

Counter is incremented by DeltaCounter (1 < DeltaCounter =

-C End

:AUTOSAR\_SWS\_E2ELibrary

Communication Protection Library AUTOSAR CP Release 4.4.0

- At least one pointer parameter of

- An internal error has occurred in E2EPW\_Read

- At least one input parameter of

- extension/expansion error(s)

- At least one pointer parameter of

- An internal error has occurred in E2E\_PXXCheck

- At least one input parameter of

-bit uint, then the top most 4 bits

- Error: the Check function has been

- Error: The data has been received

- Error: The new data has been received

- Error: The new data has been

- OK: The new data has been

- OK: The new data has been received

-to

-End

-

E2EPW\_STATUS\_WRONGSEQUENCE - Error: The new data has been received according to communication medium, the CRC is

MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that too many

correct, but the Counter Delta is too big (DeltaCounter >

correct/initial reception

**[UC\_E2E\_00266]**⌈ The function E2EPW\_Read1\_<p>\_<o>() shall:

Rte\_Instance <instance>,

one of the corresponding area in I-PDU. 3. Invoke E2E Library function E2E\_PXXCheck() 4. Do the deserialization check.⌋ (SRS\_E2E\_08528)

See also [Figure 12-15: E2EPW\\_Read1 activity diagram.](#page-158-1)

*Available via:* E2E.h ⌋ (SRS\_E2E\_08528)

1. Invoke Rte\_Read\_<p>\_<o>()

**12.1.7.2.6E2EPW\_Read2\_<p>\_<o>**

*Service name:* E2EPW\_Read2\_<p>\_<o>

)

None

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* uint32 E2EPW\_Read2\_<p>\_<o>(

-- <data>

returns.

not invoked)

**[UC\_E2E\_00267]** ⌈

*Service ID[hex]:* 0

*Parameters (in):*

*Parameters (inout):*

*Parameters (out):* None

check for the counter is not finalized yet. *Description:* Performs a safe explicit read on a sender-receiver safety-related communication

RTE\_Read, and then checks received data with E2E\_PXXCheck.

2. If this communication is inter-ECU and the Data element is not an opaque

uint8 byte array, then serialize the data element into the layout identical to the

<instance>SW-C instance. This parameter is passed to the corresponding

<data> The received data to be checked. The parameter is IN, because this

Rte\_Read function, and apart from that the parameter is unused by E2E Protection Wrapper. This means that the wrapper ignores the instance of SW-C. The name and data type are the same as in the

function re-performs the checks on the already received data (by E2EPW\_Read1\_<p>\_<o>). Nothing is changed in <data>. The pointer to the IN parameter <data> must remain valid until the function call

Data in the sequence have been probably lost since the last

data element with data semantics. The function calls the corresponding function

E2EPW\_STATUS\_SYNC - NOT VALID: The new data has been received after detection of an unexpected behaviour of counter. The data has a correct CRC and a counter within the expected range with respect to the most recent Data received, but the determined continuity

151 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

*Return value:* uint32 The byte 0 (lowest byte) equal to RTE\_E\_OK (because Rte\_Read is

corresponding Rte\_Read function.

Specification of SW

The byte 1 is the status of runtime checks done within E2E Protection

(e.g. error detected by program flow monitoring, violated invariant or

occurred. It is the status if bit extension (conversion of shortened I

The byte 2 is the return value of E2E\_PXXCheck function:

PDU representation into data elements) is correct. For example, if 12

(e.g. error detected by program flow monitoring, violated invariant or

The byte 3 is the value of E2E\_PXXCheckStatusType Enumeration, representing the result of the verification of the Data in E2E Profile XX,

invoked but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E

according to communication medium, but the CRC or Data or part of Data is incorrect/corrupted. This may be caused by corruption,

according to communication medium, the CRC is correct, but this is the first Data since the receiver's initialization or reinitialization, so the

received according to communication medium, the CRC is correct, but the Counter is identical to the most recent Data received with Status

according to communication medium, the CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that no Data

received according to communication medium, the CRC is correct, the

MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that some Data in the sequence have been probably lost since the last correct/initial reception, but this is within the configured tolerance

- Function E2E\_PXXCheck completed successfully

- Function E2EPW\_Read completed successfully

Wrapper function:

E2E\_E\_INTERR

postcondition)

bits from I

shall be 0. E2E\_E\_OK

E2E\_E\_INPUTERR\_NULL

E2EPW\_Read is a NULL pointer E2E\_E\_INPUTERR\_WRONG

E2EPW\_E\_DESERIALIZATION

E2E\_E\_INPUTERR\_NULL

E2E\_E\_INTERR

postcondition) E2E\_E\_OK

E2E\_PXXCheck is a NULL pointer E2E\_E\_INPUTERR\_WRONG

determined by the Check function. E2EPW\_STATUS\_NONEWDATA

E2EPW\_STATUS\_WRONGCRC

insertion or by addressing faults. E2EPW\_STATUS\_INITIAL

Counter cannot be verified yet. E2EPW\_STATUS\_REPEATED

E2EPW\_STATUS\_OK

\_INITIAL, \_OK, or \_OKSOMELOST.

E2EPW\_STATUS\_OKSOMELOST

E2EPW\_Read is erroneous, e.g. out of range

-PDU are expanded into 16

E2E\_PXXCheck is erroneous, e.g. out of range

checks of Data have been consequently executed.

has been lost since the last correct data reception.

152 of 205 Document ID 428

range.

- AUTOSAR confidential

E2EPW\_STATUS\_WRONGSEQUENCE

-

Counter is incremented by DeltaCounter (1 < DeltaCounter =

-C End

:AUTOSAR\_SWS\_E2ELibrary

- Error: The new data has

Communication Protection Library AUTOSAR CP Release 4.4.0

- At least one pointer parameter of

- An internal error has occurred in E2EPW\_Read

- At least one input parameter of

- extension/expansion error(s)

- At least one pointer parameter of

- An internal error has occurred in E2E\_PXXCheck

- At least one input parameter of

-bit uint, then the top most 4 bits

- Error: the Check function has been

- Error: The data has been received

- Error: The new data has been received

- Error: The new data has been

- OK: The new data has been

- OK: The new data has been received

-to

-End

-

been received according to communication medium, the CRC is

MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that too many

correct, but the Counter Delta is too big (DeltaCounter >

correct/initial reception

means of execution of E2E\_PXXCheck.

**[UC\_E2E\_00268]**⌈ The function E2EPW\_Read2\_<p>\_<o>() shall:

one of the corresponding area in I-PDU. 2. Invoke E2E Library function E2E\_PXXCheck() 3. Do the deserialization check.⌋ (SRS\_E2E\_08528)

<span id="page-152-0"></span>See also [Figure 12-16: E2EPW\\_Read2 activity diagram.](#page-159-0)

*Syntax:* uint8 E2EPW\_ReadInit1\_<p>\_<o>(

Rte\_Instance <instance>

postcondition)

*Parameters (in):* <instance>SW-C instance. This parameter is not used (it is ignored).

uint8 The byte 0 is the status of runtime checks:

E2E\_E\_OK - Function completed successfully

*Description:* The function reinitializes the corresponding data structure after a detected error or

E2E\_E\_INTERR - An internal error has occurred in the function (e.g. error detected by program flow monitoring, violated invariant or

**12.1.7.2.7E2EPW\_ReadInit1\_<p>\_<o>**

)

None

at startup.

*Service name:* E2EPW\_ReadInit1\_<p>\_<o>

**[SWS\_E2E\_00320]** ⌈

*Service ID[hex]:* 0x19

*Parameters (out):* None

*Available via:* E2E.h ⌋ (SRS\_E2E\_08528)

following values:

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* E2E.h ⌋ (SRS\_E2E\_08528)

check for the counter is not finalized yet. *Description:* The function re-checks the data received with corresponding function Read1 by

1. If this communication is inter-ECU and the Data element is not an opaque

uint8 byte array, then serialize the data element into the layout identical to the

Data in the sequence have been probably lost since the last

E2EPW\_STATUS\_SYNC - NOT VALID: The new data has been received after detection of an unexpected behaviour of counter. The data has a correct CRC and a counter within the expected range with respect to the most recent Data received, but the determined continuity

153 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**[SWS\_E2E\_00324]**⌈ The function E2EPW\_ReadInit1\_<p>\_<o> shall initialize the

E2E\_PXXCheckStateType\_<p>\_<o> related to redundant channel 1 with the

154 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

LastValidCounter = 0 MaxDeltaCounter = 0 WaitForFirstData = TRUE NewDataAvailable = FALSE

**12.1.7.2.8E2EPW\_ReadInit2\_<p>\_<o>**

)

None

at startup.

*Service name:* E2EPW\_ReadInit2\_<p>\_<o>

*Syntax:* uint8 E2EPW\_ReadInit2\_<p>\_<o>(

Rte\_Instance <instance>

postcondition)

Status = E2E\_PXXSTATUS\_NONEWDATA

NoNewOrRepeatedDataCounter = 0 SyncCounter = 0.⌋ (SRS\_E2E\_08528)

*Parameters (in):* <instance>SW-C instance. This parameter is not used (it is ignored).

uint8 The byte 0 is the status of runtime checks:

E2E\_E\_OK - Function completed successfully

*Description:* The function reinitializes the corresponding data structure after a detected error or

**[SWS\_E2E\_00325]**⌈ The function E2EPW\_ReadInit2\_<p>\_<o> shall initialize the

E2E\_PXXCheckStateType\_<p>\_<o> related to redundant channel 2 with the

E2E\_E\_INTERR - An internal error has occurred in the function (e.g. error detected by program flow monitoring, violated invariant or

Status = E2E\_PXXSTATUS\_NONEWDATA

NoNewOrRepeatedDataCounter = 0 SyncCounter = 0.⌋ (SRS\_E2E\_08528)

LostData = 0

**[SWS\_E2E\_00321]** ⌈

*Service ID[hex]:* 0x1a

*Parameters (out):* None

*Available via:* E2E.h ⌋ (SRS\_E2E\_08528)

> LastValidCounter = 0 MaxDeltaCounter = 0 WaitForFirstData = TRUE NewDataAvailable = FALSE

LostData = 0

following values:

*Parameters (inout):*

*Return value:*

155 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

<span id="page-154-0"></span>**12.1.8 E2EPW Routines Diagrams**

**12.1.8.1 Sequence Diagrams – Read and Write**

> SWC interface wrapper converts the complex data element into an array which is identical to corresponding signal group mapped to an I-PDU. Bits unused between signals in the signal group in the I-PDU are filled with either 0 or 1. The array has the size of the signal group in the I-PDU. Note that what is outside the signal group (before and after

signal group) is not included.

Invoke CRC Library multiple times to calculate CRC of Data and DataID: crc

update State->Counter

write State->Counter to Data

write CRC to Data

<span id="page-155-0"></span>156 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**Figure 12-12: E2EPW\_Write sequence diagram**

Sender SWC

AppDataEl.speed = 250

AppDataEl.accel = 1

Step S3: SWC interface wrapper calls E2E\_PXXProtect function, passing the data element configuration, state and serialized representation of the data element.

Step S2: Serialize AppDataEl.

Step S5: Write protection information back to data element (CRC, Counter; DataIdNibble, if applicable).

Step S6: E2EPW calls RTE function to send the data element.

Step S7: E2EPW creates the return value and returns.

ret

Step S0: Application writes some values in each primitive element speed and accel of the complex data element AppDataEl. AppDataEl also contains primitive elements crc for CRC and counter for Counter, used for End-to-End Communication

Step S1: SWC invokes E2EPWrite\_ <p>\_<o>(..) instead of RTE\_Write\_ <p>\_<o>(..), using the same parameters.

> Step S8: Return value is returned to SWC. The value is composed of the return values of E2E\_P01Protect (..) and Rte\_Write (..).

Protection.

Sender SWC application Sender SWC RTE E2E Library

Protection Wrapper

E2EPW\_Write\_<p>\_<o>(&AppDataEl)

Interface

Step S4: E2E library executes protection, updates State and

[retE2EProtect is E\_OK]:RTE\_Write\_<p>\_<o>(&AppDataEl)

retE2EProtect and retRteWrite are written to ret

retE2EProtect

Write protection information back to data element.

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

<span id="page-156-0"></span>157 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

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

158 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

return ret

ret = ( (retRteRead) | (retE2ECheck<<8) | (plausibilityChecks<<16) | (State->Status<<24) )

WriteVariable

plausibilityChecks = E2EPW\_E\_DESERIALIZATION

WriteVariable

**12.1.8.2 Activity Diagrams – E2EPW Read, Read1 and Read2**

E2EPW\_Read\_<p>\_<o> (AppDataEl)

WriteVariable

retRteRead = RTE\_E\_OK; plausibilityChecks = E2E\_E\_OK; retE2ECheck = E2E\_E\_OK;

[TRUE] [FALSE]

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

<span id="page-158-1"></span>159 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**Figure 12-15: E2EPW\_Read1 activity diagram**

return ret

ret = ( (retRteRead) | (retE2ECheck<<8) | (plausibilityChecks<<16) | (State1->Status<<24) )

WriteVariable

plausibilityChecks = E2EPW\_E\_DESERIALIZATION

WriteVariable

**Figure 12-14: E2EPW\_Read activity diagram**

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

<span id="page-158-0"></span>E2EPW\_Read1\_<p>\_<o> (AppDataEl)

retRteRead = RTE\_E\_OK; plausibilityChecks = E2E\_E\_OK; retE2ECheck = E2E\_E\_OK;

WriteVariable

[TRUE]

SerializeAppDataEl to IPDU representation Data if AppDataEl is complex data element; else it is a byte array, copy it to Data.

> retE2ECheck = E2E\_PXXCheck (Config2, State2, Data) (::)

160 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

<span id="page-159-0"></span>**Figure 12-16: E2EPW\_Read2 activity diagram**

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

<span id="page-160-0"></span>161 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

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

162 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

<span id="page-161-0"></span>**Figure 12-18: E2EPW\_Write1 activity diagram**

E2EPW\_Write1\_<p>\_<o> (AppDataEl)

retRteWrite = RTE\_E\_OK; retE2EProtect = E2E\_E\_OK; plausibilityChecks = E2E\_E\_OK;

ret = retRteWrite | (retE2EProtect<<8) | (plausibilityChecks<<16)

return ret

WriteVariable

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

> retRteWrite = Rte\_Write\_<p>\_<o> (AppDataEl) (::)

Crc and Counter value in Data equal CRC and Counter value in data element

retE2EProtect == E2E\_E\_OK

<span id="page-162-0"></span>163 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**Figure 12-19: E2EPW\_Write2 activity diagram**

E2EPW\_Write2\_<p>\_<o>

WriteVariable

[TRUE]

retRteWrite = RTE\_E\_OK; retE2EProtect = E2E\_E\_OK; plausibilityChecks = E2E\_E\_OK;

ret = retRteWrite | (retE2EProtect<<8) | (plausibilityChecks<<16)

return ret

WriteVariable

AppDataEl == NULL

plausibilitychecks = E2EPW\_E\_REDUNDANCY

[FALSE]

SerializeAppDataEl to IPDU representation Data if AppDataEl is complex data element; else it is a byte array, copy it to Data.

[FALSE]

retE2EProtect = E2E\_PXXProtect (Config2, State2, Data) (::)

[TRUE]

[TRUE] [FALSE]

(AppDataEl)

plausibilityChecks = E2E\_E\_INPUTERR\_NULL

WriteVariable

164 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

mitigate faults, is written/read by application at each call of

To enable proper memory mapping by the AUTOSAR memmap methodology and to enable the use of init functions, function-static and function-constant variables cannot be used and must be defined on module level. To avoid name clashes, they shall be

1. For functions E2EPW\_Write\_<p>\_<o> and E2EPW\_Read\_<p>\_<o>: with

2. For functions E2EPW\_Write1\_<p>\_<o> and E2EPW\_Read1\_<p>\_<o>: with

3. For functions E2EPW\_Write2\_<p>\_<o> and E2EPW\_Read2\_<p>\_<o>: with

The below code example illustrates the possible implementation of E2E Protection wrapper. The example shows Profile 1, but this is applicable also for Profile 2.

**Note:** The below code is only pseudocode to provide a better understanding of the intention of the functionality and does not claim to be correct or to be a reference

The code example shows the single channel and redundant wrapper. The single

independent from data protection, where the wrapper to protect the data on behalf of

The redundant wrapper requires that it is invoked twice by application, but it has the

a. For each Rte\_Write\* function, there are corresponding E2EPW\_Write1\*

b. For each Rte\_Read\* function, there are corresponding E2EPW\_Read1\*

a. The functions E2EPW\_Write1\* and E2EPW\_Write2\* on the sender side and E2EPW\_Read1\* and E2EPW\_Write2\* are executed one after each

a. All data used by the redundant wrapper, apart from application data

b. The application data element is instantiated by Rte one time only. To

E2EPW\_Write1, E2EPW\_Write2, E2EPW\_Read1, E2EPW\_Read2.

channel wrapper is the simplest way to keep the application logic of SW-C

suffix "\_<p>\_<o>" (e.g. variable\_<p>\_<o> instead of variable)

suffix "1\_<p>\_<o>" (e.g. variable \_<p>\_<o> instead of variable)

suffix "2\_<p>\_<o>" (e.g. variable \_<p>\_<o> instead of variable)

In the code example, the suffix is formatted like this: **\_***<p>***\_***<o>*

This is to emphasize that <p> and <o> are placeholders.

and E2EPW\_Write2\* functions

and E2EPW\_Read2\* functions

element, is redundant

<span id="page-163-0"></span>**12.1.9 Code Example**

The suffixes used shall be:

**Important:**

suffixed.

implementation.

theapplication.

following additional features: 1. Code redundancy:

2. Time diversity:

other. 3. Data redundancy:

165 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

There are no configuration options in AUTOSAR templates to select which wrapper shall be generated. Either redundant or single channel functions should be generated (generating both single channel and redundant wrapper calls for the same SW-Cs would signify generation of dead code). The choice which wrapper is generated may be a global option in the wrapper generator. Alternatively, a wrapper may be able to

On the sender side, the two functions Write1 and Write2 compute (create) the values for the control fields (which are CRC and counter for Profiles 1 and 2). Because two different outputs (one from Write1 and one from Write2) are generated, they are

On the receiver side however, there is no creation of control fields. Instead, they are double-checked (once by Read1 and once by Read2). Therefore, it is checked if both

Read1 and Read2 functions agree on the check results (e.g. if both Read1 and Read2 report that the CRC is correct). This voting is done by comparing byte 2 of return values of Read1 and Read2 (and is executed by application (no by the

**12.1.9.1.1 Sender– E2EPW\_WriteInit, E2EPW\_WriteInit1 and E2EPW\_WriteInit2**

This chapter presents an example implementation of functions

**static const E2E\_P01ConfigType Config\_***<p>***\_***<o>* **=** 

**static E2E\_P01ProtectStateType State\_***<p>***\_***<o>* **=** 

**static uint8 Data\_***<p>***\_***<o>***[***<DataLength / 8>***]***;*

**E2EPW\_WriteInit\_***<p>***\_***<o>***()**,**E2EPW\_WriteInit1\_***<p>***\_***<o>***()**and **E2EPW\_WriteInit2\_***<p>***\_***<o>***()** as well as definition of the module-static configuration and state data structures.*<DataLength / 8>* is the dataLength configuration value divided by 8 (to represent the length in bytes). The example

generated either single-channel or redundant wrapper only.

compared by Write2 before sending them through RTE.

**12.1.9.1 Code Example – Sender SW-C**

configuration values are random, but valid values.

 **12, /\* DataIDNibbleOffset \*/ E2E\_P01\_DATAID\_BOTH, /\* DataIDMode \*/**

 **1, /\* MaxDeltaCounterInit \*/ 3, /\* MaxNoNewOrRepeatedData \*/**

 **2, /\* SyncCounterInit \*/**

**/\* byte array for call of E2Elib \*/**

**{ 8, /\* CounterOffset \*/ 0, /\* CRCOffset \*/ 0x12, /\* DataID \*/**

**64, /\* DataLength \*/**

**{ 0 /\* Counter \*/**

 **};**

 **};**

**Write/Read symmetry**

<span id="page-164-0"></span>wrapper).

166 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**/\* byte array for call of E2Elib – only one is needed for redundant** 

**Std\_ReturnType E2EPW\_WriteInit1\_***<p>***\_***<o>***(Rte\_Instance Instance) {**

**Std\_ReturnType E2EPW\_WriteInit2\_***<p>***\_***<o>***(Rte\_Instance Instance) {**

**Std\_ReturnType E2EPW\_WriteInit\_***<p>***\_***<o>***(Rte\_Instance Instance) {**

**static const E2E\_P01ConfigType Config1\_***<p>***\_***<o>* **=** 

**static E2E\_P01ProtectStateType State1\_***<p>***\_***<o>* **=**

**static const E2E\_P01ConfigType Config2\_***<p>***\_***<o>* **=** 

**static E2E\_P01ProtectStateType State2\_***<p>***\_***<o>* **=**

**static uint8 Data\_***<p>***\_***<o>***[***<DataLength \* 8>***]***;*

 **State\_***<p>***\_***<o>.Counter* **= 0;**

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

**return E2E\_E\_OK;**

For redundant wrapper:

**64, /\* DataLength \*/**

**{ 0 /\* Counter \*/**

**}**

 **};**

 **};**

 **};**

 **};**

**}**

**wrapper \*/**

167 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**AppDataEl->speed = U16\_V\_MAX; /\*16-bit number, 12 bits used \*/ AppDataEl->accel = U8\_G\_EARTH; /\* 8-bit number, 4 bits used \*/**

**}**

**12.1.9.1.2Sender –E2EPW\_Write and E2EPW\_Write1**

*12.1.9.1.2.1 Generation / Initialization*

**static DataType AppDataElVal;**

**static uint8 AppDataEl[8];**

opaque uint8 array (Case B).

Case A (complex data type):

**typedef struct {**

**} DataType;**

Case B (array):

*12.1.9.1.2.2 Step S0*

Case B (array):

Case A (complex data type)

**AppDataEl [3] |= 0xF0;**

**...**

This chapter presents an example implementation of functions **E2EPW\_Write\_<p>\_<o>()** and **E2EPW\_Write1\_<p>\_<o>()**.

application part, but only by the E2E Protection Wrapper.

**static DataType \*AppDataEl = &AppDataElVal;**

The RTE Generator generates an opaque uint8 array.

**AppDataEl [1] = (U8\_G\_EARTH & 0x0F) << 4; AppDataEl [2] = (uint8) (U16\_V\_MAX& 0x00FF); AppDataEl [3] = (uint8) (U16\_V\_MAX) >> 8;**

Step S0: Application writes the values in a complex data type:

Generation/Initialization: RTE generates a complex data element (case A) or an

has additional two data elements crc and counter, which are unused by SW-C

**uint8 crc; /\* additional data el, unused by SW-C \*/ uint8 counter; /\* additional data el, unused by SW-C \*/ uint8 dataIDHighByteNibble; /\* for nibble configuration of** 

 **E2E profile 1 only \*/ uint16 speed; /\* 16-bit, but 12 bits used in I-PDU\*/**

**uint8 accel; /\* 8-bit number, 4 bits used \*/**

The RTE Generator generates the complex data element. The complex data element

168 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**AppDataEl [4] = 0xFF;**

**/\* single channel - Write \*/**

**/\* redundant – Write1 \*/**

Case A (complex data type):

**if (AppDataEl == NULL) {**

**Data\_***<p>***\_***<o>***[0] = 0;**

Step S1: Application calls E2E Protection Wrapper.

The redundant step is identical, apart from "1" suffix:

**uint32 wrapperRet = E2EPW\_Write\_<p>\_<o>(Instance, AppDataEl);**

**uint32 wrapperRet1 = E2EPW\_Write1\_<p>\_<o>(Instance, AppDataEl);**

checks for wrong parameters from SW-C and it creates a data copy:

representation of only one signal group mapped to the I-PDU.

**Std\_ReturnType plausibilityChecks = E2E\_E\_OK;**

**/\* example of possible plausibility checks \*/**

**return (E2E\_E\_INPUTERR\_NULL<< 8);**

**(called unusedBitPattern in system template. \*/**

 **To high nibble of Data[1], next to Counter. \*/ Data\_***<p>***\_***<o>***[1] = (AppDataEl->accel & 0x0F) << 4;**

**Data\_***<p>***\_***<o>***[2] = (AppDataEl->speed & 0x00FF);**

**/\* low nibble of high byte goes to Data[3] \*/**

**/\* in accel, only 4 bits are used, they go** 

**/\* in speed, only 8+4 bits are used. low byte of speed goes to Data[2].\*/**

Step S2: The E2E Wrapper (**E2EPW\_Write\_<p>\_<o>, E2EPW\_Write1\_<p>\_<o>()**)

TheE2E Protection Wrapper (**E2EPW\_Write\_<p>\_<o>, E2EPW\_Write1\_<p>\_<o>()**) serializes the data to the layout identical with the layout of the corresponding signal group in the I-PDU. It fills in unused bits with a predefined pattern, e.g. '1'-s (as defined in unusedBitPattern of ISignalIPdu; To get '1'-s, unusedBitPattern is 0xFF).

Note that there can be several signal groups in an I-PDU, each protected or not with E2E by means of the wrapper. This means that the **Data\_***<p>***\_***<o>* array contains the

**/\* Data has the same layout as serialized signal group in I-PDU. Initialize all bytes of Data[] with the unused bit pattern** 

*12.1.9.1.2.3 Step S1*

<span id="page-167-0"></span>*12.1.9.1.2.4 Step S2*

**...**

**}**

169 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**Data\_***<p>***\_***<o>***[3] = (AppDataEl->speed & 0x0F00) >> 8;**

The above example is illustrated by the figure below:

**Figure 12-20: Mapping of Data elements into I-PDU**

simply casts the data element to the array and copies it:

**Std\_ReturnType plausibilityChecks = E2E\_E\_OK;**

**/\* example of possible plausibility checks \*/**

**return (E2E\_E\_INPUTERR\_NULL<< 8);**

Step S3: E2E Protection Wrapper (**E2EPW\_Write\_***<p>***\_***<o>***,** 

**E2EPW\_Write1\_***<p>***\_***<o>***()**) calls the E2E library to protect the data element.

**Std\_ReturnType retE2EProtect = E2E\_P01Protect(&Config\_***<p>***\_***<o>***,** 

**Std\_ReturnType retE2EProtect = E2E\_P01Protect(&Config1\_***<p>***\_***<o>***,** 

**memcpy(Data\_***<p>***\_***<o>***,AppDataEl, 8);**

**/\* single channel - Write \*/**

**/\* redundant – Write1 \*/**

**&State\_***<p>***\_***<o>***, Data\_***<p>***\_***<o>***);**

**&State1\_***<p>***\_***<o>***, Data\_***<p>***\_***<o>***);**

The redundant step is identical, apart from "1" suffix:

**1s on each unused bit \*/ Data\_***<p>***\_***<o>***[3] |= 0xF0;**

**Data\_***<p>***\_***<o>***[4] = 0xFF;**

 **to 0xFF\*/**

**} DataEl;**

**typedef struct {**

Case B (array):

**if (AppDataEl == NULL) {**

*12.1.9.1.2.5 Step S3*

**...**

**}**

**/\* high nibble of high byte of Data[3] is unused, so it is set with** 

TheE2E Protection Wrapper (**E2EPW\_Write\_<p>\_<o>, E2EPW\_Write1\_<p>\_<o>()**)

accel speed 0xF0 0xFF

**/\* Data[4] is unused but transmitted, so it is explicitly set** 

**Uint8 crc;** /\* additional data el, unused by SW-C \*/ **Uint8 counter;** /\* additional data el, unused by SW-C \*/ **Uint16 speed;** /\* 16-bit, but 12 bits used in I-PDU\*/ **Uint8 accel;** /\* 16-bit, but 12 bits used in I-PDU\*/

170 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**AppDataEl[1] = (AppDataEl[1]&0xF0) | (Data\_***<p>***\_***<o>***[1]&0x0F); /\* Copy** 

accel speed 0xF0 0xFF

<span id="page-169-1"></span>*12.1.9.1.2.6 Step S4*

**Figure 12-21: Step 4**

**1 \*/**

Case B (array):

*12.1.9.1.2.8 Step S6*

**CRC \*/**

<span id="page-169-2"></span>*12.1.9.1.2.7 Step S5*

**typedef struct {**

**} AppDataEl;**

Case A (complex data type):

This is illustrated by the [Figure 12-22:](#page-169-0)

Step S5: E2E executes protection, updates State and AppDataEl.

Data Id Sig1 CRC Counter 0xF 0xFF Sig1

Step S5: The E2E Protection Wrapper (**E2EPW\_Write\_<p>\_<o>,** 

<span id="page-169-0"></span>**Figure 12-22: Copy back of CRC and alive from I-PDU copy to data element**

CRC counter

**AppDataEl[0] = Data\_***<p>***\_***<o>***[0]; /\* Copy CRC from byte 0 \*/**

**E2EPW\_Write1\_<p>\_<o>()**) copies back the control fields to **AppDataEl**.

**AppDataEl->crc = Data\_***<p>***\_***<o>***[0]; /\* Copy CRC from byte 0 \*/**

**Uint8 crc;** /\* additional data el, unused by SW-C \*/ **Uint8 counter;** /\* additional data el, unused by SW-C \*/ **Uint16 speed;** /\* 16-bit, but 12 bits used in I-PDU\*/ **Uint8 accel;** /\* 16-bit, but 12 bits used in I-PDU\*/

**AppDataEl->counter = Data\_***<p>***\_***<o>***[1]&0x0F; /\* Copy counter from byte** 

CRC := CRC8 over (1) Data Id, (2) all serialized signal (including empty areas, excluding CRC byte itself)

171 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

Steps S11-S18 represent the steps of the function **E2EPW\_Write2\_<p>\_<o>().**

Step S10-S19 are only for the redundant scenario. The step S10 is just the repetition

values must be identical to the values written in step S0, otherwise the voting in step S17 will fail. This redundant write is to prevent some faults related to **AppDataEl** (e.g.

of S0 on the same values. The application rewrites the data in AppDataEl. The

Step S6: Single channel Wrapper (**E2EPW\_Write\_<p>\_<o>**) calls RTE function to

**Std\_ReturnType retRteWrite = Rte\_Write\_<p>\_<o>(Instance, AppDataEl);**

Step S8: Caller SW-C checks the return value of the wrapper and handles errors, if

send the data element and returns the extended status to SW-C.

Step S7: The E2E Wrapper creates the return value and returns.

**if(wrapperRet != 0) swc\_error\_handler(wrapperRet);**

**if(wrapperRet1 != 0) swc\_error\_handler(wrapperRet1);**

This chapter presents an example implementation of function

Step S10: Application writes the values in a complex data type.

corruption from outside, random memory fault on that area)

Redundant wrapper (**E2EPW\_Write\_<p>\_<o>**) in step S7 does *not* call

**/\* Single channel – Write\*/**

**Rte\_Write\_<p>\_<o>()** function.

**| (plausibilityChecks<<8));**

**/\* single channel – Write \*/**

**/\* redundant – Write1 \*/**

**12.1.9.1.3Sender - E2EPW\_Write2**

**E2EPW\_Write2\_<p>\_<o>()**.

*12.1.9.1.3.1 Step S10*

*12.1.9.1.3.2 Step S11*

**Std\_ReturnType retRteWrite = E2E\_E\_OK;**

any. This behavior is specific to the application.

**return ((retRteWrite) | (retE2EProtect<<16)**

**/\* Redundant – Write1 \*/**

*12.1.9.1.2.9 Step S7*

*12.1.9.1.2.10 Step S8*

172 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

2. The**AppDataEl** at this stage contains the application data filled in step S10, but the control fields are computed on data filled in Step S0. In case of error (difference) that has not been detected by the sender voter, the receiver

1. The control fields (**crc** and **counter** from **AppDataEl** and from **Data**) are

binary compared by the voter. By this means, the results Write1 and Write2

Step S11: Application calls E2E Protection Wrapper for the second time, this time

The step S13 (of function **E2EPW\_Write2\_<p>\_<o>()**) is 100% identical t[oStep S2\(](#page-167-0)of

Step S3: E2E Protection Wrapper (**E2EPW\_Write2\_***<p>***\_***<o>***()**) calls the E2E library

The step S14 (of function **E2EPW\_Write2\_***<p>***\_***<o>***()**) is 100% identical to [Step S4\(](#page-169-1)of

Contrary to [Step S5,](#page-169-2) there is no copying back of control fields back to **AppDataEl** in

At this stage, the Wrapper (**E2EPW\_Write2\_<p>\_<o>()**) has to its disposition the

b. **crc** and **counter** filled in by **E2EPW\_Write1\_<p>\_<o>()** based on

a. **crc** and **counter** filled in by **E2EPW\_Write2\_<p>\_<o>()**, based on

1. **AppDataEl** containingdata partly from Step S0 and Step S10: a. application data filled in by the SW-C in Step S10

**AppDataEl** filled in in step S0.

**AppDataEl** from Step S10.

There are two safety mechanisms provided:

are voted by the sender

serves as the second voter.

**Std\_ReturnType retE2EProtect = E2E\_P01Protect(Config2\_***<p>***\_***<o>***,** 

**uint32 wrapperRet2 = E2EPW\_Write2\_<p>\_<o>(Instance, AppDataEl);**

**E2EPW\_Write2\_<p>\_<o>()** function.

function **E2EPW\_Write1\_<p>\_<o>()**).

**State2\_***<p>***\_***<o>***, Data\_***<p>***\_***<o>***);**

function **E2EPW\_Write1\_***<p>***\_***<o>***()**).

*12.1.9.1.3.6 Step S15–skipped*

**E2EPW\_Write2\_<p>\_<o>().**

*12.1.9.1.3.7 Steps S16*

2. **Data** containing:

following:

*12.1.9.1.3.3 Step S12*

*12.1.9.1.3.4 Step S13*

*12.1.9.1.3.5 Step S14*

to protect the data element.

**/\* redundant – Write2 \*/**

173 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**E2EPW\_ReadInit2\_***<p>***\_***<o>***()** as well as definition of the module-static configuration

**12.1.9.2.1Receiver - E2EPW\_ReadInit, E2EPW\_ReadInit1 and E2EPW\_ReadInit2**

**E2EPW\_Write2\_<p>\_<o>()**) and handles errors, if any. It also compares the return

Only in case of successful voting, the data (application data from second round and

**if( (AppDataEl->counter != (Data\_port1\_de1[1] & 0x0F)) ||**

**plausibilityChecks = E2EPW\_E\_REDUNDANCY; /\* 0x05 \*/**

**/\* Write data regardless if redundancy error detected ... \*/**

**if( ((AppDataEl[1] & 0x0F) != (Data\_port1\_de1[1] & 0x0F)) ||**

**plausibilityChecks= E2EPW\_E\_REDUNDANCY; /\* 0x05 \*/**

**/\* Write data regardless if redundancy error detected ... \*/**

**retRteWrite = Rte\_Write\_<p>\_<o>(Instance, AppDataEl);**

Step S17: The E2E Wrapper creates the return value and returns.

**return ((retRteWrite) | (retE2EProtect<< 16)**

Step S18: Caller SW-C checks the return value (of function

values of **E2EPW\_Write2\_<p>\_<o>()** against return value of

**12.1.9.2 Code Example – Receiver SW-C**

**if(wrapperRet2 != 0) swc\_error\_handler(wrapperRet2);**

This chapter presents an example implementation of functions **E2EPW\_ReadInit\_***<p>***\_***<o>***()**, **E2EPW\_ReadInit1\_***<p>***\_***<o>***()**and

**| (plausibilityChecks<< 8));**

**(AppDataEl->crc != (Data\_port1\_de1[0] )) )**

**retRteWrite = Rte\_Write\_<p>\_<o>(Instance, AppDataEl);**

**(AppDataEl[0] != (Data\_port1\_de1[0] )) )**

control fields from first round) is transmitted through RTE.

**Std\_ReturnType retRteWrite = E2E\_E\_OK;**

**Std\_ReturnType retRteWrite = E2E\_E\_OK;**

Case A (structure):

Case B (array):

*12.1.9.1.3.8 Step S17*

*12.1.9.1.3.9 Step S18*

**E2EPW\_Write1\_<p>\_<o>()** .

174 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

and state data structures.*<DataLength / 8>* is the dataLength configuration value divided by 8 (to represent the length in bytes). The example configuration values are

**static const E2E\_P01ConfigType Config\_***<p>***\_***<o>* **=** 

random, but valid values.

 **};**

 **};**

**{ 8, /\* CounterOffset \*/ 0, /\* CRCOffset \*/ 0x12, /\* DataID \*/**

 **64, /\* DataLength \*/ 1, /\* MaxDeltaCounterInit \*/**

**{ 0, /\* LastValidCounter \*/ 0, /\* MaxDeltaCounter \*/ TRUE, /\* WaitForFirstData \*/ FALSE, /\* NewDataAvailable \*/**

**0, /\* LostData \*/**

**0, /\* SyncCounter \*/**

**State\_***<p>***\_***<o>***.LostData = 0;**

**{ 8, /\* CounterOffset \*/ 0, /\* CRCOffset \*/ 0x12, /\* DataID \*/**

 **64, /\* DataLength \*/ 1, /\* MaxDeltaCounterInit \*/**

 **12, /\* DataIDNibbleOffset \*/ E2E\_P01\_DATAID\_BOTH, /\* DataIDMode \*/**

 **2, /\* SyncCounterInit \*/**

 **3, /\* MaxNoNewOrRepeatedData \*/**

**return E2E\_E\_OK;**

For redundant wrapper:

**}**

 **};**

**State\_***<p>***\_***<o>***.SyncCounter = 0;**

 **12, /\* DataIDNibbleOffset \*/ E2E\_P01\_DATAID\_BOTH, /\* DataIDMode \*/**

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

 **State\_***<p>***\_***<o>***.NoNewOrRepeatedDataCounter = 0;**

**Std\_ReturnType E2EPW\_ReadInit\_***<p>***\_***<o>***(Rte\_Instance Instance) {**

175 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**Std\_ReturnType E2EPW\_ReadInit1\_***<p>***\_***<o>***(Rte\_Instance Instance) {**

**Std\_ReturnType E2EPW\_ReadInit2\_***<p>***\_***<o>***(Rte\_Instance Instance) {**

**static const E2E\_P01ConfigType Config2\_***<p>***\_***<o>* **=** 

 **{ 8, /\* CounterOffset \*/ 0, /\* CRCOffset \*/ 0x12, /\* DataID \*/**

 **64, /\* DataLength \*/ 1, /\* MaxDeltaCounterInit \*/**

**{ 0, /\* LastValidCounter \*/ 0, /\* MaxDeltaCounter \*/ TRUE, /\* WaitForFirstData \*/ FALSE, /\* NewDataAvailable \*/**

**0, /\* LostData \*/**

**0, /\* LostData \*/**

**0, /\* SyncCounter \*/**

**0, /\* SyncCounter \*/**

**{ 0, /\* LastValidCounter \*/ 0,/\* MaxDeltaCounter \*/**

**TRUE, /\* WaitForFirstData \*/ FALSE, /\* NewDataAvailable \*/**

 **};**

 **};**

 **};**

 **12, /\* DataIDNibbleOffset \*/ E2E\_P01\_DATAID\_BOTH, /\* DataIDMode \*/**

 **2, /\* SyncCounterInit \*/**

 **3, /\* MaxNoNewOrRepeatedData \*/**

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

**return E2E\_E\_OK;**

**}**

 **0 /\* NoNewOrRepeatedDataCounter \*/**

**static uint8 Data\_<p>\_<o>[<DataLength \* 8>];**

 **State1\_***<p>***\_***<o>***.Status = E2E\_P01STATUS\_NONEWDATA;**

 **State1\_***<p>***\_***<o>***.NoNewOrRepeatedDataCounter = 0;**

176 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**State2\_***<p>***\_***<o>***.LostData = 0;**

 **return E2E\_E\_OK;**

**}**

**State2\_***<p>***\_***<o>***.SyncCounter = 0;**

*12.1.9.2.2.1 Generation / Initialization*

opaque uit8 array (Case B).

Case A (complex data type):

**typedef struct {**

**} DataType;**

**static DataType AppDataElVal;**

**static uint8 AppDataEl[8];**

**/\* single channel – Read \*/**

**/\* redundant – Read1 \*/**

**static DataType \*AppDataEl = &AppDataElVal;**

The RTE Generator generates an opaque uint8 array.

Step R1: Application calls E2E Protection Wrapper to get the data.

**uint32 wrapperRet = E2EPW\_Read\_<p>\_<o>(Instance, AppDataEl);**

**uint32 wrapperRet1 = E2EPW\_Read1\_<p>\_<o>(Instance, AppDataEl);**

**...**

Case B (array):

*12.1.9.2.2.2 Step R1*

 **State2\_***<p>***\_***<o>***.Status = E2E\_P01STATUS\_NONEWDATA;**

This chapter presents an example implementation of functions

element is the same on the sender and on the receiver SW-C.

Generation/Initialization: RTE generates a complex data element (case A) or an

The RTE Generator generates the complex data element for the receiver. The complex data element has additional two data elements crc and counter, which are unused by SW-C application part, but only by the E2E Protection Wrapper. The data

 **E2E profile 1 only \*/**

**uint8 crc; /\* additional data el, unused by SW-C \*/ uint8 counter; /\* additional data el, unused by SW-C \*/ uint8 dataIDHighByteNibble; /\* for nibble configuration of** 

**uint16 speed; /\* 16-bit, but 12 bits used in I-PDU\*/ uint8 accel; /\* 16-bit, but 12 bits used in I-PDU\*/**

 **State2\_***<p>***\_***<o>***.NoNewOrRepeatedDataCounter = 0;**

**12.1.9.2.2Receiver - E2EPW\_Read and E2EPW\_Read1**

**E2EPW\_Read\_<p>\_<o>()** and **E2EPW\_Read1\_<p>\_<o>()**.

177 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

Step R2: Wrapper (**E2EPW\_Read\_<p>\_<o>, E2EPW\_Read1\_<p>\_<o>()**) checks the parameters and then calls RTE function**Rte\_Read** to receive the data element.

**Std\_ReturnType plausibilityChecks = E2E\_E\_OK, retRteRead;**

**retRteRead = Rte\_Read\_<p>\_<o>(Instance, AppDataEl);**

Step R3: NewDataAvailable is set if **Rte\_Read\_***<p>***\_***<o>***()** returned without error.

**State\_***<p>***\_***<o>***.NewDataAvailable = (retRteRead == RTE\_E\_OK) ? TRUE :** 

**State1\_***<p>***\_***<o>***.NewDataAvailable = (retRteRead == RTE\_E\_OK) ? TRUE :** 

Step R4:the E2E Protection Wrapper serializes the data to the layout identical with the one of the corresponding I-PDU. The E2E Protection wrapper needs to do the serialization (I-PDU from the received data), so that E2E Library can compute and

**/\* For storing the same layout as the one of I-PDU \*/**

**they go To high nibble of Data[1], next to Counter. \*/**

**Data\_***<p>***\_***<o>***[1] = (AppDataEl->accel &0x0F) << 4;**

**Data\_***<p>***\_***<o>***[2] = (AppDataEl->speed & 0x00FF);**

**/\* low nibble of high byte goes to Data[3] \*/**

**Data\_***<p>***\_***<o>***[3] = (AppDataEl->speed & 0x0F00) >> 8;**

**/\* example of possible plausibility checks \*/**

**return (E2E\_E\_INPUTERR\_NULL);**

*12.1.9.2.2.3 Step R2*

*12.1.9.2.2.4 Step R3*

Redundant wrapper: **/\* redundant \*/**

<span id="page-176-0"></span>*12.1.9.2.2.5 Step R4*

Case A (complex data type):

**/\* in accel, only 4 bits are used,**

**/\* in speed, only 8+4 bits are used. low byte of speed goes to Data[2].\*/**

**Data\_***<p>***\_***<o>***[0] = 0;**

check the CRC.

**/\* single channel \*/**

**if (AppDataEl == NULL) {**

**...**

**}**

**FALSE;**

**FALSE;**

178 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

Step R7: the E2E Protection Wrapper checks if the deserialization is done correctly

CRC := CRC8 over (1) Data Id, (2) all serialized signal (including empty areas, excluding CRC byte itself)

The E2E Protection Wrapper verifies that the bit extensions done by COM are done correctly. This step is needed, because unused most significant bits of primitive data

unused bits shall have a specified value (e.g. they shall be 0 for unsigned numbers). Note that the unused most significant bits of signals are not related to unused bits

elements are simply cut out (not placed in I-PDUs). On the receiver side, these

**/\* high nibble of high byte of Data[3] is unused, so it is set with** 

**/\* Data[4] is unused but transmitted, so it is explicitly set** 

simply casts the data element to the array and copies it:

**/\* Copy from AppDataEl to Data \*/ memcpy(Data\_***<p>***\_***<o>***, AppDataEl, 8);**

**/\* single channel - Read \*/**

**/\* redundant – Read1 \*/**

<span id="page-177-1"></span>*12.1.9.2.2.7 Step R7*

Case A (complex data type):

between signals in I-PDUs.

**&State\_***<p>***\_***<o>***, Data\_***<p>***\_***<o>***);**

**&State1\_***<p>***\_***<o>***, Data\_***<p>***\_***<o>***);**

The redundant step is identical, apart from "1" suffix:

Step R6: E2E computes CRC, and executes the checks.

Data Id Sig1 CRC Counter 0xF 0xFF Sig1

The E2E Protection Wrapper (**E2EPW\_Read\_<p>\_<o>, E2EPW\_Read1\_<p>\_<o>()**)

Step R5: E2E Protection Wrapper calls the E2E library to check the data element.

**Std\_ReturnType retE2ECheck = E2E\_P01Check(&Config\_***<p>***\_***<o>***,** 

**Std\_ReturnType retE2ECheck = E2E\_P01Check(&Config1\_***<p>***\_***<o>***,** 

**1s on each unused bit \*/ Data\_***<p>***\_***<o>***[3] |= 0xF0;**

**Data\_***<p>***\_***<o>***[4] = 0xFF;**

 **to 0xFF\*/**

*12.1.9.2.2.6 Step R5*

Case B:

<span id="page-177-0"></span>Step R6

179 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**(plausibilityChecks<<8) | (uint32)(State\_***<p>***\_***<o>***.Status)<<24 );**

**(plausibilityChecks<<8) | (uint32)(State1\_***<p>***\_***<o>***.Status)<<24** 

Step R9: Caller SW-C checks the return value and handles errors, if any. This behavior is specific to the application. Then it copies the data from **AppDataEl**to

 **(((wrapperRet>>24)&0xFF != E2EPW\_STATUS\_OKSOMELOST) &&**

 **((wrapperRet>>24)&0xFF != E2EPW\_STATUS\_OK))** 

Note that the caller may accept some errors on byte 3 (e.g. it may accept if byte 3

**/\* in accel, only 4 bits are used, they go To high nibble of Data[1], next to Counter.**

**plausibilityChecks = E2EPW\_E\_DESERIALIZATION;**

Not present, as there is no bit extension done by COM

Step R8: The E2E wrapper returns to the application.

**return ( (retRteRead) | (retE2ECheck<<16) |** 

**return ( (retRteRead) | (retE2ECheck<<16) |** 

The redundant step is identical, apart from "1" suffix:

equals to E2E\_PXXSTATUS\_OKSOMELOST).

**if( ((wrapperRet )&0xFF != 0) || ((wrapperRet>>8 )&0xFF != 0) || ((wrapperRet>>16)&0xFF != 0) ||** 

**plausibilityChecks = E2EPW\_E\_DESERIALIZATION;**

**if( (AppDataEl->accel & 0xF0) != 0)**

**/\* in speed, only 8+4 bits are used.**

**if( (AppDataEl->accel & 0xF000) != 0)**

 **Topmost 4 bits shall be 0 \*/**

**plausibilityChecks = E2E\_E\_OK;**

**\*/**

Case B (array):

*12.1.9.2.2.8 Step R8*

**/\* redundant \*/**

*12.1.9.2.2.9 Step R9*

application buffer and consumes it.

**swc\_error\_handler(wrapperRet);**

Case A (complex data type): **/\* single channel \*/**

**);**

**) {**

**}**

**/\* single channel \*/**

180 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**targetSpeed = AppDataEl->speed; targetAccel = AppDataEl->accel;**

**swc\_error\_handler(wrapperRet1);**

**targetSpeed1 = AppDataEl->speed; targetAccel1 = AppDataEl->accel;**

**swc\_error\_handler(wrapperRet);**

**swc\_error\_handler(wrapperRet1);**

**12.1.9.2.3Receiver - E2EPW\_Read2**

*12.1.9.2.3.1 Step R10 – skipped*

**E2EPW\_Read2\_<p>\_<o>()**.

**if( ((wrapperRet )&0xFF != 0) || ((wrapperRet>>8 )&0xFF != 0) || ((wrapperRet>>16)&0xFF != 0) ||** 

**uint8 targetAccel = AppDataEl[1] >> 4;**

**if( ((wrapperRet1 )&0xFF != 0) || ((wrapperRet1>>8 )&0xFF != 0) || ((wrapperRet1>>16)&0xFF != 0) ||** 

**uint8 targetAccel1 = AppDataEl[1] >> 4;**

**if( ((wrapperRet1 )&0xFF != 0) || ((wrapperRet1>>8 )&0xFF != 0) || ((wrapperRet1>>16)&0xFF != 0) ||** 

 **(((wrapperRet1>>24)&0xFF != E2EPW\_STATUS\_OKSOMELOST) &&**

 **(((wrapperRet>>24)&0xFF != E2EPW\_STATUS\_OKSOMELOST) &&**

**uint16 targetSpeed = (AppDataEl[2]) | (AppDataEl[3]<<8&0x0F);**

 **(((wrapperRet1>>24)&0xFF != E2EPW\_STATUS\_OKSOMELOST) &&**

**uint16 targetSpeed1 = (AppDataEl[2]) | (AppDataEl[3]<<8&0x0F);**

 **((wrapperRet1>>24)&0xFF != E2EPW\_STATUS\_OK))** 

**if(wrapperRet1 != 0) swc\_error\_handler(wrapperRet1);**

This chapter presents an example implementation of function

 **((wrapperRet>>24)&0xFF != E2EPW\_STATUS\_OK))** 

 **((wrapperRet1>>24)&0xFF != E2EPW\_STATUS\_OK))** 

**/\* redundant \*/**

Case B (array):

**/\* redundant \*/**

**/\* single channel \*/**

**) {**

**) {**

**) {**

**}**

**}**

**}**

181 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

Value unused to numbering consistency.

*12.1.9.2.3.3 Step R12 – partially skipped*

There is only checking for parameters:

**if (AppDataEl == NULL) {**

*12.1.9.2.3.4 Steps R13*

*12.1.9.2.3.5 Steps R14*

*12.1.9.2.3.6 Step R15*

*12.1.9.2.3.7 Step R16*

*12.1.9.2.3.8 Step R17*

*12.1.9.2.3.9 Step R18*

function **E2EPW\_Read1\_<p>\_<o>()**).

**State2\_***<p>***\_***<o>***, Data\_***<p>***\_***<o>***);**

function **E2EPW\_Read1\_<p>\_<o>()**).

[R7\(](#page-177-1)of function **E2EPW\_Read1\_<p>\_<o>()**).

Step R8: The E2E wrapper returns to the application.

Step R11: Application calls the wrapper again.

**/\* example of possible plausibility checks \*/**

Step R13: contrary to R3, NewDataAvailable is always set.

**/\* set always to true, because Rte\_Read is not invoked. \*/**

**return (E2E\_E\_INPUTERR\_NULL);**

**State2\_***<p>***\_***<o>***.NewDataAvailable = TRUE;**

**uint32 wrapperRet2 = E2EPW\_Read2\_<p>\_<o>(Instance, AppDataEl);**

Contrary to step R2 RTE is not read. Both read steps use the same data from RTE.

**Std\_ReturnType plausibilityChecks = E2E\_E\_OK, retRteRead = E2E\_E\_OK;**

Thestep R14 (of function **E2EPW\_Read2\_<p>\_<o>()**) is 100% identical t[oStep](#page-176-0) R4 (of

Step R15: E2E Protection Wrapper calls the E2E library to check the data element.

The step R16 (of function **E2EPW\_Read2\_<p>\_<o>()**) is 100% identical t[oStep R6](#page-177-0) (of

The step R17 (of function **E2EPW\_Read2\_<p>\_<o>()**) are 100% identical to [Step](#page-177-1) 

**Std\_ReturnType retE2ECheck = E2E\_P01Check(Config2\_***<p>***\_***<o>***,** 

*12.1.9.2.3.2 Step R11*

**...**

**}**

182 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

 **In particular, byte2 of ret1 and ret2 shall be identical. If not,**

**return ( (retRteRead) | (retE2ECheck<<16) |** 

(from Read1 and from Read2) and consumes them.

**/\* check if E2EPW\_Read2 was successful \*/**

 **of data between Read1 and Read2 \*/**

**/\* copy values from data element \*/**

**uint8 targetAccel2 = AppDataEl[1] >> 4;**

**/\* check if E2EPW\_Read2 was successful \*/**

 **of data between Read1 and Read2 \*/**

**if(wrapperRet2 != 0) swc\_error\_handler(wrapperRet2);** 

**/\* Check if both Read1 and Read2 report the same status.**

 **then it means that there is a disagreement on evaluation** 

**if(wrapperRet2 != wrapperRet1) swc\_error\_handlerR(wrapperRet1,** 

**if(wrapperRet2 != 0) swc\_error\_handler(wrapperRet2);** 

**/\* Check if both Read1 and Read2 report the same status.**

 **then it means that there is a disagreement on evaluation** 

**if(wrapperRet2 != wrapperRet1) swc\_error\_handlerR(wrapperRet1,** 

**/\* check for corruption of AppDataEl after CRC has been checked \*/ if(targetSpeed2 != targetSpeed1) swc\_error\_handlerR(wrapperRet1,** 

**if(targetAccel2 != targetAccel1) swc\_error\_handlerR(wrapperRet1,** 

**uint16 targetSpeed2 = (AppDataEl[2]) | (AppDataEl[3]<<8 & 0x0F);**

**/\* consume targetSpeed1/targetSpeed2 and targetAccel1/targetAccel2\*/**

**/\* copy values from data element \*/ uint16 targetSpeed2 = AppDataEl->speed; uint8 targetAccel2 = AppDataEl->accel;**

**);**

*12.1.9.2.3.10 Step R19*

**wrapperRet2);**

**wrapperRet2);**

**wrapperRet2);**

Case B (array):

**wrapperRet2);**

Case A (complex data type):

**(plausibilityChecks<<8) | (uint32)(State2\_***<p>***\_***<o>***.Status)<<24** 

Step R19: Application reads the values from the complex data type, compares them

 **In particular, byte2 of ret1 and ret2 shall be identical. If not,**

183 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**/\* check for corruption of AppDataEl after CRC has been checked \*/ if(targetSpeed2 != targetSpeed1) swc\_error\_handlerR(wrapperRet1,** 

**if(targetAccel2 != targetAccel1) swc\_error\_handlerR(wrapperRet1,** 

In this approach, the E2E communication protection protects the data exchange between COM modules. The protection is done at the level of COM's signal groups,

This solution works with all communication models, multiplicities offered by RTE for

The callout invokes the E2E Library,once for each E2E-protected signal group ina

For each I-PDU, there is a separate callout function. Each I-PDU callout function "knows" if and how each signal group of the I-PDU needs to be protected/checked. This means that the callout invokes the E2E Library functions with appropriate

settings and state parameters. The E2E Library does now "know" signal groups and their settings – entire information is passed as function parameters to E2E library

On both receiver and sender side, if a callout returns TRUE, then COM continues. If a COM E2E Callout returns FALSE, then COM stops to process the given I-PDU (in this cycle). The COM E2E Callout returns FALSE if and only if there is an internal

The sender callout always TRUE if there are no runtime errors detected (e.g. wrong parameter), otherwise FALSE. The receiver callout receiver returns TRUE if there are

The diagram below summarizes the COM E2E Callout solution on the sender side. The SW-C is completely not impacted, and only additional activities in COM is invocation of the generated callout (step 6). If the return value from the callout is TRUE, then the IpduData modified by E2E Library is then transmitted by PDU router.

error, e.g. program flow error, data corruption error in E2E Lib.

no runtime errors detected and the result of the check is either E2E\_P02STATUS\_OK or E2E\_P02STATUS\_OKSOMELOST.

If false, then COM stops further processing of this I-PDU in this cycle.

This solution can be used in the systems where the integrity of operation of COM and

<span id="page-182-0"></span>**/\* consume targetSpeed1/targetSpeed2 and targetAccel1/targetAccel2\*/**

**wrapperRet2);**

**wrapperRet2);**

**12.2COM E2E Callouts**

inter-ECU communication.

**12.2.1 Functional overview**

given I-PDU.

functions.

<span id="page-182-1"></span>RTE is provided.

which are protected and checked by E2E Library.

1. Produce safe data elements

2. Invoke RTE - RTE\_\*\_<p>\_<o>() to transmit the data element

5. Serialize signals on I-PDU

11. If (ret = TRUE) deliver SduData; else no

action

11. Consume safe data element

10. Invoke RTE - RTE\_\*\_<p>\_<o>() to get the data element

7. Deserialize I-PDU to signals

1. Received I-PDU

9. Map signals to Data Elements

8. COM Signals

**PDU Router**

3. Map Data Elements to signals

4. COM Signals

**PDU Router**

184 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

The diagram below summarizes the COM E2E Callout solution. The very important step is that the E2E Library overwrites CRC byte in the signal group by the check status bits (E2E\_PXXCheckStateType). Then, this overwritten CRC byte is converted

**AUTOSAR Runtime Environment (RTE)**

**Communication Services**

**COM E2E Callouts**

6. IPDU\_E2EProtect\_<IPDU ID>( TxPduId, IPduInfo)

**AUTOSAR Runtime Environment (RTE)**

**Communication Services**

2. IPDU\_E2ECheck\_<IPDU ID>(RxPduId,

6. ret: TRUE if no error; updated SduData

IPduInfo)

**COM E2E Callouts**

**COM**

**OS-Application 2** SW-C 2

10. ret: TRUE if no error else FALSE; updated SduData

**COM**

**OS-Application 1** SW-C 1

by COM to signals and then by RTE to data elements. As a result, the SW-C receives in the CRC data element the E2E check bits, and not the CRC value.

**Figure 12-23: Callout – overall flow – P-port**

8. Execute E2E Library, write control fields (e.g. CRC, Counter) in SduData

**Libraries**

7. E2E\_PXXProtect(&Config, &State, IPduInfo->SduDataPtr)

9. Updated parameters State and SduData

E2E Lib

**Figure 12-24: Callout – overall flow – R-port**

**Libraries**

3. E2E\_PXXCheck(&Config, &State, IPduInfo->SduDataPtr)

5. Updated parameters State and SduData

E2E Lib

**Sending/Calling**

4. Execute E2E Library, check control fields, write the check results E2E\_PXXCheckStateType in SduData at the location of CRC

> «module» Rte

SWC

Data elements to transmit

185 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

following: IPDU\_E2EProtect\_<IPDU ID>(PduIdType TxPduId, PduInfoType\*

According to COM SWS, the callouts shall conform to the following syntax: boolean <IPDU\_CalloutName> (PduIdType TxPduId, const PduInfoType\*

**[UC\_E2E\_00250]**⌈ The transmission callout for usage with E2E shall be the

On the sender COM side, when the I-PDU has been built from signals and the

the callout returns, COM invokes the PDU Router to transmit the data (fuction

The callout function is generated to protect the signal groups of one I-PDU and simply invokes the E2E Library(once per each E2E-protected signal group) with the correct hard-coded settings. The hard-coded settings have been generated from the

When the callout returns TRUE, COM invokes PduR\_ComTransmit(), to route the I-

Signals to transmit

Create I-PDU\_21 out of signals, do necessary conversions e.g.

«module» E2E

[One time at startup]:Hardcoded initialization of config and state

Execute protection algorithms

E2E\_P01Protect(&Settings, &State, IPduInfo->SduDataPtr)

structures

Updated SduData

COM Callout IPDU\_E2EProtect\_21

IPDU\_E2EProtect\_21(TxPduId,

endiannes

Updated SduData

IPduInfo)

PduR\_ComTransmit).

PDU through the network.

PduR\_ComTransmit( )

PduInfoPtr)

PduInfoPtr).

**Figure 12-25: Callout – sequence – sending**

«module» PduR

settings described in the previous section.

«module» Com

conversions (e.g. Endianness) have taken place, and the I-PDU is ready, then COM calls a callout function. There is a separate callout for each I-PDU (if defined). Once

> «module» Rte

ret = ((State.Status == E2E\_P01STATUS\_OK) || (State.Status == E2E\_P01STATUS\_OK))

Execute check algorithms

SWC

Received data elements

186 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

For example, the callout to protect the signal groups inan I-PDU with handle 21 shall

Create signals out of I-PDU 21, do necessary conversions e.g. endiannes

[ret == FALSE]:exit processing of I-PDU

Received signals

**[UC\_E2E\_00251]**⌈ The reception callout for usage with E2E shall be the following: IPDU\_E2ECheck\_<IPDU ID>(PduIdType RxPduId, PduInfoType\* PduInfoPtr).

Updated State

For example, the callout to protect the I-PDU with handle 21 shall have the name

On the receiver COM side, when the I-PDU is available at PDU Router, PDU Router invokes COM's function COM\_RxIndication(). COM then calls the generated I-PDU callout (if configured for the given I-PDU). The callout, generated specifically for that I-PDU, calls the E2E Library with specific parameters (once for each E2E-protected signal group). The E2E Library executes the checks and stores the check results in

Once E2E Library check function returns, the callout copies the status into the CRC

E2E\_P01Check(&Settings, &State, IPduInfo->SduDataPtr)

State.NewDataAvailable = TRUE

structures

«module» E2E

[One time at startup]:Hardcoded initialization of config/state

byte, so that it can be analyzed, if needed, by receiver SW-C.

IPDU\_E2ECheck\_21(RxPduId,

ret

have the name IPDU\_E2ECheck\_21().⌋ (SRS\_E2E\_08528)

**Figure 12-26: Callout - sequence - reception**

IPduInfo)

COM Callout IPDU\_E2ECheck\_21

IPDU\_E2EProtect\_21().⌋ (SRS\_E2E\_08528)

«module» Com

**Reception**

the status.

«module» PduR

COM\_RxIndication( )

187 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**[UC\_E2E\_00270]**⌈ The COM E2E callout shall be generated for the I-PDU for which

Note: Different releases of AUTOSAR have different names for COM classes. The text description below is generalized to fit to different releases, but the diagrams are

slightly different (main differences are different names of classes and objects).

The information how each signal group needs to be protected (e.g. which E2E Profile, which offset) is defined in System Template [\[12\],](#page-11-5) Software Component Template [\[11\]](#page-11-6) and ECU configuration [\[13\].](#page-11-7) This configuration information is used to

By means of the settings defined by AUTOSAR templates, it is possible to generate

<span id="page-186-0"></span>**12.2.2 Methodology**

generate the callout functions.

the COM callouts for invoking the E2E Library.

1. Definition of I-PDUs (system template)

The settings include information like CRC offset.

corresponding EndToEndProtection.

code).

several times).

The configuration is done in the following configuration areas:

4. Definition of I-PDU details (ECU configuration)

The four above steps are described in more details below.

2. Definition of E2E settings (software component template)

3. Association of I-PDUs to E2E protection settings (system template).

First, according to System Template, the I-PDUs exchanged by COM are defined.

Secondly, according to Software Component Template, for each signal group to be protected, the classes EndToEndProtection and EndToEndDescription are defined.

Thirdly, according to System Template, each I-PDU to be protected is associated to a

Fourth, after the extraction of ECU configuration, according to ECU configuration, the I-PDU handles (numerical I-PDU identifers) and callout functions are defined. COM requires that there is a separate callout function for each I-PDU (separate piece of

Allconfiguration options needed to generate the COM callouts automatically is available in AUTOSAR methodology. For each I-PDU to be protected/checked, a separate callout routine shall be genrated, which invokes E2E Library (once or

the corresponding EndToEnd\* metaclasses are defined.⌋ (SRS\_E2E\_08528)

**[UC\_E2E\_00290]**⌈ If the E2EProtection is done via COM Callouts then the

EndToEndProtectionISignalIPdu shall be defined.⌋ (SRS\_E2E\_08528)

EndToEndDescription

+ category: NameToken

+ counterOffset: PositiveInteger [0..1] + crcOffset: PositiveInteger [0..1] + dataId: PositiveInteger [0..\*] {ordered} + dataIdMode: PositiveInteger [0..1] + dataIdNibbleOffset: PositiveInteger [0..1] + dataLength: PositiveInteger [0..1] + maxDeltaCounterInit: PositiveInteger [0..1] + maxNoNewOrRepeatedData: PositiveInteger [0..1]

+ syncCounterInit: PositiveInteger [0..1]

188 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

3. EndToEndProtectionISignalIPdu: association of one E2E protection to a one I-

*FibexElement*

*Identifiable*

ISignalGroup

**Figure 12-27: Release R4.0.1 and newer: COM Callouts Configuration (hardcopy from** 

Note that in R3.2 (contrary to >=R4.0), the ISignalIPdu is called "SignalIPdu" and it

2. ISignalToIPduMapping: describes the mapping of signals to I-PDUs,

a. ISignalIPdu.unusedBitPattern: bits that are not used in an I-PDU,

a. ISignalToIPduMapping.startPosition: offset in bits of a signal in the I-

+iSignalGroup 0..1

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

«atpSplitable»

+endToEndProfile

1

*ARElement*

*Identifiable*

«atpVariation,atpSplitable»

EndToEndProtectionISignalIPdu

*IPdu*

+iSignalIPdu <sup>1</sup> +iSignalGroup <sup>1</sup>

ISignalToIPduMapping

+ packingByteOrder: ByteOrderEnum [0..1]

+ transferProperty: TransferPropertyEnum [0..1] + updateIndicationBitPosition: Integer [0..1]

inherits the unusedBitPattern attribute from IPdu.

1. ISignalIPdu (represents an I-PDU)

PDU and to one signal group,

+ startPosition: Integer [0..1]

«atpVariation»

+iSignalToPduMapping 0..\*

**DOC\_PduEndToEndProtection)**

The important settings are:

PDU,

EndToEndProtectionSet

EndToEndProtection

«atpVariation,atpSplitable»

+ dataOffset: Integer

+endToEndProtectionISignalIPdu 0..\*

+endToEndProtection 0..\*

ISignalIPdu + unusedBitPattern: Integer

a. EndToEndProtectionISignalIPdu.dataOffset: offset in bits of the signal

ISignalIPdu.unusedBitPattern is not used by E2E COM callouts, because they are

Note that the code examples for the COM E2E callouts are for the case when there is one signal group in the I-PDU. In general, it is possible to have N signal groups in an I-PDU and M signal groups protected by E2E, where 0<= M <= N. In such a case, the

**FUNC(boolean, COM\_APPL\_CODE) IPDU\_E2EProtect\_21 (PduIdType RxPduId, CONSTP2VAR (PduInfoType, AUTOMATIC, COM\_VAR\_NOINIT) PduInfoPtr){**

**/\* At first run, instantiate the structures and set the init** 

callout invokes E2E Library functions M times (for each of the protected signal

<span id="page-188-0"></span>set by COM and E2E COM callouts operate on the same buffers.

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

 **IPduInfo->SduDataPtr); /\* return TRUE if no error in protect function \*/**

group in the I-PDU.

**12.2.3 Code Example**

**Values\*/**

**& Sta\_Write\_21,**

**}**

**Receiver**

**values\*/**

**At COM \*/**

**IPduInfo->SduDataPtr);**

**if(ret == E2E\_OK &&**

**Within counter tolerance \*/**

**return (ret != 0);**

group). **Transmitter**

189 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

 **Sta\_Read\_21.Status == E2E\_P02STATUS\_OKSOMELOST) ) {**

**12.3Provision of the Protection Wrapper Interface on a ECU with** 

In case an ECU can provide a safe hardware, COM Layer and RTE, it is possible to integrate SWCs which require the E2E Protection Wrapper interfaces by using a direct mapping of E2E Wrapper interfaces to RTE interfaces and perform the E2E protection according to the "COM Callout" approach. By this approach compatibility between the two solutions "E2E Protection Wrapper" and "COM Callout" is achieved. This implies that the CRC and Ctr fields are not yet filled on RTE level in Tx direction. For Rx direction the CRC and Ctr on RTE level are already evaluated by COM and filled with status information and thus do not contain the PDU checksum and counter

In this scenario, the RTE is considered safety-related. COM is QM. The RTE does the serialization of data elements into one dynamic-size signal, then RTE calls E2E to protect it. Then, RTE provides this E2E-protected dynamic-size signal to COM.

This solution is out-of-box, which means that AUTOSAR needs to be configured, but

**12.4Protection at RTE level through E2E Transformer**

there is no need of integrator code for the E2E invocation.

principles are provided in this chapter.independently.

This scenario is specified in details in SWS E2E Transformer.

**return TRUE;**

**return FALSE;**

**COM Callout solution**

**}**

**}**

<span id="page-189-1"></span>anymore.

<span id="page-189-0"></span>**}**

**else {**

190 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

191 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

Consider a network with one or more nodes as sender (messages A to F) and one node as the intended receiver of the safety relevant message (message B). The messages are configured to use the DataIDList as shown i[nFigure 13-1](#page-191-0) and [Figure](#page-191-1) 

<span id="page-190-0"></span>**13 Usage and generation of DataIDLists for E2E profile 2**

increasing the number of messages for which detection of masquerading is possible. The DataID is used when calculating the CRC checksum of a message, whereas the DataID is not part of the transmitted message itself, i.e. the message received by the

An appropriate selection of DataIDs for the DataIDList in E2E Profile 2 allows

Any receiver of the intended message needs to know the DataID a priori. The performed check of the received CRC at the receiver side does only match if and only if the assumed DataID on the receiver side is identical to the DataID used at the

that the used DataID is known solely by the intended sender and the intended

With a constant DataID (independent of the Counter) the maximum number of messages that can be protected independently using E2E Profile 2 is limited by the length of the CRC (i.e. with a CRC length of 8 bits the number of independent DataID

Thus, the DataID allows protecting messages against masquerading. It is important

= 256, this equates to the maximum number of independent messages for

received message content does not violate the safety goal (a basic assumption taken

The basic idea in E2E Profile 2 is to use a DataIDList with several DataIDs that are selected in a dynamic behavior for the calculation of the CRC checksum. The DataID is determined by selecting one element out of DataIDList, using the value of Counter

The examples given below were selected to show two exemplary use cases. It is

Although the examples take some assumptions on the configuration, the argumentation is valid without loss of generality. For sake of simplicity, these

However, E2E Profile 2 uses a method to allow more messages to be protected against masquerading by exploiting the prerequisite that a single erroneously

receiver does not contain this information.

sender side.

receiver.

is 2<sup>8</sup>

**Assumptions**

[13-2.](#page-191-1)

detection of masquerading).

in the design of applications of receiving SW-Cs).

as an index (for detailed description see E2E profile 2).

**13.1Example A (persistent routing error)**

demonstrated how the detection of masquerading is performed.

<span id="page-190-1"></span>additional constraints are not explained in the following examples.

192 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

5 123 **5 87 5 87 ≠** 123 error detected (not valid)

In the example of [Figure 13-3i](#page-191-2)t is assumed that a routing error occurs at a specific point in time. All messages are of same length. The routing error persists until it is detected. For instance a bit flip of the routing table in a gateway could lead to such a constant misrouting. It is further assumed that the senders of messages B and E have the same sequence counter (worst case situation for detection in the receiver).

Sender F 244 244 244 244 244 244 244 244 244 244 244 244 244 244 244 244 ←special case of static DataID

message 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15

message 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15

Counter =

Receiver B 146 41 187 82 228 123 **18** 164 59 205 100 246 141 36 182 77

DataID for Counter =

Sender A 177 103 29 206 132 58 235 161 87 13 190 116 42 219 145 71 Sender B 146 41 187 82 228 123 **18** 164 59 205 100 246 141 36 182 77 Sender C 102 204 55 157 8 110 212 63 165 16 118 220 71 173 24 126 Sender D 225 199 173 147 121 95 69 43 17 242 216 190 164 138 112 86 Sender E 181 112 43 225 156 87 **18** 200 131 62 244 175 106 37 219 150

The receiver should only receive message B and expects therefore the DataIDs of DataIDList of message B. Every time the expected DataID matches with the used DataID in the CRC-protected message, the result of the CRC check will be *valid*. In any other case the CRC checksum in the message differs from the expected CRC

As depicted, the first routing error occurs when both senders reach Counter = 6. Since the DataIDList in both senders have DataID = 18 for Counter = 6, the receiver will not detect the erroneously routed message of sender E. However, for any other Counter the values of DataIDs do not match, thus the CRC check in the receiver will

With this, it is obvious that the misrouting is detected at least for the second received

Counter DataID Counter check result of CRC-Check

<sup>→</sup> 6 18 **6 18 6 18 <sup>=</sup>** 18 erroneously undetected! (valid)

 59 **8 131 8 131 ≠** 59 error detected (not valid) 205 **9 62 9 62 ≠** 205 error detected (not valid) 100 **10 244 10 244 ≠** 100 error detected (not valid) 246 **11 175 11 175 ≠** 246 error detected (not valid) 141 **12 106 12 106 ≠** 141 error detected (not valid) 36 **13 37 13 37 ≠** 36 error detected (not valid) 182 **14 219 14 219 ≠** 182 error detected (not valid) 77 **15 150 15 150 ≠** 77 error detected (not valid)

DataID DataID used expected

**Receiver expects message B**

misrouted message (even if some messages were not received at all).

 146 0 181 0 146 **<sup>=</sup>** 146 valid 41 1 112 1 41 **<sup>=</sup>** 41 valid 187 2 43 2 187 **<sup>=</sup>** 187 valid 82 3 225 3 82 **<sup>=</sup>** 82 valid 228 4 156 4 228 **<sup>=</sup>** 228 valid 123 5 87 5 123 **<sup>=</sup>** 123 valid

routing error 7 164 **7 200 7 200 ≠** 164 error detected (not valid)

… … … … … … … … …

result and the outcome of the CRC check is *not valid*.

Counter DataID

**Sender of B Sender of E**

<span id="page-191-0"></span>**Figure 13-1: Sender ECU IDs**

**Sender-ECU**

**Receiver-ECU**

**DataIDList**

**DataIDList**

<span id="page-191-1"></span>**Figure 13-2: Sender ECU IDs**

**Solution**

be *not valid*.

here 1st

<span id="page-191-2"></span>**Figure 13-3: example A configuration**

193 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

Thus, the considered DataIDList of message G in [Figure 13-4](#page-192-1)*must not* be used for messages with a total length of 8 bytes. (Remember: the DataID itself is never

One can see that DataID = 215 for Counter = 2 leads to the same CRC checksum as DataID = 35 for Counter = 3. Moreover, DataID = 106 for Counter = 4 leads to the

A routing error of a non-CRC-protected message with constant payload and a

1. the first routing error occurs at Counter = 2 and is persistent, or 2. the routing error occurs only at Counter = 4 and Counter = 13.

<span id="page-192-0"></span>**13.2Example B (forbidden configuration)**

explanation to demonstrate this is shown in this example.

configured to use the DataIDList depicted in [Figure 13-4.](#page-192-1)

**DataIDList**

<span id="page-192-1"></span>**Figure 13-4: forbidden configuration**

Counter DataID CRC-result

same CRC checksum as DataID = 243 for Counter = 13.

sequence counter could be undetected at the receiver side if

In both cases the second masquerading error is not detected.

transmitted on the bus).

CRC( 0,22,33,44,55,66,77, 73) = 114 CRC( 1,22,33,44,55,66,77,144) = 197 CRC( 2,22,33,44,55,66,77,215) = 66 CRC( 3,22,33,44,55,66,77, 35) = 66 CRC( 4,22,33,44,55,66,77,106) = 207 CRC( 5,22,33,44,55,66,77,177) = 38 CRC( 6,22,33,44,55,66,77,248) = 20 CRC( 7,22,33,44,55,66,77, 68) = 165 CRC( 8,22,33,44,55,66,77,139) = 120 CRC( 9,22,33,44,55,66,77,210) = 44 CRC(10,22,33,44,55,66,77, 30) = 110 CRC(11,22,33,44,55,66,77,101) = 23 CRC(12,22,33,44,55,66,77,172) = 121 CRC(13,22,33,44,55,66,77,243) = 207 CRC(14,22,33,44,55,66,77, 63) = 141 CRC(15,22,33,44,55,66,77,134) = 175

follows:

**Receiver-ECU**

Not every DataIDList is allowed to be used for every message length. A short

Without loss of generality the payload is assumed to be [22,33,44,55,66,77].

For the defined CRC generator polynomial in profile 2 the CRC checksums are as

Consider a message G with a total length of 8 bytes. Both, sender and receiver are

Receiver G 73 144 215 35 106 177 248 68 139 210 30 101 172 243 63 134

message 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15

Counter =

194 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

The proposed method with dynamic DataIDs for CRC calculation allows protecting significantly (several orders of magnitude) more messages against masquerading

The set of DataIDList needs to be generated with appropriate care to utilize the strength of the shown method. Every DataIDList is only allowed to be assigned once

considered in the assignment process since not every DataIDList is allowed to be

This section presents an part of exemplary DataIDList. The example has 500 lines,

This DataIDLIst has been selected and tested with appropriate care to comply with current safety standards. Every user of the provided DataIDLists is responsible to check if the following list is suitable to fulfill his constraints of the intended target

to a message within the network/system. The message length needs to be

which means that this enables to identify 500 different data.

<span id="page-193-0"></span>**13.3Conclusion**

than with a static DataID.

<span id="page-193-1"></span>used for every message length.

**13.4DataIDList example**

network.

 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

# 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 28 8 73 140 234 86 71 199 14 46 36 103 158 122 129 242 X X X X X X X X X X X X X X X X X X X X X X X X X X 180 134 53 233 243 121 67 176 9 94 168 132 198 142 201 138 X X X X X X X X X X X X X X X X X X X X X X X X X 78 206 124 3 132 58 100 23 154 160 136 220 127 93 37 11 X X X X X X X X X X X X X X X X X X X X X X X 158 161 150 33 238 151 203 19 139 104 55 2 184 16 105 67 X X X X X X X X X X X X X X X X X X X X X X X 137 17 243 195 157 94 103 59 201 1 187 183 11 159 143 146 X X X X X X X X X X X X X X X X X X X X X X X X X 199 242 159 165 168 194 21 90 20 167 109 136 19 69 217 119 X X X X X X X X X X X X X X X X X X X X X X X 12 243 207 94 6 201 30 183 35 143 78 190 188 108 16 38 X X X X X X X X X X X X X X X X X X X X X X X X 15 209 107 99 158 116 34 148 215 161 231 111 156 207 150 221 X X X X X X X X X X X X X X X X X X X X X X X 245 53 92 121 207 9 230 132 113 201 5 47 4 179 35 160 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 4 65 1 42 110 208 168 45 211 25 191 226 12 167 122 106 X X X X X X X X X X X X X X X X X X X X X X X X X 125 130 213 139 180 235 221 187 162 134 199 78 95 229 53 123 X X X X X X X X X X X X X X X X X X X X X X X X X X X 159 194 20 136 217 173 214 95 89 144 158 77 230 186 51 205 X X X X X X X X X X X X X X X X X X X X X X X 246 35 39 72 84 175 138 251 13 135 106 15 71 120 49 79 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 186 170 140 32 215 199 25 141 103 102 16 242 163 113 91 114 X X X X X X X X X X X X X X X X X X X X X X X X X 29 68 44 31 8 152 1 56 19 140 246 219 209 208 86 247 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 149 178 48 27 29 185 17 203 148 68 204 36 101 195 44 16 X X X X X X X X X X X X X X X X X X X X X X X 250 60 120 89 66 216 164 137 202 112 125 12 206 73 74 17 X X X X X X X X X X X X X X X X X X X X X X X 160 145 248 202 149 236 182 34 83 178 198 196 106 105 48 207 X X X X X X X X X X X X X X X X X X X X X X X X 42 45 226 106 113 62 80 154 133 115 60 98 94 63 21 212 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 73 86 14 103 129 30 118 159 191 193 229 108 150 131 127 194 X X X X X X X X X X X X X X X X X X X X X X X X X 203 16 84 189 56 135 146 117 49 247 47 109 88 66 232 85 X X X X X X X X X X X X X X X X X X X X X X X X X 23 11 188 245 202 204 151 53 110 34 129 92 51 2 196 121 X X X X X X X X X X X X X X X X X X X X X X X X X X 136 95 77 205 225 52 170 129 17 198 33 10 128 32 4 193 X X X X X X X X X X X X X X X X X X X X X 45 106 62 154 115 98 63 212 227 101 89 24 183 241 69 171 X X X X X X X X X X X X X X X X X X X X X X X X X 126 6 203 143 54 16 127 211 84 240 121 189 236 210 56 224 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 39 175 13 15 49 40 145 209 184 197 98 107 118 202 100 99 X X X X X X X X X X X X X X X X X X X X X X X 114 177 90 184 43 119 50 223 95 237 29 234 232 83 63 215 X X X X X X X X X X X X X X X X X X X X X X X X 148 221 7 229 19 81 190 49 200 67 41 82 170 169 230 197 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 1 208 211 226 122 224 217 62 117 41 138 133 207 144 131 98 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 88 218 87 39 221 57 132 175 114 229 226 13 54 160 81 15 X X X X X X X X X X X X X X X X X X X X X X X X X X 107 116 215 111 150 102 246 7 91 151 240 244 28 35 139 81 X X X X X X X X X X X X X X X X X X X X X X X X X X 242 165 194 90 167 136 69 119 173 80 76 95 67 239 144 234 X X X X X X X X X X X X X X X X X X X X 37 248 50 236 79 83 180 196 249 48 4 88 62 134 99 246 X X X X X X X X X X X X X X X X X X X X X X X X X X X 219 232 142 64 159 96 133 222 128 194 15 172 7 227 20 164 X X X X X X X X X X X X X X X X X X X X X X X X X X 33 19 2 67 14 230 189 142 123 30 57 179 215 117 191 96 X X X X X X X X X X X X X X X X X X X X X X X X X X X 132 160 37 145 169 248 61 202 50 149 225 236 45 182 79 34 X X X X X X X X X X X X X X X X X X X X X X X X 104 14 70 30 10 191 247 108 176 127 81 250 130 192 59 20 X X X X X X X X X X X X X X X X X X X X X X X X X X 175 15 40 209 197 107 202 99 223 158 24 116 131 34 93 148 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 35 72 175 251 135 15 120 79 40 109 154 209 122 216 197 48 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 80 63 225 241 23 198 116 213 4 11 73 153 20 111 188 235 X X X X X X X X X X X X X X X X X X X X X X X X X X 182 105 134 70 17 233 219 191 121 195 244 176 241 232 94 250 X X X X X X X X X X X X X X X X X X X 106 154 98 212 101 24 241 171 22 50 137 231 38 213 239 110 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 202 34 196 207 27 246 70 201 218 203 162 35 212 191 36 190 X X X X X X X X X X X X X X X X X X X X X X X X X X X 163 44 33 152 73 19 143 219 2 86 218 67 107 211 14 232 X X X X X X X X X X X X X X X X X X X X X X X X X X X X

For each value of counter: **DataID value to be used** For for a message with length [bytes]: **" ": not yet assigned , "X": not allowed**

 19 67 230 142 30 179 117 96 97 108 13 128 102 85 250 172 X X X X X X X X X X X X X X X X X X X X X X X X 112 181 126 157 24 6 129 1 203 231 134 143 145 193 54 208 X X X X X X X X X X X X X X X X X X X X X X X 118 131 192 156 114 166 154 214 222 177 149 28 84 212 90 186 X X X X X X X X X X X X X X X X X X X X X X X 247 192 64 166 165 222 98 28 172 90 79 164 229 24 136 8 X X X X X X X X X X X X X X X X X X X X X X X X X X X 50 83 249 88 99 55 53 218 32 148 1 87 227 121 111 39 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 70 191 176 250 59 138 64 60 160 146 43 120 235 222 38 89 X X X X X X X X X X X X X X X X X X X X X X X X X

 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

# 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 251 79 209 48 76 99 12 185 116 163 171 148 21 243 161 36 X X X X X X X X X X X X X X X X X X X X X X X X X 200 43 80 237 97 63 209 125 225 75 28 241 159 99 23 130 X X X X X X X X X X X X X X X X X X X X 188 204 110 92 196 25 187 9 122 246 127 113 181 123 218 47 X X X X X X X X X X X X X X X X X X X X X X X X X X X 87 57 114 13 81 177 37 40 90 82 133 184 56 248 43 107 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 122 41 131 21 57 156 58 69 166 13 18 214 16 220 177 239 X X X X X X X X X X X X X X X X X X X X X X X X X X 53 121 9 132 201 47 179 160 115 190 217 37 65 128 72 145 X X X X X X X X X X X X X X X X X X X X X X X X X 121 132 47 160 190 37 128 145 101 169 144 248 42 61 251 202 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 204 92 25 9 246 113 123 47 41 35 210 115 157 97 39 37 X X X X X X X X X X X X X X X X X X X X X X X X X 89 137 12 17 181 243 86 195 207 157 139 94 23 103 6 59 X X X X X X X X X X X X X X X X X X X X X X X X 174 124 106 58 47 154 237 220 98 37 173 212 59 125 101 188 X X X X X X X X X X X X X X X X X X X X X X 157 1 143 208 71 211 5 226 189 122 176 224 34 217 118 62 X X X X X X X X X X X X X X X X X X X X X X X X X X X 144 225 26 198 220 4 215 153 157 188 104 65 60 102 171 162 X X X X X X X X X X X X X X X X X X X X X X X X X X 117 85 76 29 166 163 181 68 161 28 236 44 175 157 164 31 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 146 66 18 112 62 74 95 181 178 98 228 126 132 205 227 157 X X X X X X X X X X X X X X X X X X X X X X X X X 115 101 69 50 15 239 11 83 186 209 181 249 224 245 107 88 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 3 23 220 11 145 188 150 245 171 202 205 204 147 151 236 53 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 24 231 54 71 249 240 162 122 56 55 94 118 178 174 32 41 X X X X X X X X X X X X X X X X X X X X X X X X X X 172 238 182 104 77 105 31 14 134 52 111 70 237 56 17 30 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 11 245 204 53 34 92 2 121 25 207 193 9 26 230 246 132 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 197 158 93 161 172 150 27 33 130 238 249 151 177 203 182 19 X X X X X X X X X X X X X X X X X X X X X X X X X X 213 235 162 78 53 174 81 206 45 121 159 124 52 82 9 3 X X X X X X X X X X X X X X X X X X X X X X 131 156 166 214 177 28 212 186 164 184 178 8 135 171 119 170 X X X X X X X X X X X X X X X X X X X X X X 212 171 231 110 83 71 235 25 240 88 195 122 74 78 55 113 X X X X X X X X X X X X X X X X X X X X X X X X X 9 47 115 37 72 101 75 248 69 251 51 50 208 228 15 236 X X X X X X X X X X X X X X X X X X X X X X X X X 173 77 137 52 26 17 140 10 243 4 151 195 75 199 157 127 X X X X X X X X X X X X X X X X X X X X X X X X X 192 166 222 28 90 164 24 8 238 119 48 73 49 231 95 140 X X X X X X X X X X X X X X X X X X X X X X X X X X X 116 111 102 7 151 244 35 81 168 2 118 200 8 72 187 82 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 123 97 3 75 138 23 158 228 220 120 119 11 5 161 145 180 X X X X X X X X X X X X X X X X X X X X X X X X X 46 91 193 168 235 5 57 167 210 78 232 217 104 13 174 80 X X X X X X X X X X X X X X X X X X X X 151 2 187 230 70 123 135 179 206 191 114 97 46 109 176 128 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 229 49 82 197 142 100 149 158 237 96 69 93 141 178 128 161 X X X X X X X X X X X X X X X X X X X X X X X X X 21 69 214 239 40 186 188 249 8 107 126 170 117 204 223 55 X X X X X X X X X X X X X X X X X X X X X X X X X 47 37 101 248 251 50 228 236 239 79 26 83 226 180 209 196 X X X X X X X X X X X X X X X X X X X X X X X 128 61 228 182 89 180 44 105 245 137 215 134 80 152 12 70 X X X X X X X X X X X X X X X X X X X X X X X X 76 163 161 44 164 33 6 152 151 73 88 19 40 143 104 219 X X X X X X X X X X X X X X X X X X X X X X X X 240 118 247 131 141 192 106 156 64 114 169 166 36 154 165 214 X X X X X X X X X X X X X X X X X X X X X X X X X X X

For each value of counter: **DataID value to be used** For for a message with length [bytes]: **" ": not yet assigned , "X": not allowed**

 183 38 169 18 224 149 173 74 79 133 23 178 9 77 85 126 X X X X X X X X X X X X X X X X X X X X X X X X 169 149 79 178 85 48 137 27 99 29 188 185 115 17 163 203 X X X X X X X X X X X X X X X X X X X X X X X 248 236 83 196 48 88 134 246 55 185 65 218 98 233 148 35 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 67 142 179 96 108 128 85 172 75 20 40 61 244 29 60 238 X X X X X X X X X X X X X X X X X X X X X X X X X X 55 87 141 57 7 114 47 13 165 81 224 177 31 37 200 40 X X X X X X X X X X X X X X X X X X X X X X X X 209 99 116 148 161 111 207 221 102 33 71 7 214 201 151 229 X X X X X X X X X X X X X X X X X X X X X X X 49 197 100 158 96 93 178 161 125 172 239 150 114 27 61 33 X X X X X X X X X X X X X X X X X X X 93 150 130 151 182 139 36 2 235 105 32 187 119 84 134 230 X X X X X X X X X X X X X X X X X X X X X X X X 138 120 145 216 18 202 238 12 236 74 241 34 124 104 178 243 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 189 117 109 85 192 76 112 29 158 166 248 163 39 181 222 68 X X X X X X X X X X X X X X X X X X X X X 224 133 85 227 156 29 26 22 163 214 202 68 72 4 28 54 X X X X X X X X X X X X X X X X X X X X 22 54 31 240 170 56 42 118 219 32 201 247 48 45 199 131 X X X X X X X X X X X X X X X X X X X X X X X 6 143 16 211 240 189 210 224 135 118 132 117 196 147 247 133 X X X X X X X X X X X X X X X X X X X X X X X X X 208 226 224 62 41 133 144 98 85 21 120 227 201 225 156 24 X X X X X X X X X X X X X X X X X X X X X X X X X X X

 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

# 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 218 39 57 175 229 13 160 15 177 49 62 40 240 145 82 209 X X X X X X X X X X X X X X X X X X X X X X 8 140 86 199 46 103 122 242 30 91 84 159 161 41 193 165 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 31 56 219 247 199 232 226 192 142 242 72 64 148 62 159 166 X X X X X X X X X X X X X X X X X X X X X 184 223 234 215 125 46 88 102 129 130 31 91 222 218 213 244 X X X X X X X X X X X X X X X X X X X X 135 109 197 76 64 158 74 163 93 222 50 161 57 126 172 44 X X X X X X X X X X X X X X X X X X X X X X X 62 98 227 24 69 22 198 231 68 239 12 54 169 153 186 71 X X X X X X X X X X X X X X X X X X X X X X X X 44 152 19 219 86 67 211 232 230 103 39 142 116 224 30 64 X X X X X X X X X X X X X X X X X X X X X X X X X 105 70 233 191 195 176 232 250 132 59 200 138 213 64 183 60 X X X X X X X X X X X X X X X X X X X X X X 124 58 154 220 37 212 125 188 24 248 77 171 146 130 50 204 X X X X X X X X X X X X X X X X X X X X X X X X X X 215 102 91 244 139 168 39 200 5 187 247 167 73 175 78 43 X X X X X X X X X X X X X X X X X X X X X X X X X X X 92 9 113 47 35 115 97 37 21 72 147 101 1 75 175 248 X X X X X X X X X X X X X X X X X X X X X X X X X X 85 29 163 68 28 44 157 31 33 8 196 152 15 1 73 56 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 249 55 32 87 111 141 9 57 242 7 211 114 68 47 244 13 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 17 195 94 59 1 183 159 146 190 208 123 38 245 194 211 66 X X X X X X X X X X X X X X X X X X X X X X 38 18 149 74 133 178 77 126 48 227 11 27 47 52 29 6 X X X X X X X X X X X X X X X X X X 69 239 186 249 107 170 204 55 140 116 6 32 85 92 215 87 X X X X X X X X X X X X X X X X X X X X X X X X X X 233 176 132 138 183 160 96 120 37 38 80 145 162 172 169 216 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 56 247 232 192 242 64 62 166 96 165 251 222 221 98 194 28 X X X X X X X X X X X X X X X X X X X X X 168 167 217 80 206 144 40 63 51 3 222 225 30 107 58 241 X X X X X X X X X X X X X X X X X X X X X X X X X X X 7 81 200 82 230 43 251 100 80 179 156 237 199 79 97 93 X X X X X X X X X X X X X X X X X X X X X X X X X 113 115 21 101 175 69 23 50 214 15 112 239 211 11 40 83 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 170 32 199 141 102 242 113 114 159 244 189 165 44 115 168 177 X X X X X X X X X X X X X X X X X X X X X X X X X 108 20 60 173 147 89 28 77 216 51 93 137 123 8 112 52 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 94 183 190 38 211 169 20 18 251 224 3 149 92 173 117 74 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 194 136 173 95 144 77 186 205 137 225 161 52 179 170 26 129 X X X X X X X X X X X X X X X X X X X X X X X X X X 217 144 51 225 58 26 223 198 181 220 238 4 250 215 212 153 X X X X X X X X X X X X X X X X X X X X X X X 216 12 34 243 126 207 14 94 246 6 235 201 220 30 203 183 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 171 110 71 25 88 122 78 113 118 218 59 41 126 206 87 115 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 211 224 117 133 131 85 51 227 76 156 145 29 35 26 166 22 X X X X X X X X X X X X X X X X X X X X X X X X X 141 114 165 177 200 90 101 184 136 43 85 119 219 50 80 223 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 20 173 89 77 51 137 8 52 12 26 150 17 97 140 181 10 X X X X X X X X X X X X X X X X X X X X X X X 206 3 58 23 160 220 93 11 212 145 95 188 210 150 248 245 X X X X X X X X X X X X X X X X X X X X X X X 129 193 127 5 162 210 114 217 146 174 142 147 105 177 45 144 X X X X X X X X X X X X X X X X X X X X X X X X X X X 201 190 72 169 189 251 60 149 15 117 58 79 25 89 109 178 X X X X X X X X X X X X X X X X X X X X X X X 147 51 112 26 154 181 234 4 126 212 182 157 138 46 24 65 X X X X X X X X X X X X X X X X X X X X X X X X X X 18 74 178 126 227 27 52 6 185 22 245 203 37 10 68 143 X X X X X X X X X X X X X X X X X X X X X X X X X X 161 33 151 19 104 2 16 67 187 14 87 230 223 189 70 142 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 120 216 202 12 74 34 104 243 196 126 213 207 58 14 27 94 X X X X X X X X X X X X X X X X X X X X X X X X 232 64 96 222 194 172 227 164 61 136 209 238 81 22 173 73 X X X X X X X X X X X X X X X X X X X X X X X X X 68 31 152 56 140 219 208 247 67 199 35 232 99 226 103 192 X X X X X X X X X X X X X X X X X X X X X X X X X X X 214 186 8 170 223 140 110 32 86 215 203 199 76 25 46 141 X X X X X X X X X X X X X X X X X X X X X X X X X X X 166 28 164 8 119 73 231 140 104 234 185 86 197 71 205 199 X X X X X X X X X X X X X X X X X X X X X X 156 214 28 186 184 8 171 170 73 223 27 140 109 110 234 32 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 72 251 15 79 109 209 216 48 107 76 212 99 41 12 158 185 X X X X X X X X X X X X X X X X X X X X X X X X X 152 219 67 232 103 142 224 64 179 159 175 96 111 133 108 222 X X X X X X X X X X X X X X X X X X X X X X X 241 213 153 235 245 162 7 78 42 53 103 174 77 81 92 206 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 145 202 236 34 178 196 105 207 88 27 153 246 154 70 185 201 X X X X X X X X X X X X X X X X X X X X 234 46 129 91 213 193 87 168 127 235 219 5 238 57 162 167 X X X X X X X X X X X X X X X X X X X X X X 154 212 24 171 50 231 213 110 54 83 17 71 18 235 249 25 X X X X X X X X X X X X X X X X X X X X X X X X X X X 10 127 59 210 42 146 165 147 38 45 179 66 134 90 226 51 X X X X X X X X X X X X X X X X X X X X X X X

For each value of counter: **DataID value to be used** For for a message with length [bytes]: **" ": not yet assigned , "X": not allowed**

 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

# 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 2 230 123 179 191 97 109 128 3 250 177 75 91 76 138 61 X X X X X X X X X X X X X X X X X X X X X X X X 52 10 195 127 65 59 242 210 183 42 230 146 180 165 208 147 X X X X X X X X X X X X X X X X X X X X 43 237 63 125 75 241 99 130 198 228 8 213 194 148 11 139 X X X X X X X X X X X X X X X X X X X X X X 86 103 30 159 193 108 131 194 250 5 49 20 151 156 210 136 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 14 30 191 108 127 250 192 20 138 210 82 60 139 166 146 173 X X X X X X X X X X X X X X X X X X X X X X X X X X 109 76 158 163 222 161 126 44 150 164 83 33 13 6 238 152 X X X X X X X X X X X X X X X X X X X X X 79 48 99 185 163 148 243 36 111 44 110 221 69 94 33 84 X X X X X X X X X X X X X X X X X X X X X X X X X X 185 36 221 84 152 229 183 135 81 219 113 49 249 38 67 109 X X X X X X X X X X X X X X X X X X X X X X X X X 26 4 157 65 171 1 91 42 143 110 70 208 216 168 71 45 X X X X X X X X X X X X X X X X X X X X X X X X X 193 5 210 217 174 147 177 144 66 124 96 51 70 184 106 225 X X X X X X X X X X X X X X X X X X X X X X X X 5 217 147 144 124 51 184 225 112 58 172 26 191 223 154 198 X X X X X X X X X X X X X X X X X X X X X X X 82 100 237 93 128 125 48 150 241 61 186 130 165 185 228 151 X X X X X X X X X X X X X X X X X X X X X X X X X X X 95 205 52 129 198 10 32 193 195 153 19 127 61 141 65 5 X X X X X X X X X X X X X X X X X X X X X X X X X X 102 244 168 200 187 167 175 43 217 123 192 80 86 15 206 237 X X X X X X X X X X X X X X X X X X X X X X X X X X 231 71 240 122 55 118 174 41 247 87 183 131 27 124 141 21 X X X X X X X X X X X X X X X X X X X X X X 96 172 61 238 173 182 68 104 180 77 116 105 43 31 137 14 X X X X X X X X X X X X X X X X X X X X X 90 119 95 234 63 205 249 46 52 241 44 129 96 55 198 91 X X X X X X X X X X X X X X X X X X X X X X X X X X 127 210 146 147 45 66 90 51 18 106 128 112 233 119 62 26 X X X X X X X X X X X X X X X X X X X X X X X X X X 176 138 160 120 38 145 172 216 248 18 63 202 174 238 149 12 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 63 241 198 213 11 153 111 235 65 245 86 162 173 7 204 78 X X X X X X X X X X X X X X X X X X X X X X X X X 41 21 156 69 13 214 220 239 28 40 74 186 189 188 184 249 X X X X X X X X X X X X X X X X X X X X X X X 162 174 45 124 9 106 43 58 62 47 20 154 195 237 115 220 X X X X X X X X X X X X X X X X X X X X X X X X X 142 96 128 172 20 61 29 238 228 173 107 182 200 68 89 104 X X X X X X X X X X X X X X X X X X X X X X X X X X 205 129 10 193 153 127 141 5 59 162 67 210 182 114 42 217 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 75 228 11 180 216 245 33 134 204 12 46 53 144 19 34 233 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 178 27 185 203 68 36 195 16 221 31 92 84 50 59 152 189 X X X X X X X X X X X X X X X X X X X X X 225 198 4 153 188 65 102 162 1 204 14 42 89 244 110 174 X X X X X X X X X X X X X X X X X X X X X X 32 141 242 114 244 165 115 177 194 200 117 90 152 101 167 184 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 51 26 181 4 212 157 46 65 6 171 105 1 120 91 231 42 X X X X X X X X X X X X X X X X X X X X X X X X X X 54 240 56 118 32 247 45 131 232 141 190 192 185 106 242 156 X X X X X X X X X X X X X X X X X X X X X X X X 223 215 46 102 130 91 218 244 193 139 56 168 164 39 235 200 X X X X X X X X X X X X X X X X X X X X X X X X 101 50 239 83 209 249 245 88 170 99 157 55 133 53 116 218 X X X X X X X X X X X X X X X X X X X X X X X X X 58 220 212 188 248 171 130 204 231 236 52 110 66 139 83 92 X X X X X X X X X X X X X X X X X X X X X X X X X 179 128 75 61 60 228 163 182 11 89 223 180 167 44 216 105 X X X X X X X X X X X X X X X X X X X X X X X X X 110 25 122 113 218 41 206 115 131 39 146 21 6 3 57 101 X X X X X X X X X X X X X X X X X X X X X X X X X X X 71 122 118 41 87 131 124 21 192 57 38 156 203 58 114 69 X X X X X X X X X X X X X X X X X X X X X 153 162 42 174 92 45 200 124 226 9 108 106 17 43 113 58 X X X X X X X X X X X X X X X X X X X X X 119 234 205 46 241 129 55 91 10 213 152 193 172 87 153 168 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 91 168 5 167 78 217 13 80 147 206 64 144 14 40 124 63 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 190 169 251 149 117 79 89 178 209 85 220 48 113 137 76 27 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 187 123 206 97 176 3 197 75 58 138 90 23 193 158 160 228 X X X X X X X X X X X X X X X X X X X X X X X X X X X 165 90 136 119 80 95 239 234 77 63 163 205 142 249 225 46 X X X X X X X X X X X X X X X X X X X X X X X X 60 89 216 137 112 12 73 17 34 181 130 243 3 86 126 195 X X X X X X X X X X X X X X X X X X X X X X X X X 98 24 22 231 239 54 153 71 31 249 243 240 149 162 170 122 X X X X X X X X X X X X X X X X X X X X X X X X 140 199 103 242 91 159 41 165 108 168 135 194 33 21 5 90 X X X X X X X X X X X X X X X X X X X X X X X 139 187 78 123 233 206 49 97 124 176 165 3 129 197 132 75 X X X X X X X X X X X X X X X X X X X X X X X X 130 139 235 187 134 78 229 123 174 233 242 206 205 49 121 97 X X X X X X X X X X X X X X X X X X X 230 179 97 128 250 75 76 61 23 60 184 228 168 163 120 182 X X X X X X X X X X X X X X X X X X X X X X X 16 189 135 117 247 109 66 85 197 192 37 76 218 112 64 29 X X X X X X X X X X X X X X X X X X X X X X X X X 84 135 49 109 232 197 18 76 100 64 101 158 87 74 96 163 X X X X X X X X X X X X X X X X X X X X X X X

For each value of counter: **DataID value to be used** For for a message with length [bytes]: **" ": not yet assigned , "X": not allowed**

 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

# 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 77 52 17 10 4 195 199 127 94 65 2 59 228 242 1 210 X X X X X X X X X X X X X X X X X X X X X X X X X X 111 7 244 81 2 200 72 82 167 230 131 43 140 251 123 100 X X X X X X X X X X X X X X X X X X X X X X 228 180 245 134 12 53 19 233 92 243 91 121 225 67 207 176 X X X X X X X X X X X X X X X X X X X X X X X X X X X 227 22 68 54 186 31 65 240 152 170 207 56 79 42 140 118 X X X X X X X X X X X X X X X X X X X X X X X X X X X 238 104 105 14 52 70 56 30 233 10 7 191 125 247 195 108 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 207 201 35 190 16 72 250 169 175 189 124 251 110 60 135 149 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 40 107 223 116 93 215 196 111 46 150 54 102 166 246 130 7 X X X X X X X X X X X X X X X X X X X X X 133 227 29 22 214 68 4 54 44 186 34 31 251 65 8 240 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 97 75 23 228 120 11 161 180 188 216 234 245 217 33 202 134 X X X X X X X X X X X X X X X X X X X X X X X X X X X 57 13 177 40 82 184 248 107 119 100 227 223 247 236 237 116 X X X X X X X X X X X X X X X X X X X 236 196 88 246 185 218 233 35 87 36 42 39 24 176 221 72 X X X X X X X X X X X X X X X X X X X X X X X X X 191 250 138 60 146 120 222 89 145 66 237 216 78 164 18 137 X X X X X X X X X X X X X X X X X X X X X X X X X X 81 82 43 100 179 237 79 93 63 128 214 125 242 48 75 150 X X X X X X X X X X X X X X X X X X X X X X X 30 108 250 20 210 60 166 173 120 147 100 89 187 28 66 77 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 99 148 111 221 33 7 201 229 244 19 122 81 186 190 2 49 X X X X X X X X X X X X X X X X X X X X X X X X X X X 237 125 241 130 228 213 148 139 153 180 140 235 136 221 245 187 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 244 200 167 43 123 80 15 237 144 97 166 63 103 209 3 125 X X X X X X X X X X X X X X X X X X X X X X 100 93 125 150 61 130 185 151 213 182 170 139 90 36 180 2 X X X X X X X X X X X X X X X X X X X X X 164 73 104 86 205 14 240 103 70 129 221 30 93 118 10 159 X X X X X X X X X X X X X X X X X X X X X X 221 229 81 49 67 82 169 197 43 142 21 100 32 149 179 158 X X X X X X X X X X X X X X X X X X X X X X X X 27 203 36 16 31 84 59 189 229 56 9 135 83 146 219 117 X X X X X X X X X X X X X X X X X X X X

For each value of counter: **DataID value to be used** For for a message with length [bytes]: **" ": not yet assigned , "X": not allowed**

 13 40 184 107 100 223 236 116 234 93 22 215 192 196 125 111 X X X X X X X X X X X X X X X X X X X X X X X X 177 184 119 223 237 234 83 215 205 125 68 46 64 88 241 102 X X X X X X X X X X X X X X X X X X X X X X X X 34 207 246 201 203 35 191 190 39 16 174 72 171 250 84 169 X X X X X X X X X X X X X X X X X X X X X X X X X X 36 84 229 135 219 49 38 109 82 232 115 197 55 18 142 76 X X X X X X X X X X X X X X X X X X X X X X X X X X

 198 153 65 162 204 42 244 174 208 92 30 45 137 200 25 124 X X X X X X X X X X X X X X X X X X X X X X X X 103 159 108 194 5 20 156 136 60 217 197 173 2 214 147 95 X X X X X X X X X X X X X X X X X X X X X X X X 222 164 238 73 95 104 54 86 105 205 148 14 100 240 52 103 X X X X X X X X X X X X X X X X X X X X X X X X X X X 65 42 208 45 25 226 167 106 224 113 250 62 243 80 41 154 X X X X X X X X X X X X X X X X X X X X X X X X X X X 167 80 144 63 3 225 107 241 26 23 164 198 108 116 220 213 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 48 185 148 36 44 221 94 84 7 152 25 229 239 183 19 135 X X X X X X X X X X X X X X X X X X X X X X X X X X X 66 112 74 181 98 126 205 157 27 24 180 6 160 129 22 1 X X X X X X X X X X X X X X X X X X X X X X X X X X X 59 146 38 66 226 18 136 112 149 62 75 74 121 95 133 181 X X X X X X X X X X X X X X X X X X X X X X X X X X X

 150 151 139 2 105 187 84 230 78 70 141 123 234 135 233 179 X X X X X X X X X X X X X X X X X X X X X X X X X 220 188 171 204 236 110 139 92 71 196 10 25 112 187 88 9 X X X X X X X X X X X X X X X X X X X X X X X X X X 210 147 66 51 106 112 119 26 74 154 61 181 176 234 98 4 X X X X X X X X X X X X X X X X X X X X 235 78 174 206 121 124 82 3 106 132 194 58 10 100 47 23 X X X X X X X X X X X X X X X X X X X X X X X X X X 143 211 189 224 118 117 147 133 109 131 160 85 246 51 192 227 X X X X X X X X X X X X X X X X X X 134 233 121 176 94 132 142 138 47 183 167 160 153 96 190 120 X X X X X X X X X X X X X X X X X X X X X X X X 74 126 27 6 22 203 10 143 36 54 53 16 248 127 31 211 X X X X X X X X X X X X X X X X X X X X X X X X X 181 157 6 1 231 143 193 208 16 71 233 211 202 5 240 226 X X X X X X X X X X X X X X X X X X X X X X X X X X X 61 182 180 105 137 134 152 70 53 17 102 233 63 219 243 191 X X X X X X X X X X X X X X X X X X X X X X X X 83 88 55 218 148 87 121 39 141 221 208 57 22 132 7 175 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 195 59 183 146 208 38 194 66 169 226 97 18 53 136 224 112 X X X X X X X X X X X X X X X X X X X X X X X X 64 222 172 164 136 238 22 73 182 95 99 104 82 54 77 86 X X X X X X X X X X X X X X X X X X X X X X X X X X 196 246 218 35 36 39 176 72 57 84 45 175 231 138 229 251 X X X X X X X X X X X X X X X X X X X X X X X X X X X 25 113 41 115 39 21 3 101 156 175 66 69 143 23 13 50 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 226 62 133 98 21 227 225 24 29 69 216 22 190 198 214 231 X X X X X X X X X X X X X X X X X X X X X X X X X 239 249 170 55 116 32 92 87 199 111 143 141 29 9 102 57 X X X X X X X X X X X X X X X X X X X X X X X X X X

243 94 201 183 143 190 108 38 72 211 206 169 204 20 189 18 X X X X X X X X X X X X X X X X X X X X X

 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

# 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 50 187 202 251 61 42 248 144 169 101 145 128 37 190 160 47 X X X X X X X X X X X X X X X X X X X X X X X X 24 10 208 90 84 149 222 154 114 192 118 228 245 12 19 92 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 138 137 193 104 228 96 88 41 119 6 38 175 161 166 117 162 X X X X X X X X X X X X X X X X X X X X X X X 37 71 91 229 237 35 20 186 58 17 9 200 174 153 76 222 X X X X X X X X X X X X X X X X X X X X X X X X X X X 120 125 84 196 205 192 128 215 19 22 83 93 162 234 113 116 X X X X X X X X X X X X X X X X X X X X 144 47 234 158 118 40 77 127 1 230 63 38 186 25 163 51 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 164 84 214 192 180 19 121 93 168 113 138 236 179 227 153 107 X X X X X X X X X X X X X X X X X X X X X X X X X X X 156 207 150 221 37 102 206 33 246 71 232 7 238 214 91 201 X X X X X X X X X X X X X X X X X X X X X X X X 184 208 212 149 214 114 131 228 134 19 243 225 176 15 168 6 X X X X X X X X X X X X X X X X X X X X X X X X X X 176 78 22 34 152 223 118 209 13 52 199 59 164 230 190 147 X X X X X X X X X X X X X X X X X X X X X X X X X X 216 142 86 58 24 204 201 83 21 10 144 138 62 122 208 100 X X X X X X X X X X X X X X X X X X X X X X X X X 234 40 1 38 163 53 3 62 249 79 37 30 131 49 210 126 X X X X X X X X X X X X X X X X X X X X X X X X X 240 168 105 82 73 172 92 123 115 213 147 156 248 55 23 44 X X X X X X X X X X X X X X X X X X X X X X X X 49 29 251 57 246 144 52 211 128 151 153 47 94 134 28 171 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 197 165 97 233 187 133 22 4 186 251 240 108 207 223 42 241 X X X X X X X X X X X X X X X X X X X X X X X 226 95 110 157 197 69 125 20 33 165 103 145 182 196 97 153 X X X X X X X X X X X X X X X X X X X X X X X X X X X 87 32 55 249 155 250 60 120 89 66 216 164 137 202 112 125 X X X X X X X X X X X X X X X X X X X X X X X X 6 239 64 89 226 67 56 206 220 95 245 130 147 76 110 214 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 34 209 59 147 134 18 188 119 75 31 32 181 192 235 77 159 X X X X X X X X X X X X X X X X X X X X X X 202 42 169 128 160 121 8 234 199 36 122 227 91 43 161 40 X X X X X X X X X X X X X X X X X X X X X X X X 20 153 73 11 4 213 116 198 23 241 225 63 80 155 203 16 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 41 162 179 184 89 103 35 208 152 206 160 212 210 200 130 149 X X X X X X X X X X X X X X X X X X X X X X X 38 62 30 126 177 219 29 160 125 245 229 231 45 57 176 36 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 209 147 18 119 31 181 235 159 132 182 249 27 93 65 25 224 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 98 180 20 113 124 153 161 13 73 139 149 11 67 148 4 194 X X X X X X X X X X X X X X X X X X X 105 172 115 156 23 46 239 207 174 189 181 150 8 89 88 221 X X X X X X X X X X X X X X X X X X X X X X X 171 48 127 174 140 51 39 54 62 191 197 61 203 220 235 246 X X X X X X X X X X X X X X X X X X X X X X X 33 201 244 122 186 2 236 23 72 222 14 167 29 195 131 189 X X X X X X X X X X X X X X X X X X X X X X X X 22 223 13 59 190 194 163 18 198 14 92 75 214 79 43 181 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 80 109 242 105 201 68 228 172 171 122 59 115 124 6 2 156 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 150 102 246 7 91 151 240 244 28 35 139 81 50 168 58 2 X X X X X X X X X X X X X X X X X X X X X X 47 158 40 127 230 38 25 51 53 188 247 62 222 143 79 61 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 117 64 39 67 44 220 24 130 141 110 176 80 18 10 221 240 X X X X X X X X X X X X X X X X X X X X X X X X X X X 108 203 12 85 234 5 75 170 45 40 156 70 244 132 1 60 X X X X X X X X X X X X X X X X X X 229 186 200 222 169 131 11 12 100 121 68 15 246 198 199 5 X X X X X X X X X X X X X X X X X X X X X X 228 6 117 239 195 64 26 89 39 226 177 67 209 56 44 206 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 17 169 217 121 231 199 241 227 154 161 2 87 142 135 215 1 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 172 156 46 207 189 150 89 221 54 37 27 102 43 206 166 33 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 168 82 172 123 213 156 55 44 46 63 119 207 190 250 189 110 X X X X X X X X X X X X X X X X X X X X X X X 188 235 177 65 41 245 102 86 176 162 202 173 1 7 179 204 X X X X X X X X X X X X X X X X X X X X X 56 76 10 217 125 90 108 199 149 196 81 154 65 203 192 87 X X X X X X X X X X X X X X X X X X X X X X X X 147 119 181 159 182 27 65 224 129 39 120 232 107 86 143 152 X X X X X X X X X X X X X X X X X X X X X X X X X X X 89 206 130 214 157 240 217 19 109 20 21 168 159 199 145 236 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 94 97 229 133 202 186 113 108 200 42 109 222 150 13 169 203 X X X X X X X X X X X X X X X X X X X X X X X 186 222 131 12 121 15 198 5 183 227 115 45 151 16 87 70 X X X X X X X X X X X X X X X X X X X X X X X 66 74 98 205 27 180 160 22 20 232 10 113 239 36 124 223 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 8 43 135 238 171 218 119 3 170 48 226 50 73 159 127 49 X X X X X X X X X X X X X X X X X X X X 241 135 85 218 158 170 181 50 70 127 44 60 122 27 38 187 X X X X X X X X X X X X X X X X X X X X X X X X X X 39 220 141 80 221 9 208 109 57 33 22 242 132 149 7 105 X X X X X X X X X X X X X X X X X X X X X X X X X X 217 199 154 87 215 92 85 32 6 116 140 55 204 170 107 249 X X X X X X X X X X X X X X X X X X X X X X X X X X X

For each value of counter: **DataID value to be used** For for a message with length [bytes]: **" ": not yet assigned , "X": not allowed**

 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

# 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 123 44 207 110 247 221 164 69 102 94 224 33 77 84 71 145 X X X X X X X X X X X X X X X X X X X X X X 72 140 188 191 183 235 207 216 177 136 50 65 234 221 41 142 X X X X X X X X X X X X X X X X X X X X X X X 179 103 152 212 130 52 83 114 190 240 161 134 74 100 109 225 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 242 68 171 115 2 48 117 46 127 167 75 174 4 64 140 150 X X X X X X X X X X X X X X X X X X X X X X X X X 190 14 43 77 68 238 96 25 218 115 146 3 153 175 48 143 X X X X X X X X X X X X X X X X X X X 208 149 114 228 19 225 15 6 31 236 163 117 78 45 82 239 X X X X X X X X X X X X X X X X X X X X X X 149 228 225 6 236 117 45 239 182 195 79 64 34 26 123 89 X X X X X X X X X X X X X X X X X X X X X X X X X X 103 212 52 114 240 134 100 225 14 168 148 31 205 183 105 117 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 249 120 164 125 74 84 42 196 214 205 58 192 41 128 180 215 X X X X X X X X X X X X X X X X X X X X X X X 185 193 147 96 225 119 191 175 181 117 53 159 215 216 182 179 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 205 22 113 223 248 13 243 59 11 190 154 194 206 163 8 18 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 79 177 106 245 175 176 246 173 205 179 17 78 32 151 224 21 X X X X X X X X X X X X X X X X X X X X X X X X X X X 198 16 247 197 218 94 74 165 71 50 67 97 172 205 60 233 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 116 155 146 66 18 112 62 74 95 181 178 98 228 126 132 205 X X X X X X X X X X X X X X X X X X X X X X X X X 31 182 25 39 156 143 162 220 49 207 74 141 194 184 150 80 X X X X X X X X X X X X X X X X X X X X X X

For each value of counter: **DataID value to be used** For for a message with length [bytes]: **" ": not yet assigned , "X": not allowed**

 104 41 175 162 239 179 91 184 224 89 126 103 99 35 67 208 X X X X X X X X X X X X X X X X X X X X X X X 27 232 124 248 141 139 21 190 4 9 192 8 95 185 57 14 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 70 237 56 17 30 76 233 169 10 219 7 217 191 4 125 121 X X X X X X X X X X X X X X X X X X X X X X X X X X X 162 184 103 208 206 212 200 149 52 214 36 114 106 131 240 228 X X X X X X X X X X X X X X X X X X X X X X X X X X X 189 37 166 71 70 91 157 229 142 237 141 35 48 20 56 186 X X X X X X X X X X X X X X X X X X X X X X 86 204 21 138 208 185 2 137 209 149 234 193 219 167 114 104 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 43 238 218 3 48 50 159 49 60 174 95 187 213 224 51 29 X X X X X X X X X X X X X X X X X X X X X X X 159 224 232 152 220 248 204 52 139 80 196 190 112 138 9 134 X X X X X X X X X X X X X X X X X X X X X X X 114 225 31 117 82 182 136 64 25 123 210 39 223 178 156 67 X X X X X X X X X X X X X X X X X X X X X X X X 53 30 120 219 106 125 251 231 84 176 35 196 136 144 205 161 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 135 218 170 50 127 60 27 187 237 51 110 202 23 232 62 251 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 102 7 151 244 35 81 168 2 118 200 8 72 187 82 83 167 X X X X X X X X X X X X X X X X X X X X X X X X X X 100 183 104 136 92 41 37 178 175 55 51 162 243 71 239 24 X X X X X X X X X X X X X X X X X X X X X X 101 28 36 118 204 243 68 230 148 138 203 163 17 115 185 188 X X X X X X X X X X X X X X X X X X X X X X X X X X 35 200 83 131 217 100 213 15 137 199 171 183 101 63 154 45 X X X X X X X X X X X X X X X X X X X X X X X X 122 23 167 189 12 88 226 37 191 5 25 166 211 95 45 71 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 77 25 3 143 46 49 179 141 187 150 98 29 198 103 54 9 X X X X X X X X X X X X X X X X X X X X X X X X X 225 117 182 64 123 39 178 67 143 44 106 220 59 24 207 130 X X X X X X X X X X X X X X X X X X X X X X X 45 26 178 56 249 24 97 76 184 120 246 10 188 133 164 217 X X X X X X X X X X X X X X X X X X X X X 247 94 71 97 60 229 180 133 35 202 80 186 46 113 17 108 X X X X X X X X X X X X X X X X X X X X X X X 139 8 241 43 211 135 147 238 85 171 195 218 145 119 158 3 X X X X X X X X X X X X X X X X X X X X X X X X 93 107 195 146 194 226 53 112 44 75 41 95 114 30 16 98 X X X X X X X X X X X X X X X X X X X X X X 195 226 44 95 16 110 120 157 221 197 179 69 31 125 94 20 X X X X X X X X X X X X X X X X X X X X X X X X 64 67 220 130 110 80 10 240 9 69 78 109 181 90 33 168 X X X X X X X X X X X X X X X X X X X X X X X 222 12 15 5 227 45 16 70 136 1 46 26 81 197 32 237 X X X X X X X X X X X X X X X X X X X X X X X X X X X 9 242 211 68 244 171 225 115 158 2 194 48 233 117 72 46 X X X X X X X X X X X X X X X X X X X X X X X X X X X 207 221 102 33 71 7 214 201 151 229 248 244 3 19 35 122 X X X X X X X X X X X X X X X X X X X X X 23 189 88 37 5 166 95 71 216 70 143 91 171 157 26 229 X X X X X X X X X X X X X X X X X X X X X X 166 91 142 35 56 58 145 200 204 76 57 83 51 73 10 131 X X X X X X X X X X X X X X X X X X X X X X X X 92 55 239 250 146 89 237 164 67 112 65 206 193 17 95 84 X X X X X X X X X X X X X X X X X X X X X X X X X X 11 198 63 16 135 247 66 197 37 218 64 94 105 74 170 165 X X X X X X X X X X X X X X X X X X X X X X 194 75 16 132 238 197 106 129 94 3 89 165 82 176 50 124 X X X X X X X X X X X X X X X X X X X X X X X X X 129 124 233 139 29 4 34 8 108 57 19 241 110 209 144 43 X X X X X X X X X X X X X X X X X X X X X X 180 113 153 13 139 11 148 194 213 8 228 198 130 99 241 75 X X X X X X X X X X X X X X X X X X X X X X 223 59 194 18 14 75 79 181 16 77 55 132 19 177 238 27 X X X X X X X X X X X X X X X X X X X X X X

 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

# 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 109 105 68 172 122 115 6 156 48 23 18 46 139 239 167 207 X X X X X X X X X X X X X X X X X X X X X X 187 251 42 144 101 128 190 47 121 28 73 234 71 14 36 158 X X X X X X X X X X X X X X X X X X X X X X 233 4 108 241 144 203 59 135 12 47 82 85 33 18 234 218 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 174 54 61 246 216 101 80 151 160 142 233 28 170 109 86 81 X X X X X X X X X X X X X X X X X X X X X X X X X 213 63 189 247 85 37 112 94 166 170 39 71 68 98 70 97 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 18 181 132 27 25 129 245 232 165 143 164 124 195 173 49 248 X X X X X X X X X X X X X X X X X X X X X X X X X 97 133 186 108 42 222 13 203 131 128 105 12 102 194 121 85 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 76 217 90 199 196 154 203 87 228 215 72 92 86 85 93 32 X X X X X X X X X X X X X X X X X X X X X X X X 193 96 119 175 117 159 216 179 27 64 30 224 116 142 39 103 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 246 151 28 81 58 118 105 72 243 83 241 230 202 172 138 140 X X X X X X X X X X X X X X X X X X X X X X X X X 212 114 134 225 168 31 183 117 77 82 99 182 22 136 172 64 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 16 197 94 165 50 97 205 233 229 187 130 133 156 22 202 4 X X X X X X X X X X X X X X X X X X X X X X X X 141 9 57 242 7 211 114 68 47 244 13 171 165 225 81 115 X X X X X X X X X X X X X X X X X X X X X X X X X X 125 196 192 215 22 93 234 116 236 223 100 107 184 40 13 155 X X X X X X X X X X X X X X X X X X X X X X X 107 146 226 112 75 95 30 98 110 132 162 157 225 219 197 180 X X X X X X X X X X X X X X X X X X X X 25 143 49 141 150 29 103 9 251 102 180 57 16 212 246 242 X X X X X X X X X X X X X X X X X X X X X X X X X X 90 154 228 92 93 6 5 55 117 107 188 239 21 70 195 250 X X X X X X X X X X X X X X X X X X X X X X X X X X 4 241 203 135 47 85 18 218 5 158 123 170 201 181 40 50 X X X X X X X X X X X X X X X X X X X X X X X X X X 118 230 163 188 137 79 46 235 210 104 170 177 121 150 96 65 X X X X X X X X X X X X X X X X X X X X X X X X X X X 244 2 72 167 131 140 123 88 188 15 238 191 144 44 183 166 X X X X X X X X X X X X X X X X X X X X X X X X X 134 31 77 182 172 25 41 39 3 156 66 143 13 162 46 220 X X X X X X X X X X X X X X X X X X X X X X X X 29 57 144 211 151 47 134 171 234 81 11 158 97 31 118 48 X X X X X X X X X X X X X X X X X X X X X X X X 227 1 32 53 99 249 50 30 250 210 166 120 100 187 66 219 X X X X X X X X X X X X X X X X X X X X X X X X X 192 93 236 107 13 195 1 146 123 194 104 226 212 53 198 112 X X X X X X X X X X X X X X X X X X X X X X X X X 40 38 53 62 79 30 49 126 120 177 71 219 15 29 106 160 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 163 79 210 177 96 106 54 245 74 175 237 176 87 246 159 173 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 250 164 206 84 98 214 169 192 240 180 204 19 175 121 20 93 X X X X X X X X X X X X X X X X X X X X X X X X X X X 224 152 248 52 80 190 138 134 8 109 215 14 98 137 242 31 X X X X X X X X X X X X X X X X X X X X X X X X X X X 13 194 198 75 43 16 210 132 247 238 239 197 168 106 218 129 X X X X X X X X X X X X X X X X X X X X X X X X 211 171 158 48 72 127 182 174 38 140 16 51 108 39 188 54 X X X X X X X X X X X X X X X X X X X X X X X X 1 53 249 30 210 120 187 219 164 106 91 125 183 251 74 231 X X X X X X X X X X X X X X X X X X X X X X X X X X 137 104 96 41 6 175 166 162 159 239 62 179 148 91 64 184 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 160 36 161 243 21 148 171 163 116 185 12 99 76 48 209 79 X X X X X X X X X X X X X X X X X X X X 19 236 82 195 11 123 32 226 156 198 96 44 52 249 63 95 X X X X X X X X X X X X X X X X X X X X X X X X X X 99 210 66 106 119 74 61 176 98 159 56 205 92 101 27 78 X X X X X X X X X X X X X X X X X X X X X X X X X X X 146 112 95 98 132 157 219 180 69 129 184 20 117 231 165 113 X X X X X X X X X X X X X X X X X X X X X X X 71 229 35 186 17 200 153 222 83 169 242 131 54 11 217 12 X X X X X X X X X X X X X X X X X X X X X X X X X X X 55 250 89 164 112 206 17 84 130 98 86 214 96 169 157 192 X X X X X X X X X X X X X X X X X X X X X X 203 85 5 170 40 70 132 60 26 38 207 237 2 129 53 202 X X X X X X X X X X X X X X X X X X X X X X X X X X X 165 233 133 4 251 108 223 241 222 144 168 203 221 59 128 135 X X X X X X X X X X X X X X X X X X X X X X X X X 3 49 187 29 54 251 152 57 42 246 20 144 247 52 101 211 X X X X X X X X X X X X X X X X X X X X X X X X 218 50 60 187 51 202 232 251 17 61 69 42 189 248 126 144 X X X X X X X X X X X X X X X X X X 238 3 50 49 174 187 224 29 202 54 157 251 63 152 61 57 X X X X X X X X X X X X X X X X X X X X X X X 82 123 156 44 63 207 250 110 150 247 159 221 14 164 37 69 X X X X X X X X X X X X X X X X X X X X X X X X 133 108 222 203 128 12 194 85 15 234 172 5 7 75 227 170 X X X X X X X X X X X X X X X X X X X X X X X X 65 86 173 204 184 21 244 138 34 208 128 185 30 2 212 137 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 239 89 67 206 95 130 76 214 80 157 173 240 119 217 69 19 X X X X X X X X X X X X X X X X X X X X X X X 61 101 160 28 86 36 242 118 161 204 108 243 237 68 21 230 X X X X X X X X X X X X X X X X X X X X X X X X X X X 119 159 27 224 39 232 86 152 124 220 125 248 146 204 141 52 X X X X X X X X X X X X X X X X X X X X X X X X X X 231 161 215 148 34 116 158 99 107 209 15 155 10 127 59 210 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X

For each value of counter: **DataID value to be used** For for a message with length [bytes]: **" ": not yet assigned , "X": not allowed**

 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

# 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 200 131 100 15 199 183 63 45 104 87 48 136 28 247 92 26 X X X X X X X X X X X X X X X X X X X X X X X X 219 231 196 161 78 215 47 148 93 34 131 116 24 158 223 99 X X X X X X X X X X X X X X X X X X X X X X X 140 191 235 216 136 65 221 142 245 178 187 86 40 33 162 58 X X X X X X X X X X X X X X X X X X X X X X X X X X 42 128 121 234 36 227 43 40 87 243 23 1 35 238 148 38 X X X X X X X X X X X X X X X X X X X X X 169 121 199 227 161 87 135 1 92 148 167 32 58 218 116 53 X X X X X X X X X X X X X X X X X X X X X X X X X 63 247 37 94 170 71 98 97 91 60 220 229 115 180 237 133 X X X X X X X X X X X X X X X X X X X X X X X X X 44 110 221 69 94 33 84 145 7 97 152 201 25 192 229 73 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 69 145 201 73 133 122 93 213 2 108 134 23 141 107 222 63 X X X X X X X X X X X X X X X X X X X X X X X X X X 106 176 205 78 224 22 28 34 113 152 217 223 250 118 248 209 X X X X X X X X X X X X X X X X X X X X X X X 36 243 148 163 185 99 48 79 155 193 5 210 217 174 147 177 X X X X X X X X X X X X X X X X X X X X X X X X 243 163 99 79 193 210 174 177 66 96 70 106 199 54 119 245 X X X X X X X X X X X X X X X X X X X X X X X X X 167 88 191 166 45 216 110 91 65 26 49 142 158 69 178 35 X X X X X X X X X X X X X X X X X X X X X X X X X X X X

 62 126 219 160 245 231 57 36 196 173 186 161 26 211 78 243 X X X X X X X X X X X X X X X X X X X X X X X X 151 81 118 72 83 230 172 140 163 100 135 188 42 156 137 191 X X X X X X X X X X X X X X X X X X X X X 232 248 139 190 9 8 185 14 241 242 93 43 157 193 211 77 X X X X X X X X X X X X X X X X X X X X X X X X X 5 70 26 237 53 56 165 17 24 30 102 76 140 233 120 169 X X X X X X X X X X X X X X X X X X X X X X X X X 127 51 62 61 235 126 141 101 219 65 97 160 5 9 245 28 X X X X X X X X X X X X X X X X X X X X X X X X X 161 148 116 99 209 155 127 210 146 147 45 66 90 51 18 106 X X X X X X X X X X X X X X X X X X X X X X 154 92 6 55 107 239 70 250 64 146 235 89 185 237 226 164 X X X X X X X X X X X X X X X X X X X X X X X X X X

For each value of counter: **DataID value to be used** For for a message with length [bytes]: **" ": not yet assigned , "X": not allowed**

 235 65 245 86 162 173 7 204 78 184 42 21 53 244 103 138 X X X X X X X X X X X X X X X X 14 77 238 25 115 3 175 143 50 46 112 49 11 179 174 141 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 21 185 209 193 114 147 140 96 18 225 1 119 196 191 31 175 X X X X X X X X X X X X X X X X X X X X X X X X X 12 5 45 70 1 26 197 237 178 53 150 56 72 165 249 17 X X X X X X X X X X X X X X X X X X X X X X X X X 126 160 231 36 173 161 211 243 215 21 222 148 56 171 34 163 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 136 178 162 24 250 184 229 10 103 164 101 208 79 186 206 90 X X X X X X X X X X X X X X X X X X X X X X X X 95 157 69 20 165 145 196 153 201 233 212 73 39 215 133 11 X X X X X X X X X X X X X X X X X X X X X 177 245 176 173 179 78 151 21 22 103 169 34 249 81 152 185 X X X X X X X X X X X X X X X X X X X X X X X X X X X 57 211 47 171 81 158 31 48 40 72 198 127 133 182 230 174 X X X X X X X X X X X X X X X X X X X X X X 210 106 74 176 159 205 101 78 180 224 76 22 55 28 232 34 X X X X X X X X X X X X X X X X X X X X X X X X X X X 124 139 4 8 57 241 209 43 203 211 236 135 69 147 47 238 X X X X X X X X X X X X X X X X X X X X X X X X X X X

54 246 101 151 142 28 109 81 36 58 4 118 60 105 204 72 X X X X X X X X X X X X X X X X X X X X

 182 39 143 220 207 141 184 80 29 221 205 9 75 208 102 109 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 96 175 159 179 64 224 142 103 232 67 219 152 155 58 220 212 X X X X X X X X X X X X X X X X X X X X X X X X X X X 15 45 136 26 32 178 94 56 162 249 54 24 230 97 250 76 X X X X X X X X X X X X X X X X X X X X X X X X X 152 52 190 134 109 14 137 31 43 105 116 77 180 104 68 182 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 248 190 8 14 242 43 193 77 135 68 107 238 20 96 171 25 X X X X X X X X X X X X X X X X X X X X X X X X X 173 21 34 185 212 209 72 193 59 114 227 147 125 140 134 96 X X X X X X X X X X X X X X X X X X X X X X X X 51 61 126 101 65 160 9 28 231 86 133 36 70 242 173 118 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 28 118 243 230 138 163 115 188 99 137 85 79 169 46 193 235 X X X X X X X X X X X X X X X X X X X X X X X X X 236 195 123 226 198 44 249 95 207 16 175 110 134 120 247 157 X X X X X X X X X X X X X X X X X X X X X X X X X X 83 100 137 183 154 104 189 136 96 92 127 41 36 37 6 178 X X X X X X X X X X X X X X X X X X X X X X X X X X 158 127 38 51 188 62 143 61 30 235 94 126 12 141 177 101 X X X X X X X X X X X X X X X X X X X X X X X X X X 32 249 250 120 66 164 202 125 206 74 142 84 104 42 98 196 X X X X X X X X X X X X X X X X X X X X X X X X X X 181 27 129 232 143 124 173 248 233 141 84 139 226 21 29 190 X X X X X X X X X X X X X X X X X X X X X X X X 251 144 128 47 28 234 14 158 227 118 213 40 229 77 243 127 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 58 83 138 100 90 137 23 183 193 154 158 104 160 189 228 136 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 142 58 204 83 10 138 122 100 185 90 47 137 126 23 149 183 X X X X X X X X X X X X X X X X X X X X X X X X X X X 131 15 183 45 87 136 247 26 41 32 174 178 118 94 55 56 X X X X X X X X X X X X X X X X X X X X X X X X 153 11 213 198 241 63 155 16 189 135 117 247 109 66 85 197 X X X X X X X X X X X X X X X X X X X X X X X X X 73 213 23 63 203 189 146 247 88 85 182 37 242 112 5 94 X X X X X X X X X X X X X X X X X X X X X X X X X

 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

# 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42

 30 219 125 231 176 196 144 161 192 78 200 215 178 47 22 148 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 7 244 81 2 200 72 82 167 230 131 43 140 251 123 100 88 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 178 24 184 10 164 208 186 90 212 84 28 149 177 222 214 154 X X X X X X X X X X X X X X X X X X X X X X X X 132 129 165 124 49 233 78 139 133 29 214 4 44 34 251 8 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 237 17 76 169 219 217 4 121 90 231 244 199 216 241 196 227 X X X X X X X X X X X X X X X X X X X X X X X 214 19 168 236 153 82 87 195 172 11 193 123 152 32 213 226 X X X X X X X X X X X X X X X X X X X X 46 150 54 102 166 246 130 7 101 91 124 151 218 240 142 244 X X X X X X X X X X X X X X X X X X X X X X X X 75 132 197 129 3 165 176 124 97 49 206 233 123 78 187 139 X X X X X X X X X X X X X X X X X X X X X X X X 183 136 41 178 55 162 71 24 179 250 61 184 163 229 89 10 X X X X X X X X X X X X X X X X X X X X X X X X X 68 115 48 46 167 174 64 150 51 88 132 54 241 67 191 102 X X X X X X X X X X X X X X X X X X X X X X 67 130 80 240 69 109 90 168 242 145 34 105 27 154 201 82 X X X X X X X X X X X X X X X X X X X X X X 199 87 92 32 116 55 170 249 239 155 191 250 138 60 146 120 X X X X X X X X X X X X X X X X X X X X X X X X X X X 2 167 140 88 15 191 44 166 235 45 3 216 47 110 136 91 X X X X X X X X X X X X X X X X X X X X X X 121 227 87 1 148 32 218 53 55 99 88 249 83 50 155 30 X X X X X X X X X X X X X X X X X X X X X X X X X X 221 33 7 201 229 244 19 122 81 186 190 2 49 236 200 23 X X X X X X X X X X X X X X X X X X X X X X X 191 216 65 142 178 86 33 58 173 24 251 204 38 201 184 83 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 81 72 230 140 100 188 156 191 79 183 218 235 128 207 104 216 X X X X X X X X X X X X X X X X X X X X X X X X 88 166 216 91 26 142 69 35 86 56 29 58 127 145 24 200 X X X X X X X X X X X X X X X X X X X X X X X X X X 60 202 17 42 126 169 139 128 217 160 201 121 166 8 231 234 X X X X X X X X X X X X X X X X X X X X X 201 122 2 23 222 167 195 189 140 12 77 88 57 226 15 37 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 157 20 145 153 233 73 215 11 122 4 114 213 220 116 108 198 X X X X X X X X X X X X X X X X X X X X X X X X 115 46 174 150 88 54 67 102 61 166 129 246 135 130 216 7 X X X X X X X X X X X X X X X X X X X X X 48 174 51 54 191 61 220 246 126 216 165 101 85 80 65 151 X X X X X X X X X X X X X X X X X X X X X X X X X 206 214 240 19 20 168 199 236 105 153 185 82 224 87 73 195 X X X X X X X X X X X X X X X X X X X X X X X 145 73 122 213 108 23 107 63 167 203 31 189 9 146 12 247 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 245 173 78 21 103 34 81 185 223 212 121 209 120 72 52 193 X X X X X X X X X X X X X X X X X X X X X X X X X X 128 234 227 40 243 1 238 38 32 163 189 53 200 3 99 62 X X X X X X X X X X X X X X X X X X X X X X 170 60 237 202 62 17 124 42 76 126 33 169 88 139 219 128 X X X X X X X X X X X X X X X X X X X X X X X 78 34 223 209 52 59 230 147 194 134 87 18 84 188 14 119 X X X X X X X X X X X X X X X X X X X X X X X X 230 188 79 235 104 177 150 65 106 41 60 245 227 102 175 86 X X X X X X X X X X X X X X X X X X X X X X X 110 69 33 145 97 201 192 73 244 133 52 122 143 93 186 213 X X X X X X X X X X X X X X X X X X X X X X X X X 155 66 112 74 181 98 126 205 157 27 24 180 6 160 129 22 X X X X X X X X X X X X X X X X X X X X X X X X 215 116 107 155 59 146 38 66 226 18 136 112 149 62 75 74 X X X X X X X X X X X X X X X X X X X X X X X X X X 84 192 19 93 113 236 227 107 82 13 137 195 103 1 11 146 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 91 35 58 200 76 83 73 131 138 217 211 100 61 213 90 15 X X X X X X X X X X X X X X X X X X X X X X X X 175 179 224 103 67 152 58 212 248 130 231 52 66 83 80 114 X X X X X X X X X X X X X X X X X X X X X X X X X X X X 148 99 155 210 147 66 51 106 112 119 26 74 154 61 181 176 X X X X X X X X X X X X X X X X X X X X X X X 204 138 185 137 149 193 167 104 147 228 40 96 231 88 225 41 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 113 13 11 194 8 198 99 75 63 43 6 16 240 210 135 132 X X X X X X X X X X X X X X X X X X X X X X X X 10 90 149 154 192 228 12 92 225 93 230 6 173 5 236 55 X X X X X X X X X X X X X X X X X X X X X X X X X X X 112 98 157 180 129 20 231 113 145 124 208 153 64 161 233 13 X X X X X X X X X X X X X X X X X X X X X X X X X X X 74 205 180 22 232 113 36 223 153 248 90 13 89 243 139 59 X X X X X X X X X X X X X X X X X X X X X X X X 26 56 24 76 120 10 133 217 208 125 151 90 235 108 84 199 X X X X X X X X X X X X X X X X X X X X X X 220 80 9 109 33 242 149 105 211 201 223 68 129 228 244 172 X X X X X X X X X X X X X X X X X X X X X X X X 196 215 93 116 223 107 40 155 195 59 183 146 208 38 194 66 X X X X X X X X X X X X X X X X X X X X X X X X X 85 170 70 60 38 237 129 202 56 62 221 17 167 124 30 42 X X X X X X X X X X X X X X X X X X X X X 130 240 109 168 145 105 154 82 68 73 209 172 232 92 122 123 X X X X X X X X X X X X X X X X X X X X X X X X X X 52 134 14 31 105 77 104 182 238 172 155 25 113 41 115 39 X X X X X X X X X X X X X X X X X X X X X X X X X X 59 18 75 181 77 132 177 27 197 25 250 129 236 245 3 232 X X X X X X X X X X X X X X X X X X X X X X X X X X X X X X 143 141 29 9 102 57 212 242 144 7 113 211 197 114 151 68 X X X X X X X X X X X X X X X X X X X X X X X X X

For each value of counter: **DataID value to be used** For for a message with length [bytes]: **" ": not yet assigned , "X": not allowed**

205 of 205 Document ID 428:AUTOSAR\_SWS\_E2ELibrary - AUTOSAR confidential -

**[SWS\_E2E\_NA\_00294]**⌈ These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00005, SRS\_BSW\_00006,

<span id="page-204-0"></span>SRS\_LIBS\_00017, SRS\_LIBS\_00018, SRS\_LIBS\_08518, SRS\_LIBS\_08521, SRS\_LIBS\_08525, SRS\_LIBS\_08526)

SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00158, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00168, SRS\_BSW\_00172, SRS\_BSW\_00300, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00304, SRS\_BSW\_00305, SRS\_BSW\_00306, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00310, SRS\_BSW\_00312, SRS\_BSW\_00314, SRS\_BSW\_00318,SRS\_BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_00327, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00333, SRS\_BSW\_00334, SRS\_BSW\_00335, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00346, SRS\_BSW\_00347, SRS\_BSW\_00348, SRS\_BSW\_00350, SRS\_BSW\_00351, SRS\_BSW\_00353, SRS\_BSW\_00357, SRS\_BSW\_00358, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00361, SRS\_BSW\_00369, SRS\_BSW\_00371, SRS\_BSW\_00373, SRS\_BSW\_00374, SRS\_BSW\_00375, SRS\_BSW\_00377, SRS\_BSW\_00378, SRS\_BSW\_00379, SRS\_BSW\_00380, SRS\_BSW\_00381, SRS\_BSW\_00383, SRS\_BSW\_00384, SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00401, SRS\_BSW\_00402, SRS\_BSW\_00403, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00406, SRS\_BSW\_00407, SRS\_BSW\_00408, SRS\_BSW\_00409, SRS\_BSW\_00410, SRS\_BSW\_00411, SRS\_BSW\_00412, SRS\_BSW\_00413, SRS\_BSW\_00414, SRS\_BSW\_00415, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00419, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_00439, SRS\_BSW\_00440, SRS\_BSW\_00441, SRS\_BSW\_00447, SRS\_BSW\_00448, SRS\_BSW\_00449, SRS\_BSW\_00450, SRS\_BSW\_00451, SRS\_BSW\_00452, SRS\_BSW\_00453, SRS\_BSW\_00454, SRS\_BSW\_00456, SRS\_BSW\_00457, SRS\_BSW\_00458, SRS\_BSW\_00459, SRS\_BSW\_00460, SRS\_BSW\_00461, SRS\_BSW\_00462, SRS\_BSW\_00463, SRS\_BSW\_00464, SRS\_BSW\_00465, SRS\_BSW\_00466, SRS\_BSW\_00467, SRS\_BSW\_00469, SRS\_BSW\_00470, SRS\_BSW\_00471, SRS\_BSW\_00472, SRS\_BSW\_00473, SRS\_BSW\_00477, SRS\_BSW\_00478, SRS\_BSW\_00479, SRS\_BSW\_00480, SRS\_BSW\_00481, SRS\_BSW\_00482, SRS\_BSW\_00483, SRS\_E2E\_08535, SRS\_LIBS\_00001, SRS\_LIBS\_00002, SRS\_LIBS\_00003, SRS\_LIBS\_00004, SRS\_LIBS\_00005, SRS\_LIBS\_00007, SRS\_LIBS\_00008, SRS\_LIBS\_00009, SRS\_LIBS\_00010, SRS\_LIBS\_00011, SRS\_LIBS\_00012, SRS\_LIBS\_00013, SRS\_LIBS\_00015, SRS\_LIBS\_00016,

**14 Not applicable requirements**