List of Basic Software

Modules

Classic Platform

• Added Bus Mirroring • Added Key Manager • Removed LinNm

DLT rework

communication

• Corrected prefix for Crypto Driver

• Corrected DLT layer assignment after

• Deprecated Debugging module removed • Added SOME/IP-Transport Protocol • Introduced modules for Vehicle-2-X

• Introduced modules for new Crypto stack

• Adopted name for "DefaultErrorTracer"

• Added Secure Onboard Communication • Added Global Time Synch Modules

Document ID 150:

AUTOSAR\_TR\_BSWModuleList

• Added COMBased-Transformer

• Added SOME/IP-Transformer • Added Ethernet Switch Driver

• Added E2E-Transformer

• Added Large Data COM

AUTOSAR AUTOSAR

150

Final

4.4.0

**Document Change History**

**Date Revision Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

1 - AUTOSAR confidential -

2018-10-31 4.4.0 AUTOSAR

**Document Title**

**Document Responsibility Document Identification No**

**Part of AUTOSAR Standard Part of Standard Release**

**Document Owner**

**Document Status**

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

• Corrected prefix for module "Dlt" and

• Layer assignment of module "Flash EEPROM Emulation" (Fee) corrected • List of abbreviations removed (please refer to AUTOSAR\_TR\_Glossary instead) • Added J1939Dcm, J1939Nm, J1939Rm • Added new Output Compare Unit Driver

• Added new Eth. Modules "TcpIp", "Sd",

• Changed "FlexRay Transport Layer" into

• Layer assignment of module "Flash Test"

• Added FlexRay AUTOSAR Transport

• Abbreviations list completely redone • Added comment about the OS prefix • Added second specification document to

"Diagnostic Log and Trace" or "Ethernet

• The BSW Scheduler Module (SchM)

• Removed Cluster and Cluster Variants

Document ID 150:

AUTOSAR\_TR\_BSWModuleList

• Added new Timer Services "Tm"

• Added MemMap as special file

"FlexRay ISO Transport Layer"

• Added page "Special Files"

• Beautification of file names

became part of the RTE

Legal Disclaimer revised

• Simplified the Module List • Added new list for libraries • Legal disclaimer revised

Correction of LinNM classification

• Added new R4.0 modules like

• Prepared new HW-Test

Interface/Manager

(FlsTst) corrected

the EcuM entry

Driver"

"CorTst"

"Ocu"

"DoIP"

Layer

**Date Revision Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

2 - AUTOSAR confidential -

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2011-04-15 4.0.2 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2009-02-04 3.0.4 AUTOSAR

2008-06-09 3.0.3 AUTOSAR

Document ID 150:

AUTOSAR\_TR\_BSWModuleList

• FlexRay, CAN and LIN State manager

• Complex Device Driver module ID set to

• Release assignment column updated for

• ICC2 cluster overview and cluster variant

• Autosar Service column updated for

• Add modules: Generic NM and Lin

• Change name: Generic NM to CAN

short name Camelcase adjusted

• ICC2 clustering updated

255

R3.0 release

consistency

Generic NM • Add columns

Transceiver Driver

• Mapping to other releases

• Legal disclaimer revised • "Advice for users" revised

added

**Date Revision Changed by Change Description**

Administration

Administration

2006-05-16 2.0.1 AUTOSAR Initial release

3 - AUTOSAR confidential -

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

Document ID 150:

AUTOSAR\_TR\_BSWModuleList

**Disclaimer**

writing from the publisher.

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual

companies that have contributed to it shall not be liable for any use of the work.

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

property rights. The commercial exploitation of the material contained in this

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

4 - AUTOSAR confidential -

**Layer**

Services

Drivers

Services

Services

Services

Services

Services

Drivers

Abstraction

Communication Services

Services

Services

Services

AUTOSAR\_TR\_BSWModuleList

Document ID 150:

HW Abstraction

HW Abstraction

**Specification document AUTOSAR SW** 

255 not applicable Complex Drivers

**List of Basic Software Modules** 

**Module abbreviation (API service prefix)**

no prefix (AUTOSAR interface)

5 - AUTOSAR confidential -

**Module ID (uint16)**

ADC Driver Adc 123 AUTOSAR\_SWS\_ADCDriver.pdf I/O Drivers

BSW Mode Manager BswM 042 AUTOSAR\_SWS\_BSWModeManager.pdf System Services

BSW Scheduler Module SchM 130 "since Rel. 4.0 part of RTE" System Services Bus Mirroring Mirror 048 AUTOSAR\_SWS\_ BusMirroring.pdf Communication

CAN Driver Can 080 AUTOSAR\_SWS\_CANDriver.pdf Communication

