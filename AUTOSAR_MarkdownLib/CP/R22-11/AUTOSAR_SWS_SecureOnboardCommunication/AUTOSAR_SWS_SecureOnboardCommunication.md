Minor corrections / clarifications /

Minor corrections / clarifications /

 Added Security Events for IdsM Added additional freshness value

 Added separate Mainfunction container for multi core

Minor corrections / clarifications /

Changed Document Status from

 Added option to send default authentication information Added an authentic PDU length

Added new options to override the

Minor corrections / clarifications /

Changed Document Status from

editorial changes; For details please refer to the Change Documentation

Final to published

verification status

Final to published

editorial changes; For details please refer to the Change Documentation

editorial changes

editorial changes

use case

header

Onboard Communication

**Document Title** Specification of Secure

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11 AUTOSAR

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 654

1 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

 Handle Dynamic length PDUs Added option to send wrong Authentication Information

application.

11).

Provide failed verification status to

Minor corrections / clarifications /

 Clarify new authentication data layout with optional parameters.

Clarified the details for SW-C

Handle freshness in external

freshness manager

an additional message

Increase minimum value of

keyID of the interface

Initial Release

Minor corrections / clarifications /

editorial changes; For details please refer to the Change Documentation.

Freshness Value Manager (Section

editorial changes; For details please refer to the Change Documentation.

New feature to send authenticator in

Secured diagnostic communication

parameter AuthInfoTxLength to 1 Changed the type of the parameter

SecOC\_AssociateKey() to uint16

editorial changes; For details please refer to the Change Documentation

Minor corrections / clarifications /

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release

Management

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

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

3 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

1 [Introduction and functional overview..................................................................8](#page-7-0) 2 [Acronyms, abbreviations and definitions..........................................................10](#page-9-0)

2.1 Acronyms and abbreviations [.........................................................................10](#page-9-1) 2.2 Definitions [......................................................................................................10](#page-9-2)

3 [Related documentation.....................................................................................12](#page-11-0)

4 Constraints and assumptions [...........................................................................14](#page-13-0)

5 [Dependencies to other modules.......................................................................15](#page-14-0)

6 [Requirements traceability.................................................................................17](#page-16-0) 7 Functional specification [....................................................................................29](#page-28-0)

7.1 Specification of the security solution [.............................................................29](#page-28-1) 7.1.1 [Basic entities of the security solution......................................................30](#page-29-0) 7.1.2 [Authentication of I-PDUs.........................................................................39](#page-38-0) 7.1.3 [Verification of I-PDUs..............................................................................41](#page-40-0) 7.1.4 [Adaptation in case of asymmetric approach...........................................44](#page-43-0) 7.2 Relationship to PduR [.....................................................................................44](#page-43-1) 7.3 Initialization [....................................................................................................45](#page-44-0) 7.4 [Authentication of outgoing PDUs...................................................................46](#page-45-0) 7.4.1 [Authentication during direct transmission](#page-47-0) ...............................................48 7.4.2 [Authentication during triggered transmission..........................................50](#page-49-0) 7.4.3 [Authentication during transport protocol transmission............................52](#page-51-0) 7.4.4 [Error handling and cancelation of transmission......................................54](#page-53-0) 7.5 Verification of incoming PDUs [.......................................................................56](#page-55-0) 7.5.1 [Verification during bus interface reception..............................................58](#page-57-0) 7.5.2 [Verification during transport protocol reception](#page-58-0) ......................................59 7.5.3 [Skipping Authentication for Secured I-PDUs at SecOC](#page-61-0) .........................62 7.5.4 [Error handling and discarding of reception.............................................62](#page-61-1) 7.6 [Gateway functionality.....................................................................................63](#page-62-0) 7.7 Multicore Distribution [.....................................................................................64](#page-63-0) 7.8 Security Events [..............................................................................................64](#page-63-1) 7.9 [Error Classification.........................................................................................65](#page-64-0) 7.9.1 Development Errors [................................................................................65](#page-64-1) 7.9.2 Runtime Errors [........................................................................................65](#page-64-2) 7.9.3 [Transient Faults.......................................................................................65](#page-64-3) 7.9.4 Production Errors [....................................................................................65](#page-64-4)

5.1 [Dependencies to PduR..................................................................................15](#page-14-1) 5.2 Dependencies to CSM [...................................................................................15](#page-14-2) 5.3 [Dependencies to the RTE..............................................................................15](#page-14-3)

4.1 Applicability to car domains [...........................................................................14](#page-13-1) 4.2 SomeIpTp constraints [....................................................................................14](#page-13-2)

3.1 [Input documents.............................................................................................12](#page-11-1) 3.2 [Related standards and norms........................................................................13](#page-12-0) 3.3 [Related specification......................................................................................13](#page-12-1)

**Table of contents**

4 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

8.8.3 [Client Server Interfaces...........................................................................95](#page-94-0) 8.8.4 Ports [......................................................................................................104](#page-103-0) 8.8.5 Implementation Data Types [..................................................................105](#page-104-0)

9 [Sequence diagrams........................................................................................109](#page-108-0)

10 Configuration specification [.............................................................................120](#page-119-0)

10.1 [Containers and configuration parameters](#page-119-1) ................................................120 10.1.1 [SecOC................................................................................................122](#page-121-0) 10.1.2 [SecOCGeneral...................................................................................124](#page-123-0) 10.1.3 SecOCMainFunctionRx [.....................................................................131](#page-130-0) 10.1.4 [SecOCMainFunctionTx......................................................................132](#page-131-0) 10.1.5 [SecOCSameBufferPduCollection......................................................133](#page-132-0) 10.1.6 [SecOCRxPduProcessing...................................................................134](#page-133-0) 10.1.7 [SecOCRxSecuredPduLayer..............................................................144](#page-143-0) 10.1.8 SecOCRxSecuredPdu [.......................................................................144](#page-143-1) 10.1.9 SecOCRxAuthenticPduLayer [............................................................147](#page-146-0) 10.1.10 SecOCRxSecuredPduCollection [.......................................................148](#page-147-0) 10.1.11 [SecOCRxCryptographicPdu..............................................................150](#page-149-0) 10.1.12 [SecOCRxAuthenticPdu......................................................................151](#page-150-0) 10.1.13 SecOCTxPduProcessing [...................................................................153](#page-152-0) 10.1.14 [SecOCTxAuthenticPduLayer.............................................................160](#page-159-0) 10.1.15 SecOCTxSecuredPduLayer [..............................................................161](#page-160-0) 10.1.16 [SecOCTxSecuredPdu........................................................................162](#page-161-0) 10.1.17 SecOCTxSecuredPduCollection [.......................................................164](#page-163-0) 10.1.18 [SecOCTxAuthenticPdu......................................................................164](#page-163-1) 10.1.19 SecOCTxCryptographicPdu [..............................................................166](#page-165-0) 10.1.20 [SecOCUseMessageLink....................................................................167](#page-166-0) 10.1.21 [SecOCTxPduSecuredArea................................................................168](#page-167-0) 10.1.22 SecOCRxPduSecuredArea [...............................................................170](#page-169-0) 10.2 [Published Information...............................................................................171](#page-170-0)

9.1 [Authentication of outgoing PDUs.................................................................110](#page-109-0) 9.1.1 [Authentication during direct transmission.............................................110](#page-109-1) 9.1.2 [Authentication during triggered transmission........................................111](#page-110-0) 9.1.3 [Authentication during transport protocol transmission..........................112](#page-111-0) 9.1.4 [Authentication with upper layer transport protocol](#page-113-0) ...............................114 9.2 Verification of incoming PDUs [.....................................................................115](#page-114-0) 9.2.1 Verification [during direct reception........................................................115](#page-114-1) 9.2.2 [Verification during transport protocol reception](#page-115-0) ....................................116 9.2.3 [Verification with upper layer transport protocol.....................................117](#page-116-0) 9.3 Re-authentication Gateway [.........................................................................118](#page-117-0) 9.4 Freshness Handling [.....................................................................................119](#page-118-0)

6 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

11 [Annex A: Application hints for the development of SW-C Freshness Value](#page-171-0) 

[Manager..........................................................................................................172](#page-171-0)

11.1 [Overview of freshness value construction................................................172](#page-171-1) 11.2 [Freshness Value Based on Single Freshness Counter](#page-171-2) ...........................172 11.3 [Freshness Value Based on Single Freshness Timestamp](#page-172-0) ......................173 11.4 [Freshness Value Based on Multiple Freshness Counters \(Prerequisite:](#page-174-0)  Truncated Freshness Value) [.................................................................................175](#page-174-0) 11.4.1 Definition of [Freshness Value............................................................177](#page-176-0)

11.4.2 Synchronization Message Format [.....................................................181](#page-180-0) 11.4.3 [Processing of FV Management Master](#page-180-1) .............................................181 11.4.4 [Processing of Slave ECUs.................................................................182](#page-181-0)

11.5 Freshness Value [Based on Multiple Freshness Counters \(Prerequisite:](#page-187-0)  [Complete Freshness Value\)..................................................................................188](#page-187-0) 11.5.1 [Definition of Freshness Value............................................................189](#page-188-0) 11.5.2 [Processing of Sender ECU and FV Management Master ECU........191](#page-190-0) 11.5.3 Processing of Receiver ECU [.............................................................193](#page-192-0)

A Not applicable requirements [..................................................................................197](#page-196-0)

7 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

<span id="page-7-0"></span>1 Introduction and functional overview

asymmetric authentication approaches can be used.

module.

This specification is the AUTOSAR Secure Onboard Communication (SecOC) module Software Specification. It is based on AUTOSAR SecO[C\[5\]](#page-11-2) and specifies how the requirements of the AUTOSAR SecOC SRS shall be realized. It describes the basic security features, the functionality and the API of the AUTOSAR SecOC

The SecOC module aims for resource-efficient and practicable authentication mechanisms for critical data on the level of PDUs. The authentication mechanisms shall be seamlessly integrated with the current AUTOSAR communication systems. The impact with respect to resource consumption should be as small as possible in order to allow protection as add-on for legacy systems. The specification is based on the assumption that mainly symmetric authentication approaches with message authentication codes (MACs) are used. They achieve the same level of security with much smaller keys than asymmetric approaches and can be implemented compactly and efficiently in software and in hardware. However, the specification provides the necessary level of abstraction so that both, symmetric approaches as well as

The SecOC module integrates on the level of the AUTOSAR PduR. **[Figure 1](#page-7-1)** shows the

integration of the SecOC module as part of the Autosar communication stack.

8 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Figure 1: Integration of the SecOC BSW**

<span id="page-7-1"></span>In this setting,PduR is responsible to route incoming and outgoing security related I-PDUs to the SecOC module. The SecOC module shall then add or process the security relevant information and shall propagate the results in the form of an I-PDU back to the PduR. PduR is then responsible to further route the I-PDUs.Moreover, the SecOC module makes use of the cryptographic services provided by the CSM and interacts with the Rte to allow key and counter management. The SecOC

module shall support all kind of communication paradigms and principles that are supported by PduR, especially Multicast communications, Transport Protocols and the PduR Gateway. The following sections provide a detailed specification of SecOC

interfaces, functionality and configuration.

9 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

<span id="page-9-0"></span>2 Acronyms, abbreviations and definitions

<span id="page-9-1"></span>**2.1 Acronyms and abbreviations**

FV Freshness Value FM Freshness Manager

*Description:*

SecOC Secure Onboard Communication MAC Message Authentication Code

Secured I-PDU.

PDU.

CSM The AUTOSAR Crypto Service Manager

*Abbreviation / Acronym:*

<span id="page-9-2"></span>**2.2 Definitions**

from [\[14\]](#page-11-3) are used:

Authentication Information

*Term: Description:*

10 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

Data integrity Data integrity is the property whereby data has not been altered in

For this document the definitions of data integrity, authentication, entity authentication, data origin, message authentication and transaction authentication

Authentic I-PDU An Authentic I-PDU is an arbitrary AUTOSAR I-PDU the content of

Authentication Authentication is a service related to identification. This function

modified, the source has changed).

by SecOC to realize the Secured I-PDU Authenticator Authenticator is data that is used to provide message

different properties and constraints.

which is secured during network transmission by means of the

The secured content comprises the complete I-PDU or a part of the I-

applies to both entities and information itself. Two parties entering into a communication should identify each other. Information delivered over a channel should be authenticated as to origin, date of origin, data content, time sent, etc. For these reasons, this aspect of cryptography is usually subdivided into two major classes: entity authentication and data origin authentication. Data origin authentication implicitly provides data integrity (for if a message is

The Authentication Information consists of a Freshness Value (or a part thereof) and an Authenticator (or a part thereof). Authentication Information are the additional pieces of information that are added

authentication. In general, the term Message Authentication Code (MAC) is used for symmetric approaches while the term Signature

an unauthorized manner since the time it was created, transmitted, or stored by an authorized source. To assure data integrity, one should have the ability to detect data manipulation by unauthorized parties. Data manipulation includes such things as insertion,

or Digital Signature refers to asymmetric approaches having

Data origin authentication is a type of authentication whereby a party is corroborated as the (original) source of specified data created at some (typically unspecified) time in the past. By

In unilateral authentication, one side proves identity. The requesting side is not even authenticated to the extent of proving that it is allowed to request authentication. In bilateral authentication, the requester is also authenticated at least (see below) to prove the privilege of requesting. There is an efficient and more secure way to authenticate both endpoints, based on the bilateral authentication described above. Along with the authentication (in the second message) requested initially by the receiver (in the first message), the sender also requests an authentication. The receiver sends a third message providing the authentication requested by the sender. This is only three messages (in contrast to four with two

Entity authentication is the process whereby one party is assured (through acquisition of corroborative evidence) of the identity of a second party involved in a protocol, and that the second has actually participated (i.e., is active at, or immediately prior to, the

Note: Entity authentication means to prove presence and operational readiness of a communication endpoint. This is for example often done by proving access to a cryptographic key and knowledge of a secret.It is necessary to do this without disclosing either key or secret.Entity authentication can be used to prevent record-and-replay attacks. Freshness of messages only complicates them by the need to record a lifetime and corrupt either senders or receivers (real-time) clock.Entity authentication is triggered by the receiver, i.e. the one to

Record and replay attacks on entity authentication are usually prevented by allowing the receiver some control over the authentication process.In order to prevent the receiver from using this control for steering the sender to malicious purposes or from determining a key or a secret ("oracle attack"), the sender can add more randomness.If not only access to a key (implying membership to a privileged group) but also individuality is to be proven, the sender additionally

Message authentication is a term used analogously with data origin authentication. It provides data origin authentication with respect to the original message source (and data integrity, but no uniqueness

Transaction authentication denotes message authentication augmented to additionally provide uniqueness and timeliness guarantees on data (thus preventing undetectable message

an Authentic I-PDU supplemented by additional Authentication

definition, data origin authentication includes data integrity.

deletion, and substitution.

unilateral messages).

time the evidence is acquired).

Data origin authentication

Distinction unilateral/ bilateral

authentication

Entity

authentication

Message authentication

Transaction authentication

11 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

Secured I-PDU A Secured I-PDU is an AUTOSAR I-PDU that contains Payload of

be convinced, while the sender has to react by convincing.

adds and authenticates its unique identification.

and timeliness guarantees).

Information.

replay).

<span id="page-11-0"></span>3 Related documentation

[1] AUTOSAR Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

[4] Specification of Communication

[6] Specification of I-PDU Multiplexer

AUTOSAR\_SWS\_PduRouter.pdf

[10] Software Component Template,

Surfaces, USENIX Security 2011

Cryptography. CRC Press, 1996.

[8] Specification of Crypt Service Manager

AUTOSAR\_SWS\_CryptoServiceManager.pdf

IEEE Symposium on Security and Privacy

[mplate\\_063/AUTOSAR\\_TPS\\_SystemTemplate.pdf](https://svn3.autosar.org/repos2/work/24_Sources/branches/R4.0/TPS_SystemTemplate_063/AUTOSAR_TPS_SystemTemplate.pdf)

[7] Specification of PDU Router

[9] System Template,

AUTOSAR\_SWS\_I-PDUMultiplexer.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] AUTOSAR General Requirements on Basic Software Modules

<span id="page-11-4"></span>[3] AUTOSAR General Specification for Basic Software Modules

AUTOSAR\_SWS\_COM - Specification of Communication

<span id="page-11-2"></span>[5] AUTOSAR SecOC Software Requirements Specification AUTOSAR\_SRS\_SecureOnboardCommunication.pdf

<span id="page-11-1"></span>**3.1 Input documents**

12 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

<span id="page-11-3"></span>[14] A. J. Menezes, P. C. van Oorschot, and S. A. Vanstone. Handbook of Applied

[https://svn3.autosar.org/repos2/work/24\\_Sources/branches/R4.0/TPS\\_SystemTe](https://svn3.autosar.org/repos2/work/24_Sources/branches/R4.0/TPS_SystemTemplate_063/AUTOSAR_TPS_SystemTemplate.pdf)

[https://svn3.autosar.org/repos2/work/24\\_Sources/branches/R4.0/TPS\\_SoftwareC](https://svn3.autosar.org/repos2/work/24_Sources/branches/R4.0/TPS_SoftwareComponentTemplate_062/AUTOSAR_TPS_SoftwareComponentTemplate.pdf) [omponentTemplate\\_062/AUTOSAR\\_TPS\\_SoftwareComponentTemplate.pdf](https://svn3.autosar.org/repos2/work/24_Sources/branches/R4.0/TPS_SoftwareComponentTemplate_062/AUTOSAR_TPS_SoftwareComponentTemplate.pdf)

[11] Koscher et al: Experimental Security Analysis of a Modern Automobile, 2010

[12] Checkoway et al: Comprehensive Experimental Analyses of Automotive Attack

[13] Auguste Kerckhoffs, 'La cryptographie militaire', Journal des sciences

militaires, vol. IX, pp. 5–38, Jan. 1883, pp. 161–191, Feb. 1883.

[15] Danny Dolev and Andrew C. Yao: On the security of public key protocols, In

<span id="page-12-2"></span>[16] M. Dworkin: Recommendation for Block Cipher Modes of Operation: The CMAC Mode for Authentication, U.S. Department of Commerce, Information Technology Laboratory (ITL), National Institute of Standards and Technology (NIST), Gaithersburg, MD, USA, NIST Special Publication 800-38B, 2005

[18] National Institute of Standards and Technology (NIST): FIPS-180-4, Secure

<span id="page-12-3"></span>[19] FIPS Pub 197: Advanced Encryption Standard (AES), U.S. Department of Commerce, Information Technology Laboratory (ITL), National Institute of

Processing Standards Publication, 2001, electronically available at

<http://csrc.nist.gov/publications/fips/fips197/fips-197.pdf>

Standards and Technology (NIST), Gaithersburg, MD, USA, Federal Information

AUTOSAR provides a General Specification on Basic Software (SWS BSW General)

Thus, the SWS BSW General specificatio[n\[3\]](#page-11-4) shall be considered as an additional

Hash Standard (SHS), March 2012, available electronically at <http://csrc.nist.gov/publications/fips/fips180-4/fips-180-4.pdf>

Foundations of Computer Science, SFCS 1981

[17] IEC 7498-1 The Basic Model, IEC Norm, 1994

<span id="page-12-0"></span>**3.2 Related standards and norms**

<span id="page-12-1"></span>**3.3 Related specification**

[\[3\],](#page-11-4) which is also valid for SecOC module

set of requirements for the AUTOSAR SecOC module.

13 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

<span id="page-13-0"></span>4 Constraints and assumptions

<span id="page-13-1"></span>**4.1 Applicability to car domains**

<span id="page-13-2"></span>**4.2 SomeIpTp constraints**

SecOC -> PduR -> SomeIpTp

SomeIpTp -> PduR -> SecOC

message segments is the following one:

This document is applicable for AUTOSAR release 4.3.

The SecOC module is used in all ECUs where secure communication is necessary.

The SecOC module can only be used to secure the whole SomeIpTp message and

The main reason why the SecOC cannot be used to secure SomeIpTp individual

 The SomeIpTp requires a call of SomeIpTp\_TriggerTransmit to create the SomIpTp header. The SecOC does not support the data provision via TriggerTransmit from the upper layer.

The SecOC module has not been specified to work with MOST and LIN communication networks. With MOST not being specifically supported, the

cannot be used to secure individual segments of a SomeIpTp message.

Following module sequence on transmission side is allowed:

Following module sequence on transmission side is not allowed:

applicability to multimedia and telematic car domains may be limited.

14 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

<span id="page-14-0"></span>5 Dependencies to other modules

**5.1 Dependencies to PduR**

interface modules.

**5.2 Dependencies to CSM**

namely

<span id="page-14-1"></span>configuration items are consistent between the modules.

the API of the communication interface modules,

the API of the Transport Protocol Modules,

<span id="page-14-2"></span>requires the respective API function of the PduR.

the MAC-generate interface (Csm\_MacGenerate),

the Signature-verify interface (Csm\_SignatureVerify),

the Signature-generate interface (Csm\_SignatureGenerate),

The API functions are specified in more detail in Section [0.](#page-67-1)

scheduler calling the functions SecOC\_MainFunctionRx and

the MAC-verify interface (Csm\_MacVerify),

<span id="page-14-3"></span>**5.3 Dependencies to the RTE**

SecOC\_VerificationStatusIndication

and SecOCMainFunctionPeriodTx.

 SecOC\_VerificationStatus SecOC\_VerifyStatusOverride.

This chapter lists all the features from other modules that are used by the AUTOSAR

The SecOC module depends on the API and capabilities of the PduR. It provides the

the API of the upper layer modules which process I-PDUs originating from communication

To serve the PduR with the results of the security processing, the SecOC module

The SecOC module depends on cryptographic algorithms that are provided in AUTOSAR by the CSM module. The SecOC module requires API functions to generate and verify Cryptographic Signatures or Message Authentication Codes,

SecOC module and functionalities that are provided by the AUTOSAR SecOC module to other modules. Because the SecOC module deals with I-PDUs that are

either sourced or sunk by other modules, care should be taken that shared

upper and lower layer API functions required by the PDU Router, namely

the API of the upper layer modules which use transport protocol modules,

15 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

SecOC\_MainFunctionTx at a period as configured in SecOCMainFunctionPeriodRx

The Rte includes the BSW-Scheduler. The SecOC module relies on the BSW-

The SecOC module provides an API with management functions. This API contains the following API functions that are provided as Service Interfaces by the RTE.

16 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

SWS\_SecOC\_00275

SWS\_SecOC\_00107

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_00106, SWS\_SecOC\_00269

<span id="page-16-0"></span>6 Requirements traceability

SRS\_BSW\_00003 All software modules shall

SRS\_BSW\_00004 All Basic SW Modules shall

SRS\_BSW\_00006 The source code of software

SRS\_BSW\_00007 All Basic SW Modules written

Standard.

SRS\_BSW\_00009 All Basic SW Modules shall

SRS\_BSW\_00010 The memory consumption of

platforms.

SRS\_BSW\_00101 The Basic Software Module

beings

SRS\_BSW\_00160 Configuration files of

SRS\_BSW\_00161 The AUTOSAR Basic

SRS\_BSW\_00005 Modules of the \mu C

provide version and identification information

perform a pre-processor check of the versions of all imported include files

Abstraction Layer (MCAL) may not have hard coded horizontal interfaces

modules above the \mu C Abstraction Layer (MCAL) shall not be processor and compiler dependent.

in C language shall conform to the MISRA C 2012

be documented according to

all Basic SW Modules shall be documented for a defined configuration for all supported

SRS\_BSW\_00158 - SWS\_SecOC\_NA\_00999

SRS\_BSW\_00162 The AUTOSAR Basic SWS\_SecOC\_NA\_00999

AUTOSAR Basic SW module shall be readable for human

Software shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

shall be able to initialize variables and hardware in a separate initialization function

a common standard.

the fulfillment of these.

The following table references the requirements specified i[n\[3\]](#page-11-4) and [\[5\]](#page-11-2) and links to

RS\_Ids\_00810 Basic SW security events SWS\_SecOC\_00115, SWS\_SecOC\_00273,

**Requirement Description Satisfied by**

17 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_00153

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_00103

Software shall provide a hardware abstraction layer

Modules shall provide configuration rules and constraints to enable plausibility checks

interrupt service routines shall be done by the Operating System, complex drivers or

tested by a function defined in a common API in the Basis-

Components shall provide information about their dependency from faults, signal qualities, driver

Basic-SW component that is not required in the ECU shall be configurable at pre-

is built inside the Basic Software Modules shall be compatible with the strategy

Modules shall be identified by an unambiguous name

Modules shall only import the

necessary information

Modules shall only export information needed by other

Modules shall use only AUTOSAR data types instead

of native C data types

Modules shall be compiler and platform independent

used in the system

SRS\_BSW\_00164 The Implementation of

modules

SRS\_BSW\_00167 All AUTOSAR Basic Software

SRS\_BSW\_00168 SW components shall be

SW

demands

compile-time

SRS\_BSW\_00172 The scheduling strategy that

SRS\_BSW\_00300 All AUTOSAR Basic Software

SRS\_BSW\_00301 All AUTOSAR Basic Software

SRS\_BSW\_00302 All AUTOSAR Basic Software

modules

SRS\_BSW\_00304 All AUTOSAR Basic Software

convention

convention

SRS\_BSW\_00306 AUTOSAR Basic Software

SRS\_BSW\_00307 Global variables naming

SRS\_BSW\_00305 Data types naming

SRS\_BSW\_00171 Optional functionality of a

SRS\_BSW\_00170 The AUTOSAR SW

18 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_91009

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_00106, SWS\_SecOC\_00107, SWS\_SecOC\_00112, SWS\_SecOC\_00113, SWS\_SecOC\_00122, SWS\_SecOC\_00124, SWS\_SecOC\_00125, SWS\_SecOC\_00126, SWS\_SecOC\_00127, SWS\_SecOC\_00128, SWS\_SecOC\_00129, SWS\_SecOC\_00130, SWS\_SecOC\_00152, SWS\_SecOC\_00157, SWS\_SecOC\_00161, SWS\_SecOC\_91008,

SRS\_BSW\_00308 AUTOSAR Basic Software

SRS\_BSW\_00309 All AUTOSAR Basic Software

reentrant

service routine

the header file

SRS\_BSW\_00314 All internal driver modules

SRS\_BSW\_00318 Each AUTOSAR Basic

SRS\_BSW\_00321 The version numbers of

SRS\_BSW\_00325 The runtime of interrupt

SRS\_BSW\_00327 Error values naming

convention

SRS\_BSW\_00328 All AUTOSAR Basic Software

SRS\_BSW\_00330 It shall be allowed to use

SRS\_BSW\_00331 All Basic Software Modules

SRS\_BSW\_00333 For each callback function it

SRS\_BSW\_00323 All AUTOSAR Basic Software

SRS\_BSW\_00312 Shared code shall be

Modules shall not define global data in their header files, but in the C file

Modules shall indicate all global data with read-only purposes by explicitly assigning the const keyword

shall separate the interrupt frame definition from the

Software Module file shall provide version numbers in

AUTOSAR Basic Software Modules shall be enumerated according specific rules

Modules shall check passed API parameters for validity

service routines and functions that are running in interrupt context shall be kept short

Modules shall avoid the duplication of code

macros instead of functions where source code is used and runtime is critical

shall strictly separate error and status information

shall be specified if it is called from interrupt context or not

SRS\_BSW\_00310 API naming convention SWS\_SecOC\_NA\_00999

19 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_91009

SWS\_SecOC\_00106

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_91008

SWS\_SecOC\_00112, SWS\_SecOC\_00113, SWS\_SecOC\_00122, SWS\_SecOC\_00127, SWS\_SecOC\_00128, SWS\_SecOC\_00129, SWS\_SecOC\_00130, SWS\_SecOC\_91008,

SWS\_SecOC\_00106, SWS\_SecOC\_00107, SWS\_SecOC\_00119, SWS\_SecOC\_00124, SWS\_SecOC\_00125, SWS\_SecOC\_00126, SWS\_SecOC\_00152, SWS\_SecOC\_00161

SWS\_SecOC\_00107, SWS\_SecOC\_00112,

SWS\_SecOC\_00101, SWS\_SecOC\_00114

SRS\_BSW\_00334 All Basic Software Modules

convention

able to shutdown

relevant error status

contains all needed

specification and

physical time unit

SRS\_BSW\_00346 All AUTOSAR Basic Software

SRS\_BSW\_00357 For success/failure of an API

SRS\_BSW\_00359 All AUTOSAR Basic Software

SRS\_BSW\_00360 AUTOSAR Basic Software

shall be defined

SRS\_BSW\_00347 A Naming seperation of

SRS\_BSW\_00358 The return type of init()

an AUTOSAR ECU out of modules provided as source code and modules provided as object code, even mixed

configuration of Basic SW modules shall be preferably in

Modules shall provide at least a basic set of module files

different instances of BSW drivers shall be in place

call a standard return type

functions implemented by AUTOSAR Basic Software Modules shall be void

Modules callback functions shall avoid return types other

Modules callback functions

Modules shall not return specific development error

codes via the API

SRS\_BSW\_00361 - SWS\_SecOC\_NA\_00999

than void if possible

are allowed to have

parameters

SRS\_BSW\_00369 All AUTOSAR Basic Software

SRS\_BSW\_00335 Status values naming

SRS\_BSW\_00336 Basic SW module shall be

SRS\_BSW\_00339 Reporting of production

SRS\_BSW\_00337 Classification of development errors

SRS\_BSW\_00341 Module documentation shall

SRS\_BSW\_00342 It shall be possible to create

SRS\_BSW\_00343 The unit of time for

informations

shall provide an XML file that contains the meta data

20 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_00265

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_00137, SWS\_SecOC\_00138

SWS\_SecOC\_00077, SWS\_SecOC\_00089, SWS\_SecOC\_00101, SWS\_SecOC\_00108, SWS\_SecOC\_00109, SWS\_SecOC\_00114, SWS\_SecOC\_00121, SWS\_SecOC\_00151, SWS\_SecOC\_00155, SWS\_SecOC\_00213, SWS\_SecOC\_00263, SWS\_SecOC\_00264,

SWS\_SecOC\_00101, SWS\_SecOC\_00114

SWS\_SecOC\_00171, SWS\_SecOC\_00176

SRS\_BSW\_00371 - SWS\_SecOC\_NA\_00999

of each AUTOSAR Basic Software Module shall be named according the defined

shall provide a readable module vendor identification

report wake-up reasons

return a module specific types

provide a module identifier in the header file and in the module XML description file.

being stored in memory shall be placed into separate c-files

specifications shall specify which other configuration files from other modules they use at least in the description

specifications shall specify at least in the description which other modules they require

configuration and conditions

parameters that are defined

unique within the module

SRS\_BSW\_00389 Containers shall have names SWS\_SecOC\_NA\_00999

SRS\_BSW\_00392 Parameters shall have a type SWS\_SecOC\_NA\_00999

for detecting an error

group configuration

for the same object

SRS\_BSW\_00373 The main processing function

convention

SRS\_BSW\_00374 All Basic Software Modules

SRS\_BSW\_00375 Basic Software Modules shall

SRS\_BSW\_00377 A Basic Software Module can

boolean type

SRS\_BSW\_00378 AUTOSAR shall provide a

SRS\_BSW\_00379 All software modules shall

SRS\_BSW\_00380 Configuration parameters

SRS\_BSW\_00383 The Basic Software Module

SRS\_BSW\_00384 The Basic Software Module

SRS\_BSW\_00386 The BSW shall specify the

SRS\_BSW\_00388 Containers shall be used to

SRS\_BSW\_00390 Parameter content shall be

SRS\_BSW\_00393 Parameters shall have a range

notifications

SRS\_BSW\_00385 List possible error

21 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_00107

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_00107

SRS\_BSW\_00394 The Basic Software Module

SRS\_BSW\_00395 The Basic Software Module

SRS\_BSW\_00396 The Basic Software Module

SRS\_BSW\_00397 The configuration parameters

SRS\_BSW\_00398 The link-time configuration is

SRS\_BSW\_00399 Parameter-sets shall be

code

SRS\_BSW\_00400 Parameter shall be selected

SRS\_BSW\_00401 Documentation of multiple

SRS\_BSW\_00402 Each module shall provide

SRS\_BSW\_00405 BSW Modules shall support

SRS\_BSW\_00406 A static status variable

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00408 All AUTOSAR Basic Software

SRS\_BSW\_00409 All production code error ID

naming rule

and before linking

from multiple sets of parameters after code has been loaded and started

version information

instances of configuration parameters shall be available

multiple configuration sets

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

provide a function to read out the version information of a

dedicated module implementation

Modules configuration parameters shall be named according to a specific

symbols are defined by the

parameters

dependencies

specifications shall specify the scope of the configuration

specifications shall specify the supported configuration classes for changing values and multiplicities for each parameter/container

in pre-compile time are fixed before compilation starts

achieved on object code basis in the stage after compiling

located in a separate segment and shall be loaded after the

specifications shall list all configuration parameter

22 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_00110

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_00171, SWS\_SecOC\_00176

SWS\_SecOC\_00106

Dem module and shall be retrieved by the other BSW

Modules shall apply a naming rule for enabling/disabling the

SRS\_BSW\_00412 - SWS\_SecOC\_NA\_00999

modules from Dem configuration

existence of the API

the instances of BSW modules shall be done

pointer to a configuration structure as single parameter

the SW-C shall report error events only after the Dem is

configuration parameter is implemented as const it should be placed into a

status information is done

AUTOSAR interfaces shall be describable with the means of

functions shall not be allowed

template shall provide means to model the defined trigger conditions of schedulable

data consistency of data which is shared between

and documented in the BSW module description template

SRS\_BSW\_00428 A BSW module shall state if SWS\_SecOC\_NA\_00999

be initialized shall be

SRS\_BSW\_00410 Compiler switches shall have

SRS\_BSW\_00411 All AUTOSAR Basic Software

SRS\_BSW\_00413 An index-based accessing of

SRS\_BSW\_00414 Init functions shall have a

SRS\_BSW\_00416 The sequence of modules to

SRS\_BSW\_00417 Software which is not part of

SRS\_BSW\_00419 If a pre-compile time

SRS\_BSW\_00422 Pre-de-bouncing of error

SRS\_BSW\_00423 BSW modules with

configurable

fully operational.

separate c-file

within the Dem

SRS\_BSW\_00424 BSW module main processing

SRS\_BSW\_00425 The BSW module description

objects

SRS\_BSW\_00427 ISR functions shall be defined

BSW modules

SRS\_BSW\_00426 BSW Modules shall ensure

the SW-C Template

to enter a wait state

defined values

23 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_00112, SWS\_SecOC\_00113, SWS\_SecOC\_00122, SWS\_SecOC\_00125, SWS\_SecOC\_00127, SWS\_SecOC\_00152, SWS\_SecOC\_91008, SWS\_SecOC\_91009

its main processing

in a specific order or

sequence

SRS\_BSW\_00433 Main processing functions are

startup

SRS\_BSW\_00438 Configuration data shall be

SRS\_BSW\_00439 Enable BSW modules to

API

SRS\_BSW\_00447 Standardizing Include file

SRS\_BSW\_00441 Naming convention for type,

SRS\_BSW\_00448 Module SWS shall not contain

modules

SRS\_BSW\_00449 BSW Service APIs used by

SRS\_BSW\_00451 Hardware registers shall be

SRS\_BSW\_00452 Classification of runtime errors

SRS\_BSW\_00453 BSW Modules shall be

SRS\_BSW\_00454 An alternative interface

harmonized

category

available.

without a parameter of

DATA\_REFERENCE shall be

SRS\_BSW\_00440 The callback function

BSW Scheduler

SRS\_BSW\_00432 Modules should have

SRS\_BSW\_00437 Memory mapping shall

function(s) has to be executed

SRS\_BSW\_00429 Access to OS is restricted SWS\_SecOC\_NA\_00999

separate main processing functions for read/receive and write/transmit data path

only allowed to be called from task bodies provided by the

provide the possibility to define RAM segments which are not to be initialized during

defined in a structure

invocation by the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call

macro and function

structure of BSW Modules Implementing Autosar Service

requirements from other

Autosar Application Software shall return a Std\_ReturnType

protected if concurrent access to these registers occur

handle interrupts

24 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_NA\_00999

SWS\_SecOC\_00012

SRS\_BSW\_00456 A Header file shall be defined

Modules

SRS\_BSW\_00458 Classification of production errors

SRS\_BSW\_00461 Modules called by generic

SRS\_BSW\_00462 All Standardized Autosar

SRS\_BSW\_00464 File names shall be

SRS\_BSW\_00465 It shall not be allowed to

SRS\_BSW\_00466 Classification of extended

SRS\_BSW\_00467 The init / deinit services shall

EcuM

SRS\_BSW\_00470 Execution frequency of

SRS\_BSW\_00472 Avoid detection of two

SRS\_BSW\_00471 Do not cause dead-locks on

SRS\_BSW\_00469 Fault detection and healing of

SRS\_BSW\_00463 Naming convention of callout prototypes

SRS\_BSW\_00457 Callback functions of

SRS\_BSW\_00459 It shall be possible to

in order to harmonize BSW

components shall be invoked

SRS\_BSW\_00460 Reentrancy Levels SWS\_SecOC\_NA\_00999

Application software

concurrently execute a service offered by a BSW module in different partitions

modules shall satisfy all interfaces requested by the

Interfaces shall have unique requirement Id / number

considered case sensitive regardless of the filesystem in

name any two files so that they only differ by the cases

only be called by BswM or

production errors and extended production errors

production error detection

production errors with the

SRS\_SecOC\_00001 Selection of Authentic I-PDU SWS\_SecOC\_00104 SRS\_SECOC\_00002 - SWS\_SecOC\_91005

same root cause.

detection of production errors - the ability to heal from previously detected production errors

which they are used

of their letters

production errors

generic module

by the Basis SW

25 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

SWS\_SecOC\_00047, SWS\_SecOC\_00094, SWS\_SecOC\_00232, SWS\_SecOC\_00233

SWS\_SecOC\_91003, SWS\_SecOC\_91004, SWS\_SecOC\_91005, SWS\_SecOC\_91006, SWS\_SecOC\_91007, SWS\_SecOC\_91012

SWS\_SecOC\_00012, SWS\_SecOC\_00104, SWS\_SecOC\_00190, SWS\_SecOC\_00191, SWS\_SecOC\_00192, SWS\_SecOC\_00193, SWS\_SecOC\_00194, SWS\_SecOC\_00230, SWS\_SecOC\_00231, SWS\_SecOC\_00232, SWS\_SecOC\_00244, SWS\_SecOC\_00245, SWS\_SecOC\_00246, SWS\_SecOC\_00247, SWS\_SecOC\_00249, SWS\_SecOC\_00250

SWS\_SecOC\_00054, SWS\_SecOC\_00162, SWS\_SecOC\_00172, SWS\_SecOC\_00177, SWS\_SecOC\_00226, SWS\_SecOC\_00235

SWS\_SecOC\_00011, SWS\_SecOC\_00031, SWS\_SecOC\_00033, SWS\_SecOC\_00034, SWS\_SecOC\_00035, SWS\_SecOC\_00036, SWS\_SecOC\_00037, SWS\_SecOC\_00040, SWS\_SecOC\_00042, SWS\_SecOC\_00046, SWS\_SecOC\_00057, SWS\_SecOC\_00058, SWS\_SecOC\_00106, SWS\_SecOC\_00146, SWS\_SecOC\_00157, SWS\_SecOC\_00161, SWS\_SecOC\_00219, SWS\_SecOC\_00230, SWS\_SecOC\_00231, SWS\_SecOC\_00243, SWS\_SecOC\_00261, SWS\_SecOC\_00262

SWS\_SecOC\_00047, SWS\_SecOC\_00094, SWS\_SecOC\_00234, SWS\_SecOC\_00235, SWS\_SecOC\_00236, SWS\_SecOC\_00237, SWS\_SecOC\_00238, SWS\_SecOC\_00239, SWS\_SecOC\_00240, SWS\_SecOC\_00241, SWS\_SecOC\_00242, SWS\_SecOC\_00243

SWS\_SecOC\_00060, SWS\_SecOC\_00061, SWS\_SecOC\_00062, SWS\_SecOC\_00063, SWS\_SecOC\_00064, SWS\_SecOC\_00065, SWS\_SecOC\_00066, SWS\_SecOC\_00067, SWS\_SecOC\_00068, SWS\_SecOC\_00069, SWS\_SecOC\_00070, SWS\_SecOC\_00071, SWS\_SecOC\_00072, SWS\_SecOC\_00073, SWS\_SecOC\_00074, SWS\_SecOC\_00075, SWS\_SecOC\_00078, SWS\_SecOC\_00079, SWS\_SecOC\_00080, SWS\_SecOC\_00081, SWS\_SecOC\_00082, SWS\_SecOC\_00083, SWS\_SecOC\_00084, SWS\_SecOC\_00085, SWS\_SecOC\_00086, SWS\_SecOC\_00088,

SWS\_SecOC\_00060, SWS\_SecOC\_00061, SWS\_SecOC\_00062, SWS\_SecOC\_00063, SWS\_SecOC\_00064, SWS\_SecOC\_00065, SWS\_SecOC\_00066, SWS\_SecOC\_00067, SWS\_SecOC\_00068, SWS\_SecOC\_00069, SWS\_SecOC\_00070, SWS\_SecOC\_00071, SWS\_SecOC\_00072, SWS\_SecOC\_00073,

SWS\_SecOC\_00150

SRS\_SecOC\_00002 Range of verification retry by the receiver

SRS\_SecOC\_00003 Configuration of different

SRS\_SecOC\_00005 Initialisation of security

SRS\_SecOC\_00007 Verification retry by the receiver

SRS\_SecOC\_00010 Communication security is

SRS\_SecOC\_00012 Support of Automotive BUS Systems

available for all

AUTOSAR

communication paradigms of

information

SRS\_SecOC\_00006 Creation of a Secured I-PDU

security properties / requirements

from an Authentic I-PDU

SRS\_SECOC\_00003 - SWS\_SecOC\_91001, SWS\_SecOC\_91002,

SRS\_SECOC\_00006 - SWS\_SecOC\_91003, SWS\_SecOC\_91004

26 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

SWS\_SecOC\_91009

SWS\_SecOC\_00150

SWS\_SecOC\_00161

SWS\_SecOC\_00272

SRS\_SecOC\_00013 Support for end-to-end and

SRS\_SecOC\_00017 PDU security information override

SRS\_SecOC\_00022 Received PDU verification

SRS\_SecOC\_00025 Authentication and verification

SRS\_SecOC\_00026 Capability to transmit data

processing time

and authentication information

failure handling

SRS\_SecOC\_00020 Security operational

SRS\_SecOC\_00021 Transmitted PDU

point-to-point protection

information persistency

authentication failure handling

SRS\_SECOC\_00021 - SWS\_SecOC\_91002, SWS\_SecOC\_91012

SRS\_SECOC\_00022 - SWS\_SecOC\_91002, SWS\_SecOC\_91012

SWS\_SecOC\_00074, SWS\_SecOC\_00075, SWS\_SecOC\_00078, SWS\_SecOC\_00079, SWS\_SecOC\_00080, SWS\_SecOC\_00081, SWS\_SecOC\_00082, SWS\_SecOC\_00083, SWS\_SecOC\_00084, SWS\_SecOC\_00085, SWS\_SecOC\_00086, SWS\_SecOC\_00088, SWS\_SecOC\_00113, SWS\_SecOC\_00124, SWS\_SecOC\_00125, SWS\_SecOC\_00126, SWS\_SecOC\_00127, SWS\_SecOC\_00128, SWS\_SecOC\_00129, SWS\_SecOC\_00130, SWS\_SecOC\_00150, SWS\_SecOC\_00152,

SWS\_SecOC\_00060, SWS\_SecOC\_00061, SWS\_SecOC\_00062, SWS\_SecOC\_00063, SWS\_SecOC\_00064, SWS\_SecOC\_00065, SWS\_SecOC\_00066, SWS\_SecOC\_00067, SWS\_SecOC\_00068, SWS\_SecOC\_00069, SWS\_SecOC\_00070, SWS\_SecOC\_00071, SWS\_SecOC\_00072, SWS\_SecOC\_00073, SWS\_SecOC\_00074, SWS\_SecOC\_00075, SWS\_SecOC\_00078, SWS\_SecOC\_00079, SWS\_SecOC\_00080, SWS\_SecOC\_00081, SWS\_SecOC\_00082, SWS\_SecOC\_00083, SWS\_SecOC\_00084, SWS\_SecOC\_00085, SWS\_SecOC\_00086, SWS\_SecOC\_00088,

SWS\_SecOC\_00119, SWS\_SecOC\_00122, SWS\_SecOC\_00142, SWS\_SecOC\_00991

SWS\_SecOC\_00002, SWS\_SecOC\_00076, SWS\_SecOC\_00087, SWS\_SecOC\_00151, SWS\_SecOC\_00214, SWS\_SecOC\_00215, SWS\_SecOC\_00216, SWS\_SecOC\_00217, SWS\_SecOC\_00225, SWS\_SecOC\_00226, SWS\_SecOC\_00227, SWS\_SecOC\_00228, SWS\_SecOC\_00229, SWS\_SecOC\_91013

SWS\_SecOC\_00047, SWS\_SecOC\_00048, SWS\_SecOC\_00050, SWS\_SecOC\_00087, SWS\_SecOC\_00121, SWS\_SecOC\_00141, SWS\_SecOC\_00148, SWS\_SecOC\_00149, SWS\_SecOC\_00160, SWS\_SecOC\_00214, SWS\_SecOC\_00215, SWS\_SecOC\_00216, SWS\_SecOC\_00236, SWS\_SecOC\_00237, SWS\_SecOC\_00238, SWS\_SecOC\_00239, SWS\_SecOC\_00240, SWS\_SecOC\_00241, SWS\_SecOC\_00248, SWS\_SecOC\_00271,

SWS\_SecOC\_00173, SWS\_SecOC\_00174, SWS\_SecOC\_00175, SWS\_SecOC\_00178, SWS\_SecOC\_00179, SWS\_SecOC\_00180

SWS\_SecOC\_00201, SWS\_SecOC\_00202, SWS\_SecOC\_00203, SWS\_SecOC\_00204,

27 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

SWS\_SecOC\_00207, SWS\_SecOC\_00208

SWS\_SecOC\_00203, SWS\_SecOC\_00209, SWS\_SecOC\_00210, SWS\_SecOC\_00211

SWS\_SecOC\_00219, SWS\_SecOC\_00220, SWS\_SecOC\_00221, SWS\_SecOC\_00222, SWS\_SecOC\_00223, SWS\_SecOC\_00224, SWS\_SecOC\_00225, SWS\_SecOC\_00226, SWS\_SecOC\_00227, SWS\_SecOC\_00228, SWS\_SecOC\_00229, SWS\_SecOC\_00230, SWS\_SecOC\_00231, SWS\_SecOC\_00232, SWS\_SecOC\_00233, SWS\_SecOC\_00234, SWS\_SecOC\_00235, SWS\_SecOC\_00236, SWS\_SecOC\_00237, SWS\_SecOC\_00238, SWS\_SecOC\_00239, SWS\_SecOC\_00240, SWS\_SecOC\_00241, SWS\_SecOC\_00242, SWS\_SecOC\_00243, SWS\_SecOC\_00244, SWS\_SecOC\_00245, SWS\_SecOC\_00246, SWS\_SecOC\_00247, SWS\_SecOC\_00248, SWS\_SecOC\_00249, SWS\_SecOC\_00250

SWS\_SecOC\_00252, SWS\_SecOC\_00255

separately SWS\_SecOC\_00205, SWS\_SecOC\_00206,

SRS\_SecOC\_00028 Properly match up data and

SRS\_SecOC\_00029 Flexible freshness

SRS\_SecOC\_00032 Interaction decoupling

when verifying

construction

authentication information

between upper and lower

SWS\_BSW\_00242 Access to Meta Data SWS\_SecOC\_00212

layer modules

28 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Authentication and integrity protection** of sensitive data is necessary to protect correct and safe functionality of the vehicle systems – this ensures that received data

The SecOC module aims for resource-efficient and practicable authentication mechanisms of sensitive data on the level of PDUs. The approach proposed in this specification generally supports the use of symmetric and asymmetric methods for authenticity and integrity protection. Both methods roughly aim at the same goal and show major similarities in the concept, but there are also some differences due to differing technical properties of the underlying primitives. In addition, the commonly used terms for Authenticator are different. In general, the term Message Authentication Code (MAC) is used for symmetric approaches while the term signature or digital signature refers to asymmetric approaches having different

In order to ease presentation and improve legibility, the following approach is taken: The subsequent section describes the technical approach using symmetric mechanisms in some detail. Here also the common terms for symmetric primitives are used. The adaptations that need to be done in case of an asymmetric approach

The SecOC module as described in this document provides functionality necessary to verify the authenticity and freshness of PDU based communication between ECUs within the vehicle architecture. The approach requires both the sending ECU and the receiving ECU to implement a SecOC module. Both SecOC modules are integrated providing the upper and lower layer PduR APIs on the sender and receiver side. The

To provide message freshness, the SecOC module on the sending and receiving side get freshness from an external Freshness Manager for each uniquely identifiable

On the sender side, the SecOC module creates a Secured I-PDU by adding authentication information to the outgoing Authentic I-PDU. The authentication information comprises of an Authenticator (e.g. Message Authentication Code) and optionally a Freshness Value. Regardless if the Freshness Value is or is not included in the Secure I-PDU payload, the Freshness Value is considered during generation of the Authenticator. When using a Freshness Counter instead of a Timestamp, the Freshness Counter should be incremented by the Freshness Manager prior to

SecOC modules on both sides generally interact with the PduR module.

<span id="page-28-0"></span>7 Functional specification

properties and constraints.

<span id="page-28-1"></span>are separately given in section [7.1.4.](#page-43-0)

**7.1 Specification of the security solution**

Secured I-PDU, i.e. for each secured communication link.

providing the authentication information to the receiver side.

comes from the right ECU and has the correct value.

29 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

On the receiver side, the SecOC module checks the freshness and authenticity of the Authentic I-PDU by verifying the authentication information that has been appended by the sending side SecOC module. To verify the authenticity and freshness of an Authentic I-PDU, the Secured I-PDU provided to the receiving side SecOC should be

the same Secured I-PDU provided by the sending side SecOC and the receiving side SecOC should have knowledge of the Freshness Value used by the sending side

SecOC during creation of the Authenticator.

<span id="page-29-0"></span>described throughout this specification.

compliant with **[Figure 3](#page-30-0)**.

7.1.1 Basic entities of the security solution

against unauthorized manipulation and replay attacks.

**7.1.1.1 Authentic I-PDU and Secured I-PDU**

30 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Figure 2: Simplified View of Message Authentication and Freshness Verification flow**

The main purpose of the SecOC module is the realization of the security functionality

The term Authentic I-PDU refers to an AUTOSAR I-PDU that requires protection

The payload of a Secured I-PDU consists of the Authentic I-PDU and an Authenticator (e.g. Message Authentication Code). The payload of a Secured I-PDU may optionally include the Freshness Value used to create the Authenticator (e.g. MAC). The order in which the contents are structured in the Secured I-PDU is

**Figure 3: Secured I-PDU contents** 

<span id="page-30-0"></span>The length of the Authentic I-PDU, the Freshness Value and the Authenticator within a Secured I-PDU may vary from one uniquely indefinable Secured I-PDU to another.

The Authenticator (e.g. MAC) refers to a unique authentication data string generated using a Key, Data Identifier of the Secured I-PDU, Authentic Payload, and Freshness Value. The Authenticator provides a high level of confidence that the data in an Authentic I-PDU is generated by a legitimate source and is provided to the receiving

Depending on the authentication algorithm(parameter SecOCTxAuthServiceConfigRef or SecOCRxAuthServiceConfigRef) used to generate the Authenticator, it may be possible to truncate the resulting Authenticator (e.g. in case of a MAC) generated by the authentication algorithm. Truncation may be desired when the message payload is limited in length and does not have sufficient

The Authenticator length contained in a Secured I-PDU (parameter SecOCAuthInfoTruncLength) is specific to a uniquely identifiable Secured I-PDU. This allows provision of flexibility across the system (i.e. two independent unique Secured I-PDUs may have different Authenticator lengths included in the payload of the Secure I-PDU) by providing fine grain configuration of the MAC truncation length

If truncation is possible, the Authenticator should only be truncated down to the most significant bits of the resulting Authenticator generated by the authentication algorithm. Figure 5 shows an example of the truncation of the Authenticator and the Freshness Values respecting the parameter SecOCFreshnessValueTruncLength and

ECU at the time in which it is intended for.

space to include the full Authenticator.

for each Secured I-PDU.

SecOCAuthInfoTruncLength.

**Authenticator (without Secured I-PDU Header)**

[\[19\]](#page-12-3) with an adequate key length).

31 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Figure 4: An example of Secured I-PDU contents with truncated Freshness Counter and truncated** 

Note: For the resource constraint embedded use case with static participants, we propose using Message Authentication Codes (MACs) as a basis for authentication (e.g. a CMAC [\[16\]](#page-12-2) based on AES

Note: In case a MAC is used, it is possible to transmit and compare only parts of the MAC. This is known as MAC truncation. However, this results in a lower security level at least for forgery of single MACs. While we propose to always use a key length of at least 128 bit, a MAC truncation can be beneficial. Of course, the actual length of the MAC for each use case has to be chosen carefully. For some guidance, we refer to appendix A of [\[16\].](#page-12-2) In general, MAC sizes of 64 bit and above are considered to provide sufficient protection against guessing attacks by NIST. Depending on the use case, different MAC sizes can be appropriate, but this requires careful judgment by a security expert.

All SecOC data (e.g. Freshness Value, Authenticator, Data Identifier, SecOC message link data,...) that is directly or indirectly transmitted to the other side of a communication link shall be encoded in Big Endian byte order so that each SecOC

The Secured I-PDU Header shall indicate the length of the Authentic I-PDU in bytes. The length of the Header shall be configurable by the parameter

Note: the SecOC supports combined usage of authentication data in a separate message (secured PDU collection) and Secured I-PDU Header. Also the SecOC covers dynamic length Authentic I-PDU.

The data, on which the Authenticator is calculated, consists of the Data Identifier of the Secured I-PDU (parameter SecOCDataId), Authentic I-PDU data, and the Complete Freshness Value. These are concatenated together respectively to make up the bit array that is passed into the authentication algorithm for Authenticator

**DataToAuthenticator** = Data Identifier | secured part of the Authentic I-PDU |

Each Secured I-PDU is configured with at least one Freshness Value. The Freshness Value refers to a monotonic counter that is used to ensure freshness of the Secured I-PDU. Such a monotonic counter could be realized by means of individual message counters, called Freshness Counter, or by a time stamp value called Freshness

Timestamp. Freshness Values are to be derived from a Freshness Manager.

**[SWS\_SecOC\_00011]**⌈

⌋(SRS\_SecOC\_00006)

**[SWS\_SecOC\_00261]**⌈

⌋(SRS\_SecOC\_00006)

generation/verification.

Complete Freshness Value

Note: "|" denotes concatenation

**7.1.1.3 Freshness Values**

**[SWS\_SecOC\_00094]**⌈

SecOCAuthPduHeaderLength.

**7.1.1.2 Data covered by Authenticator**

module interprets the data in the same way.

32 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

If the parameter SecOCFreshnessValueTruncLength is configured to a smaller length than the actual freshness value, SecOC shall include only the least significant

bits of the freshness value up to SecOCFreshnessValueTruncLength within the

If the parameter SecOCFreshnessValueTruncLength is configured to 0, the

Note: The larger number of bits of the complete Freshness Value included in the authenticated message payload results in a larger window where the receiver remains synchronized with the

Note: When including part of the Freshness Value in the authenticated message payload, the Freshness Value is referred to as two parts, the most significant bits and the least significant bits. The part of the counter included in the Secured I-PDU payload is referred to as the least significant bits of the Freshness Value and the remaining part of the counter is referred to as the most significant bits of

If SecOCUseAuthDataFreshness is set to TRUE, SecOC shall use a part of the Authentic I-PDU as freshness. In this case, SecOCAuthDataFreshnessStartPosition determines the start position in bits of the freshness inside the Authentic I-PDU and SecOCAuthDataFreshnessLen

Note: This allows reusing existing freshness values from the payload which are guaranteed to be unique within the validity period of a Freshness Timestamp, e.g. a 4 bit E2E counter. In this case

If SecOCUseAuthDataFreshness is set to TRUE, SecOCAuthDataFreshnessStartPosition is set to '11' and SecOCAuthDataFreshnessLen is set to '4', the following part of the PDU would be

7 6 5 4 3 2 1 0 15 14 13 12 11 10 9 8 …

The Freshness Manager provides or receives freshness information in interface functions as byte arrays. The freshness is always aligned to the MSB of the first byte in the array. The 15th bit of the freshness is the MSB of the 2nd byte and so on. Unused bits of the freshness array must be set to 0. The associated length

freshness value shall not be included in the secured I-PDU.

transmitters Freshness Value without executing a synchronization strategy.

⌋(SRS\_SecOC\_00002, SRS\_SecOC\_00007)

⌋(SRS\_SecOC\_00006, SRS\_SecOC\_00029)

SecOC does not need to generate any additional counter values.

Byte index of the PDU 0 1 …

For a PDU "AB CD" (hex), the authentic data freshness would be "1101" (bin).

secured I-PDU.

the Freshness Value.

Example:

extracted:

scheme

Example:

Start bit numbering

[**SWS\_SecOC\_00220**]⌈

⌋(SRS\_SecOC\_00029)

information must be given in bits.

"35 80" (hex). The length value is 10.

[**SWS\_SecOC\_00219**]⌈

determines its length in bits.

33 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

The 10-bit freshness "001101011" (bin) can be located in a 2 byte array and corresponds to the value:

If SecOCQueryFreshnessValue = CFUNC AND SecOCProvideTxTruncatedFreshnessValue= TRUE for a PDU configuration, the SecOC calls the interface function SecOC\_GetTxFreshnessTruncData

If SecOCQueryFreshnessValue = CFUNC AND SecOCProvideTxTruncatedFreshnessValue= FALSE for a PDU configuration, the SecOC calls the interface function SecOC\_GetTxFreshness whenever the

If SecOCQueryFreshnessValue = RTE AND SecOCProvideTxTruncatedFreshnessValue= TRUE for a PDU configuration, the SecOC calls the service operation FreshnessManagement\_GetTxFreshnessTruncData whenever the

If SecOCQueryFreshnessValue = RTE AND SecOCProvideTxTruncatedFreshnessValue= FALSE for a PDU configuration, the SecOC calls the service operation FreshnessManagement\_GetTxFreshness

For every transmission request that is queued to SecOC an authentication build

Upon the initial processing of a transmission request of a secured I-PDU SecOC

⌋(SRS\_SecOC\_00005, SRS\_SecOC\_00021,SRS\_SecOC\_00029)

whenever the DataToAuthenticator is constructed for the respective PDU.

whenever the DataToAuthenticator is constructed for the respective PDU.

DataToAuthenticator is constructed for the respective PDU.

DataToAuthenticator is constructed for the respective PDU.

**[SWS\_SecOC\_00221]**⌈

⌋(SRS\_SecOC\_00029)

**[SWS\_SecOC\_00222]**⌈

⌋(SRS\_SecOC\_00029)

**[SWS\_SecOC\_00223]**⌈

⌋(SRS\_SecOC\_00029)

**[SWS\_SecOC\_00224]**⌈

⌋(SRS\_SecOC\_00029)

**[SWS\_SecOC\_00225]**⌈

**[SWS\_SecOC\_00226]**⌈

**[SWS\_SecOC\_00227]**⌈

counter shall be maintained.

⌋(SRS\_SecOC\_00021, SRS\_SecOC\_00029)

shall set the authentication build counter to 0.

34 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

If either the query of the freshness function (e.g. SecOC\_GetTxFreshness()) returns E\_BUSY or the calculation of the authenticator (e.g. Csm\_MacGenerate())

returns E\_BUSY, QUEUE\_FULL or any other recoverable error, the authentication

If building the authentication has failed and the authentication build counter has not yet reached the configuration value SecOCAuthenticationBuildAttempts, the freshness attempt and authenticator calculation shall be retried in the next call to the

If the authentication build counter has reached the configuration value SecOCAuthenticationBuildAttempts, or the query of the freshness function returns E\_NOT\_OK or the calculation of the authenticator has returned a non-recoverable error such as returning E\_NOT\_OK or KEY\_FAILURE, the SecOC module shall use SecOCDefaultAuthenticationInformationPattern for all the bytes of Freshness Value and Authenticator to build the Authentication Information if sending SecOCDefaultAuthenticationInformationPattern is enabled by service SecOC\_SendDefaultAuthenticationInformation . If sending SecOCDefaultAuthenticationInformationPattern is not enabled, the SecOc module shall remove the Authentic I-PDU from its internal buffer and cancel the transmission

The resulting default Authentication Information within the secured PDU would be 0x05 (Truncated

If SecOCQueryFreshnessValue = CFUNC AND SecOCProvideTxTruncatedFreshnessValue= TRUE for a PDU configuration, SecOC calls a function named SecOC\_GetTxFreshnessTruncData, to get the

Freshness Value) | 0xA5 0xA5 0xA0 (Truncated Authenticator). "|" denotes concatenation.

⌋(SRS\_SecOC\_00003, SRS\_SecOC\_00006, SRS\_SecOC\_00029)

build counter shall be incremented.

**[SWS\_SecOC\_00228]**⌈

**[SWS\_SecOC\_00229]**⌈

Tx main function.

request.

Note: Example:

⌋(SRS\_SecOC\_00021,SRS\_SecOC\_00029)

⌋(SRS\_SecOC\_00021, SRS\_SecOC\_00029)

⌋(SRS\_SecOC\_00021, SRS\_SecOC\_00029)

SecOCFreshnessValueTxLength = 4bits SecOCAuthInfoTxLength = 20 bits SecOCDefaultAuthenticatorValue = 0xA5

current freshness for TX messages.

**[SWS\_SecOC\_00230]**⌈

**[SWS\_SecOC\_00231]**⌈

Note: The return value E\_NOT\_OK is not considered as a recoverable error.

35 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

If SecOCQueryFreshnessValue = CFUNC AND SecOCProvideTxTruncatedFreshnessValue= FALSE for a PDU configuration,

SecOC calls a function named SecOC\_GetTxFreshness, to get the current

If SecOCQueryFreshnessValue = CFUNC for a PDU configuration, SecOC calls a function with the signature described in SWS\_SecOC\_91005 to indicate that the

Note: It is not intended, that this function is called after the message has appeared on the bus. It is considered to be more secure calling this function after the successful transmission request to the

If SecOCQueryFreshnessValue = RTE for a PDU configuration, SecOC calls the service operation FreshnessManagement\_SPduTxConfirmation to indicate that

For every processed secured I-PDU within SecOC an authentication build counter

Upon the initial processing of a received secured I-PDU, the authentication build

If the query of the freshness function (e.g. SecOC\_GetRxFreshness()) returns E\_BUSY the authentication build counter shall be incremented and no attempt for

If the verification of the authenticator (e.g. Csm\_MacVerify()) returns E\_BUSY, QUEUE\_FULL or any other recoverable error, the authentication build counter shall be

⌋(SRS\_SecOC\_00003, SRS\_SecOC\_00006, SRS\_SecOC\_00029)

Secured I-PDU has been successfully initiated for transmission.

⌋(SRS\_SecOC\_00002, SRS\_SecOC\_00003, SRS\_SecOC\_00029)

the Secured I-PDU has been successfully initiated for transmission.

and an authentication verify attempt counter shall be maintained.

counter and the authentication verify attempt counter shall be set to 0. ⌋(SRS\_SecOC\_00005, SRS\_SecOC\_00007, SRS\_SecOC\_00029)

⌋(SRS\_SecOC\_00007, SRS\_SecOC\_00022, SRS\_SecOC\_00029)

⌋(SRS\_SecOC\_00007, SRS\_SecOC\_00022, SRS\_SecOC\_00029)

Note: The return value E\_NOT\_OK is not considered as a recoverable error.

⌋(SRS\_SecOC\_00002, SRS\_SecOC\_00029)

⌋(SRS\_SecOC\_00007, SRS\_SecOC\_00029)

verification of authentication shall be executed.

freshness for TX messages.

**[SWS\_SecOC\_00232]**⌈

**[SWS\_SecOC\_00233]**⌈

**[SWS\_SecOC\_00234]**⌈

**[SWS\_SecOC\_00235]**⌈

**[SWS\_SecOC\_00236]**⌈

**[SWS\_SecOC\_00237]**⌈

incremented.

PduR.

36 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

If the authentication build attempts have failed and the authentication build counter has not yet reached the configuration value SecOCAuthenticationBuildAttempts, the freshness attempt and the

If the verification of the authenticator could be successfully executed but the verification failed (e.g. the MAC verification has failed or the key was invalid), the authentication verify attempt counter shall be incremented and the authentication

Note: Resetting the authentication build counter shall prevent to drop the authentication process too

If the authentication build counter has reached the configuration value SecOCAuthenticationBuildAttempts the SecOC module shall remove the Authentic I-PDU from its internal buffer and shall drop the received message. The VerificationResultType shall be set to

if SecOC\_VerifyStatusOverride is used, the verification result and I-PDU are

If the query of the freshness function returns E\_NOT\_OK the SecOC module shall remove the Authentic I-PDU from its internal buffer and shall drop the received message. The VerificationResultType shall be set to

If the authentication verify attempt counter has reached the configuration value SecOCAuthenticationVerifyAttempts or the verification of the authenticator has returned a non-recoverable error such as returning E\_NOT\_OK or KEY\_FAILURE, the SecOC module shall remove the Authentic I-PDU from its internal buffer and shall drop the received message. The VerificationResultType shall be set to

authenticator verification shall be retried in the next call to the Rx main function.

⌋(SRS\_SecOC\_00007, SRS\_SecOC\_00022, SRS\_SecOC\_00029)

⌋(SRS\_SecOC\_00007, SRS\_SecOC\_00022, SRS\_SecOC\_00029)

⌋(SRS\_SecOC\_00007, SRS\_SecOC\_00022, SRS\_SecOC\_00029)

early even though authentication verify attempts are still possible.

SECOC\_AUTHENTICATIONBUILDFAILURE.

handled according to overrideStatus value.

**[SWS\_SecOC\_00238]**⌈

**[SWS\_SecOC\_00239]**⌈

**[SWS\_SecOC\_00240]**⌈

**[SWS\_SecOC\_00256]**⌈

**[SWS\_SecOC\_00241]**⌈

⌋()

SECOC\_FRESHNESSFAILURE.

SECOC\_VERIFICATIONFAILURE.

handled according to overrideStatus value.

build counter shall be set to 0.

37 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

⌋(SRS\_SecOC\_00007, SRS\_SecOC\_00022, SRS\_SecOC\_00029)

If SecOC\_VerifyStatusOverride is used, the verification result and I-PDU are

Note: The sequence diagram in [9.4](#page-118-0) illustrates this behavior.

⌋(SRS\_SecOC\_00007, SRS\_SecOC\_00029)

can be used for counter increments.

SecOCAuthDataFreshnessLen.

⌋(SRS\_SecOC\_00003, SRS\_SecOC\_00029)

⌋(SRS\_SecOC\_00003, SRS\_SecOC\_00029)

⌋(SRS\_SecOC\_00003, SRS\_SecOC\_00029)

If the verification of the authenticator was successful, the

The Freshness Management shall use the verification status callout function (SWS\_SECOC\_00119) to get the result of the verification of a secured I-PDU. This notification can be used as example to synchronize additional freshness attempts or

Note: SecOC allows to overwrite the status (see SWS\_SECOC\_00142). Therefore, care must be taken if the Freshness Management relies on the status callout while status overwrite function is also used. This can lead to conflicts in the Freshness Management and may lead to incorrect freshness

If SecOCQueryFreshnessValue = RTE AND SecOCUseAuthDataFreshness = TRUE for a PDU configuration and the secured PDU is received completely, the SecOC calls the Rte service FreshnessManagement\_GetRxFreshnessAuthData to query the current freshness. A part of the received PDU data are passed to this service operation as configured by the configuration SecOCAuthDataFreshnessStartPosition and

If SecOCQueryFreshnessValue = RTE AND SecOCUseAuthDataFreshness = FALSE for a PDU configuration and the secured PDU is received completely, the SecOC calls the Rte service FreshnessManagement\_GetRxFreshness to query

VerificationResultType shall be set to SECOC\_VERIFICATIONSUCCESS.

⌋(SRS\_SecOC\_00006, SRS\_SecOC\_00007, SRS\_SecOC\_00029)

**[SWS\_SecOC\_00242]**⌈

**[SWS\_SecOC\_00243]**⌈

**[SWS\_SecOC\_00244]**⌈

**[SWS\_SecOC\_00245]**⌈

the current freshness.

**[SWS\_SecOC\_00246]**⌈

SecOCAuthDataFreshnessLen.

values.

38 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

If SecOCQueryFreshnessValue = CFUNC AND SecOCUseAuthDataFreshness = TRUE for a PDU configuration and the secured PDU is received completely, the SecOC calls the interface function SecOC\_GetRxFreshnessAuthData to query the current freshness. A part of the received PDU data are passed to this function as configured by the configuration SecOCAuthDataFreshnessStartPosition and

If SecOCQueryFreshnessValue = CFUNC AND SecOCUseAuthDataFreshness = FALSE for a PDU configuration and the secured PDU is received completely, the SecOC calls the interface function SecOC\_GetRxFreshness to query the current

If the Rx freshness request function returns E\_NOT\_OK, the verification of an Authentic I-PDU is considered to be failed and the authentication retry counter for this PDU shall be incremented. If the number of authentication attempts has reached SecOCAuthenticationVerifyAttempts, the SecOC module shall remove the Authentic I-PDU from its internal buffer. The failure SECOC\_E\_FRESHNESS\_FAILURE shall

If SecOCQueryFreshnessValue = CFUNC AND SecOCUseAuthDataFreshness = TRUE for a PDU configuration, SecOC queries a function named SecOC\_GetRxFreshnessAuthData, to get the current freshness for RX messages.

If SecOCQueryFreshnessValue = CFUNC AND SecOCUseAuthDataFreshness = FALSE for a PDU configuration, SecOC queries a function named

The creation of a Secured I-PDU and thus the authentication of an Authentic I-

SecOC\_GetRxFreshness, to get the current freshness for RX messages.

**[SWS\_SecOC\_00247]**⌈

**[SWS\_SecOC\_00248]**⌈

**[SWS\_SecOC\_00249]**⌈

**[SWS\_SecOC\_00250]**⌈

**[SWS\_SecOC\_00031]**⌈

⌋(SRS\_SecOC\_00006)

1. Prepare Secured I-PDU

3. Generate Authenticator 4. Construct Secured I-PDU 5. Increment Freshness Counter 6. Broadcast Secured I-PDU

be reported to the DET module.

⌋(SRS\_SecOC\_00003, SRS\_SecOC\_00029)

⌋(SRS\_SecOC\_00022, SRS\_SecOC\_00029)

⌋(SRS\_SecOC\_00003, SRS\_SecOC\_00029)

<span id="page-38-0"></span>⌋(SRS\_SecOC\_00003, SRS\_SecOC\_00029)

7.1.2 Authentication of I-PDUs

PDUconsists of the following six steps:

2. Construct Data for Authenticator

freshness.

39 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

The SecOC module shall prepare the Secured I-PDU. During preparation,SecOC shall allocate the necessary buffers to hold the intermediate and final results of the

The SecOC module shall construct the DataToAuthenticator, i.e. the data that is used to calculate the Authenticator. DataToAuthenticator is formed by concatenating the full 16 bit representation of the Data Id (parameter SecOCDataId), the secured part of the Authentic I-PDU and the complete Freshness Value corresponding to SecOCFreshnessValueID in the given order. The Data Id and the Freshness Value shall be encoded in Big Endian byte order for that purpose.

The SecOC module shall generate the Authenticator by passing DataToAuthenticator, length of DataToAuthenticator into the Authentication

The SecOC module shall truncate the resulting Authenticator down to the number of

The SecOC module shall construct the Secured I-PDU by adding the Secured I-PDU Header (optional), the Freshness Value (optional) and the Authenticator to the

The scheme for the Secured I-PDU (includes the order in which the contents are

SecuredPDU = SecuredIPDUHeader (optional) | AuthenticIPDU | FreshnessValue [SecOCFreshnessValueTruncLength] (optional) | Authenticator

Note: The Freshness Counter and the Authenticator included as part of the Secured I-PDU may be truncated per configuration specific to the identifier of the Secured I-PDU. Also, Freshness Value may

Algorithm corresponding to SecOCTxAuthServiceConfigRef.

structured in the Secured I-PDU) shall be compliant with below:

bits specified by SecOCAuthInfoTruncLength.

be a part of Authentic I-PDU (see [SWS\_SecOC\_00219]).

**[SWS\_SecOC\_00033]**⌈

authentication process. ⌋(SRS\_SecOC\_00006)

**[SWS\_SecOC\_00034]**⌈

⌋(SRS\_SecOC\_00006)

**[SWS\_SecOC\_00035]**⌈

⌋(SRS\_SecOC\_00006)

**[SWS\_SecOC\_00036]**⌈

⌋(SRS\_SecOC\_00006)

**[SWS\_SecOC\_00037]**⌈

[SecOCAuthInfoTruncLength]

⌋(SRS\_SecOC\_00006)

Authentic I-PDU.

40 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

7.1.3 Verification of I-PDUs

 Construct Data to Authentication Verify Authentication Information

Pass Authentic I-PDU to upper layer

(SRS\_SecOC\_00026, SRS\_SecOC\_00028)

handled according to overrideStatus value.

Freshness Value and the Authenticator from it.

Message Linker Values are always matching.

The verification of a Secured I-PDU consists of the following six steps:

If SecOCRxSecuredPduCollection is used then SecOC shall not perform any verification until it has received both the Authentic I-PDU and Cryptographic I-PDU which make up the Secured I-PDU. Only after both have been received SecOC shall attempt to verify the resulting Secure I-PDU. If SecOC\_VerifyStatusOverride is used, the verification result and I-PDU are handled according to overrideStatus

Note: This applies to all instances when a Secured I-PDU is received by SecOC from the PduR, which happens in parts as described above when SecOCRxSecuredPduCollection is used. There is no

If SecOCRxSecuredPduCollection is used then SecOC shall not attempt to verify the Secured I-PDU until it has received and buffered an Authentic I-PDU and Cryptographic I-PDU with matching Message Linker values. If SecOC\_VerifyStatusOverride is used, the verification result and I-PDU are

Note: If SecOCUseMessageLink has 0 multiplicity, it means SecOCMessageLinkLen is 0 and that

Upon reception of a secured I-PDU, SecOC shall parse the Authentic I-PDU, the

further distinction made throughout this document to avoid duplication and clutter.

Parse Authentic I-PDU, Freshness Value and Authenticator

Get Freshness Value from Freshness Manager

Send Confirmation to Freshness Manager

<span id="page-40-0"></span>**[SWS\_SecOC\_00040]**⌈

⌋(SRS\_SecOC\_00006)

**[SWS\_SecOC\_00203]**⌈

**[SWS\_SecOC\_00211]**⌈

(SRS\_SecOC\_00028)

**[SWS\_SecOC\_00042]**⌈

⌋(SRS\_SecOC\_00006)

value. ⌋

⌋

41 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

42 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

The SecOC module shall construct the data that is used to calculate the Authenticator (DataToAuthenticator) on the receiver side. This data is

The SecOC module shall verify the Authenticator by passing DataToAuthenticator, length of DataToAuthenticator, the Authenticator parsed from Secured I-PDU, and SecOCAuthInfoTruncLength into the

comprised of SecOCDataId| AuthenticIPDU | FreshnessVerifyValue

authentication algorithm corresponding to SecOCRxAuthServiceConfigRef.

If SecOC\_VerifyStatusOverride is used, the verification result and I-PDU are

The verification process is repeated as outlined in chapter 9.2.

⌋(SRS\_SecOC\_00002, SRS\_SecOC\_00007, SRS\_SecOC\_00022)

handled according to overrideStatus value.

**Figure 5: Construction of Freshness Value**

**[SWS\_SecOC\_00046]**⌈

⌋(SRS\_SecOC\_00006)

**[SWS\_SecOC\_00047]**⌈

**Drop message**

**[Attempts >= SecOCFreshnessValueSyncAttempts]**

43 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

The SecOC module shall report the verification status of the corresponding secured

**MAC Verification**

**fails &&**

**passes**

**step back continue abort**

If SecOCRxPduProcessing/SecOCVerificationStatusPropagationMode is set to BOTH or FAILURE\_ONLY, the verification status shall be served through the call out function SecOC\_VerificationStatusCallout and the SecOC\_VerificationStatus interface according to its current configuration. No report

Note: If the Freshness Manager requires the status of a secured PDU if it was verified successfully or not, e.g. to synchronize time or counter, then this status shall be taken from the VerificationStatus

The SecOC module shall report the verification status of the corresponding secured

SecOCRxPduProcessing/SecOCClientServerVerificationStatusPropag ationMode is set to BOTH or FAILURE\_ONLY, the verification status shall be served through the service interface SecOC\_VerificationStatusIndication according to its current configuration. No report will be provided if the configuration is

**Figure 6: Verification of MAC**

**Attempts++**

**[Attempts < SecOCFreshnessValueSyncAttempts]**

**fails &&**

**most significant bits of FreshnessVerifyValue ++1**

will be provided if the configuration is set to NONE.

**[SWS\_SecOC\_00048]**⌈

**act Verify MAC**

⌋(SRS\_SecOC\_00022)

service provided by SecOC.

**[SWS\_SecOC\_00271]**⌈

⌋(SRS\_SecOC\_00022)

Rx-PDU as follows:

set to NONE

If

Rx-PDU as follows:

If the configuration item SecOCGeneral/SecOCPropagateOnlyFinalVerificationStatus is set to TRUE, then only the final status shall be reported. If this item is set to FALSE, then each individual verification status (the final one as well as all previous failed ones)

If the verification of a Secured I-PDU was successful or the status override was set accordingly, the SecOC module shall pass the Authentic I-PDU to the upper layer communication modules using the lower layer interfaces of the

Although this document consequently uses the terms and concepts from symmetric cryptography, the SecOC module can be configured to use both,symmetric as well as asymmetric cryptographic algorithms.In case of an asymmetric approach using digital signatures instead of the MAC-approach described throughout the whole document,

1. Instead of a shared secret between sender and (all) receivers, a key pair consisting of public key and secret key is used. The secret (or private) key is used by the sender to generate the signature, the corresponding public keys is used by (all) receiver(s) to verify the signature. The private key must not be feasibly computable from the public

2. In order to verify a message, the receiver needs access to the complete signature /output of the signature generation algorithm. Therefore, a truncation of the signature as proposed in the MAC case is NOT possible. The parameter SecOCAuthInfoTruncLength has to be set to the complete length of the

3. The signature verification uses a different algorithm then the signature generation. So instead of "rebuilding" the MAC on receiver side and comparing it with the received (truncated) MAC as given above, the receiver / verifier performs the verification algorithm using the DataToAuthenticator (including full counter) and the signature as inputs and getting a Boolean value as output, determining whether the

shall be reported according to SWS\_SecOC\_00048 and SWS\_SecOC\_00271.

**[SWS\_SecOC\_00272]**⌈

⌋( SRS\_SecOC\_00022)

**[SWS\_SecOC\_00050]**⌈

<span id="page-43-0"></span>PduR.⌋(SRS\_SecOC\_00022)

some adaptations have to be made:

verification passed or failed.

<span id="page-43-1"></span>**7.2 Relationship to PduR**

AUTOSAR; see [Figure 7.](#page-44-1)

signature.

**7.1.3.1 Successful verification of I-PDUs**

7.1.4 Adaptation in case of asymmetric approach

key and it shall not be assessable by the receivers.

44 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

The SecOC module is arranged next to the PDU-Router in the layered architecture of

45 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

For the I-PDU data transmission pathway through the SecOC module, a buffer is allocated inside the SecOC module. This buffer needs to be initialized because it might be transmitted before it has been fully populated with data by the upper layer of

<span id="page-44-1"></span>**Figure 7:Transformation of an Authentic I-PDU in a Secured I-PDU by SecOC** 

**Upper Layer SW Module (e.g. COM)**

**PDUR**

**Lower Layer Communication Modules (e.g. CanIf, CanTp)**

unchanged in the corresponding secured PDU, and vice versa.

The SecOC module shall be implemented so that no other modules depend on it and

Authentic I-PDU

Secured I-PDU Authentic I-PDU Authentication

SecOC shall ensure that MetaData received in an authentic PDU will be present

The SecOC module provides an initialization function (SecOC\_Init) as defined in SWS\_SecOC\_00106. This function initializes all internal global variables and the buffers to store the SecOC I-PDUs and all intermediate results. The environment of the SecOC shall call SecOC\_Init before calling any other function of the SecOC module except SecOC\_GetVersionInfo.The implementer has to ensure that SecOC\_E\_UNINIT is returned in development mode in case an API function is called

that it is possible to build a system without the SecOC module if it is not needed.

**[SWS\_SecOC\_00153]**⌈

⌋(SRS\_BSW\_00171)

**[SWS\_SecOC\_00212]**⌈

⌋(SWS\_BSW\_00242)

<span id="page-44-0"></span>**7.3 Initialization**

before the module is initialized.

lower layer communication modules.

AUTOSAR CP R22-11

**SecOC (Secure Onboard Communication)**

Information

Within SecOC\_Init, the module shall initialize all internal global variables and the

**[SWS\_SecOC\_00269]**⌈ The AUTOSAR SecOC module shall fill not used areas of a transmitted Secured or a transmitted Cryptographic Pdu with a value determined by

The term authentication describes the creation of a Secured I-PDU by adding Authentication Information to an Authentic I-PDU. This process is described in general terms in Section [7.1.2.](#page-38-0) This section refines the general description with respect to requirements arising from the integration with the PduR module considering different bus interfaces and transport protocols. In general, the interaction with the PduR module and the authentication of Authentic I-PDUs are

1. For each transmission request of an Authentic I-PDU, the upper layer communication

2. The PduR routes this request to the SecOC module and calls

4. During the next scheduled call of its main function, the SecOC module creates the Secured I-PDU by calculating the Authentication Information and initiates the transmission of the Secured I-PDU by notifying the respective lower layer module via

5. Thereafter, the SecOC module takes the role of an upper layer communication module and thus serves all lower layer requests to provide information on or to copy data of the

6. Finally, the confirmation of the successful or unsuccessful transmission of the Secured I-PDU are provided to the upper layer communication module as confirmation of the

Note: For each Authentic I-PDU, the upper layer communication module shall be configured in such a way that it calls the PduR module as it normally does for a direct transmission request. In this case, the upper layer is decoupled from TriggerTransmit and TP behavior by means of the SecOC module.

To initiate the transmission of an Authentic I-PDU, the upper layer module always (and independent of the bus interface that is used for the concrete transmission) calls the PduR module through PduR\_<Up>Transmit. The PduR routes this request to the SecOC module so that the SecOC module has immediate access to the

module shall call the PduR module through PduR\_<Up>Transmit.

successful or unsuccessful transmission of the Authentic I-PDU

Authentic I-PDU in the buffer of the upper layer communication module.

3. The SecOC module copies the Authentic I-PDU to its own memory and returns.

configuration parameter SecOCTxPduUnusedAreasDefault

<span id="page-45-0"></span>(ECUC\_SecOC\_00101) e.g. 0xFF.⌋( SRS\_BSW\_00101)

**7.4 Authentication of outgoing PDUs**

organized according to the following scheme:

SecOC\_[If|Tp]Transmit.

the PduR module.

Secured I-PDU.

**[SWS\_SecOC\_00252]**⌈

**[SWS\_SecOC\_00054]**⌈

⌋(SRS\_SecOC\_00005)

buffers of the SecOC I-PDUs.

46 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

The SecOC module shall copy the complete Authentic I-PDU to its internal memory

Note: This means there is no dependency between the IF/TP configuration of Up versus Lower PDU

If SecOCTxSecuredPduCollection is used, then SecOC shall transmit the Secured I-PDU as two messages: The original Authentic I-PDU and a separate Cryptographic I-PDU. The Cryptographic I-PDU shall contain all Authentication Information of the Secured I-PDU, so that the Authentic I-PDU and the Cryptographic

Note: This applies to all instances when a Secured I-PDU is transmitted by SecOC to the PduR. There

SecOC shall transmit an Authentic I-PDU and its corresponding Cryptographic I-PDU

If SecOCTxSecuredPduCollection is used then SecOC shall repeat a part of the Authentic I-PDU inside the Cryptographic I-PDU as Message Linker and the

If SecOCUseMessageLink is used then SecOC shall use the value at bit position SecOCMessageLinkPos of length SecOCMessageLinkLen bits inside the

If SecOCTxSecuredPduCollection is used, the SecOC shall forward the TxConfirmation to the upper layer if the SecOC\_TxConfirmation was called for the Authentic I-PDU and the Cryptographic I-PDU. The reult parameter of the upper layer TxConfirmation call shall only be E\_OK if the result parameters for both TxConfirmation calls were E\_OK, Otherwise the result parameter shall be E\_NOT\_OK.

Cryptographic I-PDU =Authentication Data | Message Linker

I-PDU contain all information necessary to reconstruct the Secured I-PDU.

is no further distinction made throughout this document to avoid duplication and clutter.

before starting transmission of the corresponding Secured I-PDU.

⌋ (SRS\_SecOC\_00032)

**[SWS\_SecOC\_00201]**⌈

⌋(SRS\_SecOC\_00026)

**[SWS\_SecOC\_00202]**⌈

⌋(SRS\_SecOC\_00026)

**[SWS\_SecOC\_00209]**⌈

⌋(SRS\_SecOC\_00028)

Note: "|" denotes concatenation.

**[SWS\_SecOC\_00210]**⌈

⌋(SRS\_SecOC\_00028)

**[SWS\_SecOC\_00270]**⌈

**[SWS\_SecOC\_00057]**⌈

⌋()

within the same main function cycle.

Cryptographic I-PDU shall be constructed as

Authentic I-PDU as the Message Linker.

interfaces.

47 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

The SecOC module shall provide sufficient buffer capacities to store the incoming Authentic I-PDU, the outgoing Secured I-PDU and all intermediate data of the authentication process according to the process described in SWS\_SecOC\_00031.

The SecOC module shall provide separate buffers for the Authentic I-PDU and the

Any transmission request from the upper layer communication module shall overwrite the buffer that contains the Authentic I-PDU without affecting the buffer of the

Thus, upper layer updates for Authentic I-PDUs could be processed without affecting ongoing transmission activities of Secured I-PDUs with the lower layer

For a Tx Secured I-PDU with SecOCAuthPduHeaderLength > 0, the SecOC module shall add the Secured I-PDU Header to the Secured I-PDU with the length of the

Note: Primary purpose of this Header is to indicate the position of Freshness Value and Authenticator in Secured I-PDUs with dynamic length Authentic I-PDU.Also some buses which cannot select arbitrary length of L-PDU (e.g. CAN FD and FlexRay) require this Header, because the position of Freshness Value and Authenticator is not always at the end of the Secured I-PDU, as lower layer modules (e.g. CanIf and FrIf) may add bus-specific padding bytes after processing at SecOC (then the L-PDU containing the Secured I-PDU with padding will be: Secured I-PDU = Secured I-PDU Header |

For transmission of an Authentic I-PDU using bus interfaces that allow ad-hoc transmission (e.g. CanIf), the PDU Router module triggers the transmit operation of the SecOC module for an Authentic I-PDU.In this case, the SecOC module prepares the creation of aSecured I-PDUon basis of the Authentic I-PDU by allocating internal buffer capacities and by copying the Authentic I-PDU to a local buffer location.

Authentic I-PDU within the Secured I-PDU, to handle dynamic Authentic I-PDU.

Authentic I-PDU | Freshness Value | Authenticator | Bus-specific padding).

7.4.1 Authentication during direct transmission

Afterwards it returns from SecOC\_[If|Tp]Transmit.

⌋(SRS\_SecOC\_00006)

**[SWS\_SecOC\_00146]**⌈

⌋(SRS\_SecOC\_00006)

**[SWS\_SecOC\_00110]**⌈

⌋(SRS\_BSW\_00426)

communication module.

**[SWS\_SecOC\_00262]**⌈

<span id="page-47-0"></span>⌋(SRS\_SecOC\_00006)

**[SWS\_SecOC\_00058]**⌈

⌋(SRS\_SecOC\_00006)

respective Secured I-PDU.

Secured I-PDU.

48 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

The SecOC module shall allocate internal buffer capacities to store the Authentic I-

PDU and the Authentication Information in a consecutive memory location.

The actual creation of the Secured I-PDU is processed during the next subsequent call of the scheduled main function. This includes calculating the Authentication Information according to SWS\_SecOC\_00031 and adding the Authentication Information (i.e. the Authenticator and the possibly truncated Freshness Value) consecutively to the buffer location directly behind the Authentic I-PDU. Thereafter, SecOC module triggers the transmission of the Secured I-PDU to the destination

For transmission of Authentic I-PDUs using bus interfaces that allow ad-hoc transmission (e.g. CanIf), the SecOC module shall calculate the Authenticator in the scheduled main function according to the overall approach specified in

For transmission of Authentic I-PDUs using bus interfaces that allow ad-hoc communication (e.g. CanIf), the SecOC module shall create the Secured I-PDU in

The SecOC module shall provide the complete Secured I-PDU for further transmission to the destination lower layer module by triggering

If the PDU Router module notifies the SecOC module that the destination lower layer module has either confirmed the transmission of the Secured I-PDU or reported an error during transmission by calling SecOC\_[If|Tp]TxConfirmation, the SecOC module shall pass the received result of the respective Authentic I-PDU to the upper

For transmission of Authentic I-PDUs using bus interfaces that allow ad-hoc communication (e.g. CanIf), the SecOC module shall free the buffer that contains the

Secured I-PDU if SecOC\_TxConfirmation is called for the Secured I-PDU.

lower layer module by calling PduR\_SecOCTransmit at the PduR.

⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

layer module by calling PduR\_SecOC[If|Tp]TxConfirmation. ⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

**[SWS\_SecOC\_00060]**⌈

SWS\_SecOC\_00031.

**[SWS\_SecOC\_00061]**⌈

**[SWS\_SecOC\_00062]**⌈

PduR\_SecOCTransmit.

**[SWS\_SecOC\_00063]**⌈

**[SWS\_SecOC\_00064]**⌈

the scheduled main function.

49 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

7.4.2 Authentication during triggered transmission

returned.

AlwaysTransmit shall not be used.

**[SWS\_SecOC\_00065]**⌈

SWS\_SecOC\_00031.

**[SWS\_SecOC\_00066]**⌈

scheduled main function.

Authentic I-PDU to the lower layer module.

<span id="page-49-0"></span>For transmission of an Authentic I-PDU using bus interfaces that allow triggered transmission (e.g. FrIf), the upper layer is configured in such a way that it calls the PduR module like it normally does for a direct transmission. Thus, the upper layer module immediately provides access to the Authentic I-PDU by providing the required buffer information through PduR\_<Up>Transmit. The PduR forwards this transmission request to the SecOC module by calling SecOC\_IfTransmit. Before the SecOC can provide data to the lower layer through the triggered transmission interface at least one previous call of SecOC\_IfTransmit is required. If SecOC\_TriggerTransmit is called and no data can be provided E\_NOT\_OK is

Note: Authentication for triggered transmission is only supported, if the upper layer initiates the transmission by explicitly calling PduR\_<Up>Transmit in before. Triggered transmission in mode

In turn, the SecOC module allocates sufficient buffer capacities to store the Authentic I-PDU, the Secured I-PDU and all intermediate data of the authentication process. The SecOC module copies the Authentic I-PDU into its own buffer and returns (see

The actual creation of the Secured I-PDU is processed during the subsequent call of the scheduled main function. This includes calculating the Authentication Information according to SWS\_SecOC\_00031 and adding the Authentication Information (i.e. the Authenticator and the possibly truncated Freshness Value) consecutively to the buffer location directly behind the Authentic I-PDU. Thereafter, SecOC module triggers the transmission of the Secured I-PDU to the destination lower layer module

For transmission of Authentic I-PDUs using bus interfaces that allow triggered transmission (e.g. FrIf), the SecOC module shall calculate the Authenticator in the scheduled main function according to the overall approach specified in

For transmission of Authentic I-PDUs using bus interfaces that allow triggered transmission (e.g. FrIf), the SecOC module shall create the Secured I-PDU in the

In the following, the SecOC module serves as a data provider for the subsequent transmission request from the lower layer module. Thus, the SecOC module holds the complete Secured I-PDU and acts as the upper layer module. The upper layer module does not expect any further call back that request the copying of the

SWS\_SecOC\_00057, SWS\_SecOC\_00058, SWS\_SecOC\_00059).

⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

by calling PduR\_SecOCTransmit at the PduR.

50 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

For transmission of Authentic I-PDUs using bus interfaces that allow triggered transmission (e.g. FrIf), the SecOC module shall indicate the transmission request for the complete Secured I-PDU by triggering PduR\_SecOCTransmit at the PduR. The PduR is responsible to further process the request and to notify the respective lower

The destination lower layer module calls PduR\_<Lo>TriggerTransmit when it is ready to transmit the Secured I-PDU. PduR forwards this request to the SecOC module and the SecOC module copies the complete Secured I-PDU to the lower

Note: The SecOc module must not forward the trigger transmit call to the upper layer but takes itself

When SecOC\_TriggerTransmit is called by the PduR module, the SecOC module

When SecOC\_TriggerTransmit is called by the PduR module and the SecOC module is not able to provide a Secured I-PDU to the lower layer (no Secured I-PDU

Finally, when the lower layer confirms the processing of the Secured I-PDU via PduR\_<Lo>TxConfirmation (the result can be positive, if the PDU was successfully sent or negative if a transmission was not possible), the confirmation is forwarded to the SecOC module by calling SecOC\_TxConfirmation. In turn, the SecOC module passes the result of the transmission process of the Authentic I-PDU at the PduR module so that the PduR module could forward the result via <Up>\_TxConfirmation to the upper layer module which was the source of the

During triggered transmission, the update rates of the upper layer modules and the lower layer modules might be different. Thus, the lower layer module might request a new transmission of a Secured I-PDU while the upper layer has not updated the Authentic I-PDU. In this case, the SecOC module supports the repeated transmission of the Authentic I-PDU by means of an updated Secure I-PDU. Thus, it has to preserve the Authentic I-PDU until the Secured I-PDU has been sent and its transmission has been confirmed by a means of SecOC\_TxConfirmation. In this case, the SecOC module treats the existing Authentic I-PDU as new and re-

⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

the role of the upper layer and copies the complete Secured I-PDU to the lower layer.

shall copy the Secured I-PDU to the lower layer destination module. ⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

available), the SecOC module shall return the call with E\_NOT\_OK. ⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

**[SWS\_SecOC\_00067]**⌈

layer. Afterwards it returns.

**[SWS\_SecOC\_00068]**⌈

**[SWS\_SecOC\_00150]**⌈

original I-PDU (see SWS\_SecOC\_00063).

layer module.

51 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

authenticates it during the subsequent call to the SecOC\_MainFunctionTx.

For transmission of Authentic I-PDUs using bus interfaces that allow triggered transmission (e.g. FrIf) and the transmission of the Secured I-PDU was confirmed by SecOC\_TxConfirmation (successfully sent), the SecOC module shall free the buffer that contain Authentication Information and preserve the buffer that contain the Authentic I-PDU. If the parameter SecOCReAuthenticateAfterTriggerTransmit is set to true, the Authentic I-PDU shall be treated as if it has been set by the upper layer and thus shall undergo a new authentication procedure with the subsequent call of the SecOC\_MainFunctionTx. Otherwise no reauthentication of the Authentic I-PDU

For transmission of an Authentic I-PDU using transport protocol transmission (e.g. CanTP, FrTp), the PDU Router module triggers the transmit operation of the SecOC module for an Authentic I-PDU.In this case, the SecOC module prepares the creation of a Secured I-PDU on basis of the Authentic I-PDU by allocation internal buffer capacities and by copying the Authentic I-PDU to a local buffer location. Afterwards it

The actual creation of the Secured I-PDU is processed during the next following call of the scheduled main function. This includes calculating the Authentication Information according to SWS\_SecOC\_00031 and adding the Authentication Information(i.e. the Authenticator and the possibly truncated Freshness Value)

In case SecOCPduType is configured to SECOC\_TPPDU, then function

After a transmit operation for SecOCPduType of SECOC\_TPPDU was triggered, the SecOC shall instruct the upper layer to copy the next part of the I-PDU to a local

Note: The call to PduR\_SecOCTpCopyTxData may happen in the context of SecOC\_TpTransmit.

For transmission of Authentic I-PDUs using transport protocol, the SecOC module shall calculate the Authenticator in the scheduled main function according to the

SecOC\_TpTransmit shall trigger the transmit operation for an Authentic I-PDU.

<span id="page-51-0"></span>⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

7.4.3 Authentication during transport protocol transmission

consecutively to the buffer location directly behind the Authentic I-PDU.

SecOC buffer by calling PduR\_SecOCTpCopyTxData.

returns from SecOC\_[If|Tp]Transmit.

**[SWS\_SecOC\_00253]**⌈

**[SWS\_SecOC\_00254]**⌈

**[SWS\_SecOC\_00070]**⌈

⌋()

⌋()

**[SWS\_SecOC\_00069]**⌈

is required.

52 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

overall approach specified in SWS\_SecOC\_00031. In case SecOCPduType is configured to SECOC\_TPPDU the freshness value shall be retrieved as late as

possible i.e. just in time when this part of the message will be transmitted next to the

Note: The late freshness value retrieval is necessary to have an up-to-date value for the case that the

For transmission of Authentic I-PDUs using transport protocol, the SecOC module

Thereafter, SecOC module triggers the transmission of the Secured I-PDU to the destination lower layer module by calling PduR\_SecOCTpStartOfReception at the PduR. Thus, it notifies the lower level module about its transmission request for

For transmission of Authentic I-PDUs using transport protocol, the SecOC module shall indicate the transmission request for the complete Secured I-PDU by triggering PduR\_SecOCTransmit at the PduR. The PduR is responsible to further process

In the following, the SecOC module serves as a data provider for the subsequent transmission request from the lower layer module. Thus, the SecOC module holds the complete Secured I-PDU and acts as the upper layer module. The upper layer module does not expect any further call back that request the copying of the

When the PduR iteratively polls the SecOC module by means of SecOC\_CopyTxData to effectively transmit the Secured I-PDU to a lower layer module, the SecOC module copies the NPDUs for the Secured I-PDU to the lower

For transmission of Authentic I-PDUs using transport protocol, the SecOC module shall copy the NPDUs addressed by SecOC\_CopyTxData into the buffer of the transport protocol module. After each copy process, it returns from

⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

shall create the Secured I-PDU in the scheduled main function.

the request and to notify the respective lower layer module.

Authentic I-PDU to the lower layer module.

layer transport protocol module.

**[SWS\_SecOC\_00073]**⌈

SecOC\_CopyTxData.

⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

bus.

TP transmission took a while

**[SWS\_SecOC\_00071]**⌈

the Secured I-PDU.

**[SWS\_SecOC\_00072]**⌈

53 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

Finally, when the lower layer confirms the processing of the Secured I-PDU via PduR\_<Lo>TxConfirmation (the result can be positive, if the PDU was successfully sent or negative if a transmission was not possible), the result is forwarded to the SecOC module and the SecOC module in turn confirms the

processing of the Authentic I-PDU, so that the PduR module could forward the result

For transmission of Authentic I-PDUs using transport protocol and when the lower Layer either confirms the transmission of the Secured I-PDU or signals an error during transmission by calling SecOC\_TpTxConfirmation, the SecOC module

SECOC\_IFPDU or by PduR\_SecOCTpTxConfirmation in case SecOCPduType is

For transmission of Authentic I-PDUs using transport protocol, the SecOC module shall free the buffer that contains the Secured I-PDU only, if

If the upper layer module requests a cancelation of an ongoing transmission of the Authentic I-PDU by calling SecOC\_[If|Tp]CancelTransmit, the SecOC module shall immediately inform the lower layer transport protocol module to cancel the ongoing transmission of the Secured I-PDU, stop all internal actions related to the

When PduR\_SecOCTransmit returns anything but E\_OK, the SecOC shall retry the failed transmission from the next main function up to SecOCMaxTransmitRetries

If the lower layer transport protocol module reports an error during transmission of a Secured I-PDU using the return value E\_NOT\_OK, the SecOC module shall not perform any error handling other than skipping the confirmation of the transmission

request for the corresponding Authentic I-PDU to the upper layer module.

shall in turn pass the received result of the Authentic I-PDU either by

⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

SecOC\_TpTxConfirmation is called for the Secured I-PDU.

7.4.4 Error handling and cancelation of transmission

<span id="page-53-0"></span>⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

PduR\_SecOCIfTxConfirmation in case SecOCPduType is configured to

via <Up>\_TxConfirmation to the upper layer.

**[SWS\_SecOC\_00074]**⌈

configured to SECOC\_TPPDU.

**[SWS\_SecOC\_00075]**⌈

**[SWS\_SecOC\_00076]**⌈

⌋(SRS\_SecOC\_00021)

**[SWS\_SecOC\_00277]**⌈

**[SWS\_SecOC\_00077]**⌈

⌋(SRS\_BSW\_00385)

**[SWS\_SecOC\_00151]**⌈

times. ⌋()

Authentic I-PDU, and free all related buffers.

54 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

If the CSM module reports a recoverable error (example: E\_BUSY, QUEUE\_FULL) during authentication of an Authentic I-PDU , the SecOC module shall not provide a Secured I-PDU to the lower layer. It shall keep that Authentic I-PDU (if not overwritten by an incoming Authentic I-PDU of the same type) to start the authentication with the next call of the scheduled main function until the number of

If the number of attempts for an Authentic I-PDU has reached the limit SecOCAuthenticationBuildAttempts that defines the maximum number of freshness values provided by the freshness manager, the SecOC module shall report

If the SecOC module is not able to serve any upper layer or lower layer request during transmission of an Authentic I-PDU due to an arbitrary internal error, it shall

If the upper layer module requests a cancelation of an ongoing reception of the Authentic I-PDU by calling SecOC\_TpCancelReceive, the SecOC module shall immediately inform the lower layer transport protocol module to cancel the ongoing reception of the Secured I-PDU, stop all internal actions related to the Authentic I-

If the upper layer transport protocol module reports BUFREQ\_E\_BUSY in a call to PduR\_SecOCTpCopyTxData then SecOC shall retry the call in the next subsequent

If the upper layer transport protocol module reports BUFREQ\_E\_NOT\_OK in a call to PduR\_SecOCTpCopyTxData then SecOC shall immediately abort the transmission via calling PduR\_SecOCTpTxConfirmation with E\_NOT\_OK result, shall stop all

internal actions related to the Authentic I-PDU, and shall free all related buffers.

additional authentication attempts for that Authentic I-PDU has reached its limits.

⌋(SRS\_SecOC\_00021, SRS\_BSW\_00385)

SECOC\_E\_CRYPTO\_FAILURE to the DET module.

**[SWS\_SecOC\_00155]**⌈

⌋(SRS\_BSW\_00385)

⌋(SRS\_BSW\_00385)

[**SWS\_SecOC\_00217**]⌈

⌋(SRS\_SecOC\_00021)

**[SWS\_SecOC\_00260]**⌈

**[SWS\_SecOC\_00266]** ⌈

⌋()

⌋()

**[SWS\_SecOC\_00108]**⌈

return this request with E\_NOT\_OK.

PDU, and free all related buffers.

call of its scheduled main function.

55 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

The term verification describes the process of comparing the Authentication Information contained in a Secured I-PDU with the Authentication Information calculated on basis of the local Data Identifier, the local Freshness Value and the

The process of verifying incoming Secured I-PDUs is described in general terms in Section [7.1.3.](#page-40-0) This section refines the general description with respect to requirements arising from the integration with the PduR module considering different bus interfaces and transport protocols. The overall interaction with the PduR module and the verification of Secured I-PDUs is organized as described in the following

1. For each indication of an incoming Secured I-PDU from a lower layer bus interface or transport protocol module, the SecOC module takes the role of an upper layer communication module and thus serves all lower layer requests that are necessary to

3. Thereafter, when the complete Secured I-PDU is available and during the next scheduled call of its main function, the SecOC module verifies the contents of the

4.If the verification fails and the parameter SecOCIgnoreVerificationResult is

5.If the verification succeeds or the verification fails and the parameter SecOCIgnoreVerificationResult is configured to TRUE, the SecOC module takes the role of a lower layer communication module and calls

Thus, SecOC decouples the interaction between upper layer modules and lower layer modules. The SecOC module manages the interaction with lower layer module until it has copied the complete Secured I-PDU into its own buffer. It does so without affecting the upper layer module. Thereafter, it verifies the contents of the Secured I-PDU and, dependent on the verification results, initiates the transmission of the

In case the SecOCReceptionOverflowStrategy is set to REPLACE, the SecOC module shall free all buffer related to a Secured I-PDU if the reception of a Secured I-

2. The SecOC module copies the Secured I-PDU into its own memory.

configured to FALSE, the SecOC module drops the Secured I-PDU.

PduR\_SecOC[If|Tp]RxIndication for the Authentic I-PDU. 6. The SecOC reports the verification results according to SWS\_SecOC\_00048.

Secured I-PDU according to SWS\_SecOC\_00040.

Authentic I-PDU to the upper layer communication module.

PDU with the same Pdu Identifier has been initiated.

⌋(SRS\_SecOC\_00021, SRS\_SecOC\_00022)

subsequent call of SecOC\_StartOfReception.

[**SWS\_SecOC\_00214**]⌈

[**SWS\_SecOC\_00215**]⌈

<span id="page-55-0"></span>**7.5 Verification of incoming PDUs**

scheme:

Authentic I-PDU contained in the Secured I-PDU.

receive the complete Secured I-PDU.

56 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

In case the SecOCReceptionOverflowStrategy is set to REJECT and SecOC is currently busy with the same Secured I-PDU, the SecOC module shall ignore any subsequent call of SecOC\_RxIndication and return BUFREQ\_E\_NOT\_OK for any

SecOC shall provide separate buffers for the incoming Secured I-PDU,

In case the SecOCReceptionOverflowStrategy is set to QUEUE and SecOC is currently busy with the same Secured I-PDU, the SecOC module shall additionally receive the Secured I-PDU and queue them for a subsequent processing after the currently processed Secured I-PDU is finalized. In case the limit which is given by

For each Secured I-PDU having SecOCRxSecuredPduCollection present in the corresponding SecOCRxSecuredPduLayer SecOC shall buffer only the last Authentic I-PDU and Cryptographic I-PDU it has received. If a buffer has already

Note: An Authentic I-PDU and its corresponding Cryptographic I-PDU must be received in direct succession but their order does not matter. This can be realized for example via priority handling

SecOC shall construct and the Secured I-PDU immediately after it has received both the respective Authentic I-PDU and Cryptographic I-PDU. If SecOC\_VerifyStatusOverride is used, the verification result and I-PDU are

If the subsequent verification of the resulting Secured I-PDU is successful, then

For a Secured Rx I-PDU with SecOCAuthPduHeaderLength = 0 or not configured and SecOCDynamicRuntimeLengthHandling set to FALSE, the SecOC module shall extract the Authentic I-PDU by using the configured length of the corresponding

SecOC shall clear the buffers of both the Authentic and Cryptographic I-PDU.

SecOCReceptionQueueSize is reach any further reception shall be rejected.

been filled with a previous I-PDU, the previous I-PDU is overwritten.

Note: Thus, lower layer updates of Secured I-PDUs could be processed without affecting ongoing deliveries of an Authentic I-PDU to the upper layer communication modules.

⌋(SRS\_SecOC\_00021, SRS\_SecOC\_00022)

⌋(SRS\_SecOC\_00021, SRS\_SecOC\_00022)

Cryptographic I-PDU and the resulting Authentic I-PDU.

**[SWS\_SecOC\_00204]**⌈

⌋(SRS\_SecOC\_00026)

[**SWS\_SecOC\_00216**]⌈

**[SWS\_SecOC\_00205]**⌈

⌋(SRS\_SecOC\_00026)

**[SWS\_SecOC\_00206]**⌈

⌋(SRS\_SecOC\_00026)

**[SWS\_SecOC\_00207]**⌈

⌋(SRS\_SecOC\_00026)

**[SWS\_SecOC\_00257]**⌈

global PDU.

⌋()

dependent on the underlying bus system.

handled according to overrideStatus value.

57 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

For a Secured Rx I-PDU with SecOCAuthPduHeaderLength = 0 or not configured and SecOCDynamicRuntimeLengthHandling set to TRUE, the SecOC module

For a Secured Rx I-PDU with SecOCAuthPduHeaderLength > 0, the SecOC module shall extract the Authentic I-PDU using the length provided at runtime within

When a Secured I-PDU is received by means of a lower layer bus interface(e.g. CanIf, FrIf), the PduR module calls SecOC\_RxIndication to inform the SecOC module for each incoming Secured I-PDU. During the processing of SecOC\_RxIndication, the SecOC module copies the Authentic I-PDU to its own

During reception of a static length (Secured / Authentic / Cryptographic) I-PDU, i.e. SecOCDynamicRuntimeLengthHandling set to FALSE, by means of a lower layer bus interface and when SecOC\_RxIndication has been called, the SecOC module shall silently discard this I-PDU in case of the received length is smaller than

Note: Static PDUs will normally be sent with configured length, therefore a mismatch between received length and configured length is seen as an error scenario. Also as static PDUs do not contain header length Information it could lead to errors in case of a shorter length in combination with

During reception of an (Secured / Authentic / Cryptographic) I-PDU by means of a lower layer bus interface and when SecOC\_RxIndication has been called, the SecOC module shall copy the I-PDU into the according buffer according to the minimum of received length and configured length of this I-PDU. The copied length

shall extract the Authentic I-PDU by using the length provided by the lower layer.

7.5.1 Verification during bus interface reception

shall then be used for all further reception processings.

⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

**[SWS\_SecOC\_00258]**⌈

**[SWS\_SecOC\_00259]**⌈

**[SWS\_SecOC\_00268]**⌈

the configured length.

**[SWS\_SecOC\_00078]**⌈

the Secured I-PDU Header.

⌋()

<span id="page-57-0"></span>⌋()

buffer.

⌋()

padding bytes.

58 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

Note: Copying only minimum of configured and passed length ensures that buffer cannot be overwritten and that non-expected data (which was maybe added due to padding) is discarded. For reception from TP this restriction is not needed as TP ensures a valid length value passed. For dynamic length PDUs with a shorter length than configured only the length provided will be copied.

Also for dynamic length PDUs TPS\_SYST\_02189 ensures that a reliable length information is

During reception of a Secured I-PDU that is received by means of a lower layer bus interface, the SecOC module shall verify the Authenticator according to the overall approach specified in SWS\_SecOC\_00040. The verification shall be processed in

During reception of a Secured I-PDU that is received by means of a lower layer bus interface and if the verification eventually succeeds, the SecOC module shall call PduR\_SecOC[If|Tp]RxIndication referencing the Authentic I-PDU that is

During reception of a Secured I-PDU that is received by means of a lower layer bus interface and if the verification fails and the SecOCIgnoreVerificationResult is configured to TRUE, the SecOC module shall call PduR\_SecOC[If|Tp]RxIndication referencing the Authentic I-PDU that is

Note: If the verification eventually fails, the SecOC module does not call PduR\_SecOC[If|Tp]RxIndication for the Authentic I-PDU that is contained in the Secured I-

When a Secured I-PDU is received by means of a lower layer transport protocol interface (e.g. CanTp, FrTp), the PduR module calls SecOC\_StartOfReception to notify the SecOC module that the reception process of the respective Secured I-PDU

⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

7.5.2 Verification during transport protocol reception

Thereafter, the actual verification of anincoming Secured I-PDU is initiated during the next call of the scheduled main function. The SecOC module extracts the Authentic I-PDU, the Authentication Information from the Secured I-PDU. The SecOC module verifies the authenticity and freshness of the Authentic I-PDU according to SecOC\_SWS\_0040. If the verification is successful, the SecOC indicates the reception of the Authentic I-PDU by calling PduR\_SecOC[If|Tp]RxIndication for the Authentic I-PDU. If the verification fails, the SecOC drops the PDU and does

not call PduR\_SecOC[If|Tp]RxIndication.

**[SWS\_SecOC\_00079]**⌈

**[SWS\_SecOC\_00080]**⌈

**[SWS\_SecOC\_00081]**⌈

<span id="page-58-0"></span>PDU.

will start.

**[SWS\_SecOC\_00082]**⌈

the scheduled main function.

contained in the Secured I-PDU.

contained in the Secured I-PDU.

available.

59 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

During reception of a Secured I-PDU that is received by means of a lower layer transport protocol interface and when SecOC\_StartOfReception is called, the

module shall provide buffer capacities to store the complete Secured I-PDU. Further it shall forward the SecOC\_StartOfReception call by calling PduR\_SecOCTpStartOfReception in case SecOCPduType is configured to

Note: In case the upper layer does not accept the reception, SecOC should not accept the reception

When the lower layer iteratively indicates the reception of the individual NPDUs that constitute the Secured I-PDU (i.e. when SecOC\_CopyRxData is called), the SecOC

During reception of a Secured I-PDU that is received by means of a lower layer transport protocol interface and when SecOC\_CopyRxData is called, the SecOC module shall copy the NPDUs addressed by SecOC\_CopyRxData into its own

Finally, when the lower layer confirms the complete reception of the Secured I-PDU via SecOC\_TpRxIndication and thus the complete Secured I-PDU is available in the buffer of the SecOC module for further processing, the SecOC module starts the verification of the Authentication Information according to Section [7.1.3](#page-40-0) during its

During reception of a Secured I-PDU that is received by means of a lower layer transport protocol interface and when SecOC\_TpRxIndication is called, the SecOC module shall returns SecOC\_TpRxIndication without any further

During reception of a Secured I-PDU that is received by means of a lower layer transport protocol interface and when SecOC\_TpRxIndication has been called, the SecOC module shall verify the contents of the Secured I-PDU according to the

⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

module copies the NPDUs to its own buffer.

next scheduled call of its main function.

buffers. Finally, it returns from SecOC\_CopyRxData.

SecOC

as well.

SECOC\_TPPDU.

**[SWS\_SecOC\_00083]**⌈

**[SWS\_SecOC\_00084]**⌈

**[SWS\_SecOC\_00085]**⌈

**[SWS\_SecOC\_00086]**⌈

process described in Section [7.1.3.](#page-40-0)

processing.

60 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

During reception of a Secured I-PDU that is received by means of a lower layer

transport protocol interface and when the verification eventually succeeds, the

During reception of a Secured I-PDU that is received by means of a lower layer

SecOCIgnoreVerificationResult is configured to TRUE, the SecOC module

PduR\_SecOCIfRxIndication with references to the Authentic I-PDU contained in

In case SecOCPduType is configured to SECOC\_TPPDU SecOC shall forward in advance all data to the upper layer by first calling PduR\_SecOCTpCopyRxData and afterwards PduR\_SecOCTpRxIndication with references to the Authentic I-PDU

In case the SecOC frees buffers related to a Secured I-PDU (see SWS\_SecOC\_00087) and SecOCPduType is configured to SECOC\_TPPDU the SecOC shall cancel the reception in the upper layer (negative

> 1. it has passed the respective authenticated I-PDU to the PduR via PduR\_SecOCIfRxIndication or PduR\_SecOCTpRxIndication,

> 3. the transmission of a Secured I-PDU has been canceled by the upper

The SecOC module shall free all buffer related to a Secured I-PDU either if

2. the verification of a Secured I-PDU eventually failed,

before starting any copying of the corresponding Authentic I-PDU.

⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

transport protocol interface and when the verification fails and the

Secured I-PDU in case SecOCPduType is configured to SECOC\_IFPDU.

⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

configured to SECOC\_IFPDU.

contained in the Secured I-PDU.

contained in the Secured I-PDU.

PduR\_SecOCTpRxIndication).

or lower layer.

⌋(SRS\_SecOC\_00021, SRS\_SecOC\_00022)

[**SWS\_SecOC\_00213**]⌈

⌋(SRS\_BSW\_00385)

**[SWS\_SecOC\_00087]**⌈

**[SWS\_SecOC\_00255]**⌈

⌋(SRS\_SecOC\_00032)

**[SWS\_SecOC\_00088]**⌈

shall call

the

SecOC module shall call PduR\_SecOCIfRxIndication with references to the Authentic I-PDU contained in the Secured I-PDU in case SecOCPduType is

In case SecOCPduType is configured to SECOC\_TPPDU SecOC shall forward in advance all data to the upper layer by first calling PduR\_SecOCTpCopyRxData and afterwards PduR\_SecOCTpRxIndication with references to the Authentic I-PDU

61 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

The SecOC module shall receive the complete Secured I-PDU in its internal memory

<span id="page-61-0"></span>7.5.3 Skipping Authentication for Secured I-PDUs at SecOC

module shall extract the Authentic I-PDU without Authentication.

7.5.4 Error handling and discarding of reception

For a Rx Secured I-PDU with SecOCSecuredRxPduVerification=false, the SecOC

If the lower layer transport protocol module reports an error by returning something else than E\_OK during reception of a Secured I-PDU using SecOC\_TpRxIndication, the SecOC module shall drop the Secured I-PDU and

If the CSM module reports an error during verification (verification attempt returns E\_NOT\_OK) of a Secured I-PDU, the SecOC module shall not provide the Authentic I-PDU. It shall keep the Secured I-PDU (if not overwritten by an incoming Secured I-PDU of the same type) and start the verification with the next call of the scheduled

If SecOC has received both an Authentic I-PDU and a Cryptographic PDU and the verification of the resulting Secured I-PDU fails, both the Authentic and Cryptographic I-PDU shall remain buffered and verification shall be reattempted each time new data

Note: This and the above requirement ensure that even if either an Authentic I-PDU or a Cryptographic I-PDU is lost in transit, SecOC will still function as expected as soon as an Authentic I-

If the SecOC module is not able to serve any upper layer or lower layer request during reception of A Secured I-PDU due to an arbitrary internal error, it shall return

PDU and its corresponding Cryptographic I-PDU are received in direct succession.

**[SWS\_SecOC\_00265]**⌈

<span id="page-61-1"></span>⌋(SRS\_BSW\_00385)

**[SWS\_SecOC\_00089]**⌈

⌋(SRS\_BSW\_00385)

main function.

**[SWS\_SecOC\_00121]**⌈

**[SWS\_SecOC\_00208]**⌈

for any of them is received.

⌋(SRS\_SecOC\_00026)

**[SWS\_SecOC\_00109]**⌈

⌋(SRS\_BSW\_00385)

**[SWS\_SecOC\_00263]**⌈

this request with E\_NOT\_OK.

free all corresponding buffers.

⌋(SRS\_SecOC\_00022, SRS\_BSW\_00385)

62 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

For a Rx Secured I-PDU with SecOCAuthPduHeaderLength > 0 and the length of Authentic I-PDU in the Header is longer than configured length (in case of dynamic length IPdus (containing a dynamical length signal), this value indicates the maximum data length) of the Authentic I-PDU, the SecOC module shall discard the I-PDU. In such case with SecOC\_StartOfReception, BUFREQ\_E\_NOT\_OK shall be

For a Rx Secured I-PDU with SecOCAuthPduHeaderLength > 0, the SecOC module shall process Secured I-PDU Header, Authentic I-PDU (with the length specified by the Header), Freshness Value and Authenticator of the Rx Secured I-

Note: In case of static PDUs (e.g. if SecOCDynamicRuntimeLengthHandling set to FALSE) having no header part for secured I-PDU and originating from a bus which does add padding (CANFD and

If the upper layer transport protocol module reports BUFREQ\_E\_NOT\_OK in a call to PduR\_SecOCTpCopyRxData then SecOC shall immediately abort the reception via calling PduR\_SecOCTpRxIndication with E\_NOT\_OK result, shall stop all internal

The SecOC module supports authentication and verification for I-PDUs that are routed from one source bus to one or more destination busses. This allows for the realization of re-authentication gateways that can be used to realize networks with different security zones or properties. The actions necessary to support the required gateway functionality can be simply derived from the authentication and verification scenarios in Sections [7.4](#page-45-0) and [7.5.](#page-55-0) Each authentication or verification process for a

Flexray), the configured SduLength should be taken to determine Freshness / MAC position.

actions related to the Secured I-PDU, and shall free all related buffers.

given I-PDU need to be configured separately. This functionality includes:

PDU. The rest of bytes in the Secured I-PDU shall be discarded.

returned (see [SWS\_COMTYPE\_00012]).

Note: SecOC\_RxIndication has no return value.

⌋(SRS\_BSW\_00385)

**[SWS\_SecOC\_00264]**⌈

⌋(SRS\_BSW\_00385)

**[SWS\_SecOC\_00267]** ⌈

**7.6 Gateway functionality**

 authentication of outgoing I-PDUs, verification of incoming I-PDUs,

another lower layer module.

Note: "Gatewaying-on-the-fly" is not supported by SecOC

<span id="page-62-0"></span>⌋()

63 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

 re-authentication gateways, i.e. the verification of incoming I-PDUs in combination of their immediate re-authentication, when the I-PDU is routed to

In order to provide a load distribution amongst different partitions, the different parts of the Crypto-Stack shall be allocated to the different partitions. Hereby it shall be supported that such a partitioning happens on a crypto instance basis, i.e., the crypto

In order to support such a flexible allocation the main threads of execution in the SecOC module (namely the respective MainFunctions) can be split into different MainFunctions (at least one per partition). This way the flow through the crypto stack stays within the scope of a single partition and therefore does not require special

The inter-partition communication between SecOC and PduR is managed by PduR. In order to manage different timing requirements each MainFunction instance defines

SecOCTxPduProcessings shall be processed within the MainFunction, which is

If security event reporting has been enabled for the SecOC module (SecOCEnableSecurityEventReporting = true) the respective security events shall be reported to the IdsM via the interfaces defined in AUTOSAR\_SWS\_BSWGeneral.

The following table lists the security events which are standardized for the SecOC

*Name Description ID*

SECOC\_SEV\_MAC\_VERIFICATION\_FAILED MAC verification of a received PDU failed. 44

SECOC\_SEV\_FRESHNESS\_NOT\_AVAILABLE Faild to get freshness value from FvM. 45

The following table describes the context data which shall be reported for the

**Security Event Context Data**

SECOC\_SEV\_MAC\_VERIFICATION\_FAILED Context Data (2 Byte)

referenced via SecOCTxPduMainFunctionRef (see ECUC\_SecOC\_00111).

driver instances shall be locatable onto different distinct partitions.

<span id="page-63-0"></span>**7.7 Multicore Distribution**

multi-partition capable means.

its time base individually.

**[SWS\_SecOC\_00276]**⌈

**7.8 Security Events**

**[SWS\_SecOC\_00273]**⌈

**[SWS\_SecOC\_00274]**⌈

**[SWS\_SecOC\_00115]**⌈

together with their trigger conditions.

⌋(RS\_Ids\_00810)

⌋(RS\_Ids\_00810)

**[SWS\_SecOC\_00275]**⌈

respective security even:

<span id="page-63-1"></span>⌋()

64 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

DataId (2 Byte)

<span id="page-64-0"></span>⌋(RS\_Ids\_00810)

<span id="page-64-1"></span>**7.9 Error Classification**

**[SWS\_SecOC\_00101]**⌈

7.9.1 Development Errors

7.9.2 Runtime Errors

<span id="page-64-3"></span>7.9.3 Transient Faults

7.9.4 Production Errors

There are no production errors.

<span id="page-64-4"></span>There are no transient faults.

NO freshness value available from the Freshness

**[SWS\_SecOC\_00114]**⌈

Manager

65 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

*Type of error Related error code Error value*

An API service was called with a NULL pointer SECOC\_E\_PARAM\_POINTER 0x01

API service used without module initialization SECOC\_E\_UNINIT 0x02

Invalid I-PDU identifier SECOC\_E\_INVALID\_PDU\_SDU\_ID 0x03

Crypto service failed SECOC\_E\_CRYPTO\_FAILURE 0x04

initialization of SecOC failed SECOC\_E\_INIT\_FAILED 0x07

*Type of error Related error code Error* 

SECOC\_E\_FRESHNESS\_

FAILURE 0x08

<span id="page-64-2"></span>⌋(SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00386)

⌋(SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00386)

AUTOSAR CP R22-11

*value*

7.9.5 Extended Production Errors

<span id="page-65-1"></span><span id="page-65-0"></span>There are no extended production errors.

7.10.1 Secured area within a Pdu

consider the configured length. ⌋()

consider the bytes starting with the configured offset.⌋()

Pdu shall be discarded and E\_NOT\_OK shall be returned.⌋()

received Pdu length itself, this Pdu shall be discarded.⌋()

<span id="page-65-3"></span>7.10.2 Overview of security profiles

Communication.

**[SWS\_SecOC\_00190]**⌈

description of the profile. ⌋(SRS\_SecOC\_00003)

**[SWS\_SecOC\_00191]**⌈

<span id="page-65-2"></span>**7.10Security Profiles**

66 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**[SWS\_SecOC\_00311]**⌈If the parameter SecOCSecuredTxPduOffset or SecOCSecuredRxPduOffset is available, the applied Security Profile shall only

**[SWS\_SecOC\_00312]**⌈If the parameter SecOCSecuredTxPduLength or SecOCSecuredRxPduLength is available, the applied Security Profile shall only

**[SWS\_SecOC\_00313]**⌈If the sum of configured value of SecOCSecuredTxPduLength and SecOCSecuredTxPduOffset is longer than the PduInfoPtr->SduLength provided to SecOC\_IfTransmit or SecOC\_TpTransmit, this

**[SWS\_SecOC\_00314]**⌈If the sum of configured value of SecOCSecuredRxPduLength and SecOCSecuredRxPduOffset are longer than the

The specification of the module Secure Onboard Communication allows different configurations for which cryptographic algorithms and modes to use for the MAC calculation and how the truncation of the MAC and freshness value (if applicable) shall be done. The security profiles provide a consistent set of values for a subset of configuration parameters that are relevant for the configuration of Secure Onboard

Each Security Profile shall provide the configuration values for the authentication algorithm (parameter algorithmFamily, algorithmMode and algorithmSecondaryFamily in CryptoServicePrimitive), length of freshness Value, if applicable (parameter SecOCFreshnessValueLength), length of truncated Freshness Value (parameter SecOCFreshnessValueTruncLength), length of truncated MAC (parameter SecOCAuthInfoTruncLength), and a

A security profile shall be defined by the following mandatory parameters in the

Using the CMAC algorithm based on AES-128 according to NIST SP 800-38B to calculate the MAC, use the eight least significant bit of the freshness value as truncated freshness value and use the 24 most significant bits of the MAC as

*Parameter Configuration value*

System Template:

<span id="page-66-0"></span>⌋(SRS\_SecOC\_00003)

**[SWS\_SecOC\_00192]**⌈

⌋(SRS\_SecOC\_00003)

algorithmFamily)

**[SWS\_SecOC\_00193]**⌈

⌋(SRS\_SecOC\_00003)

algorithmFamily)

algorithmMode)

The algorithm for the MAC (parameter

Length of Freshness Value (parameter SecOCFreshnessValueLength)

SecOCFreshnessValueTruncLength

<span id="page-66-1"></span>length of truncated MAC (parameter SecOCAuthInfoTruncLength)

The algorithm mode for the MAC (parameter

Additional algorithm family configuration (parameter algorithmSecondaryFamily, not used in this profile)

length of truncated Freshness Value (parameter

significant bits of the MAC as truncated MAC.

There is no restriction to a special bus.

The algorithm for the MAC (parameter

7.10.4 SecOC Profile 2 (or 24Bit-CMAC-No-FV)

truncated MAC.

+ algorithmFamily:String [0..1] + algorithmMode :String [0..1]

+ algorithmSecondaryFamily :String [0..1]

7.10.3 SecOC Profile 1 (or 24Bit-CMAC-8Bit-FV)

+ authInfoTxLength :PositiveInteger + freshnessValueLength :PositiveInteger + freshnessValueTruncLength :PositiveInteger

67 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

The algorithm mode for the MAC (parameter CRYPTO\_ALGOMODE

Using the CMAC algorithm based on AES-128 according to NIST SP 800-38B to calculate the MAC, don't use any freshness value at all and use the 24 most

The profile shall only be used if no synchronized freshness value is established.

*Parameter Configuration value*

AUTOSAR CP R22-11

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOMODE

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

AES

\_CMAC

8 bits

24 bits

AES

NOT\_SET

Not Specified

0

0 bits

24 bits

algorithmMode) \_CMAC

This profile depicts one configuration and usage of the JasPar counter base FV with

It uses the CMAC algorithm based on AES-128 according to NIST SP 800-38B Appendix-A to calculate the MAC. Use the 4 least significant bits of the freshness value as truncated freshness value and use the 28 most significant bits of the MAC

Freshness Value provided to SecOC shall be constructed as described in the

*Parameter Configuration value*

Additional algorithm family configuration (parameter algorithmSecondaryFamily, not used in this profile)

length of truncated Freshness Value (parameter

7.10.5 SecOC Profile 3 (or JASPAR)

[UC\_SecOC\_00202]. The profile shall be used for CAN.

Length of Freshness Value (parameter SecOCFreshnessValueLength)SecOC

SecOCFreshnessValueTruncLength

<span id="page-67-0"></span>length of truncated MAC (parameter SecOCAuthInfoTruncLength)

Master-Slave Synchronization method.

The algorithm for the MAC (parameter

Length of Freshness Value (parameter SecOCFreshnessValueLength)

SecOCFreshnessValueTruncLength

<span id="page-67-1"></span>length of truncated MAC (parameter SecOCAuthInfoTruncLength)

The algorithm mode for the MAC (parameter

Additional algorithm family configuration (parameter algorithmSecondaryFamily, not used in this profile)

length of truncated Freshness Value (parameter

**[SWS\_SecOC\_00194]**⌈

as truncated MAC.

⌋(SRS\_SecOC\_00003)

algorithmFamily)

algorithmMode)

68 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

AUTOSAR CP R22-11

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOMODE

CRYPTO\_ALGOFAM\_

AES

\_CMAC

64 bits

4 bits

28 bits

NOT\_SET

NOT\_SET

<span id="page-68-0"></span>8 API specification

In this chapter, all types included from the following modules are listed:

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h PduIdType

ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

ComStack\_Types.h RetryInfoType

IdsM IdsM\_Types.h IdsM\_SecurityEventIdType

ComStack\_Types.h TpDataStateType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

Rte\_Csm\_Type.h Crypto\_OperationModeType

Rte\_Csm\_Type.h Crypto\_VerifyResultType

*Module Header File Imported Type*

<span id="page-68-1"></span>**8.1 Imported types**

**[SWS\_SecOC\_00103]**⌈

ComStack\_Types

⌋(SRS\_BSW\_00301)

<span id="page-68-3"></span><span id="page-68-2"></span>**8.2 Type definitions**

**[SWS\_SecOC\_00104]**⌈

*Kind* Structure

*via* SecOC.h

*Elements*

*Available* 

*Name* SecOC\_ConfigType

8.2.1 SecOC\_ConfigType

implementation specific

specific.

*Description* Configuration data structure of SecOC module

*Type* --

Csm

Std

69 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

*Comment* The content of the configuration data structure is implementation

SECOC\_UNINIT -- SecOC module is not initialized

SECOC\_INIT -- SecOC module is initialized

<span id="page-69-0"></span>⌋(SRS\_SecOC\_00001, SRS\_SecOC\_00003)

*Description* States of the SecOC module

void SecOC\_Init (

const SecOC\_ConfigType\* config

*(in)* config Pointer to a selected configuration structure

8.2.2 SecOC\_StateType

*Name* SecOC\_StateType

*Kind* Enumeration

*Available via* SecOC.h

<span id="page-69-2"></span>**8.3 Function definitions**

8.3.1 SecOC\_Init

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**[SWS\_SecOC\_00106]**⌈

*Name* SecOC\_Init

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* None

*[hex]* 0x01

<span id="page-69-1"></span>⌋(SRS\_SecOC\_00005)

**[SWS\_SecOC\_00162]**⌈

*Range*

70 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

Initializes the the SecOC module. Successful initialization leads to state SecOC\_ INIT. In configurations, in which SecOC is assigned to more than one partition (i.e. SecOC\_MainFunctions are mapped to partitions), SecOC may provide one init

function per partition. The decision on whether a single SecOC\_Init() function or one per partition is provided is implementation-specific. In case a given implementation provides one SecOC\_Init() function per partition, it is up to the implementation to devise a naming pattern that prevents name clashes among the different SecOC\_ Init() functions (e.g., by adding a suffix containing short name the EcucPartition.

⌋(SRS\_BSW\_00101, SRS\_BSW\_00323, SRS\_BSW\_00358, SRS\_BSW\_00359,

*Available via* SecOC.h

**[SWS\_SecOC\_00161]**⌈

*Name* SecOC\_DeInit

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*[hex]* 0x05

*(in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* SecOC.h

**[SWS\_SecOC\_00157]**⌈

buffers of the SecOC I-PDUs.

⌋(SRS\_BSW\_00323, SRS\_SecOC\_00006)

<span id="page-70-0"></span>SRS\_BSW\_00414, SRS\_SecOC\_00006)

void

void SecOC\_DeInit (

initialized state (SecOC\_UNINIT).

8.3.2 SecOC\_DeInit

71 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

⌋(SRS\_BSW\_00323, SRS\_BSW\_00359, SRS\_SecOC\_00006, SRS\_SecOC\_00020)

Within SecOC\_DeInit the module shall clear all internal global variables and the

This service stops the secure onboard communication. All buffered I-PDU are removed and have to be obtained again, if needed, after SecOC\_Init has been called. By a call to SecOC\_DeInit the AUTOSAR SecOC module is put into a not

<span id="page-71-0"></span>8.3.3 SecOC\_GetVersionInfo

*Service Name* SecOC\_GetVersionInfo

)

void SecOC\_GetVersionInfo (

*Description* Returns the version information of this module.

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

⌋(SRS\_BSW\_00323, SRS\_BSW\_00359, SRS\_BSW\_00407, SRS\_BSW\_00369,

Std\_ReturnType SecOC\_IfTransmit (

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Data.

PduIdType TxPduId,

**[SWS\_SecOC\_00107]**⌈

*Service ID [hex]* 0x02

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* SecOC.h

**[SWS\_SecOC\_00112]**⌈

*Service ID [hex]* 0x49

*(inout)* None

*Parameters (out)* None

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Syntax*

<span id="page-71-1"></span>SRS\_BSW\_00003, SRS\_BSW\_00402)

8.3.4 SecOC\_IfTransmit

*Service Name* SecOC\_IfTransmit

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

72 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

TxPduId Identifier of the PDU to be transmitted

PduInfoPtr Length of and pointer to the PDU data and pointer to Meta

E\_OK: Transmit request has been accepted.

⌋(SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_BSW\_00369, SRS\_BSW\_00449)

Std\_ReturnType SecOC\_TpTransmit (

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Data.

TxPduId Identifier of the PDU to be transmitted

PduInfoPtr Length of and pointer to the PDU data and pointer to Meta

E\_OK: Transmit request has been accepted.

E\_NOT\_OK: Transmit request has not been accepted.

PduIdType TxPduId,

E\_NOT\_OK: Transmit request has not been accepted.

*Return value* Std\_Return-

*Available via* SecOC.h

**[SWS\_SecOC\_91008]**⌈

*Service ID [hex]* 0x53

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* SecOC.h

**[SWS\_SecOC\_00113]**⌈

Type

<span id="page-72-1"></span>For detailed description, see Section [7.4.](#page-45-0)

8.3.6 SecOC\_IfCancelTransmit

*Service Name* SecOC\_IfCancelTransmit

*Description* Requests transmission of a PDU.

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Syntax*

Type

<span id="page-72-0"></span>For detailed description, see Section [7.4.](#page-45-0)

8.3.5 SecOC\_TpTransmit

*Service Name* SecOC\_TpTransmit

)

*Description* Requests transmission of a PDU.

73 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

⌋(SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_BSW\_00369, SRS\_BSW\_00449)

E\_OK: Cancellation was executed successfully by the

E\_NOT\_OK: Cancellation was rejected by the destination

Std\_ReturnType SecOC\_IfCancelTransmit (

destination module.

*Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer

<span id="page-73-0"></span>⌋(SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_BSW\_00449, SRS\_SecOC\_00012)

Std\_ReturnType SecOC\_TpCancelTransmit (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

module.

*Parameters (in)* TxPduId Identification of the PDU to be cancelled.

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

module.

communication module.

PduIdType TxPduId

*Parameters (in)* TxPduId Identification of the PDU to be cancelled.

PduIdType TxPduId

)

*Service ID [hex]* 0x4a

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* SecOC.h

**[SWS\_SecOC\_91009]**⌈

*Service ID [hex]* 0x54

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

Type

*Sync/Async* Synchronous

*Syntax*

*Parameters* 

Type

8.3.7 SecOC\_TpCancelTransmit

*Service Name* SecOC\_TpCancelTransmit

)

*Sync/Async* Synchronous

*Syntax*

*Parameters* 

74 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

destination module.

E\_OK: Cancellation was executed successfully by the

E\_NOT\_OK: Cancellation was rejected by the destination

E\_OK: Cancellation was executed successfully by the

E\_NOT\_OK: Cancellation was rejected by the destination

*Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer

<span id="page-74-0"></span>⌋(SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_BSW\_00449, SRS\_SecOC\_00012)

Std\_ReturnType SecOC\_TpCancelReceive (

destination module.

*Description* Requests cancellation of an ongoing reception of a PDU in a lower layer

module.

transport protocol module.

8.3.9 SecOC\_VerifyStatusOverride

uint16 ValueID,

*Name* SecOC\_VerifyStatusOverride

communication module.

PduIdType RxPduId

*Parameters (in)* RxPduId Identification of the PDU to be cancelled.

8.3.8 SecOC\_TpCancelReceive

*Service Name* SecOC\_TpCancelReceive

)

*Available via* SecOC.h

**[SWS\_SecOC\_91010]**⌈

*Service ID [hex]* 0x4c

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* SecOC.h

**[SWS\_SecOC\_00122]**⌈

Type

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters* 

<span id="page-74-1"></span>⌋()

*Service* 

*Syntax*

75 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

Std\_ReturnType SecOC\_VerifyStatusOverride (

SecOC\_OverrideStatusType overrideStatus,

uint8 numberOfMessagesToOverride

If SecOCOverrideStatusWithDataId is configured to FALSE, ValueID is the ID of the Freshness Value used to control the verification behaviour of all assigned Secured I-PDUs according to the override Status. If SecOCOverrideStatusWithDataId is configured to TRUE, ValueID is the DataID of a Secured I-PDU that shall be controlled by

Defines whether verification is executed and whether the I-PDU is

Number of sequential verification to override when using a specific counter for authentication verification. This is only considered when OverrideStatus is equal to SECOC\_OVERRIDE\_DROP\_UNTIL\_ LIMIT, SECOC\_OVERRIDE\_SKIP\_UNTIL\_LIMIT or SECOC\_

passed on, and for how long the override is active.

This service provides the ability to force specific behaviour of SecOc: accept or drop an I-PDU with or without performing the verification of authenticator or independent of

the authenticator verification result, and to force a specific result for SecOC\_ VerificationResultType allowing additional fault handling in the application. Option SECOC\_OVERRIDE\_PASS\_UNTIL\_NOTICE, SECOC\_OVERRIDE\_SKIP\_UNTIL\_ LIMIT, SECOC\_OVERRIDE\_PASS\_UNTIL\_LIMIT or SECOC\_OVERRIDE\_SKIP\_ UNTIL\_NOTICE are available only if SecOCEnableForcedPassOverride is set to

)

*Sync/Async* Synchronous

ValueIDs

ValueID

override Status

numberOf MessagesTo Override

Std\_Return-Type

TRUE.

8.3.10 Optional Interfaces

functionality of the module.

**[SWS\_SecOC\_91013]**⌈

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Available* 

*via* SecOC.h

*Return value*

*(inout)* None

*(out)* None

*(in)*

*[hex]* 0x0b

76 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

<span id="page-75-0"></span>⌋(SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_BSW\_00449, SRS\_SecOC\_00017)

This chapter defines all external interfaces that are required to fulfil an optional

*Reentrancy* Non Reentrant for the same FreshnessValueID. Reentrant for different Freshness

OVERRIDE\_PASS\_UNTIL\_LIMIT.

E\_OK: request successful E\_NOT\_OK: request failed

the overrideStatus.

Std\_ReturnType SecOC\_SendDefaultAuthenticationInformation (

FreshnessValueID ID of the Freshness Value for which sending SecOCDefault

be enabled for given FreshnessValueID

E\_NOT\_OK: request failed

The service provides the ability to enable the sending of un-authenticated PDU to lower layer. (example: in case authentication build counter has reached the

configuration value SecOCAuthenticationBuildAttempts or the query of the freshness function returns E\_NOT\_OK or the calculation of the authenticator has returned a non-recoverable error such as returning E\_NOT\_OK or KEY\_FAILURE). This service is optional (the service is available only if SecOCDefaultAuthenticationInformation Pattern is configured). If the service is not available or the service is available but the service was called with sendDefaultAuthenticationInformation as FALSE for a given FreshnessValueID , SecOC module shall remove the Authentic I-PDU from its internal buffer and cancel the transmission request in case the building of

authentication Information failed. If the service is available and the service was called with sendDefaultAuthenticationInformation as TRUE for a given FreshnessValueID , SecOc will use SecOCDefaultAuthenticationInformationPattern as authentication

AuthenticationInformationPattern should be enabled.

FALSE - sending SecOCDefaultAuthenticationInformation Pattern shall be disabled for given FreshnessValueID TRUE sending SecOCDefaultAuthenticationInformationPattern shall

boolean sendDefaultAuthenticationInformation

*Reentrancy* Non Reentrant for the same FreshnessValueID. Reentrant for different Freshness

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Available via* SecOC.h

<span id="page-76-0"></span>⌋(SRS\_SecOC\_00021)

**[SWS\_SecOC\_00124]**⌈

<span id="page-76-1"></span>**8.4 Call-back notifications**

8.4.1 SecOC\_RxIndication

*(inout)* None

*(out)* None

*(in)*

*[hex]* 0x04

)

*Sync/Async* Synchronous

ValueIDs

sendDefault Authentication Information

*Name* SecOC\_SendDefaultAuthenticationInformation

uint16 FreshnessValueID,

*Return value* Std\_ReturnType E\_OK: request successful

77 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

Information and will not cancel the transmission request.

Contains the length (SduLength) of the received PDU, a pointer to a buffer (SduDataPtr) containing the PDU, and the MetaData related to this

*Service Name* SecOC\_RxIndication

)

RxPdu

Pdu InfoPtr

void SecOC\_RxIndication ( PduIdType RxPduId,

Id ID of the received PDU.

<span id="page-77-0"></span>⌋(SRS\_BSW\_00323, SRS\_BSW\_00359, SRS\_SecOC\_00012)

void SecOC\_TpRxIndication (

id Identification of the received I-PDU.

Std\_ReturnType result

PduIdType id,

failed.

PDU.

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Description* Indication of a received PDU from a lower layer communication interface module.

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* SecOC.h

**[SWS\_SecOC\_00125]**⌈

*[hex]* 0x45

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters* None

*Syntax*

*Service ID* 

*Parameters (in)*

8.4.2 SecOC\_TpRxIndication

*Service Name* SecOC\_TpRxIndication

)

*(in)*

*[hex]* 0x42

*Sync/Async* Synchronous

78 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

result E\_OK: The PDU was received. E\_NOT\_OK: Reception of the PDU

*(inout)*

*Syntax*

*Parameters* 

*(out)* None

*Return value* None

*Available via* SecOC.h

**[SWS\_SecOC\_00126]**⌈

*Service ID [hex]* 0x40

*(inout)* None

*(out)* None

*Return value* None

*Available via* SecOC.h

**[SWS\_SecOC\_00152]**⌈

*Parameters (in)*

*Parameters* 

*Parameters* 

*Sync/Async* Synchronous

8.4.3 SecOC\_TxConfirmation

*Service Name* SecOC\_TxConfirmation

)

79 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

*Description* The lower layer communication interface module confirms the transmission of a

*Description* Called after an I-PDU has been received via the TP API, the result indicates

<span id="page-78-0"></span>⌋(SRS\_BSW\_00323, SRS\_BSW\_00359, SRS\_BSW\_00449, SRS\_SecOC\_00012)

whether the transmission was successful or not.

void SecOC\_TxConfirmation ( PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU failed.

PDU, or the failure to transmit a PDU.

<span id="page-78-1"></span>⌋(SRS\_BSW\_00323, SRS\_BSW\_00359, SRS\_SecOC\_00012)

8.4.4 SecOC\_TpTxConfirmation

*Service Name* SecOC\_TpTxConfirmation

TxPduId ID of the PDU that has been transmitted.

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* SecOC.h

**[SWS\_SecOC\_00127]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*[hex]* 0x41

8.4.5 SecOC\_TriggerTransmit

PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Name* SecOC\_TriggerTransmit

)

*Sync/Async* Synchronous

*(inout)* PduInfoPtr

*Parameters* None

*(in)*

*[hex]* 0x48

*Sync/Async* Synchronous

*Reentrancy* Reentrant

void SecOC\_TpTxConfirmation (

id Identification of the transmitted I-PDU.

*Description* This function is called after the I-PDU has been transmitted on its network, the result indicates whether the transmission was successful or not.

<span id="page-79-0"></span>⌋(SRS\_BSW\_00323, SRS\_BSW\_00359, SRS\_BSW\_00449, SRS\_SecOC\_00012)

Std\_ReturnType SecOC\_TriggerTransmit (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*(in)* TxPduId ID of the SDU that is requested to be transmitted.

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

Std\_ReturnType result

PDU failed.

PduIdType id,

)

80 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

Contains a pointer to a buffer (SduDataPtr) to where the SDU data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU data in SduLength.

E\_OK: SDU has been copied and SduLength indicates the number of

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid data.

Provides the source buffer (SduDataPtr) and the number of bytes to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this

BUFREQ\_E\_NOT\_OK: Data was not copied because an error

This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by bufferSizePtr.

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_

<span id="page-80-0"></span>⌋(SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_BSW\_00449, SRS\_SecOC\_00012)

BufReq\_ReturnType SecOC\_CopyRxData (

id Identification of the received I-PDU.

const PduInfoType\* info, PduLengthType\* bufferSizePtr

*(out)*

*Return value*

*Description*

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

*(out)*

*(inout)* None

*(in)*

*[hex]* 0x44

*Available via* SecOC.h

**[SWS\_SecOC\_00128]**⌈

Std\_- Return-Type

8.4.6 SecOC\_CopyRxData

PduIdType id,

*Name* SecOC\_CopyRxData

)

*Sync/Async* Synchronous

info

bufferSize

BufReq\_- Return-Type

occurred.

*Reentrancy* Reentrant

copied bytes.

NOT\_OK without changing PduInfoPtr.

81 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

case, the SduDataPtr may be a NULL\_PTR.

Ptr Available receive buffer after data has been copied.

BUFREQ\_OK: Data copied successfully

Provides the destination buffer (SduDataPtr) and the number of bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case,

This parameter is used to acknowledge transmitted data or to retransmit

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a valid RetryInfoType

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_ DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in

Indicates the remaining number of bytes that are available in the upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp) to determine the

*Available via* SecOC.h

**[SWS\_SecOC\_00129]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

*(inout)* None

*(in)*

*[hex]* 0x43

8.4.7 SecOC\_CopyTxData

PduIdType id,

*Name* SecOC\_CopyTxData

)

*Sync/Async* Synchronous

info

retry

available DataPtr

*Reentrancy* Reentrant

<span id="page-81-0"></span>⌋(SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_SecOC\_00012)

BufReq\_ReturnType SecOC\_CopyTxData (

id Identification of the transmitted I-PDU.

the SduDataPtr may be a NULL\_PTR.

data after transmission problems.

element.

const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

82 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

size of the following CFs.

bytes from the current data copy position.

BUFREQ\_OK: Data has been copied to the transmit buffer completely

BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

Pointer to a PduInfoType structure containing the payload data (without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this

Available receive buffer in the receiving module. This parameter will be used to compute the Block Size (BS) in the transport protocol module.

BUFREQ\_OK: Connection has been accepted. bufferSizePtr indicates the available receive buffer; reception is continued. If no buffer of the

This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->Tp DataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by availableDataPtr.

this call later on. No data has been copied.

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry

*Return value*

*Description*

*Available* 

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

*(inout)* None

*Return value* BufReq\_-

*(in)*

*[hex]* 0x46

*via* SecOC.h

**[SWS\_SecOC\_00130]**⌈

BufReq\_- Return-Type

as requested.

<span id="page-82-0"></span>⌋(SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_SecOC\_00012)

const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

id Identification of the I-PDU.

BufReq\_ReturnType SecOC\_StartOfReception (

parameter is set to NULL\_PTR.

Length Total length of the N-SDU to be received.

8.4.8 SecOC\_StartOfReception

PduIdType id,

*Name* SecOC\_StartOfReception

)

*Sync/Async* Synchronous

info

TpSdu

buffer SizePtr

Return-

*Reentrancy* Reentrant

83 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

Type requested size is available, a receive buffer size of 0 shall be indicated

reception is aborted. bufferSizePtr remains unchanged.

This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might

aborted. bufferSizePtr remains unchanged.

In case SecOC\_StartOfReceptionis called with TpSduLengthequal to 0, the SecOC module shall return BUFREQ\_E\_NOT\_OK and no further action shall be taken.

If the SecOC module uses the Csm module asynchronously to calculate or verify the authenticator, SecOC shall provide adequate callback functions for every CsmJob to

Note: CSM jobs can run synchronously or asynchronously, which depends on its configuration. For asynchronous jobs a callback is needed to get notified when the operation is finished. This callback is not defined in this document. They are vendor specific and shall be configured accordingly in the CSM

Callouts are pieces of code that have to be added to the SecOC during ECU

Std\_ReturnType SecOC\_GetRxFreshness ( uint16 SecOCFreshnessValueID,

uint16 SecOCAuthVerifyAttempts, uint8\* SecOCFreshnessValue,

uint32\* SecOCFreshnessValueLength

<span id="page-83-2"></span>integration. The content of most callouts is hand-written code.

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is

BUFREQ\_E\_OVFL: No buffer of the required length can be provided;

by bufferSizePtr.

⌋(SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_SecOC\_00012)

consist of a single N-PDU (SF).

get notification about the result of the asynchronous job.

*Description*

<span id="page-83-0"></span>⌋ ()

*Available via* SecOC.h

**[SWS\_SecOC\_00181]** ⌈

**[SWS\_SecOC\_00012]** ⌈

8.4.9 CSM callback interfaces

⌋ (SRS\_BSW\_00457, SRS\_SecOC\_00003)

8.5.1 SecOC\_GetRxFreshness

*Name* SecOC\_GetRxFreshness

<span id="page-83-1"></span>as documented in [SWS\_Csm\_00971].

**8.5 Callout Definitions**

**[SWS\_SecOC\_91007]**⌈

*Service* 

*Syntax*

84 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

const uint8\* SecOCTruncatedFreshnessValue, uint32 SecOCTruncatedFreshnessValueLength,

Holds the truncated freshness value that was contained in

Holds the length in bits of the truncated freshness value.

Holds the number of authentication verify attempts of this PDU since the last reception. The value is 0 for the first attempt and incremented on every unsuccessful verification

Holds the freshness value to be used for the calculation of

E\_NOT\_OK: request failed, a freshness value cannot be provided due to general issues for freshness or this

E\_BUSY: The freshness information can temporarily not be

)

*Sync/Async* Synchronous

SecOCFreshness

SecOCTruncated FreshnessValue

SecOCTruncated FreshnessValue

SecOCAuthVerify

SecOCFreshness

SecOCFreshness

8.5.2 SecOC\_GetRxFreshnessAuthData

*Name* SecOC\_GetRxFreshnessAuthData

Length

Attempts

Value

*Return value* Std\_ReturnType

*Available via* SecOC.h

<span id="page-84-0"></span>⌋(SRS\_SECOC\_00003)

**[SWS\_SecOC\_91006]**⌈

*Service* 

*Syntax*

ValueID Holds the identifier of the freshness value.

the Secured I-PDU.

ValueLength Holds the length in bits of the freshness value.

E\_OK: request successful

the authenticator.

FreshnessValueId.

provided.

*Description* This interface is used by the SecOC to obtain the current freshness value.

attempt.

*Reentrancy* Reentrant

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)*

*(in)*

*[hex]* 0x4f

85 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

Std\_ReturnType SecOC\_GetRxFreshnessAuthData (

const uint8\* SecOCTruncatedFreshnessValue, uint32 SecOCTruncatedFreshnessValueLength, const uint8\* SecOCAuthDataFreshnessValue, uint16 SecOCAuthDataFreshnessValueLength,

uint16 SecOCFreshnessValueID,

uint16 SecOCAuthVerifyAttempts, uint8\* SecOCFreshnessValue,

Holds the truncated freshness value that was contained in

Holds the length in bits of the truncated freshness value.

This is the length value in bits that holds the freshness from

Holds the number of authentication verify attempts of this PDU since the last reception. The value is 0 for the first attempt and incremented on every unsuccessful verification

Holds the freshness value to be used for the calculation of

E\_NOT\_OK: request failed, a freshness value cannot be provided due to general issues for freshness or this

E\_BUSY: The freshness information can temporarily not be

The parameter holds a part of the received, not yet authenticated PDU. The parameter is optional (see

the authentic PDU. The parameter is optional (see

uint32\* SecOCFreshnessValueLength

ValueID Holds the identifier of the freshness value.

the Secured I-PDU.

description)

description).

attempt.

ValueLength Holds the length in bits of the freshness value.

E\_OK: request successful

the authenticator.

FreshnessValueId.

provided.

*Description* This interface is used by the SecOC to obtain the current freshness value.

)

*Sync/Async* Synchronous

SecOCFreshness

SecOCTruncated FreshnessValue

SecOCTruncated FreshnessValue

SecOCAuthData FreshnessValue

SecOCAuthData FreshnessValue

SecOCAuthVerify

SecOCFreshness

SecOCFreshness

8.5.3 SecOC\_GetTxFreshness

*Service Name* SecOC\_GetTxFreshness

Length

Length

Attempts

Value

*Return value* Std\_ReturnType

*Available via* SecOC.h

<span id="page-85-0"></span>⌋(SRS\_SECOC\_00003)

**[SWS\_SecOC\_91004]**⌈

*Reentrancy* Reentrant

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)*

*(in)*

*[hex]* 0x4e

86 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

Std\_ReturnType SecOC\_GetTxFreshness ( uint16 SecOCFreshnessValueID, uint8\* SecOCFreshnessValue,

uint32\* SecOCFreshnessValueLength

ValueID Holds the identifier of the freshness value.

Value Holds the current freshness value

provided.

ValueLength Holds the length of the provided freshness in bits.

E\_OK: request successful

FreshnessValueId.

*Description* This API returns the freshness value from the Most Significant Bits in the first byte in the array (SecOCFreshnessValue), in big endian format.

E\_NOT\_OK: request failed, a freshness value cannot be provided due to general issues for freshness or this

E\_BUSY: The freshness information can temporarily not be

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(in)*

*(out)*

*[hex]* 0x52

*Sync/Async* Synchronous

*Return value* Std\_ReturnType

*Available via* SecOC.h

**[SWS\_SecOC\_91003]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x51

*Reentrancy* Reentrant

)

SecOCFreshness

SecOCFreshness

SecOCFreshness

<span id="page-86-0"></span>⌋(SRS\_SECOC\_00003, SRS\_SECOC\_00006)

*Name* SecOC\_GetTxFreshnessTruncData

8.5.4 SecOC\_GetTxFreshnessTruncData

87 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

Std\_ReturnType SecOC\_GetTxFreshnessTruncData (

uint32\* SecOCTruncatedFreshnessValueLength

uint16 SecOCFreshnessValueID, uint8\* SecOCFreshnessValue,

uint32\* SecOCFreshnessValueLength, uint8\* SecOCTruncatedFreshnessValue,

Provides the truncated freshness length configured for this freshness. The function may adapt the value if needed or can leave it unchanged if the configured length and provided

Holds the truncated freshness to be included into the

E\_NOT\_OK: request failed, a freshness value cannot be provided due to general issues for freshness or this

E\_BUSY: The freshness information can temporarily not be

Secured I-PDU. The parameter is optional.

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Description*

*Syntax*

*Parameters* 

*Parameters* 

*(out)*

SecOCFreshness

SecOCFreshness

SecOCTruncated FreshnessValue

SecOCFreshness

SecOCTruncated FreshnessValue

Length

*Return value* Std\_ReturnType

PDU.

<span id="page-87-0"></span>⌋(SRS\_SECOC\_00003, SRS\_SECOC\_00006)

8.5.5 SecOC\_SPduTxConfirmation

*Service Name* SecOC\_SPduTxConfirmation

)

*Available via* SecOC.h

**[SWS\_SecOC\_91005]**⌈

*Service ID [hex]* 0x4d

*(inout)* None

*(out)* None

*Return value* None

*Sync/Async* Synchronous

*Reentrancy* Reentrant

ValueID Holds the identifier of the freshness value.

length is the same.

Value Holds the current freshness value.

provided.

void SecOC\_SPduTxConfirmation ( uint16 SecOCFreshnessValueID

ValueLength Holds the length of the provided freshness in bits.

E\_OK: request successful

This interface is used by the SecOC to obtain the current freshness value. The interface function provides also the truncated freshness transmitted in the secured I-

FreshnessValueId.

*(in)*

88 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

*Parameters (in)* SecOCFreshnessValueID Holds the identifier of the freshness value.

*Description* This interface is used by the SecOC to indicate that the Secured I-PDU has been

This function performs the processing of the SecOC module's authentication and verification processing for the Rx path. Per configured SecOCMainFunctionRx instance one SecOC\_MainFunctionRx\_<shortName> shall be implemented. Hereby <shortName> is the short name of the SecOCMainFunctionRx configuration container

initiated for transmission.

void SecOC\_MainFunctionRx (

in the ECU configuration.

⌋(SRS\_BSW\_00373, SRS\_BSW\_00425)

⌋(SRS\_SECOC\_00002, SRS\_SECOC\_00003)

8.6.1 SecOC\_MainFunctionRx

*Available via* SecOC.h

**[SWS\_SecOC\_00171]**⌈

*Service* 

*Syntax*

*Service ID* 

*Description*

*Available* 

*[hex]* 0x06

<span id="page-88-1"></span><span id="page-88-0"></span>**8.6 Scheduled functions**

*Name* SecOC\_MainFunctionRx

void

)

*via* SchM\_SecOC.h

**[SWS\_SecOC\_00172]**⌈

⌋ (SRS\_SecOC\_00005)

**[SWS\_SecOC\_00173]**⌈

⌋ (SRS\_SecOC\_00025)

**[SWS\_SecOC\_00174]**⌈

⌋ (SRS\_SecOC\_00025)

**[SWS\_SecOC\_00175]**⌈

SecOCMainFunctionPeriodRx.

89 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

If the SecOC module was not previously initialized with a call to SecOC\_Init, then a call to SecOC\_MainFunctionRx shall simply return.

The cycle time of the SecOC\_MainFunctionRx is configured by the parameter

If SecOC\_MainFunctionRx is scheduled, the SecOC shall firstly check if there are new Secured I-PDUs to be verified. If yes the SecOC module shall process the verification of each of the IPDUs identified as new subsequently in the very same main function call.

For each newly successfully verified Secured I-PDU, the SecOC module shall immediately pass the Authentic I-PDU to the upper layer communication module by calling PduR\_SecOC[If|Tp]RxIndicationfor the Authentic I-PDU.

> This function performs the processing of the SecOC module's authentication and verification processing for the Tx path. Per configured SecOCMainFunctionTx instance one SecOC\_MainFunctionTx\_<shortName> shall be implemented. Hereby <shortName> is the short name of the SecOCMainFunctionTx configuration container

If the SecOC module was not previously initialized with a call to SecOC\_Init, then a call to SecOC\_MainFunctionTx shall simply return.

The cycle time of the SecOC\_MainFunctionTx is configured by the parameter

If SecOC\_MainFunctionTx is scheduled, the SecOC shall firstly check if there are new Authentic I-PDUs to be authenticated. If yes the SecOC module shall process the authentication of each of the IPDUs identified as new subsequently in the very same main function call.

<span id="page-89-0"></span>⌋ (SRS\_SecOC\_00025)

**[SWS\_SecOC\_00176]**⌈

*Service* 

*Syntax*

*Service ID* 

*Description*

*Available* 

*[hex]* 0x03

8.6.2 SecOC\_MainFunctionTx

void SecOC\_MainFunctionTx (

in the ECU configuration.

⌋(SRS\_BSW\_00373, SRS\_BSW\_00425)

*Name* SecOC\_MainFunctionTx

void

)

*via* SchM\_SecOC.h

**[SWS\_SecOC\_00177]**⌈

⌋ (SRS\_SecOC\_00005)

**[SWS\_SecOC\_00178]**⌈

⌋ (SRS\_SecOC\_00025)

**[SWS\_SecOC\_00179]**⌈

⌋ (SRS\_SecOC\_00025)

**[SWS\_SecOC\_00180]**⌈

⌋ (SRS\_SecOC\_00025)

PduR.

SecOCMainFunctionPeriodTx.

90 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

For each newly authenticated Authentic I-PDU, the SecOC module shall immediately trigger the transmission of the Secured I-PDU at the lower layer module by calling the

This chapter defines all external interfaces that are required to fulfill the core

configured then this callout shall be called.

lower layer communication module.

Requests cancellation of an ongoing transmission of a PDU in a

Indication of a received PDU from a lower layer communication

The lower layer communication interface module confirms the transmission of a PDU, or the failure to transmit a PDU.

Error Det.h Service to report runtime errors. If a callout has been

interface module.

OC.h Requests transmission of a PDU.

Generate Csm.h Uses the given data to perform a MAC generation and stores the MAC

Csm\_MacVerify Csm.h Verifies the given MAC by comparing if the MAC is generated with the

Verify Csm.h Verifies the given MAC by comparing if the signature is generated with

SecurityEvent IdsM.h This API is the application interface to report security events to the Ids

in the memory location pointed to by the MAC pointer.

IdsM.h This API is the application interface to report security events with

Uses the given data to perform the signature calculation and stores the signature in the memory location pointed by the result pointer.

*File Description*

PduR\_Sec OC.h

PduR\_Sec OC.h

PduR\_Sec OC.h

PduR\_Sec

*File Description*

given data.

the given data.

Det\_ReportError Det.h Service to report development errors.

M.

<span id="page-90-1"></span><span id="page-90-0"></span>**8.7 Expected Interfaces**

functionality of the module.

*API Function Header* 

**[SWS\_SecOC\_00137]**⌈

Det\_ReportRuntime-

PduR\_SecOC-CancelTransmit

Indication

PduR\_SecOCIfRx-

PduR\_SecOCIfTx-Confirmation

<span id="page-90-2"></span>⌋(SRS\_BSW\_00384)

**[SWS\_SecOC\_00138]**⌈

*API Function Header* 

8.7.2 Optional Interfaces

PduR\_SecOC-Transmit

Csm\_Mac-

Csm\_Signature-

Csm\_Signature-

IdsM\_Set-

IdsM\_Set-SecurityEvent-WithContextData

Generate Csm.h

8.7.1 Mandatory Interfaces

91 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

context data to the IdsM.

Requests cancellation of an ongoing reception of a PDU in a lower

This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining

This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by availableDataPtr.

Called after an I-PDU has been received via the TP API, the result

This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when

This function is called after the I-PDU has been transmitted on its network, the result indicates whether the transmission was successful

indicates whether the transmission was successful or not.

invoked with TpSduLength equal to 0.

If configured by SecOCVerificationStatusCallout (see ECUC\_SecOC\_00004), the SecOC module shall invoke a callout function to notify other modules on the verification status of the most recently received Secured I-PDU.

SecOC\_VerificationStatusType verificationStatus

void SecOC\_VerificationStatusCallout (

buffer is written to the position indicated by bufferSizePtr.

layer transport protocol module.

PduR\_SecOC-CancelReceive

PduR\_SecOC-TpCopyRxData

PduR\_SecOC-TpCopyTxData

PduR\_SecOC-TpRxIndication

PduR\_SecOC-TpStartOf-Reception

PduR\_SecOC-

<span id="page-91-0"></span>⌋(SRS\_BSW\_00384)

**[SWS\_SecOC\_00119]**⌈

*[hex]* 0x50

*Sync/Async* Synchronous

)

ValueIDs

TpTx-Confirmation

*Syntax*

*Service ID* 

PduR\_ Sec OC.h

PduR\_ Sec OC.h

PduR\_ Sec OC.h

PduR\_ Sec OC.h

PduR\_ Sec OC.h

PduR\_ Sec OC.h

8.7.3 Configurable Interfaces

**8.7.3.1 SecOC\_VerificationStatusCallout**

*Service Name* SecOC\_VerificationStatusCallout

or not.

92 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

*Parameters* verification Data structure to bundle the status of a verification attempt for a

*Reentrancy* Non Reentrant for the same FreshnessValueID. Reentrant for different Freshness

Service is used to propagate the status of each verification attempt from the Sec

Both: "True" and "False" Verification Status are propagated to modules

OC module to other modules. This service can be configured such that:

Only: "False" Verification Status is propagated to modules

Note: The argument freshnessValueID allows for unambiguously identifying the Secured I-PDU that was subject of the verification attempt. Since each Secured I-PDU has at least one but possibly two related Freshness Value IDs (i.e. a Secured I-PDU may have a Secondary Freshness Value ID), SecOC\_VerificationStatusCallout is able to indicate for which of the freshness values the

Note: Any module that is configured to be notified by the means of SecOC\_VerificationStatusCallout has to implement a target function that is conforming to the above signature. The name of the target function listed above are not fixed. The name could be

SecOC\_VerificationStatusType verificationStatus

configured by means of the parameter SecOCVerificationStatusCallout.

void SecOC\_VerifyStatus (

None: No Verification Status is propagated

*(in)* Status specific Freshness Value and Data ID

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* None

*Available via* SecOC\_Externals.h

verification attempt has been carried out.

**8.7.3.2 SecOC\_VerifyStatus**

*Service Name* SecOC\_VerifyStatus

)

ValueIDs

verification Status

**[SWS\_SecOC\_91014]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(inout)* None

*(in)*

*[hex]* 0x55

*Sync/Async* Synchronous

⌋(SRS\_BSW\_00359, SRS\_SecOC\_00017)

93 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

*Reentrancy* Non Reentrant for the same FreshnessValueID. Reentrant for different Freshness

verification was performed.

The verificationStatus is a structure that provides details about the verification status and on which DataId and FreshnessValueId the

*Description* This service provides the ability to inform the application about the result of the verification attempt of a received PDU by the SecOC module.

This chapter defines the AUTOSAR Interfaces of the SecOC Service (<MA>).

The definitions in this section are interpreted to be in ARPackage

This chapter is an addition to the specification of the SecOC module. Whereas the other parts of the specification define the behavior and the C-interfaces of the corresponding basic software module, this chapter formally specifies the corresponding AUTOSAR service in terms of the SWC template. The interfaces described here will be visible on the VFB and are used to generate the Rte between

> This service realizes a notification service that is used to propagate the status of each authentication attempt from the SecOC module to the application layer. This service

Both "True" and "False" Verification Status are propagated to the application

Only "False" Verification Status is propagated to the application layer

*Parameters* 

<span id="page-93-0"></span>⌋()

*(out)* None

*Return value* None

*Available via* SecOC\_Externals.h

**8.8 Service Interfaces**

<span id="page-93-1"></span>AUTOSAR/Services/<MA>.

8.8.1 Overview

<span id="page-93-2"></span>application software and the SecOC module.

8.8.2 Sender Receiver Interfaces

can be configured such that:

layer

**8.8.2.1 Verification Status Service**

**[SWS\_SecOC\_00141]**⌈

*Comment*

*IsService* true

*Data* verificationStatus

*Variation* --

*Name* VerificationStatus

94 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

No Verification Status is propagated to the application layer

*Elements Type* SecOC\_VerificationStatusType

Note: The SecOC\_VerificationStatusService is used to propagate the status of each verification attempt from the SecOC module to an arbitrary number of application software components. It can be used to continuously monitor the number of failed verification attempts and would allow setting up a security management system/intrusion detection system that is able to detect

SecOC shall define a provide port for the SecOC\_VerificationStatusService interface and call the generated Rte function as configured by the parameter SecOCVerificationStatusPropagationMode. The sender/receiver interface

0 E\_OK Operation successful

This service provides the ability to force specific behaviour of SecOc: accept or drop an I-PDU with or without performing the verification of authenticator or independent of

Option SECOC\_OVERRIDE\_PASS\_UNTIL\_NOTICE, SECOC\_OVERRIDE\_SKIP\_ UNTIL\_LIMIT, SECOC\_OVERRIDE\_PASS\_UNTIL\_LIMIT or SECOC\_OVERRIDE\_ SKIP\_UNTIL\_NOTICE are available only if SecOCEnableForcedPassOverride is set

1 E\_NOT\_OK Operation failed

the authenticator verification result, and to force a specific result for SecOC\_ VerificationResultType allowing additional fault handling in the application.

*Variation* --

an attack flood and react with adequate dynamic countermeasures.

⌋(SRS\_SecOC\_00022)

**[SWS\_SecOC\_00148]**⌈

<span id="page-94-0"></span>⌋(SRS\_SecOC\_00022)

**[SWS\_SecOC\_00142]**⌈

*IsService* true

*Operation* VerifyStatusOverride

to TRUE.

*API* SecOC\_VerifyStatusOverride

*Variation* --

*Possible Errors*

*Comment*

*Mapped to* 

*Variation* --

shall be defined as standard interface.

8.8.3 Client Server Interfaces

**8.8.3.1 Verification Status Configuration Service**

*Comment* Verify Status Configuration Service of SecOC

*Name* VerifyStatusConfiguration

95 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

Identifier of the Value ID where override shall be applied to. If

*Comment* Defines whether verification is executed and whether the I-PDU is passed on, and for how long the override is active.

> Number of sequential VerifyStatus to override when using a specific counter for authentication verification. This is only considered when OverrideStatus is equal to SECOC\_OVERRIDE\_DROP\_UNTIL\_LIMIT, SECOC\_OVERRIDE\_SKIP\_UNTIL\_LIMIT or SECOC\_OVERRIDE\_

provide the freshness value ID.

*Type* SecOC\_OverrideStatusType

PASS\_UNTIL\_LIMIT.

numberOfMessagesToOverride

configuration option SecOCOverrideStatusWithDataId is set to TRUE, this value shall provide the DataID of the secured I-PDU. If Sec OCOverrideStatusWithDataId is set to FALSE, this parameter shall

96 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

*Parameters*

*Possible Errors*

ValueId

*Type* uint16

*Direction* IN

*Comment*

*Variation* --

overrideStatus

*Direction* IN

*Variation* --

*Type* uint8

*Direction* IN

*Comment*

*Variation* --

E\_OK E\_NOT\_OK

**8.8.3.2 FreshnessManagement**

*Name* FreshnessManagement

*Comment* Freshness Management for SecOC

*Possible* 0 E\_OK Operation successful

⌋(SRS\_SecOC\_00017)

**[SWS\_SecOC\_91002]**⌈

*IsService* true

*Variation* --

<sup>2</sup> E\_BUSY Operation temporary failed, a freshness cannot be provided at the

*Comment* The truncated freshness value from the received Secured-IPDU

*Comment* The number of authentication verify attempts for the current PDU

*Errors* <sup>1</sup>

*Mapped to* 

*Parameters*

*Operation* GetRxFreshness

*API* SecOC\_GetRxFreshness

FALSE)

freshnessValueId

*Type* uint16

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

authVerifyAttempts

*Direction* IN

*Variation* --

freshnessValue

*Type* uint16

truncatedFreshnessValueLength

truncatedFreshnessValue

E\_NOT\_

OK Operation failed

moment.

*Comment* Identifier of the freshness

*Type* SecOC\_FreshnessArrayType

*Comment* This interface is used by the SecOC to obtain the current freshness value. This operation provides also a part of the Authentic-PDU data if configured.

*Variation* ({ecuc(SecOC/SecOCRxPduProcessing/SecOCUseAuthDataFreshness)} ==

97 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

*Type* SecOC\_FreshnessArrayType

*Comment* Length in bits of the truncated freshness value

*Direction* OUT

*Variation* --

freshnessValueLength

*Type* uint32

*Direction* INOUT

*Variation* --

E\_OK E\_NOT\_OK E\_BUSY

*Operation* GetRxFreshnessAuthData

*API* SecOC\_GetRxFreshnessAuthData

freshnessValueId

*Type* uint16

*Comment* Identifier of the freshness

*Type* SecOC\_FreshnessArrayType

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

truncatedFreshnessValueLength

truncatedFreshnessValue

*Possible Errors*

*Mapped to* 

*Parameters*

*Comment* The freshness value for this PDU

*Comment* The freshness value length in bits.

*Comment* This interface is used by the SecOC to obtain the current freshness value. This operation provides also a part of the Authentic-PDU data if configured.

*Variation* ({ecuc(SecOC/SecOCRxPduProcessing/SecOCUseAuthDataFreshness)} == TRUE)

98 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

*Comment* Length in bits of the truncated freshness value

*Comment* The truncated freshness value from the received Secured-IPDU

authenticDataFreshnessValue

authenticDataFreshnessValueLength

*Direction* IN

*Variation* --

*Type* uint16

*Direction* IN

*Variation* --

authVerifyAttempts

*Direction* IN

*Variation* --

*Direction* OUT

*Variation* --

freshnessValueLength

*Type* uint32

*Direction* INOUT

*Variation* --

E\_OK E\_NOT\_OK E\_BUSY

*Mapped to* SecOC\_GetTxFreshness

*Operation* GetTxFreshness

*Possible Errors*

freshnessValue

*Type* uint16

*Type* SecOC\_FreshnessArrayType

*Comment* The selected part of the authentic data.

*Comment* The length in bits of the authentic data part.

*Type* SecOC\_FreshnessArrayType

*Comment* The freshness value for this PDU

*Comment* The freshness value length in bits.

*Comment* The number of authentication verify attempts for this PDU

99 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

*Comment* Returns the freshness value from the Most Significant Bits in the first byte in the

array (SecOCFreshnessValue), in big endian format.

*Variation* ({ecuc(SecOC/SecOCTxPduProcessing/SecOCProvideTxTruncatedFreshness

*Comment* Identifier of the freshness

*Type* SecOC\_FreshnessArrayType

*Comment* Length in bits of the freshness value

freshness that shall be placed into the Secured-IPDU.

*Variation* ({ecuc(SecOC/SecOCTxPduProcessing/SecOCProvideTxTruncatedFreshness

This operation is used by the SecOC to obtain the freshness that corresponds to the freshnessValueId. The operation provides the freshness and also the truncated

Value)} == FALSE)

freshnessValueId

freshnessValue

*Type* uint16

*Direction* IN

*Variation* --

*Direction* OUT

*Variation* --

*Type* uint32

*Direction* INOUT

*Variation* --

E\_OK E\_NOT\_OK E\_BUSY

*Operation* GetTxFreshnessTruncData

*API* SecOC\_GetTxFreshnessTruncData

Value)} == TRUE)

freshnessValueId

*Type* uint16

*Comment* Identifier of the freshness

*Direction* IN

*Variation* --

freshnessValueLength

*Comment* Freshness value

*API*

*Parameters*

*Possible Errors*

*Comment*

*Mapped to* 

*Parameters*

100 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

freshnessValue

*Direction* OUT

*Variation* --

freshnessValueLength

*Type* uint32

*Direction* INOUT

truncatedFreshnessValue

*Direction* OUT

*Variation* --

*Type* uint32

*Direction* INOUT

initiated for transmission.

*Type* uint16

*Direction* IN

*Variation* --

E\_OK E\_NOT\_OK E\_BUSY

*Operation* SPduTxConfirmation

*API* SecOC\_SPduTxConfirmation

freshnessValueId

*Possible Errors*

*Mapped to* 

*Parameters*

*Variation* --

truncatedFreshnessValueLength

*Variation* --

*Comment* Freshness value

*Type* SecOC\_FreshnessArrayType

*Comment* Length in bits of the freshness value

*Comment* The truncated freshness value that has to be placed into the

*Type* SecOC\_FreshnessArrayType

Secured-IPDU

*Comment* The length in bits for the truncated freshness.

101 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

*Comment* This operation is used by the SecOC to indicate that the Secured I-PDU has been

*Comment* Identifier of the freshness

⌋(SRS\_SECOC\_00003, SRS\_SECOC\_00021, SRS\_SECOC\_00022)

*Comment* Sending Default Authentication Information configuration service.

*Variation* ({ecuc(SecOC/SecOCGeneral/SecOCDefaultAuthenticationInformation

1 E\_NOT\_OK Operation failed

0 E\_OK Operation successful

The service provides the ability to enable the sending of un-authenticated PDU to lower layer. (example: in case authentication build counter has reached the

non-recoverable error such as returning E\_NOT\_OK or KEY\_FAILURE).

configuration value SecOCAuthenticationBuildAttempts or the query of the freshness function returns E\_NOT\_OK or the calculation of the authenticator has returned a

This service is optional (the service is available only if SecOCDefaultAuthentication

If the service is not available or the service is available but the service was called with sendDefaultAuthenticationInformation as FALSE for a given FreshnessValueID, Sec OC module shall remove the Authentic I-PDU from its internal buffer and cancel the transmission request in case the building of authentication Information failed. If the service is available and the service was called with sendDefaultAuthentication Information as TRUE for a given FreshnessValueID, SecOc will use SecOCDefault AuthenticationInformationPattern as authentication Information and will not cancel the

**8.8.3.3 Sending Default Authentication Information configuration service**

*Variation* --

*Name* SendDefaultAuthenticationInformation

Pattern.value != NULL)})

*Operation* SendDefaultAuthenticationInformation

transmission request.

FreshnessValueID

*Direction* IN

*Variation* --

*Type* uint16

*API* SecOC\_SendDefaultAuthenticationInformation

InformationPattern is configured).

*Possible* 

*Errors* E\_OK

**[SWS\_SecOC\_00002]**⌈

*IsService* true

*Possible Errors*

*Comment*

*Mapped to* 

*Parameters*

102 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

*Comment* ID of the Freshness Value for which sending SecOCDefault

AuthenticationInformationPattern should be enabled.

*Variation* ({ecuc(SecOC/SecOCRxPduProcessing/SecOCUseAuthDataFreshness)} == FALSE)

FALSE - sending SecOCDefaultAuthenticationInformationPattern

TRUE - sending SecOCDefaultAuthenticationInformationPattern

shall be disabled for given FreshnessValueID

shall be enabled for given FreshnessValueID

This service realizes a notification service that is used to propagate the status of an authentication attempt from the SecOC module to an SW-C through RTE. This service

Only "False" Verification Status is propagated to the application layer

No Verification Status is propagated to the application layer

0 E\_OK Operation successful

*Comment* This service provides the ability to inform the application about the result of the verification attempt of a received PDU by the SecOC module.

1 E\_NOT\_OK Operation failed

*Type* SecOC\_VerificationStatusType

Both "True" and "False" Verification Status are propagated to the application

sendDefaultAuthenticationInformation

*Type* boolean

*Direction* IN

*Variation* --

**8.8.3.4 Verification Status Provision Service**

can be configured such that:

layer

*Comment*

E\_OK E\_NOT\_OK

*Name* VerificationStatusIndication

⌋(SRS\_SecOC\_00021)

**[SWS\_SecOC\_91016]**⌈

*Possible Errors*

*Comment*

*IsService* true

*Operation* VerifyStatus

*API* SecOC\_VerifyStatus

verificationStatus

*Direction* IN

*Variation* --

*Possible Errors*

*Mapped to* 

*Parameters*

*Variation* --

103 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

*Comment* The verificationStatus is a structure that provides details about the

verification status and on which DataId and FreshnessValueId the

verification was performed.

*Kind* RequiredPort *Interface* FreshnessManagement

*Variation* ({ecuc(SecOC/SecOCGeneral/SecOCQueryFreshnessValue)} == RTE)

*Kind* ProvidedPort *Interface* SendDefaultAuthenticationInformation

*Kind* ProvidedPort *Interface* VerificationStatus

*Variation* ({ecuc(SecOC/SecOCGeneral/SecOCDefaultAuthenticationInformationPattern.value

Note: The SecOC\_VerificationStatusIndication service is used to propagate the status of a verification attempt for a secured PDU from the SecOC module to an application software component. It can be used to continuously monitor the number of failed verification attempts and would allow setting up a security management system/intrusion detection system that is able to detect

*Variation* --

<span id="page-103-0"></span>an attack flood and react with adequate dynamic countermeasures.

*Description* Port for the provision of freshness for SecOC.

*Name* SendDefaultAuthenticationInformation

!= NULL)})

*Name* VerificationStatus

E\_OK E\_NOT\_OK

**8.8.4.1 Freshness Management**

*Name* FreshnessManagement

8.8.4 Ports

**[SWS\_SecOC\_91001]**⌈

⌋(SRS\_SECOC\_00003)

**[SWS\_SecOC\_91020]**⌈

**[SWS\_SecOC\_91021]**⌈

*Description* --

*Variation* --

*Description* --

⌋()

⌋()

*Possible Errors*

⌋()

104 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**[SWS\_SecOC\_91022]**⌈

*Description* --

*Variation* --

**[SWS\_SecOC\_91015]**⌈

*Variation* --

⌋()

⌋()

*Name* VerifyStatusConfiguration

*Name* VerificationStatusNotification

<span id="page-104-0"></span>and process the status with this client-server interface.

8.8.5 Implementation Data Types

*Name* SecOC\_FreshnessArrayType

*Size* SECOC\_MAX\_FRESHNESS\_SIZE Elements

⌋(SRS\_SECOC\_00003, SRS\_SECOC\_00021, SRS\_SECOC\_00022)

**8.8.5.1 SecOC\_FreshnessArrayType**

*Available via* Rte\_SecOC\_Type.h

**8.8.5.2 SecOC\_VerificationResultType**

*Name* SecOC\_VerificationResultType

**[SWS\_SecOC\_91012]**⌈

*Description* --

*Variation* --

**[SWS\_SecOC\_00149]**⌈

*Kind* Enumeration

*Range*

*Kind* ProvidedPort *Interface* VerifyStatusConfiguration

*Kind* RequiredPort *Interface* VerificationStatusIndication

*Description* Port definition for the notification of the verification status for a client-Server interface.

Note: Only one port is provided for the verification status. Hence, only one SW-C is able to receive

*Kind* Array *Element type* uint8

105 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

SECOC\_VERIFICATIONFAILURE 0x01 Verification not successful

SECOC\_VERIFICATIONSUCCESS 0x00 Verification successful

wrong freshness value.

Override is used)

wrong build authentication codes

Verification has been skipped and the data has been provided to upper layer "as is". (only possible when SecOC\_ VerifyStatusOverride is used)

Verification failed, but the I-PDU was passed on to the upper layer due to the override status for this PDU. ( only possible when SecOC\_VerifyStatus

SECOC\_FRESHNESSFAILURE 0x02 Verification not successful because of

AUTHENTICATIONBUILDFAILURE 0x03 Verification not successful because of

*Comment* Identifier of the Freshness Value which resulted in the Verification Status

successful because of wrong freshness value SECOC\_

upper layer due to the override status for this PDU.

Result of verification attempt: SECOC\_VERIFICATIONSUCCESS = Verification successful SECOC\_VERIFICATIONFAILURE = Verification not successful SECOC\_FRESHNESSFAILURE = Verification not

AUTHENTICATIONBUILDFAILURE = Verification not successful because of wrong build authentication codes SECOC\_NO\_VERIFICATION = No verification attempt was performed on this I-PDU and the I-PDU was passed on to the upper layer "as is". SECOC\_VERIFICATIONFAILURE\_ OVERWRITTEN = Verification failed, but the I-PDU was passed on to the

SECOC\_

*Variation* --

*via* Rte\_SecOC\_Type.h

**8.8.5.3 SecOC\_VerificationStatusType**

*Name* SecOC\_VerificationStatusType

freshnessValueID

*Type* uint16

verificationStatus

*Comment*

secOCDataId

*Type* uint16

*Comment* Data ID of SecOCDataId

*Type* SecOC\_VerificationResultType

⌋(SRS\_SecOC\_00022)

**[SWS\_SecOC\_00160]**⌈

*Kind* Structure

*Available* 

*Elements*

SECOC\_NO\_VERIFICATION 0x04

OVERWRITTEN 0x05

SECOC\_VERIFICATIONFAILURE\_

*Description* Enumeration to indicate verification results.

106 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

Until further notice, authenticator verification is not performed (no CSM call) I-PDU is dropped, verification

Until NumberOfMessagesToOverride is reached,

authenticator verification is not performed (no CSM call) I-PDU is dropped, verification result is set to SECOC\_NO\_

Until further notice, authenticator verification is performed, I-PDU is sent to upper layer independent of verification result,

VERIFICATIONFAILURE\_OVERWRITTEN in case of failed

authenticator verification is not performed, I-PDU is sent to upper layer, verification result is set to SECOC\_NO\_ VERIFICATION. If SecOCRxSecuredPduCollection is configured, SecOc shall process the SecOCRxAuthenticPdu

Until NumberOfMessagesToOverride is reached,

without waiting for SecOCRxCryptographicPdu.

Until NumberOfMessagesToOverride is reached, authenticator verification is performed, I-PDU is sent to upper layer independent of verification result, verification result is set to SECOC\_VERIFICATIONFAILURE\_ OVERWRITTEN in case of failed verification.

Until further notice, authenticator verification is not

OCRxAuthenticPdu without waiting for SecOCRx

performed, I-PDU is sent to upper layer, verification result is set to SECOC\_NO\_VERIFICATION. If SecOCRxSecured PduCollection is configured, SecOc shall process the Sec

result is set to SECOC\_NO\_VERIFICATION.

*Description* Data structure to bundle the status of a verification attempt for a specific Freshness

VERIFICATION.

verification.

0x02 Cancel Override of VerifyStatus.

verification result is set to SECOC\_

Value and Data ID

**8.8.5.4 SecOC\_OverrideStatusType**

*Name* SecOC\_OverrideStatusType

0x00

0x01

0x40

0x41

0x42

0x43

*Description* Defines possibilities to override the verification status.

SECOC\_ OVERRIDE\_ DROP\_UNTIL\_ NOTICE

SECOC\_ OVERRIDE\_ DROP\_UNTIL\_

SECOC\_ OVERRIDE\_ CANCEL

SECOC\_ OVERRIDE\_ PASS\_UNTIL\_ NOTICE

SECOC\_ OVERRIDE\_ SKIP\_UNTIL\_

SECOC\_ OVERRIDE\_ PASS\_UNTIL\_

SECOC\_ OVERRIDE\_ SKIP\_UNTIL\_ NOTICE

LIMIT

LIMIT

LIMIT

*via* Rte\_SecOC\_Type.h

⌋(SRS\_SecOC\_00022)

**[SWS\_SecOC\_00991]**⌈

*Kind* Enumeration

*Variation* --

*Available* 

*Range*

107 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

CryptographicPdu.

*Variation* --

*via* Rte\_SecOC\_Type.h

⌋(SRS\_SecOC\_00017)

*Available* 

108 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

The sequence diagrams in the following sections show interactions between the SecOC module, the PduR and the upper layer and lower layer communication modules. These sequences serve as examples to express the different kinds of interactions that are served by the SecOC module for authentication and verification.

Note: The examples show the interaction with distinct bus interface (e.g FrIf), transport protocol module (e.g. CanTp) or upper layer communication module (e.g. COM) only. However, they are valid for other bus interfaces, transport protocol modules and upper layer communication modules as well.

<span id="page-108-0"></span>9 Sequence diagrams

109 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

scheduled main task

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_CanIfTxConfirmation(PduIdType, Std\_ReturnType)

copyBuffer()

prepare()

authenticate()

«module» SecOC

<span id="page-109-1"></span><span id="page-109-0"></span>**9.1 Authentication of outgoing PDUs**

«module» Com

> PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

**Scheduled main task:** Checks first if messages need to be processed: if yes it does the processing, if not it returns.

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

**Figure 8: Authentication during direct transmission**

9.1.1 Authentication during direct transmission

«module» PduR

> SecOC\_IfTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

110 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

SecOC\_TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_SecOCTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_SecOCIfTxConfirmation(PduIdType,

Std\_ReturnType)

AUTOSAR CP R22-11

«module» CanIf

copyBuffer()

prepare()

copyBuffer()

authenticate()

copyBuffer()

scheduled main task

FrIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType \*)

PduR\_FrIfTriggerTransmit(Std\_ReturnType,

PduR\_FrIfTxConfirmation(PduIdType, Std\_ReturnType)

PduIdType, PduInfoType\*)

«module» SecOC

<span id="page-110-0"></span>9.1.2 Authentication during triggered transmission

«module» PduR

> SecOC\_IfTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_SecOCTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

«module» Com

> PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

**Scheduled main task:** Checks first if messages need to be processed: if yes it does the processing, if not it returns.

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

111 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

PduR\_SecOCIfTxConfirmation(PduIdType,

SecOC\_TxConfirmation(PduIdType, Std\_ReturnType)

SecOC\_TriggerTransmit(Std\_ReturnType,

PduIdType, PduInfoType\*)

Std\_ReturnType)

**Figure 9: Authentication during Triggered Transmission**

AUTOSAR CP R22-11

«module» FrIf

Please note, triggered transmission has to be mapped to normal transmission for the upper layer. SecOC buffers and authenticates the data and serves the LL when trans data request are handled by the

SOC

<span id="page-111-0"></span>9.1.3 Authentication during transport protocol transmission

112 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

copy()

authenticate()

prepare()

copyData()

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*,

PduR\_CanTpTxConfirmation(PduIdType, Std\_ReturnType)

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

«module» SecOC

113 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication scheduled main task

SecOC\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*,

PduR\_SecOCIfTxConfirmation(PduIdType,

SecOC\_TpTxConfirmation(PduIdType,

Std\_ReturnType)

Std\_ReturnType)

PduLengthType\*)

PduLengthType\*)

SecOC\_IfTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_SecOCTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

«module» Com

> PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

**Scheduled main task:** Checks first if messages need to be processed: if yes it does the processing, if not it returns.

«module» PduR

loop

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

AUTOSAR CP R22-11

«module» CanTp

prepare()

authenticate()

copyData()

scheduled main task

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*,

PduLengthType\*)

SecOC\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*,

PduLengthType\*)

SecOC\_TpTxConfirmation(PduIdType, Std\_ReturnType)

PduR\_SecOCTpTxConfirmation(PduIdType, Std\_ReturnType)

PduR\_CanTpTxConfirmation(PduIdType, Std\_ReturnType)

PduR\_SecOCTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_SecOCTpCopyTxData()

SecOC\_TpTransmit()

«module» SecOC

<span id="page-113-0"></span>**Figure 10:Authentication during TP transmission**

«module» Com

loop

**Scheduled main task:** Checks first if messages need to be processed: if yes it does the processing, if not it returns.

Copy()

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

Com\_CopyTxData()

9.1.4 Authentication with upper layer transport protocol

«module» PduR

loop

Com\_TpTxConfirmation(PduIdType, Std\_ReturnType)

**Figure 11: Authentication with upper layer TP**

114 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

AUTOSAR CP R22-11

«module» CanTp

verify()

prepare()

copy()

«module» SecOC

PduR\_CanIfRxIndication(PduIdType,

const PduInfoType\*)

<span id="page-114-1"></span><span id="page-114-0"></span>**9.2 Verification of incoming PDUs**

«module» Com

opt verification successful

**Scheduled main task:** Checks first if messages need to be processed: if yes it does the processing, if not it returns.

Com\_RxIndication(PduIdType, const PduInfoType\*)

**Figure 12: Verification during direct reception**

copyData()

9.2.1 Verification during direct reception

«module» PduR

scheduled main task

const PduInfoType\*)

PduR\_SecOCIfRxIndication(PduIdType,

SecOC\_RxIndication(PduIdType,

const PduInfoType\*)

115 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

AUTOSAR CP R22-11

«module» CanIf

prepare()

copyData()

verify()

«module» SecOC

PduR\_CanTpStartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

SecOC\_StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

PduR\_CanTpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduR\_CanTpRxIndication(PduIdType, Std\_ReturnType)

SecOC\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

<span id="page-115-0"></span>9.2.2 Verification during transport protocol reception

«module» PduR

loop

«module» Com

opt verification successful

copyData()

Com\_RxIndication(PduIdType, const PduInfoType\*)

**Figure 13: Verification during transport protocol reception**

116 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

PduR\_SecOCIfRxIndication(PduIdType,

SecOC\_TpRxIndication(PduIdType,

Std\_ReturnType)

scheduled main task

const PduInfoType\*)

AUTOSAR CP R22-11

«module» CanTp

**Scheduled main task:** Checks first if messages need to be processed: if yes it does the processing, if not it returns.

prepare()

copyData()

BUFREQ\_OK()

PduR\_CanTpRxIndication(PduIdType, Std\_ReturnType)

verify()

«module» SecOC

PduR\_CanTpStartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

<span id="page-116-0"></span>9.2.3 Verification with upper layer transport protocol

«module» PduR

loop

Com\_StartOfReception()

opt

«module» Com

opt

loop

opt

[all data copied]

BUFREQ\_OK

[successful verification]

[while all data copied] Com\_CopyRxData()

copyData()

Com\_TpRxIndication()

**Figure 14: Verification with upper layer TP**

117 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

scheduled main task

BUFREQ\_OK

Std\_ReturnType)

SecOC\_TpRxIndication(PduIdType,

PduR\_SecOCTpCopyRxData()

PduR\_SecOCTpRxIndication()

PduR\_CanTpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

SecOC\_StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

SecOC\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

BUFREQ\_OK()

PduR\_SecOCTpStartOfReception()

AUTOSAR CP R22-11

«module» CanTp

**Scheduled main task:** Checks first if messages need to be processed: if yes it does the processing, if not it returns.

<span id="page-117-0"></span>**9.3 Re-authentication Gateway**

«module» PduR

«module» Com

opt verification successful

Com\_RxIndication(PduIdType, const PduInfoType\*)

copyBuffer()

118 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

scheduled main task

verify()

prepare()

copyBuffer()

copyBuffer()

prepare()

authenticate()

SecOC\_RxIndication(PduIdType, const PduInfoType\*)

«module» SecOC

PduR\_CanIfRxIndication(PduIdType,

const PduInfoType\*)

scheduled main task

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_SecOCTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

SecOC\_TpTransmit

const PduInfoType\*)

PduInfoType\*)

**Figure 15: Verification and authentication in a gateway situation**

(Std\_ReturnType, PduIdType, const

PduR\_SecOCIfRxIndication(PduIdType,

AUTOSAR CP R22-11

«module» CanIf

copyBuffer()

FreshnessManager

<span id="page-118-0"></span>**9.4 Freshness Handling**

SecOC\_RxIndication()

**Figure 16:Freshness Handling**

«module» PduR

«module» SecOC

loop Authentication verify attempts [MAC verification failed]

loop authentication build attempts

SecOC\_MainFunctionRx()

[GetRxFreshness()==E\_BUSY || CsmMacVerify()==E\_BUSY]

«module» SchM

GetRxFreshness()

Csm\_MacVerify()

VerificationStatus()

119 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

AUTOSAR CP R22-11

«module» Csm

SecOCTxPduProcessing: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+container

SecOCSameBufferPduRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

The following chapters summarize all configuration parameters. The detailed

+container

<span id="page-119-1"></span>meanings of the parameters are described in the Chaptersbelow.

**10.1Containers and configuration parameters**

**For an overview of the AUTOSAR SecOC module's configuration, see**

SecOCSameBufferPduCollection: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

SecOCRxPduProcessing: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+container +reference

SecOCBufferLength: EcucIntegerParamDef

min = 0 max = 4294967295

**Figure 17: The AUTOSAR SecOC module's Configuration Overview**

+parameter

+container

<span id="page-119-0"></span>10 Configuration specification

SecOC: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

120 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

SecOCEnableSecurityEventReporting: EcucBooleanParamDef defaultValue = false

+parameter

+subContainer

+destination

SecOCSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R22-11

SecOCGeneral: EcucParamConfContainerDef

SecOCVerificationStatusPropagationMode: EcucEnumerationParamDef

SecOCRxAuthenticLayerPduId: EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

> SECOC\_IFPDU: EcucEnumerationLiteralDef SECOC\_TPPDU: EcucEnumerationLiteralDef

SecOCRxSecuredLayerPduRef: EcucReferenceDef

CsmJobId: EcucIntegerParamDef min = 0 max = 4294967295 symbolicNameValue = true

SecOCRxSecuredLayerPduId: EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true

SecOCSecuredRxPduVerification: EcucBooleanParamDef defaultValue = false

> NONE: EcucEnumerationLiteralDef FAILURE\_ONLY: EcucEnumerationLiteralDef BOTH: EcucEnumerationLiteralDef

> > **Figure 18:**

+literal

+literal

+literal

SecOCFreshnessValueLength: EcucIntegerParamDef min = 0 max = 64

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EcucIntegerParamDef min = 1 max = 65535

SecOCRxSecuredPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

max = 64 SecOCAuthInfoTruncLength:

+parameter

+parameter

+destination

+choice

+choice

SecOCRxSecuredPduCollection: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

> SecOCRxAuthenticLayerPduRef: EcucReferenceDef

+literal

+literal

+literal

NONE: EcucEnumerationLiteralDef

+parameter

+parameter

+literal

+literal

FAILURE\_ONLY: EcucEnumerationLiteralDef

+parameter

+parameter

+reference

+parameter

+parameter

BOTH: EcucEnumerationLiteralDef

SecOCPduType: EcucEnumerationParamDef

REPLACE: EcucEnumerationLiteralDef REJECT: EcucEnumerationLiteralDef

QUEUE: EcucEnumerationLiteralDef

SecOCAuthenticationBuildAttempts: EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0

+literal

+literal

+literal

+reference

+parameter

SecOCAuthDataFreshnessStartPosition: EcucIntegerParamDef

> min = 0 max = 65535 lowerMultiplicity = 0

+parameter

+parameter

+parameter

SecOCFreshnessValueId: EcucIntegerParamDef min = 0 max = 65535

SecOCFreshnessValueTruncLength: EcucIntegerParamDef min = 0

> SecOCRxAuthServiceConfigRef: EcucReferenceDef requiresSymbolicNameValue = true

SecOCRxSecuredPduLayer: EcucChoiceContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

SecOCRxAuthenticPduLayer: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+subContainer

+subContainer

SecOCClientServerVerificationStatusPropagationMode: EcucEnumerationParamDef

SecOCReceptionOverflowStrategy: EcucEnumerationParamDef

SecOCReceptionQueueSize: EcucIntegerParamDef min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

> EcucIntegerParamDef min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

SecOCRxPduSecuredArea: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+parameter

+parameter

+parameter

+parameter

+parameter

SecOCUseAuthDataFreshness: EcucBooleanParamDef defaultValue = false

SecOCAuthenticationVerifyAttempts: upperMultiplicity = 1

+parameter

SecOCAuthDataFreshnessLen: upperMultiplicity = 1

+parameter

SecOCDataId: EcucIntegerParamDef min = 0 max = 65535

+parameter

+parameter

+parameter

+reference

SecOCRxPduProcessing: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

121 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

SecOCSecuredRxPduOffset: EcucIntegerParamDef min = 0 max = 4294967295 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1 SecOCSecuredRxPduLength: EcucIntegerParamDef min = 0 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

SecOCDynamicRuntimeLengthHandling: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

SecOCTxSecuredLayerPduRef: EcucReferenceDef

SecOCAuthPduHeaderLength: EcucIntegerParamDef min = 0 max = 4 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+literal

+literal

SecOCPduType: EcucEnumerationParamDef

+parameter

+parameter

+reference

+parameter

+parameter

CsmJobId: EcucIntegerParamDef min = 0 max = 4294967295 symbolicNameValue = true

SecOCTxSecuredLayerPduId: EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true

**The AUTOSAR SecOC Rx Pdu Configuration**

+reference

+parameter

+parameter

+parameter

+subContainer

+parameter

+parameter

+subContainer

+parameter

10.1.1 SecOC

**Module Name** SecOC

lowerMultiplicity = 0 SecOCFreshnessValueLength:

SecOCFreshnessValueTruncLength: EcucIntegerParamDef min = 0

max = 64 SecOCAuthInfoTruncLength:

+parameter

+parameter

+destination

+reference

+parameter

SecOCDataId: EcucIntegerParamDef min = 0 max = 65535

SecOCFreshnessValueId: EcucIntegerParamDef min = 0 max = 65535

SecOCTxAuthServiceConfigRef: EcucReferenceDef requiresSymbolicNameValue = true

SecOCTxAuthenticPduLayer: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

SecOCTxSecuredPduLayer: EcucChoiceContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+choice +subContainer

SecOCAuthenticationBuildAttempts: EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

SecOCUseTxConfirmation: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

> SecOCTxPduSecuredArea: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

SecOCReAuthenticateAfterTriggerTransmit: EcucBooleanParamDef defaultValue = true lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-121-0"></span>**Figure 19: The AUTOSAR SecOC Tx Pdu Configuration**

**SWS Item** [ECUC\_SecOC\_00001]

EcucIntegerParamDef min = 0 max = 64

EcucIntegerParamDef min = 1 max = 65535

SecOCTxAuthenticLayerPduRef: EcucReferenceDef

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

SecOCTxAuthenticLayerPduId: EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true

SecOCTxSecuredPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

SecOCTxPduUnusedAreasDefault: EcucIntegerParamDef min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

SecOCProvideTxTruncatedFreshnessValue: EcucBooleanParamDef defaultValue = false

> SecOCSecuredTxPduOffset: EcucIntegerParamDef min = 0 max = 4294967295 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1 SecOCSecuredTxPduLength: EcucIntegerParamDef min = 0 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

SecOCTxPduProcessing: EcucParamConfContainerDef upperMultiplicity = \*

122 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Description** Configuration of the SecOC (SecureOnboardCommunication) module.

AUTOSAR CP R22-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

SECOC\_IFPDU: EcucEnumerationLiteralDef SECOC\_TPPDU: EcucEnumerationLiteralDef

+destination

PduLength: EcucIntegerParamDef min = 0 max = 4294967295

+parameter

Contains the general configuration parameters of the Sec

VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-

**Post-Build Variant** 

**Supported Config** 

**Included Containers**

SecOCRxPdu-

SecOCSameBufferPdu-

SecOCGeneral 1

**Variants**

**Support** true

COMPILE

OC module.

SecOCMainFunctionRx 0..\* Each element of this container defines one instance of Sec OC\_MainFunctionRx.

SecOCMainFunctionTx 0..\* Each element of this container defines one instance of Sec OC\_MainFunctionTx.

Processing 0..\* Contains the parameters to configure the RxPdus to be

SecOCTxPduProcessing 0..\* Contains the parameters to configure the TxPdus to be

of Pdus.

Collection 0..\* SecOCBuffer configuration that may be used by a collection

verified by the SecOC module.

secured by the SecOC module.

**Container Name Multiplicity Scope / Dependency**

123 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

<span id="page-123-0"></span>10.1.2 SecOCGeneral

**Container Name** SecOCGeneral

**Parent Container** SecOC

**Configuration Parameters**

**Parent** 

**Description**

**Multiplicity** 0..1

**Range** 0 .. 255

**Default value** --

**Variant Value** false

**Post-Build Variant Multiplicity**

**Post-Build** 

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Configuration** 

**Type** EcucIntegerParamDef

false

**SWS Item** [ECUC\_SecOC\_00002]

**SWS Item** [ECUC\_SecOC\_00098]

**Container** SecOCGeneral

**Parameter Name** SecOCDefaultAuthenticationInformationPattern

**Description** Contains the general configuration parameters of the SecOC module.

The parameter describes the behaviour of SecOC when authentication build counter has reached the configuration value SecOCAuthenticationBuildAttempts, or the query of the freshness function returns E\_NOT\_OK or the calculation of the authenticator has returned a non-recoverable error such as returning E\_ NOT\_OK or KEY\_FAILURE. If the configuration parameter is not present, Sec OC module shall remove the Authentic I-PDU from its internal buffer and cancel the transmission request If the configuration parameter is present, SecOC will use this value for each byte of Freshness Value and Authenticator when building the Authentication Information, and will not cancel the transmission request.

124 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

**Pre-compile time** X All Variants

When this configuration option is set to TRUE then the functionality inside the

function SecOC\_VerifyStatusOverride to send I-PDUs to upper layer

independent of the verification result is enabled.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Scope /** 

**Description**

**Dependency** scope: local

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00051]

**Type** EcucBooleanParamDef

**Parent Container** SecOCGeneral

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 1

**Default value** false

**Variant Value** false

**Dependency** scope: local

**Parameter Name** SecOCEnableForcedPassOverride

**Value Configuration Class**

**SWS Item** [ECUC\_SecOC\_00007]

**Parameter Name** SecOCDevErrorDetect

**Type** EcucBooleanParamDef

**Parent Container** SecOCGeneral

125 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Pre-compile time** X All Variants

Switches the reporting of security events to the IdsM: - true: reporting is

**Pre-compile time** X All Variants

The result of the authentication process (e.g. MAC Verify) is ignored after the first try and the SecOC proceeds like the result was a success. The calculation

of the authenticator is still done, only its result will be ignored.

 true: enabled (verification result is ignored). false: disabled (verification result is NOT ignored).

**SWS Item** [ECUC\_SecOC\_00114]

**Type** EcucBooleanParamDef

**Parent Container** SecOCGeneral

**Description**

**Multiplicity** 1

**Default value** false

**Value** false

**Scope / Dependency** scope: ECU

**Parent Container** SecOCGeneral

**SWS Item** [ECUC\_SecOC\_00052]

**Type** EcucBooleanParamDef

**Parameter Name** SecOCIgnoreVerificationResult

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 1

**Default value** false

**Variant Value** false

**Dependency** scope: local

**Parameter Name** SecOCEnableSecurityEventReporting

enabled. - false: reporting is disabled.

**Link time** --

**Post-build time** --

**Tags:** atp.Status=draft

126 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**SWS Item** [ECUC\_SecOC\_00047]

**Parent Container** SecOCGeneral

**Type** EcucStringParamDef

**Multiplicity** 1

**Default value** --

**Regular Expression** --

**Value** false

**Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00119]

**Type** EcucIntegerParamDef

**Parent Container** SecOCGeneral

**Multiplicity** 1

**Range** 0 .. 255

**Default value** 10

**Value** false

**Scope / Dependency** scope: local

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Parameter Name** SecOCMaxTransmitRetries

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Scope /** 

**Parameter Name** SecOCMaxAlignScalarType

**Description** The scalar type which has the maximum alignment restrictions on the given platform. This type can be e.g. uint8, uint16 or uint32.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Maximum number of retries to send a secured I-PDU in case PduR\_Sec

OCTransmit returns E\_NOT\_OK.

127 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

This option defines if the parameter "ValueId" of the function SecOC\_Verify StatusOverride() accepts the freshness value (as a collection of one or more Secured I-PDUs to freshness) or the dataID for individual Secured I-PDUs.

**Pre-compile time** X All Variants

true: Function SecOC\_VerifyStatusOverride accepts SecOCDataId as

false: Function SecOC\_VerifyStatusOverride accepts SecOCFreshness

This parameter Is used to specify if the verification status shall be reported only after the final determination of the verification status (TRUE) or on every

**SWS Item** [ECUC\_SecOC\_00099]

**Type** EcucBooleanParamDef

**Parent Container** SecOCGeneral

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Multiplicity** 1

**Default value** false

**Variant Value** false

**Multiplicity** 0..1

**Default value** false

**Variant Value** false

**Dependency** scope: local

**Parent Container** SecOCGeneral

**SWS Item** [ECUC\_SecOC\_00112]

**Type** EcucBooleanParamDef

**Parameter Name** SecOCPropagateOnlyFinalVerificationStatus

verification attempt (FALSE).

**Parameter Name** SecOCOverrideStatusWithDataId

parameter.

ValueId as parameter.

**Link time** --

**Post-build time** --

128 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

PDU to process using C function API

The SecOC queries the freshness for every PDU to process using the Rte service port

**Scope /** 

**Range**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Dependency** scope: local

**Parent Container** SecOCGeneral

**Multiplicity** 1

**Default value** CFUNC

**Variant Value** false

**SWS Item** [ECUC\_SecOC\_00078]

**Parameter Name** SecOCQueryFreshnessValue

**Type** EcucEnumerationParamDef

RTE

**SWS Item** [ECUC\_SecOC\_00004]

**Type** EcucFunctionNameDef

**Parent Container** SecOCGeneral

**Multiplicity** 0..\*

**Default value** --

**Regular Expression** --

**Multiplicity** false

**Post-Build Variant** false

**Post-Build Variant** 

**Parameter Name** SecOCVerificationStatusCallout

**Description** This parameter specifies if the freshness value shall be determined through a C-function (CD) or a software component (SW-C).

**Pre-compile time** X All Variants

**Description** Entry address of the customer specific call out routine which shall be invoked in case of a verification attempt.

**Link time** --

**Post-build time** --

CFUNC The SecOC queries the freshness for every

FreshnessManagement

129 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Container for the references to IdsMEvent elements representing the security events that the SecOC module shall report to the IdsM in case the coresponding security related event occurs (and if SecOCEnable SecurityEventReporting is set to "true"). The standardized security events in this container can be extended by vendor-specific security

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** If true the SecOC\_GetVersionInfo API is available.

**Value**

**Class**

**Multiplicity** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Name Multiplicity Scope / Dependency**

events.

**Tags:** atp.Status=draft

**Value Configuration Class**

**Included Containers**

0..1

**Container** 

SecOC-Security-EventRefs

**SWS Item** [ECUC\_SecOC\_00003]

**Parameter Name** SecOCVersionInfoApi

**Type** EcucBooleanParamDef

**Parent Container** SecOCGeneral

130 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

131 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Link time** --

**Post-build time** --

**Description** Each element of this container defines one instance of SecOC\_MainFunctionRx.

**Description** Allows to configure the time for the respective MainFunction instance of the

**Pre-compile time** X All Variants

Rx path (as float in seconds).

<span id="page-130-0"></span>10.1.3 SecOCMainFunctionRx

**SWS Item** [ECUC\_SecOC\_00106]

**Parent Container** SecOCMainFunctionRx

**Type** EcucFloatParamDef

**Parameter Name** SecOCMainFunctionPeriodRx

**SWS Item** [ECUC\_SecOC\_00104]

**Container Name** SecOCMainFunctionRx

**Parent Container** SecOC

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Range** ]0 .. INF[

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00107]

**Parameter Name** SecOCMainFunctionRxPartitionRef

instance is assigned to.

**Description** Reference to EcucPartition, where the according SecOC\_MainFunction

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Parent Container** SecOCMainFunctionRx

**Type** Reference to EcucPartition

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-131-0"></span>10.1.4 SecOCMainFunctionTx

**SWS Item** [ECUC\_SecOC\_00108]

**Parent Container** SecOCMainFunctionTx

**Type** EcucFloatParamDef

**Parameter Name** SecOCMainFunctionPeriodTx

**SWS Item** [ECUC\_SecOC\_00105]

**Container Name** SecOCMainFunctionTx

**Parent Container** SecOC

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Range** ]0 .. INF[

**Value Configuration** 

**No Included Containers**

**Class**

132 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Description** Each element of this container defines one instance of SecOC\_MainFunctionTx.

**Description** Allows to configure the time for the respective MainFunction instance of the

Tx path (as float in seconds).

**Value Configuration Pre-compile time** X All Variants

**Class Link time** --

**Scope / Dependency** scope: local

**Multiplicity** 1

**Scope / Dependency** scope: local

**Value Configuration** 

**No Included Containers**

**Class**

**SWS Item** [ECUC\_SecOC\_00109]

**Parent Container** SecOCMainFunctionTx

**Type** Reference to EcucPartition

<span id="page-132-0"></span>10.1.5 SecOCSameBufferPduCollection

**SWS Item** [ECUC\_SecOC\_00009]

**Parent Container** SecOC

**Post-Build Variant Multiplicity** false

**SWS Item** [ECUC\_SecOC\_00008]

**Multiplicity Configuration** 

**Configuration Parameters**

**Class**

**Container Name** SecOCSameBufferPduCollection

Pdus.

**Parameter Name** SecOCMainFunctionTxPartitionRef

instance is assigned to.

**Post-build time** --

**Description** Reference to EcucPartition, where the according SecOC\_MainFunction

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

133 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Link time** --

**Post-build time** --

**Description** SecOCBuffer configuration that may be used by a collection of

**Pre-compile time** X All Variants

**Parameter Name** SecOCBufferLength

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**No Included Containers**

**Container** SecOC

**Configuration Parameters**

**Multiplicity** 0..1

**Range** 0 .. 65535

**Class**

**Parent** 

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-133-0"></span>10.1.6 SecOCRxPduProcessing

**SWS Item** [ECUC\_SecOC\_00011]

**Container Name** SecOCRxPduProcessing

module.

**SWS Item** [ECUC\_SecOC\_00082]

**Parent Container** SecOCRxPduProcessing

**Type** EcucIntegerParamDef

**Parameter Name** SecOCAuthDataFreshnessLen

**Parent Container** SecOCSameBufferPduCollection

module.

**Description** This parameter defines the Buffer in bytes that is used by the SecOC

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

134 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Description** The length of the external authentic PDU data in bits (uint16).

**Description** Contains the parameters to configure the RxPdus to be verified by the SecOC

**Pre-compile time** X All Variants

This value determines the start position in bits (uint16) of the Authentic PDU that shall be passed on to the Freshness SWC. The bit counting is done according to TPS\_SYST\_01068 and the bit ordering is done according to TPS\_SYST\_01069.

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Default value** --

**Value Configuration Class**

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 0..1

**Default value** --

**Variant Value** false

**Range** 0 .. 65535

**Dependency** scope: ECU

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Range** 0 .. 65535

**SWS Item** [ECUC\_SecOC\_00079]

**Parent Container** SecOCRxPduProcessing

**Type** EcucIntegerParamDef

**Parameter Name** SecOCAuthenticationBuildAttempts

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_SecOC\_00081]

**Parent Container** SecOCRxPduProcessing

**Type** EcucIntegerParamDef

**Parameter Name** SecOCAuthDataFreshnessStartPosition

135 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Description** This parameter specifies the number of authentication build attempts.

**Pre-compile time** X All Variants

This parameter specifies the number of authentication verify attempts that are to be carried out when the verification of the authentication information failed for a given Secured I-PDU. If zero is set, then only one authentication verification

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Value Configuration Class**

**Parent** 

**Description**

**Multiplicity** 0..1

**Default value** 0

**Variant Value** false

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Range** 0 .. 65535

**Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Post-Build Variant** true

**Range** 1 .. 65535

**SWS Item** [ECUC\_SecOC\_00095]

**Parameter Name** SecOCAuthInfoTruncLength

**Parent Container** SecOCRxPduProcessing

**Type** EcucIntegerParamDef

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00080]

**Container** SecOCRxPduProcessing

**Type** EcucIntegerParamDef

**Parameter Name** SecOCAuthenticationVerifyAttempts

attempt is done.

136 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Description** This parameter defines the length in bits of the authentication code to be included in the payload of the Secured I-PDU.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Description** This parameter is used to determine the propagation of the verification status through the client/server interface to an SW-C.

BOTH Both "TRUE" and "FALSE" Authentication

FAILURE\_ONLY Only "FALSE" Authentication Status is

NONE No Authentication Status for this PDU is

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Status is propagated to SW-C

propagated to SW-C

provided to SW-C

**Post-build time** X VARIANT-POST-BUILD

**Value**

**Class**

**Range**

**Class**

**Scope /** 

**Value Configuration** 

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration** 

**Dependency** scope: local

**Multiplicity** 1

**Range** 0 .. 65535

**SWS Item** [ECUC\_SecOC\_00030]

**Parent Container** SecOCRxPduProcessing

**Type** EcucIntegerParamDef

PDU.

**Parameter Name** SecOCDataId

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00113]

**Parent Container** SecOCRxPduProcessing

**Type** EcucEnumerationParamDef

**Parameter Name** SecOCClientServerVerificationStatusPropagationMode

137 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Description** This parameter defines a unique numerical identifier for the Secured I-

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Defines whether the length information for handling this received Pdu is taken from the configuration or from the actually provided length information

true: SecuredIPdu length information is taken from the actually provided

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

false: SecuredIPdu length information is taken from parameter PduLength of

**Default value** --

**Value Configuration** 

**Class**

**Description**

**Multiplicity** 0..1

**Default value** --

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00038]

**Parameter Name** SecOCFreshnessValueId

**Parent Container** SecOCRxPduProcessing

**Multiplicity** 

**Class**

**Scope /** 

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00118]

**Parent Container** SecOCRxPduProcessing

**Parameter Name** SecOCDynamicRuntimeLengthHandling

during runtime.

the Pdu.

**Type** EcucBooleanParamDef

length information during runtime.

138 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Description** This parameter defines the Id of the Freshness Value. The Freshness Value

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

This parameter defines the complete length in bits of the Freshness Value. As long as the key doesn't change the counter shall not overflow. The length of the counter shall be determined based on the expected life time of the corresponding

key and frequency of usage of the counter.

might be a normal counter or a time value.

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** true

**Value Configuration** 

**Class**

**Parameter** 

**Description**

**Multiplicity** 1

**Default value** --

**Variant Value** true

**Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00094]

**Parameter** SecOCFreshnessValueTruncLength

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Range** 0 .. 64

**Parent** 

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00031]

**Container** SecOCRxPduProcessing

**Type** EcucIntegerParamDef

**Name** SecOCFreshnessValueLength

**Type** EcucIntegerParamDef

139 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

This parameter defines the length in bits of the Freshness Value to be included in the payload of the Secured I-PDU. This length is specific to the least significant bits of the complete Freshness Counter. If the parameter is 0 no Freshness

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Description** This parameter defines the overflow strategy for receiving PDUs

**Post-build time** X VARIANT-POST-BUILD

dependency: SecOCFreshnessCounterTxLength <= SecOCFreshnessCounter

QUEUE Subsequent received message will be queued

REJECT Subsequent received message will be discarded

REPLACE Subsequent received message will replace the

currently processed message

**Name**

**Parent** 

**Description**

**Multiplicity** 1

**Default value** --

**Variant Value** true

**Multiplicity** 1

**Post-Build Variant** 

**Value Configuration** 

**Value** false

**Scope / Dependency** scope: local

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Range**

**Class**

**Range** 0 .. 64

**Container** SecOCRxPduProcessing

**Type** EcucIntegerParamDef

scope: local

Length

**SWS Item** [ECUC\_SecOC\_00076]

**Parent Container** SecOCRxPduProcessing

**Type** EcucEnumerationParamDef

**Parameter Name** SecOCReceptionOverflowStrategy

Value is included in the Secured I-PDU.

140 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**SWS Item** [ECUC\_SecOC\_00077]

**Parameter Name** SecOCReceptionQueueSize

**Description** This parameter defines the queue size in case the overflow strategy for

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

A Boolean value that indicates if a part of the Authentic-PDU shall be passed on to the SWC that verifies and generates the Freshness. If it is set to TRUE, the values SecOCAuthDataFreshnessStartPosition and SecOCAuthDataFreshness Len must be set to specify the bit position and length within the Authentic-PDU.

receiving PDUs is set to QUEUE.

**Parent Container** SecOCRxPduProcessing

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Parameter** 

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 1

**Default value** false

**Variant Value** false

**Dependency** scope: ECU

**Parent** 

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00083]

**Container** SecOCRxPduProcessing

**Type** EcucBooleanParamDef

**Name** SecOCUseAuthDataFreshness

141 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**SWS Item** [ECUC\_SecOC\_00046]

**Parent Container** SecOCRxPduProcessing

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration** 

**Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00048]

**Container** SecOCRxPduProcessing

**Name** SecOCRxAuthServiceConfigRef

**Type** Symbolic name reference to CsmJob

extension attack (e.g. CMAC/HMAC).

**Range**

**Class**

**Scope /** 

**Parameter** 

**Description**

**Post-Build** 

**Scope / Dependency**

**Multiplicity** 1

**Variant Value** false

**Parent** 

**Parameter Name** SecOCVerificationStatusPropagationMode

**Description** This parameter is used to describe the propagation of the status of each verification attempt from the SecOC module to SWCs.

BOTH Both "True" and "False" AuthenticationStatus

FAILURE\_ONLY Only "False" AuthenticationStatus is

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

This reference is used to define which crypto service function is called for authentication. If PDUs with a dynamic length are used (e.g. CanTP or Dynamic Length PDUs) a MAC algorithm has to be chosen, that is not vulnerable to length

NONE No AuthenticationStatus is propagated to SWC

is propagated to SWC

propagated to SWC

142 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**SWS Item** [ECUC\_SecOC\_00110]

**Parent Container** SecOCRxPduProcessing

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**Scope / Dependency** scope: local

**Post-Build Variant** 

**Class**

**SWS Item** [ECUC\_SecOC\_00049]

**Parameter Name** SecOCSameBufferPduRef

**Parent Container** SecOCRxPduProcessing

OC buffer.

**Type** Reference to SecOCSameBufferPduCollection

**Parameter Name** SecOCRxPduMainFunctionRef

**Type** Reference to SecOCMainFunctionRx

**Description** Reference to the SecOC\_MainFunctionRx this PDU belongs to.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** This reference is used to collect Pdus that are using the same Sec

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Mandatory, if multiple main functions are defined.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

143 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

This container specifies the Pdu that is transmitted by the SecOC

This container specifies the Pdu that is received by the SecOC module from the PduR. For this Pdu the Mac verification is provided.

This container specifies the Pdu that is received by the SecOC module from the PduR. For this Pdu the Mac verification is

This container specifies two Pdus that are received by the SecOC module from the PduR and a message linking between them. SecOCRxAuthenticPdu contains the original Authentic I-PDU, i.e. the secured data, and the SecOCRxCryptographicPdu contains the

Authenticator, i.e. the actual Authentication Information.

This container specifies an area in the Authentic I-Pdu that will be the input to the Authenticator verification algorithm. If this container does not exist in the configuration the complete Authentic I-Pdu will be the

module to the PduR after the Mac was verified.

input to the Authenticator verification algorithm.

**Description** This container specifies the Pdu that is received by the SecOC module from the PduR. For this Pdu the Mac verification is provided.

**Included Containers**

1

1

**Name Multiplicity Scope / Dependency**

<span id="page-143-0"></span>10.1.7 SecOCRxSecuredPduLayer

**SWS Item** [ECUC\_SecOC\_00041]

**Name** SecOCRxSecuredPduLayer

**Name Multiplicity Scope / Dependency**

0..1

<span id="page-143-1"></span>10.1.8 SecOCRxSecuredPdu

**SWS Item** [ECUC\_SecOC\_00069]

**Container** SecOCRxSecuredPdu

provided.

**Parent Container** SecOCRxPduProcessing

**Container** 

SecOCRx-AuthenticPdu-

SecOCRxPdu-SecuredArea 0..1

SecOCRx-SecuredPdu-

**Choice Container** 

**Container Choices**

SecuredPdu 0..1

**Container** 

SecOCRx-

SecOCRx-SecuredPdu-Collection

Layer

Layer

144 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Name**

**Parent** 

**Container** SecOCRxSecuredPduLayer

**SWS Item** [ECUC\_SecOC\_00093]

**Parent Container** SecOCRxSecuredPdu

**Type** EcucIntegerParamDef

**Parameter Name** SecOCAuthPduHeaderLength

**Configuration Parameters**

**Multiplicity** 0..1

**Range** 0 .. 4

**Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Range** 0 .. 65535

**SWS Item** [ECUC\_SecOC\_00043]

**Parent Container** SecOCRxSecuredPdu

**Parameter Name** SecOCRxSecuredLayerPduId

**Default value** 0

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Description** This container specifies the Pdu that is received by the SecOC module from the

**Description** This parameter indicates the length (in bytes) of the Secured I-PDU Header in

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** PDU identifier assigned by SecOC module. Used by PduR for Sec

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

OC\_[If|Tp]RxIndication.

the Secured I-PDU. The length of zero means there's no header in the PDU.

PduR. For this Pdu the Mac verification is provided.

145 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Pre-compile time** X All Variants

This parameter defines whether the signature authentication or MAC verification shall be performed on this Secured I-PDU. If set to false, the SecOC module extracts the Authentic I-PDU from the Secured I-PDU without verification.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**SWS Item** [ECUC\_SecOC\_00042]

**Parent Container** SecOCRxSecuredPdu

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Parameter Name** SecOCRxSecuredLayerPduRef

**Description** Reference to the global Pdu.

**Link time** --

**Post-build time** --

**Value Configuration** 

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00092]

**Parent Container** SecOCRxSecuredPdu

**Type** EcucBooleanParamDef

**Parameter Name** SecOCSecuredRxPduVerification

**Class**

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 1

**Default value** false

**Variant Value** true

**Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

146 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**No Included Containers**

**Container** 

**Parent** 

**Range**

**Class**

**Post-Build Variant** 

**Value Configuration** 

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00102]

**Parameter Name** SecOCRxAuthenticLayerPduId

**Parent Container** SecOCRxAuthenticPduLayer

<span id="page-146-0"></span>10.1.9 SecOCRxAuthenticPduLayer

PduR after the Mac was verified.

**SWS Item** [ECUC\_SecOC\_00044]

**Name** SecOCRxAuthenticPduLayer

**SWS Item** [ECUC\_SecOC\_00075]

**Parent Container** SecOCRxAuthenticPduLayer

**Type** EcucEnumerationParamDef

**Parameter Name** SecOCPduType

**Container** SecOCRxPduProcessing

**Configuration Parameters**

**Multiplicity** 1

147 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** This container specifies the Pdu that is transmitted by the SecOC module to the

**Description** This parameter defines API Type to use for communication with PduR.

SECOC\_IFPDU SECOC\_IFPDU Interface communication API

communication API

SECOC\_TPPDU SECOC\_TPPDU Transport Protocol

**Description** PDU identifier assigned by SecOC module. Used by PduR for SecOC\_Tp

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

CancelReceive.

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Container** 

**Parent** 

**SWS Item** [ECUC\_SecOC\_00045]

**Parameter Name** SecOCRxAuthenticLayerPduRef

**Parent Container** SecOCRxAuthenticPduLayer

**Description** Reference to the global Pdu.

<span id="page-147-0"></span>10.1.10 SecOCRxSecuredPduCollection

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00067]

**Name** SecOCRxSecuredPduCollection

**Container** SecOCRxSecuredPduLayer

**Type** EcucIntegerParamDef

148 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Description** This container specifies two Pdus that are received by the SecOC module from the

SecOCRxAuthenticPdu contains the original Authentic I-PDU, i.e. the secured data, and the SecOCRxCryptographicPdu contains the Authenticator, i.e. the actual

This parameter defines whether the signature authentication or MAC verification shall be performed on this Secured I-PDU. If set to false, the SecOC module extracts the Authentic I-PDU from the Secured I-PDU without verification.

> This container specifies the PDU (that is received by the SecOC module from the PduR) which contains the Secured I-PDU

This container specifies the Cryptographic Pdu that is received by

SecOC links an Authentic I-PDU and Cryptographic I-PDU together by repeating a specific part (Message Linker) of the

**Pre-compile time** X All Variants

Header and the Authentic I-PDU.

the SecOC module from the PduR.

Authentic I-PDU in the Cryptographic I-PDU.

**Link time** --

**Post-build time** --

PduR and a message linking between them.

Authentication Information.

**Configuration Parameters**

**Parent** 

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

SecOCRx-

SecOCRx-CryptographicPdu

SecOCUse-

**Multiplicity** 1

**Default value** false

**Variant Value** true

**Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

1

**[SWS\_SecOC\_CONSTR\_00265]**⌈

**Included Containers**

AuthenticPdu <sup>1</sup>

MessageLink 0..1

**SWS Item** [ECUC\_SecOC\_00092]

**Type** EcucBooleanParamDef

**Parameter Name** SecOCSecuredRxPduVerification

**Container** SecOCRxSecuredPduCollection

149 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

SecOCRxSecuredPduCollection shall have multiplicity of 0.

Within the same configured SecOCRxPduProcessing, if SecOCReceptionOverflowStrategy is set to QUEUE, then

<span id="page-149-0"></span>⌋()

**Container** 

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item** [ECUC\_SecOC\_00066]

**Parameter Name** SecOCRxCryptographicPduRef

**Parent Container** SecOCRxCryptographicPdu

**Description** Reference to the global Pdu.

**Type** Reference to Pdu

**Parent** 

10.1.11 SecOCRxCryptographicPdu

module from the PduR.

**Description** This container specifies the Cryptographic Pdu that is received by the SecOC

**Description** PDU identifier of the Cryptographic I-PDU assigned by SecOC module. Used by PduR for SecOC\_IfRxIndication.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**SWS Item** [ECUC\_SecOC\_00064]

**Name** SecOCRxCryptographicPdu

**Container** SecOCRxSecuredPduCollection

**SWS Item** [ECUC\_SecOC\_00065]

**Parameter Name** SecOCRxCryptographicPduId

**Parent Container** SecOCRxCryptographicPdu

150 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-150-0"></span>10.1.12 SecOCRxAuthenticPdu

**SWS Item** [ECUC\_SecOC\_00061]

**Name** SecOCRxAuthenticPdu

**Configuration Parameters**

**Multiplicity** 0..1

**Range** 0 .. 4

**Default value** 0

**Post-Build Variant Value** false

**Value** 

**Class**

**Configuration** 

**Container** SecOCRxSecuredPduCollection

**SWS Item** [ECUC\_SecOC\_00093]

**Parent Container** SecOCRxAuthenticPdu

**Type** EcucIntegerParamDef

**Parameter Name** SecOCAuthPduHeaderLength

**Value Configuration Class**

**No Included Containers**

**Container** 

**Parent** 

151 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Description** This container specifies the PDU (that is received by the SecOC module from the

**Description** This parameter indicates the length (in bytes) of the Secured I-PDU Header in

the Secured I-PDU. The length of zero means there's no header in the PDU.

PduR) which contains the Secured I-PDU Header and the Authentic I-PDU.

**Scope /** 

**Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**SWS Item** [ECUC\_SecOC\_00063]

**Parent Container** SecOCRxAuthenticPdu

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Parameter Name** SecOCRxAuthenticPduRef

**Description** Reference to the global Pdu.

**SWS Item** [ECUC\_SecOC\_00062]

**Parameter Name** SecOCRxAuthenticPduId

**Parent Container** SecOCRxAuthenticPdu

152 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Description** PDU identifier of the Authentic I-PDU assigned by SecOC module. Used by

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

PduR for SecOC\_IfRxIndication.

<span id="page-152-0"></span>10.1.13 SecOCTxPduProcessing

**Description** Contains the parameters to configure the TxPdus to be secured by the SecOC

**Description** This parameter specifies the number of authentication build attempts.

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**SWS Item** [ECUC\_SecOC\_00012]

**Container Name** SecOCTxPduProcessing

module.

**SWS Item** [ECUC\_SecOC\_00079]

**Parent Container** SecOCTxPduProcessing

**Type** EcucIntegerParamDef

**Parameter Name** SecOCAuthenticationBuildAttempts

**Parent** 

**Container** SecOC

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** --

**Value Configuration Class**

**Multiplicity** 1

**Default value** --

**Post-Build Variant** true

**Range** 1 .. 65535

**Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00097]

**Parent Container** SecOCTxPduProcessing

**Type** EcucIntegerParamDef

**Parameter Name** SecOCAuthInfoTruncLength

153 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Description** This parameter defines the length in bits of the authentication code to be included in the payload of the Secured I-PDU.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Description** This parameter defines a unique numerical identifier for the Secured I-

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Value**

**Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** true

**Range** 0 .. 65535

**Class**

**Post-Build Variant Value** true

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00021]

**Parameter Name** SecOCFreshnessValueId

**Parent Container** SecOCTxPduProcessing

**Type** EcucIntegerParamDef

**SWS Item** [ECUC\_SecOC\_00014]

**Parent Container** SecOCTxPduProcessing

**Type** EcucIntegerParamDef

PDU.

**Parameter Name** SecOCDataId

154 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Value Configuration Pre-compile time** X VARIANT-PRE-COMPILE

**Description** This parameter defines the Id of the Freshness Value. The Freshness Value

might be a normal counter or a time value.

**Class Link time** X VARIANT-LINK-TIME

key and frequency of usage of the counter.

**Scope / Dependency** scope: local

**Parameter** 

**Description**

**Multiplicity** 1

**Default value** --

**Variant Value** true

**Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00096]

**Container** SecOCTxPduProcessing

**Type** EcucIntegerParamDef

**Name** SecOCFreshnessValueTruncLength

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Parameter** 

**Description**

**Multiplicity** 1

**Range** 0 .. 64

**Parent** 

**Range** 0 .. 64

**Parent** 

**SWS Item** [ECUC\_SecOC\_00015]

**Container** SecOCTxPduProcessing

**Type** EcucIntegerParamDef

**Name** SecOCFreshnessValueLength

**Post-build time** X VARIANT-POST-BUILD

This parameter defines the complete length in bits of the Freshness Value. As long as the key doesn't change the counter shall not overflow. The length of the counter shall be determined based on the expected life time of the corresponding

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

This parameter defines the length in bits of the Freshness Value to be included in the payload of the Secured I-PDU. This length is specific to the least significant bits of the complete Freshness Counter. If the parameter is 0 no Freshness

155 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

Value is included in the Secured I-PDU.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: SecOCFreshnessCounterTxLength <= SecOCFreshnessCounter

This parameter specifies if the Tx query freshness function provides the truncated freshness info instead of generating this by SecOC In this case, Sec OC shall add this data to the Authentic PDU instead of truncating the freshness

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Default value** --

**Variant Value** true

scope: local

**Parameter Name** SecOCProvideTxTruncatedFreshnessValue

Length

**SWS Item** [ECUC\_SecOC\_00084]

**Parent Container** SecOCTxPduProcessing

value.

**Type** EcucBooleanParamDef

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Description**

**Multiplicity** 1

**Default value** false

**Variant Value** false

**Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00103]

**Parent Container** SecOCTxPduProcessing

confirmed.

**Parameter Name** SecOCReAuthenticateAfterTriggerTransmit

triggered transmission.

156 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

This parameter specifies if the authentication information of the Secured PDU is updated after the successful transmission of a triggered transmission was

transmission. FALSE if the authentication information shall not be updated after

Note: This parameter should only be set to FALSE if the upper layer SecOC\_If Transmit have the same or a higher frequency than the SecOC\_Trigger

TRUE if the authentication information shall be updated after triggered

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

The AUTOSAR SecOC module fills not used areas of a transmitted Secured Pdu or a transmitted Cryptographic Pdu with this byte pattern. This attribute is

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Transmit calls.

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** true

**Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00101]

**Parent Container** SecOCTxPduProcessing

**Type** EcucIntegerParamDef

**Parameter Name** SecOCTxPduUnusedAreasDefault

mandatory to avoid undefined behavior.

**Post-build time** --

**Post-Build Variant Value** true

**Value** 

**Class**

**Scope /** 

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 1

**Default value** 0

**Variant Value** false

**Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00085]

**Parameter Name** SecOCUseTxConfirmation

**Parent Container** SecOCTxPduProcessing

**Range** 0 .. 255

**Configuration** 

157 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Description** A Boolean value that indicates if the function SecOC\_SPduTxConfirmation

shall be called for this PDU.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** This reference is used to collect Pdus that are using the same Sec

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Multiplicity** 0..1

**Default value** false

**Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00013]

**Container** SecOCTxPduProcessing

**Name** SecOCTxAuthServiceConfigRef

**Post-Build Variant** 

**Class**

**Parameter** 

**Parent** 

**SWS Item** [ECUC\_SecOC\_00010]

**Parameter Name** SecOCSameBufferPduRef

**Parent Container** SecOCTxPduProcessing

OC buffer.

**Type** Reference to SecOCSameBufferPduCollection

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Type** EcucBooleanParamDef

158 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

authentication. If PDUs with a dynamic length are used (e.g. CanTP or Dynamic

**Description** This reference is used to define which crypto service function is called for

Length PDUs) a MAC algorithm has to be chosen, that is not vulnerable to length

extension attack (e.g. CMAC/HMAC).

**Description** Reference to the SecOC\_MainFunctionTx this PDU belongs to.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

Mandatory, if multiple main functions are defined.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

This container specifies the Pdu that is received by the SecOC module from the PduR. For this Pdu the Mac generation is provided.

This container specifies an area in the Authentic I-Pdu that will be the input to the Authenticator generation algorithm. If this container does not exist in the configuration the complete Authentic I-Pdu will be the

This container specifies the Pdu that is transmitted by the SecOC

**Type** Symbolic name reference to CsmJob

**SWS Item** [ECUC\_SecOC\_00111]

**Parent Container** SecOCTxPduProcessing

**Parameter Name** SecOCTxPduMainFunctionRef

**Type** Reference to SecOCMainFunctionTx

**Multiplicity** 1

**Variant Value** false

**Multiplicity** 0..1

**Post-Build** 

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Included Containers**

**Container** 

SecOCTx-AuthenticPdu-

SecOCTxPdu-SecuredArea 0..1

SecOCTx-SecuredPdu-

Layer

Layer

**Scope / Dependency** scope: local

1

1

**Name Multiplicity Scope / Dependency**

**Scope / Dependency**

159 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

input to the Authenticator generation algorithm.

module to the PduR after the Mac was generated.

<span id="page-159-0"></span>10.1.14 SecOCTxAuthenticPduLayer

**Description** This container specifies the Pdu that is received by the SecOC module from the

**Description** This parameter defines API Type to use for communication with PduR.

SECOC\_IFPDU SECOC\_IFPDU Interface communication API

communication API

SECOC\_TPPDU SECOC\_TPPDU Transport Protocol

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

PduR. For this Pdu the Mac generation is provided.

**SWS Item** [ECUC\_SecOC\_00023]

**Name** SecOCTxAuthenticPduLayer

**SWS Item** [ECUC\_SecOC\_00075]

**Parent Container** SecOCTxAuthenticPduLayer

**Type** EcucEnumerationParamDef

**Parameter Name** SecOCPduType

**Container** SecOCTxPduProcessing

**Configuration Parameters**

**Multiplicity** 1

**Container** 

**Parent** 

**Range**

**Class**

**Post-Build Variant** 

**Value Configuration** 

**Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item** [ECUC\_SecOC\_00026]

**Parameter Name** SecOCTxAuthenticLayerPduId

**Parent Container** SecOCTxAuthenticPduLayer

160 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Description** PDU identifier assigned by SecOC module. Used by PduR for Sec

OC\_[If|Tp]Transmit.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Choice Container** 

**SWS Item** [ECUC\_SecOC\_00025]

**Parameter Name** SecOCTxAuthenticLayerPduRef

**Parent Container** SecOCTxAuthenticPduLayer

**Description** Reference to the global Pdu.

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00024]

**Name** SecOCTxSecuredPduLayer

**Parent Container** SecOCTxPduProcessing

<span id="page-160-0"></span>10.1.15 SecOCTxSecuredPduLayer

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

161 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Description** This container specifies the Pdu that is transmitted by the SecOC module to

the PduR after the Mac was generated.

This container specifies one Pdu that is transmitted by the SecOC module to the PduR after the Mac was generated. This Pdu contains

This container specifies the Pdu that is transmitted by the SecOC module to the PduR after the Mac was generated. Two separate

Pdus are transmitted to the PduR: Authentic I-PDU and

This container specifies one Pdu that is transmitted by the SecOC module to the

the Secured I-PDU. The length of zero means there's no header in the PDU.

PduR after the Mac was generated. This Pdu contains the cryptographic

**Description** This parameter indicates the length (in bytes) of the Secured I-PDU Header in

the cryptographic information.

Cryptographic I-PDU.

**Container Choices**

SecuredPdu 0..1

**Name Multiplicity Scope / Dependency**

<span id="page-161-0"></span>10.1.16 SecOCTxSecuredPdu

0..1

**SWS Item** [ECUC\_SecOC\_00070]

**Name** SecOCTxSecuredPdu

**Container** SecOCTxSecuredPduLayer

information.

**SWS Item** [ECUC\_SecOC\_00093]

**Parent Container** SecOCTxSecuredPdu

**Type** EcucIntegerParamDef

**Parameter Name** SecOCAuthPduHeaderLength

**Container** 

SecOCTx-

SecOCTx-SecuredPdu-Collection

**Container** 

**Description**

**Configuration Parameters**

**Multiplicity** 0..1

**Range** 0 .. 4

**Default value** 0

**Post-Build Variant Value** false

**Value** 

**Class**

**Configuration** 

**Parent** 

162 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Scope /** 

**Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Scope /** 

**Range** 0 .. 65535

**Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**SWS Item** [ECUC\_SecOC\_00027]

**Parent Container** SecOCTxSecuredPdu

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Parameter Name** SecOCTxSecuredLayerPduRef

**Description** Reference to the global Pdu.

**SWS Item** [ECUC\_SecOC\_00028]

**Parent Container** SecOCTxSecuredPdu

**Parameter Name** SecOCTxSecuredLayerPduId

**Description** PDU identifier assigned by SecOC module. Used by PduR for confirmation (SecOC\_[If|Tp]TxConfirmation) and for TriggerTransmit.

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

163 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

This container specifies the Pdu that is transmitted by the SecOC module to the Pdu R after the Mac was generated. Two separate Pdus are transmitted to the PduR:

Header and the Authentic I-PDU.

This container specifies the PDU (that is transmitted by the Sec OC module to the PduR) which contains the Secured I-PDU

This container specifies the Cryptographic Pdu that is transmitted by the SecOC module to the PduR after the Mac was generated.

SecOC links an Authentic I-PDU and Cryptographic I-PDU together by repeating a specific part (Message Linker) of the

Authentic I-PDU in the Cryptographic I-PDU.

<span id="page-163-0"></span>10.1.17 SecOCTxSecuredPduCollection

Authentic I-PDU and Cryptographic I-PDU.

**SWS Item** [ECUC\_SecOC\_00071]

**Name** SecOCTxSecuredPduCollection

**Container Name Multiplicity Scope / Dependency**

<span id="page-163-1"></span>10.1.18 SecOCTxAuthenticPdu

**SWS Item** [ECUC\_SecOC\_00072]

**Name** SecOCTxAuthenticPdu

**Configuration Parameters**

**Container** SecOCTxSecuredPduCollection

**SWS Item** [ECUC\_SecOC\_00093]

**Parent Container** SecOCTxAuthenticPdu

**Parameter Name** SecOCAuthPduHeaderLength

**Container** SecOCTxSecuredPduLayer

**Container** 

**Description**

SecOCTx-

SecOCTx-

SecOCUse-

**Container** 

**Parent** 

**Configuration Parameters**

**Included Containers**

AuthenticPdu <sup>1</sup>

CryptographicPdu <sup>1</sup>

MessageLink 0..1

**Parent** 

164 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Description** This parameter indicates the length (in bytes) of the Secured I-PDU Header in

**Description** This container specifies the PDU (that is transmitted by the SecOC module to the

PduR) which contains the Secured I-PDU Header and the Authentic I-PDU.

the Secured I-PDU. The length of zero means there's no header in the PDU.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** PDU identifier of the Authentic I-PDU assigned by SecOC module. Used by

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

PduR for confirmation (SecOC\_IfTxConfirmation) and for TriggerTransmit.

**Multiplicity** 0..1

**Range** 0 .. 4

**Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Range** 0 .. 65535

**Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00056]

**Parent Container** SecOCTxAuthenticPdu

**Parameter Name** SecOCTxAuthenticPduRef

**Description** Reference to the global Pdu.

**SWS Item** [ECUC\_SecOC\_00055]

**Parameter Name** SecOCTxAuthenticPduId

**Parent Container** SecOCTxAuthenticPdu

**Default value** 0

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Type** EcucIntegerParamDef

165 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

<span id="page-165-0"></span>**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Configuration** 

**Value** 

**Range** 0 .. 65535

**Container** 

**Parent** 

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00073]

**Name** SecOCTxCryptographicPdu

**SWS Item** [ECUC\_SecOC\_00057]

**Parameter Name** SecOCTxCryptographicPduId

**Parent Container** SecOCTxCryptographicPdu

**Container** SecOCTxSecuredPduCollection

10.1.19 SecOCTxCryptographicPdu

166 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Pre-compile time** X All Variants

**Description** This container specifies the Cryptographic Pdu that is transmitted by the SecOC

**Description** PDU identifier of the Cryptographic I-PDU assigned by SecOC module. Used

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

by PduR for confirmation (SecOC\_IfTxConfirmation) and for TriggerTransmit.

module to the PduR after the Mac was generated.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Class Post-build time** --

**SWS Item** [ECUC\_SecOC\_00058]

**Parameter Name** SecOCTxCryptographicPduRef

**Parent Container** SecOCTxCryptographicPdu

**Description** Reference to the global Pdu.

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-166-0"></span>10.1.20 SecOCUseMessageLink

**SWS Item** [ECUC\_SecOC\_00060]

**Parameter Name** SecOCMessageLinkLen

**Parent Container** SecOCUseMessageLink

**Container** SecOCRxSecuredPduCollection, SecOCTxSecuredPduCollection

**SWS Item** [ECUC\_SecOC\_00074]

**Name** SecOCUseMessageLink

**Configuration Parameters**

**Scope /** 

**Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Container** 

**Parent** 

167 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Description** Length of the Message Linker inside the Authentic I-PDU in bits.

**Description** SecOC links an Authentic I-PDU and Cryptographic I-PDU together by repeating a

specific part (Message Linker) of the Authentic I-PDU in the Cryptographic I-PDU.

**Pre-compile time** X All Variants

The position of the Message Linker inside the Authentic I-PDU in bits. The bit counting is done according to 01068 and the bit ordering is done

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

according to TPS\_SYST\_01069.

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Description**

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**No Included Containers**

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00086]

**Container** SecOCTxPduSecuredArea

<span id="page-167-0"></span>10.1.21 SecOCTxPduSecuredArea

**Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00059]

**Parameter Name** SecOCMessageLinkPos

**Parent Container** SecOCUseMessageLink

**Type** EcucIntegerParamDef

**Type** EcucIntegerParamDef

168 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

This container specifies an area in the Authentic I-Pdu that will be the input to the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Authenticator generation algorithm. If this container does not exist in the configuration the complete Authentic I-Pdu will be the input to the Authenticator

**Description** This parameter defines the length (in bytes) of the area within the Pdu

which shall be secured

**Name**

**Parent** 

**Description**

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00087]

**Parameter Name** SecOCSecuredTxPduOffset

**Parent Container** SecOCTxPduSecuredArea

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

**Post-Build Variant** 

**Value Configuration** 

**Multiplicity** 1

**Default value** 0

**Post-Build Variant** true

**Class**

**Container** SecOCTxPduProcessing

generation algorithm.

**SWS Item** [ECUC\_SecOC\_00088]

**Parameter Name** SecOCSecuredTxPduLength

**Parent Container** SecOCTxPduSecuredArea

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

169 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Description** This parameter defines the start position (offset in bytes) of the area within

the Pdu which shall be secured

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

This container specifies an area in the Authentic I-Pdu that will be the input to the

Authenticator verification algorithm. If this container does not exist in the configuration the complete Authentic I-Pdu will be the input to the Authenticator

**Description** This parameter defines the length (in bytes) of the area within the Pdu

**Value**

**Class**

**Container** 

**Description**

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value** true

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Parent** 

**Value Configuration** 

**No Included Containers**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_SecOC\_00089]

**Name** SecOCRxPduSecuredArea

**Container** SecOCRxPduProcessing

verification algorithm.

**SWS Item** [ECUC\_SecOC\_00091]

**Parameter Name** SecOCSecuredRxPduLength

which is secured

**Parent Container** SecOCRxPduSecuredArea

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

<span id="page-169-0"></span>10.1.22 SecOCRxPduSecuredArea

170 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** This parameter defines the start position (offset in bytes) of the area within

the Pdu which is secured

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** 0

**Value** true

**Scope / Dependency** scope: local

<span id="page-170-0"></span>**10.2Published Information**

**Post-Build Variant** 

**Value Configuration** 

**No Included Containers**

**Class**

**SWS Item** [ECUC\_SecOC\_00090]

**Parameter Name** SecOCSecuredRxPduOffset

**Parent Container** SecOCRxPduSecuredArea

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

171 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

For details, refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

<span id="page-171-0"></span>11 Annex A: Application hints for the development of SW-C

The freshness value is provided to SecOC either by a SW-C or CD. SecOC specification provides the required interfaces to request the freshness value either for transmission or for reception of a Secured I-PDU and the required interfaces to propagate the information of a failed or successful transmission or reception. There

This chapter specifies four use cases (UC\_SecOC\_00200, UC\_SecOC\_00201, UC\_SecOC\_00202, UC\_SecOC\_00203) that describe different ways how a

The Software Component Freshness Value Manager (FVM) shall provide the

The FV construction is based on Freshness Counters realized by means of individual

The FVM shall provide a Freshness Counter for each configured Freshness Value ID

When using a Freshness Counter instead of a Timestamp, the Freshness Counter is incremented prior to providing the authentication information to SecOC on the

To properly ensure freshness, the Freshness Counter on both sides of the

The Freshness Counter has to be incremented for each outgoing message that is intended to be recognized as an individual incoming message on the receiver side. On the receiver side, the MAC verification of each received message including the

The FVM shall increment the Freshness Counter corresponding to SecOCFreshnessValueID by 1 (CNT ++) only if SecOC has started the transmission

communication channel should be incremented synchronically.

of the Secured I-PDU by calling the PduR for further routing.

counter update shall be performed exactly once.

(parameter SecOCFreshnessValueId and SecOCSecondaryFreshnessValueId).

are several ways to construct and synchronize freshness value across ECUs.

<span id="page-171-2"></span>**11.2Freshness Value Based on Single Freshness Counter**

Freshness Value Manager

freshness value shall be constructed.

**[UC\_SecOC\_00200]**⌈

message counters.⌋ ()

Construction

receiver side.

Freshness Value (FV) to SecOC.

<span id="page-171-1"></span>**11.1Overview of freshness value construction**

172 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

increment the Freshness Counter corresponding to SecOCFreshnessValueID.

If the transmission of the Secured I-PDU has been cancelled before, FVM should not

Please note that when Freshness Counters are used as a FV, the FVM may allow

The FVM module shall construct Freshness Verify Value (i.e. the Freshness Value to be used for Verification) and provide it to SecOC. In the event the complete Freshness Value is transmitted in the secured I-PDU, it needs to be verified that the constructed FreshnessVerifyValue is larger than the last stored notion of the Freshness Value. If it is not larger than the last stored notion of the Freshness Value,

Otherwise, constructing the Authentication Verify Counter is defined as outlined by

the FVM shall stop the verification and drop the Secured I-PDU.

FreshnessVerifyValue = FreshnessValue parsed from Secured I-PDU;

If (FreshnessValue parsed from Secured I-PDU > least significant bits of

SecOCFreshnessValueID | FreshnessValue parsed from Secured I-PDU;

SecOCFreshnessValueID + 1 | FreshnessValue parsed from payload;

FreshnessVerifyValue = most significant bits of FreshnessValue corresponding to

FreshnessVerifyValue = most significant bits of FreshnessValue corresponding to

<span id="page-172-0"></span>**11.3Freshness Value Based on Single Freshness Timestamp**

If (SecOCFreshnessValueTruncLength = FreshnessValueLength)

FreshnessValue corresponding to SecOCFreshnessValueID)

the usage of second Freshness Values.

Verification of I-PDUs

the following pseudo code.

{

} Else {

{

 } Else {

 } }

Attempts = 0;

Attempts = 0;

**[UC\_SecOC\_00201]**⌈

Timestamps. ⌋ ()

Freshness Value (FV) to SecOC.

Source of global time values

173 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

it does not need to be transmitted for every sender and receiver individually.

The Software Component Freshness Value Manager (FVM) shall provide the

The FV construction is based on Freshness Counters realized by means of

The global synchronized time can be used as base for the Freshness Timestamp,. This global synchronized time will have the same value at the sender and all receivers. Therefore its value can be used as Freshness Value with the advantage that it does not necessarily need to be transmitted within the Secured PDU itself and

Resolution and precision of global time values

the usage of an Acceptance Window mechanism.

If (SecOCFreshnessValueTruncLength = FreshnessValueLength)

FreshnessVerifyValue = FreshnessValue parsed from Secured I-PDU;

Verification of I-PDUs

following pseudo code.

PDU.

{

} Else {

{

 } Else {

}

}

Attempts = 0;

Attempts = 0;

SecOCFreshnessValueID + 1;

SecOCFreshnessValueID;

The FVM has to consider the resolution and precision of the used global time values.

Please note that when Freshness Timestamps are used as a FV, the FVM may allow

The SecOC module shall construct Freshness Verify Value (i.e. the Freshness Value to be used for Verification) and provide it to SecOC. In case of complete Freshness Value transmission, it needs to be verified that the constructed FreshnessVerifyValue is within the acceptance window defined by SecOCRxAcceptanceWindow. If it is not in that window, the SecOC module shall stop the verification and drop the Secured I-

Otherwise, constructing the Authentication Verify Value is defined as outlined by the

 If ((most significant bits of FreshnessValue corresponding to SecOCFreshnessValueID | FreshnessValue parsed from Secured I-PDU) < (max(0: (most significant bits of FreshnessValue corresponding to SecOCFreshnessValueID | least significant bits of FreshnessValue corresponding to SecOCFreshnessValueID) – SecOCRxAcceptanceWindow)))

FreshnessVerifyBaseValue = most significant bits of FreshnessValue corresponding to

FreshnessVerifyBaseValue = most significant bits of FreshnessValue corresponding to

FreshnessVerifyValue = FreshnessVerifyUpperValue = FreshnessVerifyLowerValue =

FreshnessVerifyBaseValue | FreshnessValue parsed from Secured I-PDU;

174 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

<span id="page-174-0"></span>**11.4Freshness Value Based on Multiple Freshness Counters**

The Freshness Value Manager (FVM) (SW-C or CDD) provide the Freshness Value (FV) to SecOC. FVM supports a master-slave synchronization mechanism for FV in

The figure below shows the relationship between FV management master ECU and

FV management master ECU

Master (FVMaster)

Sender ECU Receiver ECU

**Figure 19: FvMaster Relationship Sender/Receiver ECU**

Sends a Secured I-PDU to the receiver ECU.

Receives a Secured I-PDU.

all of the sender and receiver ECUs.

Receives the synchronization message (TripResetSyncMsg) from the FV management master ECU and constructs the freshness value required to send the Secured I-PDU.

Slave ECU

Receives the synchronization message (TripResetSyncMsg) from the FV management master ECU and constructs the freshness value required to verify the received Secured I-

Sends the synchronization message (TripResetSyncMsg) to

**(Prerequisite: Truncated Freshness Value)**

Construction of Freshness value from decoupled counters.

the precondition of truncated freshness value.

**[UC\_SecOC\_00202]** ⌈

slave (Sender / Receiver) ECU.

*Entity Description*

PDU.

Sender ECU (Sender)

Receiver ECU (Receiver)

FV management master ECU (FvMaster)

management master methods.

1. Single FV management master method

⌋ ()

175 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Table 1 - FvMaster Relationship Sender/Receiver ECU**

FVM shall have a master synchronization function and a slave-transmission synchronization function. This will make it possible to implement the following two FV

In this configuration, the system has only one FV management master ECU. For the

In this configuration, the system has multiple FV management master ECUs for the same number of sender ECUs. It means that a Sender ECU doubles as the FV management master entity ECU for secured I-PDUs which the Sender ECU manages. The system configuration and the entity list of the multi FV management

**Figure 20: System Configuration for Multi FV Manager Master Method**

**Table 2 - Entity List for Multi FV Manager Master Method**

A receiver ECU receives a synchronization message from a Sender ECU which sends secured I-PDUs which the receiver wants to get. If it receives messages from multiple sender ECUs, then it

the receiver ECU.

Sender ECU and FV management master ECU M

Sender ECU and FV management master ECU 1

receives synchronization messages from the multiple sender ECUs.

Receives a Secured I-PDU.

Sends a Secured I-PDU to the receiver ECU.

Sends the synchronization message (TripResetSyncMsg) to

Receiver ECU 1

Receiver ECU N

Receives the synchronization message(TripResetSyncMsg).

system configuration and the entity list, see Figure 19 and Table 1, respectively.

2. Multi FV management master method

master method are as follows.

Entity Description

Sender ECU and FV management master

(Sender&FvMaster)

Receiver ECU (Receiver)

ECU

Note:

176 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

<span id="page-176-0"></span>11.4.1 Definition of Freshness Value

**11.4.1.1 Structure of Freshness Value**

counters in the following structure:

*Data Description*

this value.

sender ECU.

Trip Counter (TripCnt)

Reset counter (ResetCnt)

Message counter (MsgCnt)

Software Component FVM provides the FV to SecOC constructed from separate

**Figure 21: Structure of FreshnessValue**

FV management master ECU sends a new TripCnt as the

receiver ECU. The receiver ECU maintains this value.

master ECU on the cycle configured by ResetCycle. With the single FV management master method, the FV management master ECU sends a new ResetCnt as the

This counter is incremented in units of trips by the FV management master ECU. With the single FV management master method, the

synchronization message (TripResetSyncMsg) to the sender ECU and receiver ECU. All the sender and receiver ECUs maintain this value. With the multi FV management master method, the sender ECU sends a new TripCnt as the synchronization message to the

This counter is incremented periodically by the FV management

synchronization message (TripResetSyncMsg) to the sender ECU and receiver ECU. All of the sender and receiver ECUs maintain

With the multi FV management master method, the sender ECU sends a new ResetCnt as the synchronization message to the

This counter is incremented with every message transmission by the sender ECU. It is managed for each secure message by the

177 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

receiver ECU. The receiver ECU maintains this value.

"MsgCntLower" refers to the range that is included in the truncated

This flag is updated in synchronization with the reset counter. It is the ResetFlagLength(bit) value from the lower end of the reset

> trip counter reaches the maximum value. Under the erroneous situation such as miss-synchronous counter between FV master and slave around upper limit of trip counter, this window parameter would work

effectively to recover the situation as a robustness. To understand further mechanism, see clause 11.4.1.2.

*Initial value Counter length*

Slave ECU: 0 MsgCntLength

TripCntLength Max 24 bit

ResetCntLength Max 24bit

Max 48 bit

FV management master ECU: 1 Slave ECU: 0

FV management master ECU: 1 Slave ECU: 0

freshness value for Message Counter transmission (inside

**Table 3 - Structure of Freshness Value**

ClearAcceptanceWindow Permissible range for a counter initialization when the

**Table 4 – Abbreviation of FVM variable**

*condition*

counter.

The increment conditions occur at the maximum value of the trip

The trip counter is incremented or initialized.

The reset counter is incremented or

**11.4.1.2 Specification of counters used to construct Freshness Value**

"MsgCntUpper" refers to the range that is not included in the truncated freshness value for Message Counter transmission

SecOCFreshnessValueTxLength).

ResetCycle Reset counter increment cycle TripCntLength Full length of the trip counter (bit) ResetCntLength Full length of the reset counter (bit) MsgCntLength Full length of the message counter (bit)

ResetFlagLength Length of the reset flag (bit)

*Counter Increment condition Initialization* 

management master

- When the power status changes: "IG-OFF⇒IG-ON", incremented by 1

Incremented by 1 at regular time intervals

Increment 1 value for each message transmission

(ResetCycle)

- When the FV

ECU starts - On wakeup - On reset

Reset Flag (ResetFlag)

Trip counter (TripCnt)

Reset counter (ResetCnt )

Message counter (MsgCnt)

counter.

*Abbreviation Description*

(outside SecOCFreshnessValueTxLength).

178 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

initialized.

(It follows the reset counter, as it is the ResetFlagLength(bit)

**Table 5 - Behavior of counters used to construct freshness value** Note: The Length of Freshness Value (SecOCFreshnessValueLength) cannot exceed 64 bits, so the lengths of each of the three counters (Trip Counter, Reset Counter, Message Counter) and reset flag must be adopted individually, to match this requirement that their total length does not exceed 64 bits.

value from the lower end of the reset counter.)

Reset Flag (ResetFlag)

Note:

attacks such as replay.

counter value has reached the maximum value.

1. FV management master ECU

returned to the initial value.

value, it may still be desirable to continue the communication.

At the maximum value of the trip counter

-

179 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

values. The synchronization message is sent even after the trip counter is

When an increment condition of the trip counter occurs at the maximum value of the trip counter, the trip counter and the reset counter are returned to their initial

**Figure 22: Behavior example of freshness value (TripCnt, RstCnt, MsgCnt, ResetFlag)**

Figure 22 shows an example of the case where "ResetFlagLength is 2 bits, and MsgCntLower is 2 bits". Be careful to design the counter values whose maximum is never reached in order to prevent

If each of the counters that constitute the freshness value reaches its maximum value, the following procedures are taken. In addition, the slave ECU notifies the upstream module that the message

[Reason] Even when one of the counters that constitute the freshness value reaches its maximum

[Reason] When any counter reaches its maximum value, replay attacks can no longer be detected.

AUTOSAR CP R22-11

Max 2bit

ResetFlagLength

When an increment condition of the reset counter occurs at the maximum value

The synchronization message is sent even at the maximum value of the reset counter. Even though FV is still overflowed notifying to upper layer application or

communicate with other ECUs under limited circumstance. For the purpose of synchronization with the Slave ECU, FV Master is fixing the counter value on the upper limit to wait for re-sync from Slave ECU side, thus master ECU periodically

If both Conditions 1 and 2 below are established, the synchronization message is

If the verification result is OK, the latest values of the trip counter and reset counter are updated with the received trip counter and reset counter values. In addition, the previously sent value and previously received value of each

"Maximum value of the trip counter" – "ClearAcceptanceWindow" ≤ "Latest value of the trip counter maintained by the slave ECU"

of the reset counter, the reset counter is fixed to the maximum value.

diagnostic system, there are some use case which wants to continue to

try to send TripResetSyncMsg with fixed RstCnt until re-sync succeeds.

At the maximum value of the reset counter

At the maximum value of the trip counter

counter are returned to the initial values.

≤ "Maximum value of the trip counter"

"Initial value of the trip counter"

FV management master ECU.

maximum value.

with the maximum value.

At the maximum value of the reset counter

received and authenticator verification is performed.

≤ "Trip counter value in the synchronization message"

≤ "Initial value of the trip counter" + "ClearAcceptanceWindow"

[Reason] This is to provide a permissible range (ClearAcceptanceWindow), taking into consideration cases where the trip counters of the FV management master ECU and slave ECU deviate from each other around the maximum value. The initial value of the trip counter in Condition 2 refers to the initial value of the

2. Slave ECU

Condition 1:

Condition 2:

180 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

The sender ECU generates an authenticator by fixing the message counter to the

The receiver ECU verifies the authenticator by overwriting the message counter

The sender ECU generates an authenticator by fixing the message counter to the

The receiver ECU verifies the authenticator by overwriting the message counter

The FV management master ECU and slave ECU handle the synchronization

The message used to synchronize the trip counter with the reset counter is sent from the FV management master ECU to the slave ECU. It is desirable to use the same

**Figure 23: Format of the synchronization message (TripResetSyncMsg)**

The FV management master ECU performs the following processes at ECU startup,

At the maximum value of the message counter

<span id="page-180-0"></span>11.4.2 Synchronization Message Format

messages that comply with the following format.

message for the trip counter and reset counter.

<span id="page-180-1"></span>11.4.3 Processing of FV Management Master

Obtain the trip counter value that is stored in the nonvolatile memory.

Set the trip counter to the initial value at the first startup.

**11.4.3.1 Processing of Initialization**

Set the reset counter to the initial value.

on wakeup or ECU reset.

counter update.

maximum value.

Note:

with the maximum value.

181 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

When the trip counter value cannot be read from the non-volatile memory, any failsafe value can be used as the trip counter and reset counter until the next trip

When the trip counter is incremented, the FV management master ECU stores the incremented value to the nonvolatile memory. It might be better that the trip counter is stored in secure flash to prevent from malicious manipulation as an option, using RAM buffering. However, storing the failsafe value into the non-volatile memory shall

Even when the trip counter changes from the maximum value to the initial value (see

The FV management master ECU sends the trip counter and reset counter that it manages to the slaveECU periodically (every ResetCycle). However, if they can be

> Send synchronization message

**Figure 24: Transmission Timing of Synchronization Message**

Software Component Freshness Value Manager [FVM] shall implement and store the

*Design Value Description Update condition*

successfully from FV management master

successfully from FV management master

The structure of FV is according to Figure

Latest Trip Counter value received

Latest Reset Counter value received

Freshness Value maintained for each

Before a Secured I-PDU is sent (when SecOC requests FV to be provided), it

message to be secured.

Transmission message:

clause 11.4.1.2), it is treated as an increment and is stored in the non-volatile

Send synchronization message

Complete transmission preparation

**11.4.3.2 Sending of Synchronization Message**

sent at startup, it sends them immediately.

<span id="page-181-0"></span>11.4.4 Processing of Slave ECUs

Complete reception preparation

following design values for counters:

ECU.

ECU

21.

Trip Counter (TripCnt)

Reset Counter (ResetCnt)

Freshness Value (FV)

not be implemented.

Communication power ON

Note:

memory.

182 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

AUTOSAR CP R22-11

Send synchronization message

Successful reception

TripResetSyncMsg

TripResetSyncMsg

SecOC notification of the start of Secured I-PDU transmission or, SecOC notification of successful MAC

verification

Successful reception

of

of

holds the value used in the transmission of the previous Secured I-PDU. After it is sent (when SecOC sends a notification of the transmission of the Secured I-PDU), the value is updated with the value provided to

Before a Secured I-PDU is received (when SecOC requests FV to be provided), it holds the value used for verification at the reception of the previous Secured I-PDU. After it is received (when SecOC sends a notification of successful MAC verification),

**Table 6 - Design Value for Counter**

Latest Trip Counter or Reset Counter refers to the values received from FV

 Received Reset Flag or Message Counter refers to truncated freshness value used to build the Authentication Information as described by SecOC.

> Reset Counter [ResetCnt] **Latest**

> > Message Counter

Reset Flag [ResetFlag] **Previous**

[MsgCnt] **Previous**

 Previous Trip Counter, Reset Counter, Message Counter and Reset Flag refers to the individual freshness values used for previous authentication

Trip Counter and Reset Counter provided by FV management master ECU and

**Figure 25: Trip Counter and Reset Counter**

Freshness Value for each secured I-PDU that is provided to SecOC by FVM and it

Trip Counter [TripCnt] **Latest**

consists of Trip Counter, Reset Counter, Message Counter, Reset Flag.

Freshness Value [FV] For each secured message. It holds the value used for

Reset Counter [ResetCntPdu] **Previous**

previous transmission or reception of a secured I-PDU.

the value is updated with the value provided to SecOC for reception.

SecOC for transmission.

Reception message:

.

**Explanation:**

stored by FVM.

Trip Counter [TripCntPdu] **Previous**

management master ECU

generation or verification.

183 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Table 7 – Freshness Value for each secured message**

The slave ECU performs the following processes at ECU startup, on wakeup or ECU

Obtain the trip counter value that is stored in the non-volatile memory, and then

Set the initial value to the latest value of the trip counter at the first startup, or when the trip counter value cannot be read from the non-volatile memory.

Set all the previously sent values and previously received values to the initial

The latest value of the trip counter has been saved in the non-volatile memory. Both latest and previous trip value in volatile memory are initialized based on the trip counter in the non-volatile memory. In this context, the previous value refers to the previously sent value for the sender ECU, or

When the synchronization message is received, the slave ECU performs the

1. SecOC obtains the freshness value for verification from FVM. FVM compares the freshness value in the method described in [UC\_SecOC\_00200], and constructs the freshness value for verification, because it is assumed that the trip counter value and reset counter value in the synchronization message

2. SecOC constructs the authentication data, which consists of "Message ID |

Set the latest value of the reset counter to the initial value.

**11.4.4.1 Processing of Initialization**

the previously received value for the receiver ECU.

**11.4.4.2 Receiving of Synchronization Message**

following processes to complete the synchronization process.

(TripResetSyncMsg) are sent and received at full length.

set it to the latest value.

reset.

Note:

values.

Freshness value".

184 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Figure 26: Example of Authentication Data Structure of Synchronization Message (TripResetSyncMsg)**

Add 0-padding to the free space to achieve a full byte unit (4 bits in the case above)

3. SecOC verifies the authenticator and notifies FVM of the verification result. If the verification result is OK, FVM updates the received trip counter value and reset

Message Counter Reset Flag

Inittial Value +1 The

The

ResetFlagLength(bit) value from the lower end of the reset counter (previously sent value)

ResetFlagLength(bit) value from the lower end of the reset counter

(latest value)

Reset Counter Message Counter (Upper) (\*1) Message Counter (Lower) (\*2)

Previously sent value +1

counter value as the latest values. SecOC also notifies the application of the

4. If the verification result fails (NG), SecOC does not perform re-verification, but

When the trip counter is incremented, the application stores the incremented value to the non-volatile memory. It is preferable that the value is stored securely. However, storing the failsafe value into the

maximum value to the initial value (see clause 11.4.1.2), it is treated as an increment and is stored in

Construction of Freshness Value for Transmission

\*1 - Compare the latest values and previously sent values of the trip counter and reset counter.

**Table 8 - Construction of Freshness Value (FV) for Tx**

When SecOC sends a transmission start notification, FVM maintains the constructed freshness value for transmission (trip counter, reset counter, message counter) as

When SecOC requests to obtain the freshness value for verification, FVM constructs the freshness value for verification according to Table 9, based on the following three

non-volatile memory shall not be implemented. Even when the trip counter changes from the

When SecOC requests to obtain the freshness value for transmission, FVM

received trip counter value and reset counter value.

Note:

(\*1)

the non-volatile memory.

Trip Counter | Reset Counter comparison

Latest value= Previously sent value

Latest value ≠ Previously sent value

results.

(1) Reset flag comparison

Construction Format

Trip Counter

Previously sent value

Latest value

1. Reset flag comparison (see Figure 29) 2. Trip counter and reset counter comparison 3. Message counter (lower end) comparison

> (2) Trip counter | reset counter comparison

The "|" symbol means a connection.

the previously sent value.

notifies the application and discards the reception message.

**11.4.4.3 Construction of Freshness Value for Transmission**

constructs the freshness value for transmission according to Table 8.

Reset Counter

Latest value

**11.4.4.4 Construction of Freshness Value for Reception**

Previously sent value

185 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

Format 1 Latest value = Latest value = Previously received value < Previously Previously Previously Received

(3) Message counter (lower end) comparison (\*3)

Condition Construction of freshness value for verification

Trip Counter

value

Previously Received value

> Latest value

Previously Received value

Previously Received value

> Latest value

Previously Received value

Previously Received value

> Latest value

Previously Received value

Previously Received value

> Latest value

Previously Received value

Previously Received value

> Latest value

Received value (no carry) Received

Received value (with carry)

-

Previously received value < Received value (no carry)

Received value (with carry)

-

Previously received value < Received value (no carry)

Received value (with carry)

-

Previously received value < Received value (no carry)

Previously received value >= Received value (with carry)

-

Previously received value < Received value (no carry)

Received value (with carry)

-

(\*1) "Message counter (Upper)" refers to the range that is not included in the freshness value of the message counter for transmission. (\*2) "Message counter (Lower)" refers to the range that is included in the freshness value of the message counter for transmission. (\*3) Compare the previously received value of the "message counter (Lower)" with the received value, and determine if carry was

**Table 9 - Construction of Freshness Value (FV) for Rx**

The sequence for constructing the freshness value for verification, and the reset flag

Received value Previously

Format 3 Latest value >

Received value

Format 3 Latest value-1 >

Format 3 Latest value+1 >

Format 3 Latest value-2 >

Format 3 Latest value+2 >

Received value

Received value

Received value

Format 1 Latest value-1 =

Format 1 Latest value+1 =

Format 1 Latest value-2 =

Format 1 Latest value+2 =

Format 2

Note:

produced.

received value

Format 2 Previously received value >=

Previously received value

Latest value-1 = Previously received value

Format 2 Previously received value >=

Previously received value

Latest value+1 = Previously received value

Format 2 Previously received value >=

Previously received value

Previously received value

Latest value+2 = Previously received value

Format 2 Previously received value >=

Previously received value

comparison method are as follows.

Latest value-2 = Previously received value

186 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

AUTOSAR CP R22-11

value <sup>0</sup>

Received value

Previously received value+1

Previously Received value

Previously received value+1

0

Previously Received value

Previously received value+1

Previously Received value

Previously received value+1

0

Previously Received value

Previously received value+1

value

Received value

Received value

Received value

Received value

Received value

Received value

Received value

Received value

Received value

Received value

Received value

Received value

Received value

Received value

Received value

Previously Received value

Latest

Previously Received value

Previously Received value

> Latest value-1

Previously Received value

Previously Received value

Latest

Previously Received value

Previously Received value

> Latest value-2

Previously Received value

Previously Received value

Latest

value+2 <sup>0</sup>

value+1 <sup>0</sup>

Use X = 0 to perform the flow in Figure 28"

Use X = -1 to perform the flow in Figure 28"

Use X = +1 to perform the flow in Figure 28"

Use X = -2 to perform the flow in Figure 28"

Use X = +2 to perform the flow in Figure 28"

187 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Figure 27: Construction Order of Freshness Value for Verification 1**

Latest value +X >

Previously received value Latest value +X <

Construct freshness value for verification (Format 3)

Previously received value

> Return to "Figure 27" and perform the succeeding process

(1) Reset flag comparison (Latest value = Received value)

(1) Reset flag comparison (Latest value -1 = Received value)

(1) Reset flag comparison (Latest value +1 = Received value)

(1) Reset flag comparison (Latest value -2 = Received value)

(1) Reset flag comparison (Latest value +2 = Received value)

Failed to obtain freshness value for verification

> Previously received value < Received value

> > Construct freshness value for verification (Format 2)

(2) Trip and reset counter comparison

(3) Message counter (Lower) comparison

Construct freshness value for verification (Format 1)

Latest value +X = Previously received value

Previously received value >= Received value

**Figure 28: Construction Order of Freshness Value for Verification 2**

Value comparison

Received value

188 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Table 10 - Entity List for Multi FV Manager Master Method**

The system has multiple FV management master ECUs for the same number of sender ECUs. It means that a Sender ECU doubles as the FV management master

**Figure 29: Reset Flag Comparison Method** 

(1) Add +X to the latest value of the reset counter and construct the value for verification

SecOC uses the obtained freshness value for verification to construct authentication data and perform authenticator verification. If the verification result fails (NG), SecOC

The Freshness Value Manager (FVM) (SW-C or CDD) provide the Freshness Value (FV) to SecOC. FVM supports a master-slave synchronization mechanism for FV in

Sends a Secured I-PDU to the receiver ECU.

The relationship between Sender ECU (and FV management master ECU) and

re-constructs the freshness value for verification and performs re-verification. For the method of constructing the freshness value for verification, see Figure 27. When SecOC sends a notification of the verification result (verification = OK), FVM maintains the constructed freshness value for verification as the previously received

**11.5Freshness Value Based on Multiple Freshness Counters** 

**(Prerequisite: Complete Freshness Value)**

(2) Take the bit length specified in [ResetFlagLength] from the LSB of the latest value of the reset counter +X, and compare it with the received value of the reset flag.

Construction of Freshness value from decoupled counters.

the precondition of complete freshness value.

Receiver ECU Receives a Secured I-PDU.

entity ECU for secured I-PDUs which the Sender ECU manages.

Receiver ECU is same as Figure 20.

Entity Description

<span id="page-187-0"></span>value.

⌋ ()

ECU

Note:

**[UC\_SecOC\_00203]** ⌈

Sender ECU and FV management master

Compared with the Section 11.4, the synchronization message is not necessary because the complete

Software Component FVM provides the FV to SecOC constructed from separate

Compared with the Section 11.4, the reset counter and the reset flag are not necessary because these are the measure against the gap of freshness value between Sender ECU and Receiver ECU caused

Freshness Value

**Figure 30: Structure of FreshnessValue**

Trip Counter This counter is incremented in units of trips by sender ECU as the

**Table 11 - Structure of Freshness Value**

ClearAcceptanceWindow Permissible range for a counter initialization when the

FV management master ECU. It is managed by the sender ECU as the FV management master ECU and set for each sender ECU.

> trip counter reaches the maximum value. Under the erroneous situation such as miss-synchronous counter between sender ECU and receiver ECU around upper limit of trip counter, this window parameter would work effectively to recover the situation as a robustness. To understand further mechanism, see clause [11.5.1.2.](#page-189-0)

This counter is incremented with every message transmission by the sender ECU. It is managed for each secure message by the

MSB LSB

SecOCFreshnessValueLength <sup>=</sup> SecOCFreshnessValueTruncLength

Trip Counter Message Counter

TripCntLength MsgCntLength

<span id="page-188-0"></span>freshness value is transmitted and received.

counters in the following structure:

by the freshness value truncation.

*Data Description*

sender ECU.

*Abbreviation Description*

TripCntLength Full length of the trip counter (bit)

MsgCntLength Full length of the message counter (bit)

Message counter

Note:

11.5.1 Definition of Freshness Value

**11.5.1.1 Structure of Freshness Value**

189 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

**Table 12 – Abbreviation of FVM variable**

Sender ECU: 1 Receiver ECU: 0

Sender ECU: 0 Receiver ECU: 0

<span id="page-189-0"></span>**11.5.1.2 Specification of counters used to construct Freshness Value**

*condition*

counter.

The increment conditions occur at the maximum value of the trip

The trip counter is incremented or initialized.

**Table 13 - Behavior of counters used to construct freshness value**

Note: The Length of Freshness Value (SecOCFreshnessValueLength) cannot exceed 64 bits, so the lengths of each of the two counters (Trip Counter, Message Counter) must be adopted individually, to

 Even when one of the counters that constitute the freshness value reaches its maximum value, it may still be desirable to continue the communication. When any counter reaches its maximum value, replay attacks can no longer

When the trip counter has reached the maximum value, notification is sent to the application that the counter value has reached the maximum. Also when the increment condition for the trip counter is met, the trip counter returns to its

A Secured I-PDU is sent even after the trip counter is returned to the initial

When the message counter has reached the maximum value, notification is sent to the application that the counter value has reached the maximum. Also,

If each of the counters that constitute the freshness value reaches its maximum

*Counter Increment condition Initialization* 

- When the power status changes: "IG-OFF⇒IG-ON", incremented by 1

Increment 1 value for each message transmission

value, the following procedures are taken.

At the maximum value of the trip counter

At the maximum value of the message counter

match this requirement that their total length does not exceed 64 bits.

Trip counter - When the sender ECU starts - On wakeup - On reset

Message counter

[Reason]

1. Sender ECU

be detected.

initial value.

generated.

maximum.

value.

190 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

A Secured I-PDU is sent even after the message counter has reached the

the message counter is fixed at the maximum value, and a MAC be

AUTOSAR CP R22-11

TripCntLength Max 24 bit

MsgCntLength Max 48 bit

*Initial value Counter length*

When the trip counter has reached the maximum value, notification is sent to the application that the counter value has reached the maximum. Also, if both conditions 1 and 2 below are met, when a Secured I-PDU is received, skip the

SecOCFreshnessValueID that was received and is stored by receiver ECU

[Reason] This is to provide a permissible range (ClearAcceptanceWindow), taking into consideration cases where the trip counters of the sender ECU and receiver ECU deviate from each other around the maximum value. The initial value of the trip counter in Condition 2 refers to the initial value of the sender

When the message counter has reached the maximum value, notification is sent to the application that the counter value has reached the maximum. Also, the message counter is overwritten with the maximum value, and the MAC be

2. Receiver ECU

Condition 1:

Condition 2:

ECU.

verified.

Trip Counter (latest value)

Freshness Value (previously sent

At the maximum value of the trip counter

≤ "Maximum value of the trip counter"

≤ "Trip counter value in the Secured I-PDU"

At the maximum value of the message counter

"Initial value of the trip counter"

verification of freshness value (see clasue [11.5.3.2\)](#page-193-0).

"Maximum value of the trip counter" – "ClearAcceptanceWindow" ≤ "Trip counter (previously received value) corresponding to the

≤ "Initial value of the trip counter" + "ClearAcceptanceWindow"

191 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

<span id="page-190-0"></span>11.5.2 Processing of Sender ECU and FV Management Master ECU

*Design Value Description Update condition*

incremented each initialization process.

Freshness Value maintained for each

implements and stores the following design values for counters:

message to be secured.

Latest Trip Counter value that is

Software Component FVM on the sender ECU and the FV Management Master ECU

AUTOSAR CP R22-11

Processing of initialization

SecOC notification of the start of Secured

value) The structure of FV is according to Figure

Transmission message:

SecOC for transmission.

Before a Secured I-PDU is sent (when SecOC requests FV to be provided), it holds the value used in the transmission of the previous Secured I-PDU. After it is sent (when SecOC sends a notification of the transmission of the Secured I-PDU), the value is updated with the value provided to

**Table 14 - Design Value for Counter**

The sender ECU performs the following processes at ECU startup, on wakeup or

The trip counter stored in the non-volatile memory is retrieved and set as the

At initial startup, the latest value of the trip counter is set to the initial value.

When the trip counter is incremented, the sender ECU stores the incremented value to the non-volatile memory. It might be better that the trip counter is stored in secure flash to prevent from malicious manipulation as an option, using RAM buffering. However, storing the failsafe value into the non-volatile memory should not be

Compared with the Section 11.4, the Sender ECU itself manage the trip counter because the Sender

Even when the trip counter changes from the maximum value to the initial value ( see clause [11.5.1.2](#page-189-0)

When the trip counter value cannot be read from the non-volatile memory, any failsafe value can be used as the trip counter until the next trip counter update.

30.

**11.5.2.1 Processing of Initialization**

ECU doubles as the FV management master ECU.

), it is treated as an increment and is stored in the non-volatile memory.

**11.5.2.2 Construction of Freshness Value for Transmission**

constructs the freshness value for transmission according to Table 15.

When SecOC requests to obtain the freshness value for transmission, FVM

Set the initial value to all previously sent values.

ECU reset.

implemented.

Latest value

= Previously sent value

Note:

latest value.

192 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

*Trip Counter comparison Construction of Freshness Value for Transmission*

Trip Counter Message Counter

Previously sent value Previously sent value +1

AUTOSAR CP R22-11

I-PDU transmission

Latest value Inittial Value +1

**Table 15 - Construction of Freshness Value (FV) for Tx**

When SecOC sends a transmission start notification, FVM maintains the constructed freshness value for transmission (trip counter, message counter) as the previously

Software Component FVM on the Receiver ECU implements and stores the following

*Design Value Description Update condition*

Freshness Value maintained for each

The structure of FV is according to Figure

Before a Secured I-PDU is received (when SecOC requests FV to be provided), it holds the value used for verification at the reception of the previous Secured I-PDU. After it is received (when SecOC sends a notification of successful MAC verification),

**Table 16 - Design Value for Counter**

The receiver ECU performs the following processes at ECU startup, on wakeup or

 The trip counter stored in the non-volatile memory is retrieved and set to the value obtained in the corresponding trip counter (previously received value). If not storing the trip counter into the non-volatile memory, the trip counter

At initial startup or when the trip counter cannot be read from the non-volatile memory, the trip counter (previously received value) is set to the initial value.

received value is treated as reference value and set tolerance value according to

Set all message counters (previously received value) to the initial value.

If using the list of previously-received freshness values, the above previously

It is assumed that the freshness value is initialized including the non-volatile memory when key

the value is updated with the value provided to SecOC for reception.

message to be secured.

Reception message:

(previously received value) is set to the initial value.

Latest value

<span id="page-192-0"></span>sent value.

Freshness Value (previously received value)

ECU reset.

Note:

updating.

clause [11.5.3.3.](#page-194-0)

≠ Previously sent value

design values for counters:

11.5.3 Processing of Receiver ECU

30.

**11.5.3.1 Processing of Initialization**

193 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

AUTOSAR CP R22-11

SecOC notification of successful MAC

verification

<span id="page-193-0"></span>**11.5.3.2 Verification of I-PDUs**

Prosedure 1:

Prosedure 2:

values,

values,

to the comparison result.

FVM constructs the freshness value for verification and compares the freshness value in the method described in [UC\_SecOC\_00200], because the complete freshness value (trip counter and message counter) is transmitted and received.

The freshness values that were stored up to this point are included in the list of

may be used, which is to prevent discarding if out of sequence.

the out of sequence. For details, refer to clause [11.5.3.3.](#page-194-0)

the verification of freshness value is successful.

the verification of freshness value is successful.

When "tolerance value ≤ received value ≤ reference value",

perform the following procedures according to the comparison result.

When "reference value < received value",

When "received value < tolerance value",

proceed to the Prosedure 2.

and drop the Secured I-PDU.

and drop the Secured I-PDU.

If there are multiple communication paths in using Ethernet communications, etc, the message frames may arrive out of sequence. The alternative method shown bellows

previously-received freshness values. The reference value refers to the largest value among the freshness values that were stored up to this point. The tolerance value refers to the value for allowing reduction of the freshness value by taking into account

The receiver ECU checks its stored reference values and tolerance values for the list of previously-received freshness values against the freshness value (received value) of the Secured I-PDU to be verified, and perform the following procedures according

the verification of freshness value fails. The receiver ECU stops the verification

The receiver ECU checks its stored the list of previously-received freshness values against the freshness value (received value) of the Secured I-PDU to be verified, and

When the received value is not found in the list of previously-received freshness

the verification of freshness value fails. The receiver ECU stops the verification

When the received value is found in the list of previously-received freshness

194 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

Not found in list (not received)

verification of freshness value is successful

Comparison of received value with list of previously-received freshness values

**Figure 31 - Verification of freshness value**

When SecOC sends a notification of the verification result (verification is successful), the receiver ECU maintains the constructed freshness value for verification as the

In case that the alternative method, which is to prevent discarding if out of sequence,

When SecOC sends a notification of the verification result (verification is successful), the receiver ECU stores the freshness values used for MAC verification (trip counter and message counter) and updates the list of previously-received freshness values

is used, refers to the following specifications. There are two ways about list of

The freshness values that were stored up to this point are included in the list of

ReceivedFreshnessValueListSize by counting from the largest value. Among the values in the list of previously-received freshness values, the largest value is used as the reference value, and the smallest value is used as the tolerance value. The list of previously-received freshness values does not store duplicate freshness values.

When SecOC sends a notification of the verification result (verification is successful), the receiver ECU stores the freshness values used for MAC verification (trip counter and message counter) and updates the list of previously-received freshness values

Freshness values stored up to this point that are the tolerance values or more and reference value or less are included in the list of previously-received freshness values. Among the freshness values that were stored up to this point, the largest

FreshnessValueToleranceWindow" is used as the tolerance value. The list of previously-received freshness values does not store duplicate freshness values.

ReceivedFreshnessValueListSize is number of freshness values stored as previously-received freshness values and its value range is from 1 to 255. FreshnessValueToleranceWindow is value for

value is used as the reference value, and the "reference value -

**Procedure 2:**

≤

≤

Tolerance value

**Received value**

Reference value

Comparison of received value with reference and tolerance values

**Procedure 1:**

verification of freshness value fails

previously-received freshness values.

previously received value.

Specification 1:

Specification 2:

Note:

**Received value** < Tolerance value

Found in list (previously received)

<span id="page-194-0"></span>**11.5.3.3 Successful verification of I-PDUs**

corresponding to the SecOCFreshnessValueID.

corresponding to the SecOCFreshnessValueID.

previously-received freshness values up to a quantity of

195 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

AUTOSAR CP R22-11

Reference value < **Received value**

allowing reduction in freshness value and its value range is from 0 to 255. In principle, for the same freshness value occurs, it is treated as an error message in "Freshness value comparison", but cases where the same freshness value is handled could occur when the message count is at the maximum

When the trip counter is incremented, the application may store the incremented value to the nonvolatile memory. It is preferable that the value is stored securely. However, storing the failsafe value

Even when the trip counter changes from the maximum value to the initial value ( see clause [11.5.1.2](#page-189-0)

into the non-volatile memory should not be implemented.

), it is treated as an increment and is stored in the non-volatile memory.

value.

Note:

196 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication

A Not applicable requirements

SRS\_BSW\_00470, SRS\_BSW\_00471, SRS\_BSW\_00472)

specification.

<span id="page-196-0"></span>**[SWS\_SecOC\_NA\_00999]**⌈These requirements are not applicable to this

⌋(SRS\_BSW\_00004, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00158, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00172, SRS\_BSW\_00300, SRS\_BSW\_00302, SRS\_BSW\_00304, SRS\_BSW\_00305, SRS\_BSW\_00306, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00310, SRS\_BSW\_00312, SRS\_BSW\_00314, SRS\_BSW\_00318, SRS\_BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_00327, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00333, SRS\_BSW\_00334, SRS\_BSW\_00335, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00346, SRS\_BSW\_00347, SRS\_BSW\_00360, SRS\_BSW\_00361, SRS\_BSW\_00371, SRS\_BSW\_00374, SRS\_BSW\_00375, SRS\_BSW\_00377, SRS\_BSW\_00378, SRS\_BSW\_00379, SRS\_BSW\_00380, SRS\_BSW\_00383, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00401, SRS\_BSW\_00405, SRS\_BSW\_00406, SRS\_BSW\_00408, SRS\_BSW\_00409, SRS\_BSW\_00410, SRS\_BSW\_00411, SRS\_BSW\_00412, SRS\_BSW\_00413, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00419, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_00439, SRS\_BSW\_00440, SRS\_BSW\_00441, SRS\_BSW\_00447, SRS\_BSW\_00448, SRS\_BSW\_00451, SRS\_BSW\_00452, SRS\_BSW\_00453, SRS\_BSW\_00454, SRS\_BSW\_00456, SRS\_BSW\_00458, SRS\_BSW\_00459, SRS\_BSW\_00460, SRS\_BSW\_00461, SRS\_BSW\_00462, SRS\_BSW\_00463, SRS\_BSW\_00464, SRS\_BSW\_00465, SRS\_BSW\_00466, SRS\_BSW\_00467, SRS\_BSW\_00469,

197 of 197 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication