**Document Title** Technical Report on Security

**Document Change History**

1 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1122

2024-11-27 R24-11

Events Specification

• Initial release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-3-0) 4

[2 Definition of terms and acronyms](#page-4-0) 5

[3 Related Documentation](#page-5-0) 6

[4 Security Event specification](#page-6-0) 7

[5 Context data specification](#page-13-0) 14

3 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

[5.1 Communication SEvs](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.1 TLS](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.2 MACsec](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.1.3 SecOC](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.1.4 Firewall](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.1.5 CAN](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.1.6 Signal-based communication](#page-20-0) . . . . . . . . . . . . . . . . . . . 21 [5.1.7 Time Synchronization](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . 22 [5.2 Cryptography SEvs](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [5.2.1 Certificates](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [5.3 Diagnostic SEvs](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [5.3.1 UDS](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [5.4 SW Update SEvs](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32

[1.1 Objectives](#page-3-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 [1.2 Document structure](#page-3-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4

[2.1 Acronyms and abbreviations](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Contents**

This technical report provides the Security Event ([SEv](#page-4-2)) specification of the AUTOSAR

Efficient intrusion detection is heavily relying on [IDS](#page-4-3) sensors monitoring sensible resources and providing high-quality information to the Vehicle Security Operation Center ([VSOC](#page-4-4)). AUTOSAR implements a set of [IDS](#page-4-3) sensors as part of the AUTOSAR software specification, where the respective [SEv](#page-4-2) specification can be found in the corresponding SWS documents. This document collects these AUTOSAR-specified [SEv](#page-4-2)s and provides an overview on all [SEv](#page-4-2)s that are defined in AUTOSAR, including their specifi-

The [SEv](#page-4-2) specification in this document is provided in the form of generated tables. The source of the generated tables is the document FO\_MOD\_GeneralDefinitions [\[1\]](#page-5-1), which can be used as a machine-readable version of the [SEv](#page-4-2) specification in the [VSOC](#page-4-4).

Please note that this document does not contain the trigger condition under which the [SEv](#page-4-2) is raised by the AUTOSAR stack. The trigger condition can be found in the SWS

• Chapter 4 contains a list of all [SEv](#page-4-2)s defined by AUTOSAR in a tabular form. The list contains [SEv](#page-4-2) ID, Name, Description and AUTOSAR module that raises the

• Chapter 5 contains detailed [SEv](#page-4-2) specification including the [SEv](#page-4-2)s context data.

4 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

The chapter contains only [SEv](#page-4-2)s for which context data is specified.

document of the module that raises the respective [SEv](#page-4-2).

<span id="page-3-2"></span>**1.2 Document structure**

This document is structured as follows:

[SEv](#page-4-2), but no context data.

<span id="page-3-0"></span>**1 Introduction**

<span id="page-3-1"></span>**1.1 Objectives**

Standard.

cation.

<span id="page-4-0"></span>**2 Definition of terms and acronyms**

<span id="page-4-1"></span>**2.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

<span id="page-4-2"></span>SEv Security Event

<span id="page-4-3"></span>IDS Intrusion Detection System

<span id="page-4-4"></span>VSOC Vehicle Security Operation Center

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

5 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

<span id="page-5-0"></span>**3 Related Documentation**

AUTOSAR\_FO\_MOD\_GeneralDefinitions

<span id="page-5-1"></span>[1] Standardized M1 Models used for the Definition of AUTOSAR

6 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

<span id="page-6-0"></span>**4 Security Event specification**

3 KeyM SEV\_CERT\_INTERMEDIATE\_INST\_ REQ

4 KeyM SEV\_CERT\_INTERMEDIATE\_UPD\_ REQ

46 IdsM SEV\_IDSM\_NO\_EVENT\_BUFFER\_

47 IdsM SEV\_IDSM\_NO\_CONTEXT\_DATA\_

48 IdsM SEV\_IDSM\_TRAFFIC\_LIMITATION\_

46 AIDSM SEV\_IDSM\_NO\_EVENT\_BUFFER\_

47 AIDSM SEV\_IDSM\_NO\_CONTEXT\_DATA\_

48 AIDSM SEV\_IDSM\_TRAFFIC\_LIMITATION\_

49 AIDSM SEV\_IDSM\_COMMUNICATION\_

89 Com SEV\_COM\_RX\_SIGNAL\_VALUE\_

15 EthIf SEV\_ETH\_DROP\_UNKNOWN\_

16 EthIf SEV\_ETH\_DROP\_VLAN\_DOUBLE\_ TAG

87 AIDSM SEV\_IDSM\_NO\_QUALIFIED\_

49 IdsM SEV\_IDSM\_COMMUNICATION\_

87 IdsM SEV\_IDSM\_NO\_QUALIFIED\_

AVAILABLE

EXCEEDED

AVAILABLE

EXCEEDED

UNEXPECTED

ETHERTYPE

ERROR

BUFFER\_AVAILABLE

ERROR

BUFFER\_AVAILABLE

EVENT\_BUFFER\_AVAILABLE

EVENT\_BUFFER\_AVAILABLE

17 EthIf SEV\_ETH\_DROP\_INV\_VLAN An ethernet datagram was dropped due to an

18 EthIf SEV\_ETH\_DROP\_MAC\_COLLISION Ethernet datagram was dropped because local

19 CANIF SEV\_CAN\_TX\_ERROR\_DETECTED A transmission related error was detected.

20 CANIF SEV\_CAN\_RX\_ERROR\_DETECTED A reception related error was detected.

21 CANIF SEV\_CAN\_ERRORSTATE\_PASSIVE The CAN controller transitioned to state

22 CANIF SEV\_CAN\_ERRORSTATE\_BUSOFF The CAN controller transitioned to state busoff. 5

7 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

*ID Owner Name Description*

1 KeyM SEV\_CERT\_ROOT\_INST\_REQ Attempt to install a root certificate.

2 KeyM SEV\_CERT\_ROOT\_UPD\_REQ Attempt to update an existing root certificate.

5 KeyM SEV\_CERT\_VERIF\_FAILED A request to verify a certificate against a

AUTOSAR FO R24-11

Attempt to install an intermediate certificate.

Attempt to update an intermediate certificate.

A SEv cannot be handled because there are no more event buffers available to process the

The context data of an incoming event cannot be stored because there are no more context

The current traffic exceeds a configured traffic

An error occurred when sending a QSEv via

A security event raised when a QSEv has to be dropped due to insufficient QSEv buffers

A SEv cannot be handled because there are no more event buffers available to process the

The context data of an incoming event cannot be stored because there are no more context

The current traffic exceeds a configured traffic

An error occurred when sending a QSEv via

Signal or group signal is received with

An ethernet datagram was dropped due the

An ethernet datagram was dropped due to

MAC was same as source MAC in an incoming

Depending on the context data this could indicate suspicious CAN activity.

Depending on the context data this could indicate suspicious CAN activity.

A security event raised when a QSEv has to be dropped due to insufficient QSEv buffers

certificate chain was not successful.

event.

limitation.

available.

event.

limitation.

available.

frame.

passive.

unexpected value.

double VLAN tag.

invalid CrtlIdx/VLAN.

Ethertype is not known.

PDU.

PDU.

data buffers available.

data buffers available.

socket.

message.

socket.

address.

address.

established.

different MAC.

destination TCP-Port.

destination UDP-Port.

configuration was found.

configuration and was received via a UDP

SoAd dropped a message. The message contains at least one PDU which violates stack configuration and was received via a UDP socket. The violation relates to the length of the PDUs compared to the overall length of the

SoAd received a UDP message which violates stack configuration and was dropped. No suitable socket connection matching to

SoAd rejected a TCP connection. The connection request violates stack configuration.

configuration and was received via a TCP

detected (either received or generated) by TLS.

A TLS connection was successfully

MAC verification of a received PDU failed.

Failed to get freshness value from FvM.

mismatch on IPv4 layer.

mismatch on IPv6 layer.

mismatch on TCP layer.

mismatch on UDP layer.

A network packet was blocked due to a rule

A network packet was blocked due to a rule

A network packet was blocked due to a rule mismatch within the ICMP protocol.

A network packet was blocked due to a rule

A network packet was blocked due to a rule

A network packet was blocked due to a rule mismatch in the SOME/IP protocol.

A network packet was blocked due to a rule mismatch in the SOME/IP SD protocol.

A network packet was blocked due to a rule mismatch in the DDS-RTPS protocol.

A network packet was blocked due to a rule

mismatch in the DoIP protocol.

4

6 SoAd SEV\_DROP\_PDU\_RX\_UDP SoAd dropped a PDU. The PDU violates stack

50 SoAd SEV\_DROP\_PDU\_RX\_TCP SoAd dropped a PDU. The PDU violates stack

10 TcpIp SEV\_ARP\_IP\_ADDR\_CONFLICT Received local IP address in ARP reply for

11 TcpIp SEV\_TCP\_DROP\_INV\_PORT Dropped TCP packet because of invalid

12 TcpIp SEV\_UDP\_DROP\_INV\_PORT Dropped UDP packet because of invalid

13 TcpIp SEV\_IPV4\_DROP\_INV\_ADDR Dropped datagram because of invalid IPV4

14 TcpIp SEV\_IPV6\_DROP\_INV\_ADDR Dropped datagram because of invalid IPV6

90 TcpIp SEV\_TLS\_ERROR An alert message (warning or fatal) was

92 TcpIp SEV\_TLS\_CONNECTION\_CLOSED A TLS connection was closed normally.

*ID Owner Name Description*

LENGTH

SOCKET

CONNECTION

ESTABLISHED

AVAILABLE

IPV4\_MISMATCH

IPV6\_MISMATCH

ICMP\_MISMATCH

TCP\_MISMATCH

UDP\_MISMATCH

DDS\_MISMATCH

DOIP\_MISMATCH

SOMEIP\_MISMATCH

SOMEIPSD\_MISMATCH

5

8 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

7 SoAd SEV\_DROP\_MSG\_RX\_UDP\_

8 SoAd SEV\_DROP\_MSG\_RX\_UDP\_

9 SoAd SEV\_REJECTED\_TCP\_

91 TcpIp SEV\_TLS\_CONNECTION\_

44 SecOC SEV\_SECOC\_MAC\_VERIFICATION\_ FAILED

45 SecOC SEV\_SECOC\_FRESHNESS\_NOT\_

51 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

52 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

53 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

54 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

55 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

56 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

57 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

58 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

59 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

reached.

timeout.

TCP state transition.

limit was reached.

mismatch on data link layer.

mismatch on IPv4 layer.

mismatch on IPv6 layer.

mismatch on TCP layer.

mismatch on UDP layer.

A network packet was blocked due to a rule mismatch on generic inspection level.

A network packet was blocked due to the maximal number of open TCP connections was

A network packet was blocked due to TCP

A network packet was blocked due to an invalid

A network packet was blocked due to the rate

A network packet was blocked due to a rule

A network packet was blocked due to a rule

A network packet was blocked due to a rule

A network packet was blocked due to a rule mismatch within the ICMP protocol.

A network packet was blocked due to a rule

A network packet was blocked due to a rule

A network packet was blocked due to a rule mismatch in the SOME/IP protocol.

A network packet was blocked due to a rule mismatch in the SOME/IP SD protocol.

A network packet was blocked due to a rule mismatch in the DDS-RTPS protocol.

A network packet was blocked due to a rule

A network packet was blocked due to a rule mismatch on generic inspection level.

A network packet was blocked due to the maximal number of open TCP connections was

A network packet was blocked due to TCP

A network packet was blocked due to an invalid

A network packet was blocked due to the rate

A network packet was blocked due to a rule

ICV generation for a FUP message has failed.

ICV verification of a FUP message has failed.

Failed to get freshness value from FvM.

mismatch in the DoIP protocol.

reached.

timeout.

TCP state transition.

limit was reached.

mismatch on data link layer.

A network packet was blocked due to per-stream filtering in the switch.

4

*ID Owner Name Description*

TCP\_TIMEOUT

RATELIMIT

GENERIC\_MISMATCH

TCP\_MAXCONNECTIONS

TCP\_STATETRANSITION

DATALINKLAYER\_MISMATCH

PERSTREAMFILTERING

IPV4\_MISMATCH

IPV6\_MISMATCH

ICMP\_MISMATCH

TCP\_MISMATCH

UDP\_MISMATCH

DDS\_MISMATCH

DOIP\_MISMATCH

TCP\_TIMEOUT

RATELIMIT

GENERIC\_MISMATCH

TCP\_MAXCONNECTIONS

TCP\_STATETRANSITION

DATALINKLAYER\_MISMATCH

5

9 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

GENERATION\_FAILED

VERIFICATION\_FAILED

NOT\_AVAILABLE

SOMEIP\_MISMATCH

SOMEIPSD\_MISMATCH

60 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

61 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

62 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

63 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

64 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

77 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

51 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

52 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

53 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

54 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

55 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

56 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

57 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

58 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

59 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

60 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

61 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

62 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

63 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

64 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

77 AP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_

68 CanTSyn SEV\_TSYN\_CAN\_FRESHNESS\_

66 CanTSyn SEV\_TSYN\_CAN\_ICV\_

67 CanTSyn SEV\_TSYN\_CAN\_ICV\_

83 CP\_SWS\_Fw SEV\_FW\_PACKET\_BLOCKED\_BY\_

Failed to receive correct sequence of SYNC and FUP from the TimeMaster within (CanTSyn

ICV generation for a Sync message has failed.

ICV verification of a received Sync message

ICV generation for a Follow\_Up message failed.

Failed to get freshness value from FvM.

ICV verification of a received Follow\_Up

Failed to get freshness value from FvM.

ICV verification of a received Follow\_Up

Failed to get freshness value from FvM.

Failed to receive correct sequence of SYNC and FUP from the TimeMaster within (EthTSyn

Event triggered when the authentication during the MKA communication has failed (wrong

Event triggered when there is no Cipher Suite

ACL check for a subscribe event group request

SD rejected Offer for a ServiceInstance which is already offered by a different endpoint and

Tester has sent a diagnostic request without meeting the server's security level requirements for that service. NRC 0x33 (securityAccess

A diagnostic request was received while the required authentication to execute this service is not given. NRC 0x34 (authentication

GlobalTimeFollowUpTimeout).

GlobalTimeFollowUpTimeout).

communication has expired.

MKA communication is not enable.

Event triggered when during the MKA communication the port number has changed.

ACL check for a service offer failed.

ACL check for a method request failed.

Failed to receive correct sequence of SYNC and FUP from the TimeMaster within (EthTSyn

ICV generation for a Follow\_Up message failed.

GlobalTimeFollowUpTimeout).

has failed.

message failed.

message failed.

CKN/CAK).

supported.

failed.

TTL still valid.

Denied) was returned.

Required) was returned.

4

*ID Owner Name Description*

SEQUENCE\_ERROR

GENERATION\_FAILED

VERIFICATION\_FAILED

GENERATION\_FAILED

VERIFICATION\_FAILED

NOT\_AVAILABLE

NOT\_AVAILABLE

SEQUENCE\_ERROR

GENERATION\_FAILED

VERIFICATION\_FAILED

NOT\_AVAILABLE

SEQUENCE\_ERROR

79 CP\_SWS\_Mka SEV\_MKA\_TIMEOUT Event triggered when the timeout for the MKA

80 CP\_SWS\_Mka SEV\_MKA\_PORT\_NOT\_ENABLED Event triggered when the indicated port for the

5

10 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

69 CanTSyn SEV\_TSYN\_CAN\_MSG\_

70 FrTSyn SEV\_TSYN\_FR\_ICV\_

71 FrTSyn SEV\_TSYN\_FR\_ICV\_

73 EthTSyn SEV\_TSYN\_ETH\_ICV\_

74 EthTSyn SEV\_TSYN\_ETH\_ICV\_

76 EthTSyn SEV\_TSYN\_ETH\_MSG\_

73 TS SEV\_TSYN\_ETH\_ICV\_

74 TS SEV\_TSYN\_ETH\_ICV\_

76 TS SEV\_TSYN\_ETH\_MSG\_

72 FrTSyn SEV\_TSYN\_FR\_FRESHNESS\_

75 EthTSyn SEV\_TSYN\_ETH\_FRESHNESS\_

75 TS SEV\_TSYN\_ETH\_FRESHNESS\_

78 CP\_SWS\_Mka SEV\_MKA\_AUTHENTICATION\_

81 CP\_SWS\_Mka SEV\_MKA\_CIPHER\_SUITE\_NOT\_

82 CP\_SWS\_Mka SEV\_MKA\_PORT\_NUMBER\_

84 Sd SEV\_SOME\_IP\_ACL\_CHECK\_

85 Sd SEV\_SOME\_IP\_ACL\_CHECK\_

86 Sd SEV\_SOME\_IP\_ACL\_CHECK\_

88 Sd SEV\_SOME\_IP\_SD\_DUPLICATE\_ OFFER

100 Dcm SEV\_UDS\_SECURITY\_ACCESS\_

101 Dcm SEV\_UDS\_AUTHENTICATION\_

NEEDED

NEEDED

FAILURE

SUPPORTED

FAILED\_OFFER

FAILED\_EVENT\_SUBSCRIPTION

FAILED\_METHOD\_REQUEST

CHANGE

Access SID 0x27)

0x27) failed

SID 0x29)

but failed

0x35

failed

Successful unlocked the ECU (via Security

Unlocking of the ECU (via Security Access SID

Succesfully authenticated (via Authentication

Authentication (via Authentication SID 0x29)

Diagnostic data identifier has been written by

requested by SID 0x2E WriteDataByIdentifier,

Data has been written into memory by SID

An upload / download sequence has been requested successfully with SID 0x34 or SID

An upload / download sequence has been requested with SID 0x34 or SID 0x35, but failed

A file transfer sequence has been requested

A file transfer sequence has been requested

The control of a communication has been requested by service SID 0x28 Communication

The control of a communication has been requested by service SID 0x28 Communication

DTC information has been cleared by SID 0x14

by SID 0x14 ClearDiagnosticInformation, but

Control of DTC setting has been requested by service SID 0x85 ControlDTCSetting, but failed.

ECU has been reset by SID 0x11 ECUReset.

The control of a routine has been requested by service SID 0x31 RoutineControl successfully.

The control of a routine has been requested by service SID 0x31 RoutineControl, but failed.

IOControl operation has been requested by service SID 0x2F InputOutputControlBy

The control of a DTC setting has been requested by service SID 0x85 Control

Writting of Data into memory has been requested by SID 0x3D WriteMemoryBy

SID 0x2E WriteDataByIdentifier

0x3D WriteMemoryByAddress

successfully with SID 0x38.

with SID 0x38, but failed

Control successfully.

Control, but failed.

failed.

ClearDiagnosticInformation.

DTCSetting successfully.

ECUReset, but failed.

Identifier successfully.

Address, but failed

4

107 Dcm SEV\_UDS\_WRITE\_DATA\_FAILED Change of Diagnostic data identifier has been

117 Dcm SEV\_UDS\_CLEAR\_DTC\_FAILED Clearing DTC information has been requested

121 Dcm SEV\_UDS\_ECU\_RESET\_FAILED ECU Reset has been requested by SID 0x11

5

11 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

*ID Owner Name Description*

SUCCESSFUL

SUCCESSFUL

SUCCESSFUL

SUCCESSFUL

DOWNLOAD\_SUCCESSFUL

TRANSFER\_SUCCESSFUL

CONTROL\_SUCCESSFUL

SETTING\_SUCCESSFUL

SETTING\_FAILED

SUCCESSFUL

SUCCESSFUL

SUCCESSFUL

DOWNLOAD\_FAILED

TRANSFER\_FAILED

CONTROL\_FAILED

SUCCESSFUL

FAILED

FAILED

102 Dcm SEV\_UDS\_SECURITY\_ACCESS\_

103 Dcm SEV\_UDS\_SECURITY\_ACCESS\_ FAILED

104 Dcm SEV\_UDS\_AUTHENTICATION\_

105 Dcm SEV\_UDS\_AUTHENTICATION\_

108 Dcm SEV\_UDS\_WRITE\_MEMORY\_

109 Dcm SEV\_UDS\_WRITE\_MEMORY\_

110 Dcm SEV\_UDS\_REQUEST\_UP\_

111 Dcm SEV\_UDS\_REQUEST\_UP\_

112 Dcm SEV\_UDS\_REQUEST\_FILE\_

113 Dcm SEV\_UDS\_REQUEST\_FILE\_

114 Dcm SEV\_UDS\_COMMUNICATION\_

115 Dcm SEV\_UDS\_COMMUNICATION\_

116 Dcm SEV\_UDS\_CLEAR\_DTC\_

118 Dcm SEV\_UDS\_CONTROL\_DTC\_

119 Dcm SEV\_UDS\_CONTROL\_DTC\_

122 Dcm SEV\_UDS\_ROUTINE\_CONTROL\_

123 Dcm SEV\_UDS\_ROUTINE\_CONTROL\_ FAILED

124 Dcm SEV\_UDS\_IO\_CONTROL\_

120 Dcm SEV\_UDS\_ECU\_RESET\_

106 Dcm SEV\_UDS\_WRITE\_DATA\_

Identifier, but failed.

Denied) was returned.

Required) was returned.

Access SID 0x27)

0x27) failed

SID 0x29)

but failed

0x35

failed

service SID 0x2F InputOutputControlBy

Tester has sent a diagnostic request without meeting the server's security level requirements for that service. NRC 0x33 (securityAccess

A diagnostic request was received while the required authentication to execute this service is not given. NRC 0x34 (authentication

Successful unlocked the ECU (via Security

Unlocking of the ECU (via Security Access SID

Succesfully authenticated (via Authentication

Authentication (via Authentication SID 0x29)

Diagnostic data identifier has been written by

requested by SID 0x2E WriteDataByIdentifier,

An upload / download sequence has been requested successfully with SID 0x34 or SID

An upload / download sequence has been requested with SID 0x34 or SID 0x35, but failed

A file transfer sequence has been requested

A file transfer sequence has been requested

The control of a communication has been requested by service SID 0x28 Communication

The control of a communication has been requested by service SID 0x28 Communication

DTC information has been cleared by SID 0x14

by SID 0x14 ClearDiagnosticInformation, but

Control of DTC setting has been requested by service SID 0x85 ControlDTCSetting, but failed.

ECU has been reset by SID 0x11 ECUReset.

The control of a routine has been requested by service SID 0x31 RoutineControl successfully.

The control of a DTC setting has been requested by service SID 0x85 Control

SID 0x2E WriteDataByIdentifier

successfully with SID 0x38.

with SID 0x38, but failed

Control successfully.

Control, but failed.

failed.

ClearDiagnosticInformation.

DTCSetting successfully.

ECUReset, but failed.

4

125 Dcm SEV\_UDS\_IO\_CONTROL\_FAILED IOControl operation has been requested by

107 DM SEV\_UDS\_WRITE\_DATA\_FAILED Change of Diagnostic data identifier has been

117 DM SEV\_UDS\_CLEAR\_DTC\_FAILED Clearing DTC information has been requested

121 DM SEV\_UDS\_ECU\_RESET\_FAILED ECU Reset has been requested by SID 0x11

5

12 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

*ID Owner Name Description*

100 DM SEV\_UDS\_SECURITY\_ACCESS\_

101 DM SEV\_UDS\_AUTHENTICATION\_

102 DM SEV\_UDS\_SECURITY\_ACCESS\_

103 DM SEV\_UDS\_SECURITY\_ACCESS\_ FAILED

104 DM SEV\_UDS\_AUTHENTICATION\_

105 DM SEV\_UDS\_AUTHENTICATION\_

106 DM SEV\_UDS\_WRITE\_DATA\_

110 DM SEV\_UDS\_REQUEST\_UP\_

111 DM SEV\_UDS\_REQUEST\_UP\_

112 DM SEV\_UDS\_REQUEST\_FILE\_

113 DM SEV\_UDS\_REQUEST\_FILE\_

114 DM SEV\_UDS\_COMMUNICATION\_

115 DM SEV\_UDS\_COMMUNICATION\_

116 DM SEV\_UDS\_CLEAR\_DTC\_

118 DM SEV\_UDS\_CONTROL\_DTC\_

119 DM SEV\_UDS\_CONTROL\_DTC\_

122 DM SEV\_UDS\_ROUTINE\_CONTROL\_

120 DM SEV\_UDS\_ECU\_RESET\_

NEEDED

NEEDED

SUCCESSFUL

SUCCESSFUL

SUCCESSFUL

DOWNLOAD\_SUCCESSFUL

TRANSFER\_SUCCESSFUL

CONTROL\_SUCCESSFUL

SETTING\_SUCCESSFUL

SETTING\_FAILED

SUCCESSFUL

SUCCESSFUL

DOWNLOAD\_FAILED

TRANSFER\_FAILED

CONTROL\_FAILED

SUCCESSFUL

FAILED

was not successful.

successfully.

checkpoint.

4

93 UCM SEV\_SW\_UPDATE\_FAILED A SW update operation was requested, but it

**Table 4.1: Security Events**

13 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

94 UCM SEV\_SW\_UPDATE\_SUCCESS A SW update operation was executed

*ID Owner Name Description*

CHECKPOINT

123 DM SEV\_UDS\_ROUTINE\_CONTROL\_ FAILED

65 PHM SEV\_ACCESSVIOLATION\_PHM\_

AUTOSAR FO R24-11

The control of a routine has been requested by service SID 0x31 RoutineControl, but failed.

Access violation with respect to reporting of

<span id="page-13-0"></span>**5 Context data specification**

<span id="page-13-1"></span>**5.1 Communication SEvs**

*SEV Name SEV\_TLS\_ERROR*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_TLS\_CONNECTION\_ESTABLISHED*

*Description* A TLS connection was successfully established.

*Context Data Data Type Allowed Values*

*Description* An alert message (warning or fatal) was detected (either received or generated) by TLS.

ReasonForFailure uint8 Alert message as described in the the Alert Protocol in

SourceIpAddress uint8 [16] All IPv6 addresses and IPv4 addresses shall be encoded

DestinationIpAddress uint8 [16] All IPv6 addresses and IPv4 addresses shall be encoded

TLSVersion uint16 Version as defined in RFC5246, RFC8446

TLSVersion uint16 Version as defined in RFC5246, RFC8446

SourceIpAddress uint8 [16] All IPv6 addresses and IPv4 addresses shall be encoded

DestinationIpAddress uint8 [16] All IPv6 addresses and IPv4 addresses shall be encoded

14 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

- RFC5246 for TLS Version 1.2 - RFC8446 for TLS Version 1.3

- 0x0303 for TLS Version 1.2 - 0x0304 for TLS Version 1.3

- 0x0303 for TLS Version 1.2 - 0x0304 for TLS Version 1.3

as specified in RFC 4291 Section 2.5.5.2

as specified in RFC 4291 Section 2.5.5.2

as specified in RFC 4291 Section 2.5.5.2

as specified in RFC 4291 Section 2.5.5.2

<span id="page-13-2"></span>**5.1.1 TLS**

**[SWS\_TcpIp\_00394]**

*ID* 90

*Context Data Version* 1

SourcePort uint16

DestinationPort uint16

**[SWS\_TcpIp\_00395]**

*ID* 91

*Context Data Version* 1

SourcePort uint16

DestinationPort uint16

**[SWS\_TcpIp\_00396]**

user\_canceled(90)

- 0x0303 for TLS Version 1.2 - 0x0304 for TLS Version 1.3

as specified in RFC 4291 Section 2.5.5.2

as specified in RFC 4291 Section 2.5.5.2

*SEV Name SEV\_TLS\_CONNECTION\_CLOSED*

*Description* A TLS connection was closed normally.

*SEV Name SEV\_MKA\_AUTHENTICATION\_FAILURE*

CKN/CAK).

*Context Data Data Type Allowed Values*

*Context Data Data Type Allowed Values*

*Context Data Data Type Allowed Values* ReasonForClosure uint8 close\_notify(0)

TLSVersion uint16 Version as defined in RFC5246, RFC8446

SourceIpAddress uint8 [16] All IPv6 addresses and IPv4 addresses shall be encoded

DestinationIpAddress uint8 [16] All IPv6 addresses and IPv4 addresses shall be encoded

*Description* Event triggered when the authentication during the MKA communication has failed (wrong

*Description* Event triggered when the timeout for the MKA communication has expired.

15 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

*ID* 92

*Context Data Version* 1

SourcePort uint16

DestinationPort uint16

<span id="page-14-0"></span>**5.1.2 MACsec**

**[CP\_SWS\_Mka\_00309]**

*ID* 78

*Context Data Version* 1

**[CP\_SWS\_Mka\_00310]**

*ID* 79

*Context Data Version* 1

**[CP\_SWS\_Mka\_00311]**

PortId uint8 [2] CKN uint8 [32] MACAdressOfPeer uint8 [6]

PortId uint8 [2] CKN uint8 [32] MACAdressOfPeer uint8 [6]

*SEV Name SEV\_MKA\_TIMEOUT*

*SEV Name SEV\_MKA\_PORT\_NOT\_ENABLED*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_MKA\_CIPHER\_SUITE\_NOT\_SUPPORTED*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_MKA\_PORT\_NUMBER\_CHANGE*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_SECOC\_MAC\_VERIFICATION\_FAILED*

*Context Data Data Type Allowed Values*

*Description* MAC verification of a received PDU failed.

*Description* Event triggered when there is no Cipher Suite supported.

*Description* Event triggered when the indicated port for the MKA communication is not enable.

*Description* Event triggered when during the MKA communication the port number has changed.

16 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

*ID* 80

*Context Data Version* 1

**[CP\_SWS\_Mka\_00312]**

*ID* 81

*Context Data Version* 1

**[CP\_SWS\_Mka\_00313]**

*ID* 82

*Context Data Version* 1

<span id="page-15-0"></span>**5.1.3 SecOC**

**[SWS\_SecOC\_92000]**

*ID* 44

*Context Data Version* 1

DataId uint16

PortId uint8 [2] CKN uint8 [32] MACAdressOfPeer uint8 [6]

PortId uint8 [2] CKN uint8 [32] MACAdressOfPeer uint8 [6]

PortId uint8 [2] CKN uint8 [32] MACAdressOfPeer uint8 [6]

<span id="page-16-0"></span>**5.1.4 Firewall**

*ID* 77

*Context Data Version* 1

FirewallRuleId uint16 CompleteEthernetHeader uint8 [30]

*ID* 51

*Context Data Version* 1

FirewallRuleId uint16 CompleteIPv4Header uint8 [24]

*ID* 52

*Context Data Version* 1

FirewallRuleId uint16 CompleteIPv4Header uint8 [40]

*ID* 53

*Context Data Version* 1

FirewallRuleId uint16 CompleteICMPHeader uint8 [8]

**[CP\_SWS\_Fw\_60001, AP\_SWS\_Fw\_60001]**

**[CP\_SWS\_Fw\_60020, AP\_SWS\_Fw\_60020]**

**[CP\_SWS\_Fw\_60021, AP\_SWS\_Fw\_60021]**

**[CP\_SWS\_Fw\_60022, AP\_SWS\_Fw\_60022]**

**[CP\_SWS\_Fw\_60023, AP\_SWS\_Fw\_60023]**

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_DATALINKLAYER\_MISMATCH*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_IPV4\_MISMATCH*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_IPV6\_MISMATCH*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_ICMP\_MISMATCH*

*Context Data Data Type Allowed Values*

*Description* A network packet was blocked due to a rule mismatch on IPv4 layer.

*Description* A network packet was blocked due to a rule mismatch on IPv6 layer.

*Description* A network packet was blocked due to a rule mismatch within the ICMP protocol.

17 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

*Description* A network packet was blocked due to a rule mismatch on data link layer.

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_TCP\_MISMATCH*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_UDP\_MISMATCH*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_SOMEIP\_MISMATCH*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_SOMEIPSD\_MISMATCH*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_DDS\_MISMATCH*

*Context Data Data Type Allowed Values*

*Description* A network packet was blocked due to a rule mismatch in the SOME/IP protocol.

*Description* A network packet was blocked due to a rule mismatch in the SOME/IP SD protocol.

*Description* A network packet was blocked due to a rule mismatch in the DDS-RTPS protocol.

18 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

**[CP\_SWS\_Fw\_60024, AP\_SWS\_Fw\_60024]**

**[CP\_SWS\_Fw\_60025, AP\_SWS\_Fw\_60025]**

**[CP\_SWS\_Fw\_60026, AP\_SWS\_Fw\_60026]**

**[CP\_SWS\_Fw\_60027, AP\_SWS\_Fw\_60027]**

*Description* A network packet was blocked due to a rule mismatch on TCP layer.

*Description* A network packet was blocked due to a rule mismatch on UDP layer.

*ID* 54

*Context Data Version* 1

FirewallRuleId uint16 CompleteTCPHeader uint8 [24]

*ID* 55

*Context Data Version* 1

FirewallRuleId uint16 CompleteUDPHeader uint8 [8]

*ID* 56

*Context Data Version* 1

FirewallRuleId uint16 CompleteSOMEIPHeader uint8 [16]

*ID* 57

*Context Data Version* 1

FirewallRuleId uint16 CompleteSOMEIPSDHeader uint8 [20]

*ID* 58

*Context Data Version* 1

FirewallRuleId uint16 CompleteDDSHeader uint8 [48]

**[CP\_SWS\_Fw\_60028, AP\_SWS\_Fw\_60028]**

**[CP\_SWS\_Fw\_60029, AP\_SWS\_Fw\_60029]**

**[CP\_SWS\_Fw\_60002, AP\_SWS\_Fw\_60002]**

**[CP\_SWS\_Fw\_60030, AP\_SWS\_Fw\_60030]**

**[CP\_SWS\_Fw\_60031, AP\_SWS\_Fw\_60031]**

reached.

*Context Data Data Type Allowed Values*

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_TCP\_TIMEOUT*

*Description* A network packet was blocked due to TCP timeout.

*Context Data Data Type Allowed Values*

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_TCP\_STATETRANSITION*

*Description* A network packet was blocked due to an invalid TCP state transition.

5

19 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

*ID* 59

*Context Data Version* 1

FirewallRuleId uint16 CompleteDOIPHeader uint8 [4]

*ID* 60

*Context Data Version* 1

FirewallRuleId uint16

*ID* 61

*Context Data Version* 1

FirewallRuleId uint16 CompleteTCPHeader uint8 [24]

*ID* 62

*Context Data Version* 1

FirewallRuleId uint16 CompleteTCPHeader uint8 [24]

*ID* 63

*Context Data Version* 1

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_DOIP\_MISMATCH*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_GENERIC\_MISMATCH*

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_TCP\_MAXCONNECTIONS*

*Context Data Data Type Allowed Values*

*Description* A network packet was blocked due to a rule mismatch in the DoIP protocol.

*Description* A network packet was blocked due to a rule mismatch on generic inspection level.

*Description* A network packet was blocked due to the maximal number of open TCP connections was

4

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_TCP\_STATETRANSITION*

*Description* A network packet was blocked due to the rate limit was reached.

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_BY\_PERSTREAMFILTERING*

*Description* A network packet was blocked due to per-stream filtering in the switch.

*Description* A transmission related error was detected. Depending on the context data this could

20 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

CAN\_ERROR\_BIT\_MONITORING0 (0x02)

CAN\_ERROR\_CHECK\_ACK\_FAILED (0x04) CAN\_ERROR\_ACK\_DELIMITER (0x05) CAN\_ERROR\_ARBITRATION\_LOST (0x06) CAN\_ERROR\_OVERLOAD (0x07)

CAN\_ERROR\_BIT (0x03)

CanError uint8 CAN\_ERROR\_BIT\_MONITORING1 (0x01)

indicate suspicious CAN activity.

*Context Data Data Type Allowed Values*

*SEV Name SEV\_FW\_PACKET\_BLOCKED\_RATELIMIT*

*Context Data Data Type Allowed Values*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_CAN\_TX\_ERROR\_DETECTED*

*Context Data Data Type Allowed Values*

**[CP\_SWS\_Fw\_60003, AP\_SWS\_Fw\_60003]**

FirewallRuleId uint16

*ID* 64

*Context Data Version* 1

**[CP\_SWS\_Fw\_60032]**

*ID* 83

*Context Data Version* 1

<span id="page-19-0"></span>**5.1.5 CAN**

**[SWS\_CANIF\_92000]**

*ID* 19

*Context Data Version* 1

**[SWS\_CANIF\_92001]**

ControllerId uint8

BucketId uint8 CountValue uint32

FirewallRuleId uint16 MAC\_Address uint8 [6]

CAN\_ERROR\_CHECK\_STUFFING\_FAILED (0x09) CAN\_ERROR\_CHECK\_CRC\_FAILED (0x0A)

TxErrorCounter > 127 AND RxErrorCounter < 127 (0x01) RxErrorCounter > 127 AND TxErrorCounter < 127 (0x02)

CAN\_ERROR\_BUS\_LOOK (0x0B)

*SEV Name SEV\_CAN\_RX\_ERROR\_DETECTED*

*SEV Name SEV\_CAN\_ERRORSTATE\_PASSIVE*

*SEV Name SEV\_CAN\_ERRORSTATE\_BUSOFF*

*Description* The CAN controller transitioned to state busoff.

*Context Data Data Type Allowed Values*

*SEV Name SEV\_COM\_RX\_SIGNAL\_VALUE\_UNEXPECTED*

*Context Data Data Type Allowed Values*

*Description* Signal or group signal is received with unexpected value.

*Description* The CAN controller transitioned to state passive.

*Context Data Data Type Allowed Values*

suspicious CAN activity.

*Context Data Data Type Allowed Values*

*Description* A reception related error was detected. Depending on the context data this could indicate

ErrorCounterThreshold uint8 TxErrorCounter > 127 AND RxErrorCounter > 127 (0x00)

21 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

CanError uint8 CAN\_ERROR\_CHECK\_FORM\_FAILED (0x08)

*ID* 20

*Context Data Version* 1

**[SWS\_CANIF\_92002]**

*ID* 21

*Context Data Version* 1

**[SWS\_CANIF\_92003]**

*ID* 22

*Context Data Version* 1

**[SWS\_Com\_00903]**

*ID* 89

*Context Data Version* 1

ComHandleId uint16

ControllerId uint8

<span id="page-20-0"></span>**5.1.6 Signal-based communication**

ControllerId uint8

ControllerId uint8

<span id="page-21-0"></span>**5.1.7 Time Synchronization**

*SEV Name SEV\_TSYN\_CAN\_ICV\_GENERATION\_FAILED*

*Description* ICV generation for a FUP message has failed.

*Context Data Data Type Allowed Values*

*SEV Name SEV\_TSYN\_CAN\_ICV\_VERIFICATION\_FAILED*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_TSYN\_CAN\_FRESHNESS\_NOT\_AVAILABLE*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_TSYN\_CAN\_MSG\_SEQUENCE\_ERROR*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_TSYN\_ETH\_ICV\_GENERATION\_FAILED*

*Description* ICV generation for a Follow\_Up message failed.

*Context Data Data Type Allowed Values*

GlobalTimeFollowUpTimeout).

*Description* Failed to receive correct sequence of SYNC and FUP from the TimeMaster within (CanTSyn

22 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

*Description* Failed to get freshness value from FvM.

*Description* ICV verification of a FUP message has failed.

**[SWS\_CanTSyn\_92000]**

*ID* 66

*Context Data Version* 1

**[SWS\_CanTSyn\_92001]**

*ID* 67

*Context Data Version* 1

**[SWS\_CanTSyn\_92002]**

*ID* 68

*Context Data Version* 1

**[SWS\_CanTSyn\_92003]**

*ID* 69

*Context Data Version* 1

GlobalTimeDomainId uint8

*ID* 73

*Context Data Version* 1

GlobalTimeDomainId uint8

**[SWS\_EthTSyn\_92000, SWS\_TS\_14214]**

GlobalTimeDomainId uint8

GlobalTimeDomainId uint8

GlobalTimeDomainId uint8

**[SWS\_EthTSyn\_92001, SWS\_TS\_14215]**

**[SWS\_EthTSyn\_92002, SWS\_TS\_14216]**

**[SWS\_EthTSyn\_92003, SWS\_TS\_14217]**

*ID* 74

*Context Data Version* 1

GlobalTimeDomainId uint8

*ID* 75

*Context Data Version* 1

GlobalTimeDomainId uint8

*ID* 76

*Context Data Version* 1

**[SWS\_FrTSyn\_92000]**

*ID* 70

*Context Data Version* 1

**[SWS\_FrTSyn\_92001]**

*ID* 71

*Context Data Version* 1

**[SWS\_FrTSyn\_92002]**

GlobalTimeDomainId uint8

GlobalTimeDomainId uint8

GlobalTimeDomainId uint8

*SEV Name SEV\_TSYN\_ETH\_ICV\_VERIFICATION\_FAILED*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_TSYN\_ETH\_FRESHNESS\_NOT\_AVAILABLE*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_TSYN\_ETH\_MSG\_SEQUENCE\_ERROR*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_TSYN\_FR\_ICV\_GENERATION\_FAILED*

*Description* ICV generation for a Sync message has failed.

*Context Data Data Type Allowed Values*

*SEV Name SEV\_TSYN\_FR\_ICV\_VERIFICATION\_FAILED*

*Context Data Data Type Allowed Values*

*Description* ICV verification of a received Sync message has failed.

GlobalTimeFollowUpTimeout).

*Description* Failed to receive correct sequence of SYNC and FUP from the TimeMaster within (EthTSyn

23 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

*Description* Failed to get freshness value from FvM.

*Description* ICV verification of a received Follow\_Up message failed.

Operation succeeded

Operation succeeded

Operation succeeded

5

24 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

*SEV Name SEV\_TSYN\_FR\_FRESHNESS\_NOT\_AVAILABLE*

*Context Data Data Type Allowed Values*

*Description* Failed to get freshness value from FvM.

*SEV Name SEV\_CERT\_ROOT\_INST\_REQ*

*Description* Attempt to install a root certificate.

certificateIssuerName uint8 [32, encoding UTF-8]

*SEV Name SEV\_CERT\_ROOT\_UPD\_REQ*

certificateIssuerName uint8 [32, encoding UTF-8]

*Description* Attempt to update an existing root certificate.

*SEV Name SEV\_CERT\_INTERMEDIATE\_INST\_REQ*

*Description* Attempt to install an intermediate certificate.

*Context Data Data Type Allowed Values* Result uint8 Operation failed

*Context Data Data Type Allowed Values* Result uint8 Operation failed

*Context Data Data Type Allowed Values* Result uint8 Operation failed

*ID* 72

*Context Data Version* 1

GlobalTimeDomainId uint8

<span id="page-23-0"></span>**5.2 Cryptography SEvs**

<span id="page-23-1"></span>**5.2.1 Certificates**

**[SWS\_KeyM\_00303]**

*ID* 1

*Context Data Version* 1

**[SWS\_KeyM\_00304]**

*ID* 2

*Context Data Version* 1

**[SWS\_KeyM\_00305]**

*ID* 3

*Context Data Version* 1

HashedID8ofCertificate uint8 [8]

HashedID8ofCertificate uint8 [8]

4

Operation succeeded

KEYM\_E\_BUSY (0x01)

KEYM\_E\_PARAMETER\_MISMATCH (0x05) KEYM\_E\_KEY\_CERT\_EMPTY (0x0A)

KEYM\_E\_CERT\_INVALID\_CHAIN\_OF\_TRUST (0x0B)

*SEV Name SEV\_CERT\_INTERMEDIATE\_INST\_REQ*

*SEV Name SEV\_CERT\_INTERMEDIATE\_UPD\_REQ*

*Description* Attempt to update an intermediate certificate.

*Context Data Data Type Allowed Values* Result uint8 Operation failed

*Context Data Data Type Allowed Values* Result uint8 E\_NOT\_OK (0x00)

*Description* A request to verify a certificate against a certificate chain was not successful.

*Description* Tester has sent a diagnostic request without meeting the server's security level requirements for that service. NRC 0x33 (securityAccessDenied) was returned.

5

25 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

certificateIssuerName uint8 [32, encoding UTF-8]

certificateIssuerName uint8 [32, encoding UTF-8]

*SEV Name SEV\_CERT\_VERIF\_FAILED*

certificateIssuerName uint8 [32, encoding UTF-8]

**[SWS\_Dcm\_01703, SWS\_DM\_02016]**

*SEV Name SEV\_UDS\_SECURITY\_ACCESS\_NEEDED*

*Context Data Data Type Allowed Values*

HashedID8ofCertificate uint8 [8]

**[SWS\_KeyM\_00306]**

*ID* 4

*Context Data Version* 1

**[SWS\_KeyM\_00307]**

*ID* 5

*Context Data Version* 1

HashedID8ofCertificate uint8 [8]

<span id="page-24-0"></span>**5.3 Diagnostic SEvs**

*ID* 100

*Context Data Version* 1

SID uint8

<span id="page-24-1"></span>**5.3.1 UDS**

HashedID8ofCertificate uint8 [8]

4

Subfunction uint8 255: is filled in case the service is without Subfunction DataIdentifier uint16 65535: is filled in case the service is without DID RoutineIdentifier uint16 65535: is filled in case the service is without RID

*Description* A diagnostic request was received while the required authentication to execute this service is not given. NRC 0x34 (authenticationRequired) was returned.

Subfunction uint8 255: is filled in case the service is without Subfunction DataIdentifier uint16 65535: is filled in case the service is without DID RoutineIdentifier uint16 65535: is filled in case the service is without RID

*SEV Name SEV\_UDS\_SECURITY\_ACCESS\_NEEDED*

*SEV Name SEV\_UDS\_AUTHENTICATION\_NEEDED*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_UDS\_SECURITY\_ACCESS\_SUCCESSFUL*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_UDS\_SECURITY\_ACCESS\_FAILED*

*Context Data Data Type Allowed Values*

*Description* Successful unlocked the ECU (via Security Access SID 0x27)

*Description* Unlocking of the ECU (via Security Access SID 0x27) failed

26 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

ClientSourceAddress uint16

*ID* 101

*Context Data Version* 1

SID uint8

ClientSourceAddress uint16

*ID* 102

*Context Data Version* 1

Subfunction uint8 ClientSourceAddress uint16

*ID* 103

*Context Data Version* 1

Subfunction uint8 ClientSourceAddress uint16 NegativeResponseCode uint8

**[SWS\_Dcm\_01707, SWS\_DM\_02020]**

**[SWS\_Dcm\_01709, SWS\_DM\_02022]**

**[SWS\_Dcm\_01711, SWS\_DM\_02024]**

**[SWS\_Dcm\_01705, SWS\_DM\_02018]**

*SEV Name SEV\_UDS\_AUTHENTICATION\_SUCCESSFUL*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_UDS\_AUTHENTICATION\_FAILED*

*Description* Authentication (via Authentication SID 0x29) failed

*Context Data Data Type Allowed Values*

*SEV Name SEV\_UDS\_WRITE\_DATA\_SUCCESSFUL*

*Context Data Data Type Allowed Values*

*Description* Diagnostic data identifier has been written by SID 0x2E WriteDataByIdentifier

*Description* Change of Diagnostic data identifier has been requested by SID 0x2E WriteDataByIdentifier,

27 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

*Description* Succesfully authenticated (via Authentication SID 0x29)

*ID* 104

*Context Data Version* 1

Subfunction uint8 ClientSourceAddress uint16

*ID* 105

*Context Data Version* 1

Subfunction uint8 ClientSourceAddress uint16 NegativeResponseCode uint8

*ID* 106

*Context Data Version* 1

DID uint16 ClientSourceAddress uint16

*ID* 107

*Context Data Version* 1

DID uint16 ClientSourceAddress uint16 NegativeResponseCode uint8

**[SWS\_Dcm\_01713, SWS\_DM\_02026]**

**[SWS\_Dcm\_01715, SWS\_DM\_02028]**

**[SWS\_Dcm\_01717, SWS\_DM\_02030]**

**[SWS\_Dcm\_01719, SWS\_DM\_02032]**

*SEV Name SEV\_UDS\_WRITE\_DATA\_FAILED*

but failed

*Context Data Data Type Allowed Values*

*SEV Name SEV\_UDS\_REQUEST\_UP\_DOWNLOAD\_SUCCESSFUL*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_UDS\_REQUEST\_UP\_DOWNLOAD\_FAILED*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_UDS\_REQUEST\_FILE\_TRANSFER\_SUCCESSFUL*

*Context Data Data Type Allowed Values* ModeOfOperation uint8 AddFile (0x01)

*SEV Name SEV\_UDS\_REQUEST\_FILE\_TRANSFER\_FAILED*

*Context Data Data Type Allowed Values*

*Description* A file transfer sequence has been requested with SID 0x38, but failed

*Description* A file transfer sequence has been requested successfully with SID 0x38.

FilePathAndName uint8 [50] Each byte of this parameter is encoded in ASCII format.

5

28 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

DeleteFile (0x02) ReplaceFile (0x03) ReadFile (0x04) ReadDir (0x05) ResumeFile (0x06)

*Description* An upload / download sequence has been requested successfully with SID 0x34 or SID 0x35

*Description* An upload / download sequence has been requested with SID 0x34 or SID 0x35, but failed

*ID* 110

*Context Data Version* 1

SID uint8 MemoryAddress uint32 MemorySize uint32 ClientSourceAddress uint16

*ID* 111

*Context Data Version* 1

SID uint8 MemoryAddress uint32 MemorySize uint32 ClientSourceAddress uint16 NegativeResponseCode uint8

*ID* 112

*Context Data Version* 1

ClientSourceAddress uint16

*ID* 113

*Context Data Version* 1

**[SWS\_Dcm\_01725, SWS\_DM\_02038]**

**[SWS\_Dcm\_01721, SWS\_DM\_02034]**

**[SWS\_Dcm\_01723, SWS\_DM\_02036]**

4

FilePathAndName uint8 [50] Each byte of this parameter is encoded in ASCII format.

*Description* The control of a communication has been requested by service SID 0x28 Communication

*Description* The control of a communication has been requested by service SID 0x28 Communication

*Description* DTC information has been cleared by SID 0x14 ClearDiagnosticInformation.

GroupOfDTC uint8 [3] given in the format: HighByte, MiddleByte, LowByte

29 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

0x01XX: XX is the address of the UserDefinedMemory

DeleteFile (0x02) ReplaceFile (0x03) ReadFile (0x04) ReadDir (0x05) ResumeFile (0x06)

*SEV Name SEV\_UDS\_REQUEST\_FILE\_TRANSFER\_FAILED* ModeOfOperation uint8 AddFile (0x01)

*SEV Name SEV\_UDS\_COMMUNICATION\_CONTROL\_SUCCESSFUL*

Control successfully.

*Context Data Data Type Allowed Values*

*SEV Name SEV\_UDS\_COMMUNICATION\_CONTROL\_FAILED*

Control, but failed.

*Context Data Data Type Allowed Values*

*SEV Name SEV\_UDS\_CLEAR\_DTC\_SUCCESSFUL*

*Context Data Data Type Allowed Values*

MemorySelection uint16 0x0001: PrimaryMemory

ClientSourceAddress uint16 NegativeResponseCode uint8

*ID* 114

*Context Data Version* 1

Subfunction uint8 ClientSourceAddress uint16

*ID* 115

*Context Data Version* 1

Subfunction uint8 ClientSourceAddress uint16 NegativeResponseCode uint8

*ID* 116

*Context Data Version* 1

ClientSourceAddress uint16

**[SWS\_Dcm\_01727, SWS\_DM\_02040]**

**[SWS\_Dcm\_01729, SWS\_DM\_02042]**

**[SWS\_Dcm\_01731, SWS\_DM\_02044]**

**[SWS\_Dcm\_01733, SWS\_DM\_02046]**

0x01XX: XX is the address of the UserDefinedMemory

*SEV Name SEV\_UDS\_CLEAR\_DTC\_FAILED*

failed.

*Context Data Data Type Allowed Values*

MemorySelection uint16 0x0001: PrimaryMemory

*SEV Name SEV\_UDS\_CONTROL\_DTC\_SETTING\_SUCCESSFUL*

successfully.

*Context Data Data Type Allowed Values*

*SEV Name SEV\_UDS\_CONTROL\_DTC\_SETTING\_FAILED*

*Context Data Data Type Allowed Values*

failed.

*SEV Name SEV\_UDS\_ECU\_RESET\_SUCCESSFUL*

*Description* ECU has been reset by SID 0x11 ECUReset.

*Context Data Data Type Allowed Values*

*Description* Clearing DTC information has been requested by SID 0x14 ClearDiagnosticInformation, but

GroupOfDTC uint8 [3] given in the format: HighByte, MiddleByte, LowByte

*Description* The control of a DTC setting has been requested by service SID 0x85 ControlDTCSetting

*Description* Control of DTC setting has been requested by service SID 0x85 ControlDTCSetting, but

30 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

*ID* 117

*Context Data Version* 1

ClientSourceAddress uint16 NegativeResponseCode uint8

*ID* 118

*Context Data Version* 1

Subfunction uint8 ClientSourceAddress uint16

*ID* 119

*Context Data Version* 1

Subfunction uint8 ClientSourceAddress uint16 NegativeResponseCode uint8

*ID* 120

*Context Data Version* 1

Subfunction uint8 ClientSourceAddress uint16

**[SWS\_Dcm\_01735, SWS\_DM\_02048]**

**[SWS\_Dcm\_01737, SWS\_DM\_02050]**

**[SWS\_Dcm\_01739, SWS\_DM\_02052]**

**[SWS\_Dcm\_01741, SWS\_DM\_02054]**

*SEV Name SEV\_UDS\_ECU\_RESET\_FAILED*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_UDS\_ROUTINE\_CONTROL\_SUCCESSFUL*

successfully.

*SEV Name SEV\_UDS\_ROUTINE\_CONTROL\_FAILED*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_UDS\_IO\_CONTROL\_SUCCESSFUL*

Identifier successfully.

*Context Data Data Type Allowed Values*

*Context Data Data Type Allowed Values*

*Description* ECU Reset has been requested by SID 0x11 ECUReset, but failed.

*Description* The control of a routine has been requested by service SID 0x31 RoutineControl

*Description* The control of a routine has been requested by service SID 0x31 RoutineControl, but failed.

*Description* IOControl operation has been requested by service SID 0x2F InputOutputControlBy

31 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

*ID* 121

*Context Data Version* 1

Subfunction uint8 ClientSourceAddress uint16 NegativeResponseCode uint8

*ID* 122

*Context Data Version* 1

RID uint16 Subfunction uint8 ClientSourceAddress uint16

*ID* 123

*Context Data Version* 1

**[SWS\_Dcm\_01747]**

*ID* 124

*Context Data Version* 1

**[SWS\_Dcm\_01749]**

DID uint16 inputOutputControlParameter uint8 ClientSourceAddress uint16

RID uint16 Subfunction uint8 ClientSourceAddress uint16 NegativeResponseCode uint8

**[SWS\_Dcm\_01743, SWS\_DM\_02056]**

**[SWS\_Dcm\_01745, SWS\_DM\_02058]**

*SEV Name SEV\_UDS\_IO\_CONTROL\_FAILED*

Identifier, but failed.

*Context Data Data Type Allowed Values*

*SEV Name SEV\_UDS\_WRITE\_MEMORY\_SUCCESSFUL*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_UDS\_WRITE\_MEMORY\_FAILED*

failed

*Context Data Data Type Allowed Values*

*Description* A SW update operation was requested, but it was not successful.

*Context Data Data Type Allowed Values*

*Description* Data has been written into memory by SID 0x3D WriteMemoryByAddress

*Description* Writting of Data into memory has been requested by SID 0x3D WriteMemoryByAddress, but

5

32 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

*Description* IOControl operation has been requested by service SID 0x2F InputOutputControlBy

*ID* 125

*Context Data Version* 1

**[SWS\_Dcm\_01751]**

**[SWS\_Dcm\_01753]**

*ID* 108

*Context Data Version* 1

MemoryAddress uint32 MemorySize uint32 ClientSourceAddress uint16

*ID* 109

*Context Data Version* 1

MemoryAddress uint32 MemorySize uint32 ClientSourceAddress uint16 NegativeResponseCode uint8

<span id="page-31-0"></span>**5.4 SW Update SEvs**

*ID* 93

*Context Data Version* 1

Action uint8

*SEV Name SEV\_SW\_UPDATE\_FAILED*

**[SWS\_UCM\_00404]**

DID uint16 inputOutputControlParameter uint8 ClientSourceAddress uint16 NegativeResponseCode uint8

4

33 of 33 Document ID 1122: AUTOSAR\_FO\_TR\_SecurityEventsSpecification

*SEV Name SEV\_SW\_UPDATE\_FAILED*

SwName uint16 [128, encoding UTF-8] ReceivedSwVersion uint16 [32, encoding UTF-8]

*SEV Name SEV\_SW\_UPDATE\_SUCCESS*

SwName uint16 [128, encoding UTF-8] ReceivedSwVersion uint16 [32, encoding UTF-8]

*Description* A SW update operation was executed successfully.

*Context Data Data Type Allowed Values*

ErrorCode uint8 Resolution uint8

**[SWS\_UCM\_00405]**

*ID* 94

*Context Data Version* 1

Action uint8