CAN Interface CanIf 060 AUTOSAR\_SWS\_CANInterface.pdf Communication

CAN Network Management CanNm 031 AUTOSAR\_SWS\_CANNetworkManagement.pdf Communication

CAN State Manager CanSM 140 AUTOSAR\_SWS\_CANStateManager.pdf Communication

CAN Tranceiver Driver CanTrcv 070 AUTOSAR\_SWS\_CANTransceiverDriver.pdf Communication

CAN Transport Layer CanTp 035 AUTOSAR\_SWS\_CANTransportLayer.pdf Communication

COM Com 050 AUTOSAR\_SWS\_COM.pdf Communication

COM Based Transformer ComXf 175 AUTOSAR\_SWS\_COMBasedTransformer.pdf Communication

COM Manager ComM 012 AUTOSAR\_SWS\_COMManager.pdf System Services

Core Test CorTst 103 AUTOSAR\_SWS\_CoreTest.pdf Microcontroller

Crypto Driver Crypto 114 AUTOSAR\_SWS\_CryptoDriver.pdf Crypto Drivers

Crypto Service Manager Csm 110 AUTOSAR\_SWS\_CryptoServiceManager.pdf Crypto Services

Default Error Tracer Det 015 AUTOSAR\_SWS\_DefaultErrorTracer.pdf System Services

er.pdf

Diagnostic Event Manager Dem 054 AUTOSAR\_SWS\_DiagnosticEventManager.pdf System Services Diagnostic Log and Trace Dlt 055 AUTOSAR\_SWS\_DiagnosticLogAndTrace.pdf Communication

Diagnostic over IP DoIP 173 AUTOSAR\_SWS\_DiagnosticOverIP.pdf Communication

E2E Transformer E2EXf 176 AUTOSAR\_SWS\_E2ETransformer.pdf Communication

ECU State Manager EcuM 010 AUTOSAR\_SWS\_ECUStateManager.pdf System Services

DIO Driver Dio 120 AUTOSAR\_SWS\_DIODriver.pdf I/O Drivers

Manager Dcm 053 AUTOSAR\_SWS\_DiagnosticCommunicationManag

Crypto Interface CryIf 112 AUTOSAR\_SWS\_CryptoInterface.pdf Crypto HW

**Module short name**

Complex Drivers

Diagnostic Communication

**Layer**

Abstraction

Drivers

Services

HW Abstraction

HW Abstraction

HW Abstraction

Abstraction

Services

Drivers

Services

Services

Services

Drivers

Abstraction

Services

Services

Drivers

AUTOSAR\_TR\_BSWModuleList

HW Abstraction

Document ID 150:

HW Abstraction

HW Abstraction

**Specification document AUTOSAR SW** 

**List of Basic Software Modules** 

**Module abbreviation (API service prefix)**

**Module ID (uint16)**

EEPROM Abstraction Ea 040 AUTOSAR\_SWS\_EEPROMAbstraction.pdf Memory HW

EEPROM Driver Eep 090 AUTOSAR\_SWS\_EEPROMDriver.pdf Memory Drivers Ethernet Driver Eth 088 AUTOSAR\_SWS\_EthernetDriver.pdf Communication

Ethernet Interface EthIf 065 AUTOSAR\_SWS\_EthernetInterface.pdf Communication

Ethernet State Manager EthSM 143 AUTOSAR\_SWS\_EthernetStateManager.pdf Communication

Ethernet Switch Driver EthSwt 089 AUTOSAR\_SWS\_EthernetSwitchDriver.pdf Communication

Ethernet Transceiver Driver EthTrcv 073 AUTOSAR\_SWS\_EthernetTransceiverDriver.pdf Communication

Flash Driver Fls 092 AUTOSAR\_SWS\_FlashDriver.pdf Memory Drivers

Flash Test FlsTst 104 AUTOSAR\_SWS\_FlashTest.pdf Memory Drivers

Layer FrArTp 038 AUTOSAR\_SWS\_FlexRayARTransportLayer.pdf Communication

FlexRay Driver Fr 081 AUTOSAR\_SWS\_FlexRayDriver.pdf Communication

FlexRay Interface FrIf 061 AUTOSAR\_SWS\_FlexRayInterface.pdf Communication

FlexRay ISO Transport Layer FrTp 036 AUTOSAR\_SWS\_FlexRayISOTransportLayer.pdf Communication

FlexRay Network Management FrNm 032 AUTOSAR\_SWS\_FlexRayNetworkManagement.pdf Communication

FlexRay State Manager FrSM 142 AUTOSAR\_SWS\_FlexRayStateManager.pdf Communication

FlexRay Tranceiver Driver FrTrcv 071 AUTOSAR\_SWS\_FlexRayTransceiverDriver.pdf Communication

Function Inhibition Manager FiM 011 AUTOSAR\_SWS\_FunctionInhibitionManager.pdf System Services GPT Driver Gpt 100 AUTOSAR\_SWS\_GPTDriver.pdf Microcontroller

IPDU Multiplexer IpduM 052 AUTOSAR\_SWS\_IPDUMultiplexer.pdf Communication

Key Manager KeyM 109 AUTOSAR\_SWS\_KeyManager.pdf Crypto Services Large Data COM LdCom 049 AUTOSAR\_SWS\_LargeDataCOM.pdf Communication

LIN Driver Lin 082 AUTOSAR\_SWS\_LINDriver.pdf Communication

LIN Interface LinIf 062 AUTOSAR\_SWS\_LINInterface.pdf Communication

254 AUTOSAR\_SWS\_IOHardwareAbstraction.pdf I/O HW

ICU Driver Icu 122 AUTOSAR\_SWS\_ICUDriver.pdf I/O Drivers

no prefix (AUTOSAR interface)

6 - AUTOSAR confidential -

Flash EEPROM Emulation Fee 021 AUTOSAR\_SWS\_FlashEEPROMEmulation.pdf Memory HW

**Module short name**

FlexRay AUTOSAR Transport

IO HW Abstraction

**Layer**

Services

Drivers

OS

Services

Communication Services

Communication Services

Communication Services

Services

Services

Services

Services

Services

Drivers

Services

AUTOSAR\_TR\_BSWModuleList

Document ID 150:

pdf System Services

Communication Services

HW Abstraction

Communication Services

**Specification document AUTOSAR SW** 

001 AUTOSAR\_SWS\_OS.pdf System Services -

**List of Basic Software Modules** 

**Module abbreviation (API service prefix)**

Os

(not used as API prefix)

**Module ID (uint16)**

Network Management Interface Nm 029 AUTOSAR\_SWS\_NetworkManagementInterface.pd

f

OCU Driver Ocu 125 AUTOSAR\_SWS\_OCUDriver.pdf I/O Drivers

LIN State Manager LinSM 141 AUTOSAR\_SWS\_LINStateManager.pdf Communication

LIN Transceiver Driver LinTrcv 064 AUTOSAR\_SWS\_LINTransceiverDriver.pdf Communication

MCU Driver Mcu 101 AUTOSAR\_SWS\_MCUDriver.pdf Microcontroller

Memory Abstraction Interface MemIf 022 AUTOSAR\_SWS\_MemoryAbstractionInterface.pdf Memory Services

NVRAM Manager NvM 020 AUTOSAR\_SWS\_NVRAMManager.pdf Memory Services

PDU Router PduR 051 AUTOSAR\_SWS\_PDURouter.pdf Communication

Port Driver Port 124 AUTOSAR\_SWS\_PortDriver.pdf I/O Drivers

PWM Driver Pwm 121 AUTOSAR\_SWS\_PWMDriver.pdf I/O Drivers

pdf

df

SAE J1939 Request Manager J1939Rm 059 AUTOSAR\_SWS\_SAEJ1939RequestManager.pdf Communication

SAE J1939 Transport Layer J1939Tp 037 AUTOSAR\_SWS\_SAEJ1939TransportLayer.pdf Communication

Service Discovery Sd 171 AUTOSAR\_SWS\_ServiceDiscovery.pdf Communication

Socket Adaptor SoAd 056 AUTOSAR\_SWS\_SocketAdaptor.pdf Communication

SOME/IP Transformer SomeIpXf 174 AUTOSAR\_SWS\_SOMEIPTransformer.pdf Communication

SPI Handler Driver Spi 083 AUTOSAR\_SWS\_SPIHandlerDriver.pdf Communication

TCP/IP Stack TcpIp 170 AUTOSAR\_SWS\_TcpIp.pdf Communication

Time Service Tm 014 AUTOSAR\_SWS\_TimeService.pdf System Services

.pdf

RTE Rte 002 AUTOSAR\_SWS\_RTE.pdf RTE

Communication Manager J1939Dcm 058 AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunica

SAE J1939 Network Management J1939Nm 034 AUTOSAR\_SWS\_SAEJ1939NetworkManagement.

Secure Onboard Communication SecOC 150 AUTOSAR\_SWS\_SecureOnboardCommunication.p

SOME/IP Transport Protocol SomeIpTp 177 AUTOSAR\_SWS\_SOMEIPTransportProtocol

7 - AUTOSAR confidential -

Synchronized Time-Base Manager StbM 160 AUTOSAR\_SWS\_SynchronizedTimeBaseManager.

RAM Test RamTst 093 AUTOSAR\_SWS\_RAMTest.pdf Memory Drivers

tionManager.pdf

**Module short name**

OS

SAE J1939 Diagnostic

**Layer**

Services

Services

Services

Drivers

Services

Services

Services

Services

Services

Drivers

Drivers

Services

Wireless Comm. HW Abstraction

Document ID 150:

AUTOSAR\_TR\_BSWModuleList

Abstraction

HW Abstraction

**Specification document AUTOSAR SW** 

**List of Basic Software Modules** 

**Module abbreviation (API service prefix)**

**Module ID (uint16)**

Time Sync Over CAN CanTSyn 161 AUTOSAR\_SWS\_TimeSyncOverCAN.pdf Communication

Time Sync Over Ethernet EthTSyn 164 AUTOSAR\_SWS\_TimeSyncOverEthernet.pdf Communication

Time Sync Over FlexRay FrTSyn 163 AUTOSAR\_SWS\_TimeSyncOverFlexRay.pdf Communication

TTCAN Driver Ttcan 084 AUTOSAR\_SWS\_TTCANDriver.pdf Communication

TTCAN Interface TtcanIf 066 AUTOSAR\_SWS\_TTCANInterface.pdf Communication

UDP Network Management UdpNm 033 AUTOSAR\_SWS\_UDPNetworkManagement.pdf Communication

Vehicle-2-X Basic Transport V2xBtp 183 AUTOSAR\_SWS\_V2XBasicTransport.pdf Off-board Comm.

Vehicle-2-X Facilities V2xFac 184 AUTOSAR\_SWS\_V2XFacilities.pdf Off-board Comm.

Vehicle-2-X GeoNetworking V2xGn 182 AUTOSAR\_SWS\_V2XGeoNetworking.pdf Off-board Comm.

Vehicle-2-X Management V2xM 185 AUTOSAR\_SWS\_V2XManagement.pdf Off-board Comm.

Watchdog Driver Wdg 102 AUTOSAR\_SWS\_WatchdogDriver.pdf Microcontroller

Watchdog Interface WdgIf 043 AUTOSAR\_SWS\_WatchdogInterface.pdf Onboard Device

Watchdog Manager WdgM 013 AUTOSAR\_SWS\_WatchdogManager.pdf System Services Wireless Ethernet Driver WEth 087 AUTOSAR\_SWS\_WirelessEthernetDriver.pdf Wireless Comm.

er.pdf

XCP Xcp 212 AUTOSAR\_SWS\_XCP.pdf Communication

Driver WEthTrcv 074 AUTOSAR\_SWS\_WirelessEthernetTransceiverDriv

8 - AUTOSAR confidential -

**Module short name**

Wireless Ethernet Transceiver

Document ID 150:

AUTOSAR\_TR\_BSWModuleList

**List of libraries** 

**Libraries abbreviation (API service prefix)**

9 - AUTOSAR confidential -

**Libraries (Module) ID (uint16)**

CRC Library Crc 201 AUTOSAR\_SWS\_CRCLibrary.pdf BFx Library Bfx 205 AUTOSAR\_SWS\_BFXLibrary.pdf E2E Library E2E 207 AUTOSAR\_SWS\_E2ELibrary.pdf EFx Library Efx 208 AUTOSAR\_SWS\_EFXLibrary.pdf IFl Library Ifl 209 AUTOSAR\_SWS\_IFLLibrary.pdf MFl Library Mfl 210 AUTOSAR\_SWS\_MFLLibrary.pdf MFx Library Mfx 211 AUTOSAR\_SWS\_MFXLibrary.pdf IFx Library Ifx 213 AUTOSAR\_SWS\_IFXLibrary.pdf

**Specification document**

**Libraries short name**

Document ID 150:

AUTOSAR\_TR\_BSWModuleList

**List of special files**

**Short name (API service prefix)**

10 - AUTOSAR confidential -

**File name Module** 

Communication Stack Types Comtype ComStack\_Types.h 196 AUTOSAR\_SWS\_CommunicationStackTypes.pdf

Platform Types Platform Platform\_Types.h 199 AUTOSAR\_SWS\_PlatformTypes.pdf Compiler Abstraction Compiler Compiler.h 198 AUTOSAR\_SWS\_CompilerAbstraction.pdf Standard Types Std Std\_Types.h 197 AUTOSAR\_SWS\_StandardTypes.pdf

Memory Mapping MemMap (Prefix\_)MemMap.h 195 AUTOSAR\_SWS\_MemoryMapping.pdf

**ID Specification document**

**AUTOSAR name**