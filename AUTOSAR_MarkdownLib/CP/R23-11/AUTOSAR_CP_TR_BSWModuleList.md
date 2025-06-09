List of Basic Software

Modules

AUTOSAR AUTOSAR

published

R23-11

Document Change History

Date Revision Changed by Change Description

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2023-11-23 R23-11 AUTOSAR

Document Title

Document Responsibility Document Identification No

Part of AUTOSAR Standard Part of Standard Release

Document Owner

Document Status

2022-11-24 R22-11 AUTOSAR

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

1

Classic Platform

• Added ChrgM • Added Firewall

• Added CAN XL

Manager

published

• Added HWTestManager

• Removed Compiler Abstraction • Added Vehicle-2-X Data Manager • Added MACsec Key Agreement

• Added Data Distribution Service • Added Chinese Vehicle-2-X

• Added Bulk NvData Manager • Added BSW Multicore Library

• Corrected prefix for Crypto Driver

• Added Bus Mirroring • Added Key Manager • Removed LinNm

• Added AUTOSAR Run-Time Interface • Added Memory Driver, Memory Access

• New range for custom Complex Drivers • Added Software Cluster Connection • Added Intrusion Detection System

• Changed Document Status from Final to

Document ID 150:

AUTOSAR\_CP\_TR\_BSWModuleList

• Corrected DLT layer assignment after

• Deprecated Debugging module removed • Added SOME/IP-Transport Protocol • Introduced modules for Vehicle-2-X

• Introduced modules for new Crypto stack

• Adopted name for "DefaultErrorTracer"

• Added Secure Onboard Communication • Added Global Time Synch Modules

• Corrected prefix for module "Dlt" and

• Layer assignment of module "Flash EEPROM Emulation" (Fee) corrected • List of abbreviations removed (please refer to AUTOSAR\_TR\_Glossary instead) • Added J1939Dcm, J1939Nm, J1939Rm • Added new Output Compare Unit Driver

• Added new Eth. Modules "TcpIp", "Sd",

• Changed "FlexRay Transport Layer" into

• Layer assignment of module "Flash Test"

Document ID 150:

AUTOSAR\_CP\_TR\_BSWModuleList

• Added FlexRay AUTOSAR Transport

• Added new Timer Services "Tm"

• Added MemMap as special file

"FlexRay ISO Transport Layer"

• Added page "Special Files"

• Prepared new HW-Test

Interface/Manager

(FlsTst) corrected

• Added COMBased-Transformer

• Added SOME/IP-Transformer • Added Ethernet Switch Driver • Added Large Data COM

• Added E2E-Transformer

DLT rework

communication

"CorTst"

"Ocu"

"DoIP"

Layer

Date Revision Changed by Change Description

Release Management

Release Management

Release Management

Administration

Administration

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

• Abbreviations list completely redone • Added comment about the OS prefix • Added second specification document to

• Beautification of file names

became part of the RTE

Legal Disclaimer revised

• ICC2 clustering updated

• Simplified the Module List • Added new list for libraries • Legal disclaimer revised

Correction of LinNM classification

short name Camelcase adjusted

• Added new R4.0 modules like

"Diagnostic Log and Trace" or "Ethernet

• The BSW Scheduler Module (SchM)

• Removed Cluster and Cluster Variants

• FlexRay, CAN and LIN State manager

• Complex Device Driver module ID set to

• Release assignment column updated for

• AUTOSAR Service column updated for

• ICC2 cluster overview and cluster variant

Document ID 150:

AUTOSAR\_CP\_TR\_BSWModuleList

• Add modules: Generic NM and Lin

• Change name: Generic NM to CAN

• Mapping to other releases • Legal disclaimer revised • "Advice for users" revised

the EcuM entry

Driver"

255

R3.0 release

consistency

Generic NM • Add columns

Transceiver Driver

added

Date Revision Changed by Change Description

Administration

Administration

Administration

Administration

Administration

Administration

2011-04-15 4.0.2 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2009-02-04 3.0.4 AUTOSAR

2008-06-09 3.0.3 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

Document ID 150:

AUTOSAR\_CP\_TR\_BSWModuleList

Disclaimer

intellectual

4

writing from the publisher.

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

companies that have contributed to it shall not be liable for any use of the work.

The material contained in this work is protected by copyright and other types of

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

property rights. The commercial exploitation of the material contained in this

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

Layer

Services

Drivers

Services

Services

Drivers

Drivers

Services

Services

Services

Services

Services

Services

Services

Document ID 150:

AUTOSAR\_CP\_TR\_BSWModuleList

not applicable Complex Drivers

HW Abstraction

Communication Services

HW Abstraction

Communication HW Abstraction

Specification document AUTOSAR SW

List of Basic Software Modules

Module abbreviation (API service prefix)

Module ID (uint16)

ADC Driver Adc 123 AUTOSAR\_CP\_SWS\_ADCDriver.pdf I/O Drivers

AUTOSAR Run-Time Interface Arti 005 AUTOSAR\_CP\_SWS\_ClassicPlatformARTI.pdf System Services

BSW Mode Manager BswM 042 AUTOSAR\_CP\_SWS\_BSWModeManager.pdf System Services

BSW Scheduler Module SchM 130 "since Rel. 4.0 part of RTE" System Services

Bulk NvData Manager BndM 023 AUTOSAR\_CP\_SWS\_BulkNvDataManager.pdf Memory Services

Bus Mirroring Mirror 048 AUTOSAR\_CP\_SWS\_ BusMirroring.pdf Communication

CAN Driver Can 080 AUTOSAR\_CP\_SWS\_CANDriver.pdf Communication

CAN Interface CanIf 060 AUTOSAR\_CP\_SWS\_CANInterface.pdf Communication

CAN State Manager CanSM 140 AUTOSAR\_CP\_SWS\_CANStateManager.pdf Communication

CAN Tranceiver Driver CanTrcv 070 AUTOSAR\_CP\_SWS\_CANTransceiverDriver.pdf Communication

CAN Transport Layer CanTp 035 AUTOSAR\_CP\_SWS\_CANTransportLayer.pdf Communication

CAN XL Driver CanXL 085 AUTOSAR\_CP\_SWS\_ CANXLDriver.pdf Communication

CellularV2X Driver CV2x 189 AUTOSAR\_CP\_SWS\_CellularV2XDriver.pdf Wireless Comm.

Charging Manager ChrgM 215 AUTOSAR\_CP\_SWS\_ChargingManager.pdf Communication

Chinese Vehicle-2-X Management CnV2xM 193 AUTOSAR\_CP\_SWS\_ChineseV2XManagement.pdf Off-board Comm.

Chinese Vehicle-2-X Message CnV2xMsg 190 AUTOSAR\_CP\_SWS\_ChineseV2XMessage.pdf Off-board Comm.

Chinese Vehicle-2-X Network CnV2xNet 191 AUTOSAR\_CP\_SWS\_ChineseV2XNetwork.pdf Off-board Comm.

Chinese Vehicle-2-X Security CnV2xSec 192 AUTOSAR\_CP\_SWS\_ChineseV2XSecurity.pdf Off-board Comm.

COM Com 050 AUTOSAR\_CP\_SWS\_COM.pdf Communication

COM Based Transformer ComXf 175 AUTOSAR\_CP\_SWS\_COMBasedTransformer.pdf Communication

COM Manager ComM 012 AUTOSAR\_CP\_SWS\_COMManager.pdf System Services

255; 2048- 4095 CANXLTransceiverDriver.pdf

CAN Network Management CanNm 031 AUTOSAR\_CP\_SWS\_CANNetworkManagement.pd f

CAN XL Transceiver Driver CanXLTrcv 072 AUTOSAR\_CP\_SWS\_

no prefix (AUTOSAR interface)

Module short name

Complex Drivers

Layer

Drivers

Abstraction

Communication Services

Communication Services

Services

Services

Services

Abstraction

Drivers

Services

Services

Abstraction

Communication Services

Document ID 150:

AUTOSAR\_CP\_TR\_BSWModuleList

HW Abstraction

HW Abstraction

Communication HW Abstraction

Specification document AUTOSAR SW

List of Basic Software Modules

Module abbreviation (API service prefix)

Module ID (uint16)

Core Test CorTst 103 AUTOSAR\_CP\_SWS\_CoreTest.pdf Microcontroller

Crypto Driver Crypto 114 AUTOSAR\_CP\_SWS\_CryptoDriver.pdf Crypto Drivers

Crypto Service Manager Csm 110 AUTOSAR\_CP\_SWS\_CryptoServiceManager.pdf Crypto Services

Default Error Tracer Det 015 AUTOSAR\_CP\_SWS\_DefaultErrorTracer.pdf System Services

nager.pdf

Diagnostic Event Manager Dem 054 AUTOSAR\_CP\_SWS\_DiagnosticEventManager.pdf System Services

Diagnostic Log and Trace Dlt 055 AUTOSAR\_CP\_SWS\_DiagnosticLogAndTrace.pdf Communication

Diagnostic over IP DoIP 173 AUTOSAR\_CP\_SWS\_DiagnosticOverIP.pdf Communication

E2E Transformer E2EXf 176 AUTOSAR\_CP\_SWS\_E2ETransformer.pdf Communication

ECU State Manager EcuM 010 AUTOSAR\_CP\_SWS\_ECUStateManager.pdf System Services

EEPROM Abstraction Ea 040 AUTOSAR\_CP\_SWS\_EEPROMAbstraction.pdf Memory HW

EEPROM Driver Eep 090 AUTOSAR\_CP\_SWS\_EEPROMDriver.pdf Memory Drivers

Ethernet Driver Eth 088 AUTOSAR\_CP\_SWS\_EthernetDriver.pdf Communication

Ethernet Interface EthIf 065 AUTOSAR\_CP\_SWS\_EthernetInterface.pdf Communication

Ethernet State Manager EthSM 143 AUTOSAR\_CP\_SWS\_EthernetStateManager.pdf Communication

Ethernet Switch Driver EthSwt 089 AUTOSAR\_CP\_SWS\_EthernetSwitchDriver.pdf Communication

Firewall Fw 111 AUTOSAR\_CP\_SWS\_Firewall.pdf Communication

Flash Driver Fls 092 AUTOSAR\_CP\_SWS\_FlashDriver.pdf Memory Drivers

Flash Test FlsTst 104 AUTOSAR\_CP\_SWS\_FlashTest.pdf Memory Drivers

Flash EEPROM Emulation Fee 021 AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation.pdf Memory HW

df

Ethernet Transceiver Driver EthTrcv 073 AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver.pd f

Layer FrArTp 038 AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer.p

DIO Driver Dio 120 AUTOSAR\_CP\_SWS\_DIODriver.pdf I/O Drivers

onService.pdf

Crypto Interface CryIf 112 AUTOSAR\_CP\_SWS\_CryptoInterface.pdf Crypto HW

Service Dds 047 AUTOSAR\_CP\_SWS\_ClassicPlatformDataDistributi

Manager Dcm 053 AUTOSAR\_CP\_SWS\_DiagnosticCommunicationMa

Module short name

Data Distribution

Diagnostic Communication

FlexRay AUTOSAR Transport

Layer

Drivers

HW Abstraction

Communication Services

Communication Services

Communication HW Abstraction

Services

Drivers

Services

Abstraction

Services

Services

Drivers

Services

Services

Drivers

AUTOSAR\_CP\_TR\_BSWModuleList

Memory HW Abstraction

Document ID 150:

HW Abstraction

HW Abstraction

HW Abstraction

Specification document AUTOSAR SW

df System Services

nager.pdf Crypto Services

254 AUTOSAR\_CP\_SWS\_IOHardwareAbstraction.pdf I/O HW

List of Basic Software Modules

Module abbreviation (API service prefix)

Module ID (uint16)

FlexRay ISO Transport Layer FrTp 036 AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer.p

FlexRay Network Management FrNm 032 AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

FlexRay Tranceiver Driver FrTrcv 071 AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver.pd f

Function Inhibition Manager FiM 011 AUTOSAR\_CP\_SWS\_FunctionInhibitionManager.p

Manager IdsM 108 AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemMa

no prefix (AUTOSAR interface)

FlexRay Driver Fr 081 AUTOSAR\_CP\_SWS\_FlexRayDriver.pdf Communication

FlexRay Interface FrIf 061 AUTOSAR\_CP\_SWS\_FlexRayInterface.pdf Communication

df

.pdf

FlexRay State Manager FrSM 142 AUTOSAR\_CP\_SWS\_FlexRayStateManager.pdf Communication

GPT Driver Gpt 100 AUTOSAR\_CP\_SWS\_GPTDriver.pdf Microcontroller

shutdown HTMSS 017 AUTOSAR\_CP\_SWS\_HWTestManager.pdf System Services

IEEE1722 Transport Layer IEEE1722Tp 131 AUTOSAR\_CP\_SWS\_IEEE1722Tp.pdf Communication

IPDU Multiplexer IpduM 052 AUTOSAR\_CP\_SWS\_IPDUMultiplexer.pdf Communication

Key Manager KeyM 109 AUTOSAR\_CP\_SWS\_KeyManager.pdf Crypto Services

Large Data COM LdCom 049 AUTOSAR\_CP\_SWS\_LargeDataCOM.pdf Communication

LIN Driver Lin 082 AUTOSAR\_CP\_SWS\_LINDriver.pdf Communication

LIN Interface LinIf 062 AUTOSAR\_CP\_SWS\_LINInterface.pdf Communication

LIN State Manager LinSM 141 AUTOSAR\_CP\_SWS\_LINStateManager.pdf Communication

LIN Transceiver Driver LinTrcv 064 AUTOSAR\_CP\_SWS\_LINTransceiverDriver.pdf Communication

LSDU Router LSduR 132 AUTOSAR\_CP\_SWS\_LSduR.pdf Communication

MACsec Key Agreement Mka 151 AUTOSAR\_CP\_SWS\_MACsecKeyAgreement.pdf Communication

MCU Driver Mcu 101 AUTOSAR\_CP\_SWS\_MCUDriver.pdf Microcontroller

pdf

Memory Abstraction Interface MemIf 022 AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface.

ICU Driver Icu 122 AUTOSAR\_CP\_SWS\_ICUDriver.pdf I/O Drivers

Module short name

HW Test Manager on start up and

Intrusion Detection System

IO HW Abstraction

Layer

OS

Services

Communication Services

Communication Services

Communication Services

Communication Services

Communication Services

Services

Services

Services

Drivers

Services

AUTOSAR\_CP\_TR\_BSWModuleList

Document ID 150:

Communication Services

Abstraction

Communication Services

Specification document AUTOSAR SW

001 AUTOSAR\_CP\_SWS\_OS.pdf System Services -

df System Services

ger.pdf System Services

List of Basic Software Modules

Module abbreviation (API service prefix)

Os

(not used as API prefix)

Module ID (uint16)

Network Management Interface Nm 029 AUTOSAR\_CP\_SWS\_NetworkManagementInterfac

Memory Access MemAcc 041 AUTOSAR\_CP\_SWS\_MemoryAccess.pdf Memory HW

e.pdf

OCU Driver Ocu 125 AUTOSAR\_CP\_SWS\_OCUDriver.pdf I/O Drivers

NVRAM Manager NvM 020 AUTOSAR\_CP\_SWS\_NVRAMManager.pdf Memory Services

PDU Router PduR 051 AUTOSAR\_CP\_SWS\_PDURouter.pdf Communication

Port Driver Port 124 AUTOSAR\_CP\_SWS\_PortDriver.pdf I/O Drivers

PWM Driver Pwm 121 AUTOSAR\_CP\_SWS\_PWMDriver.pdf I/O Drivers

RTE Rte 002 AUTOSAR\_CP\_SWS\_RTE.pdf RTE

Communication Manager J1939Dcm 058 AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommu

SAE J1939 Network Management J1939Nm 034 AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagem

SAE J1939 Request Manager J1939Rm 059 AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager.

SAE J1939 Transport Layer J1939Tp 037 AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer.pd f

Secure Onboard Communication SecOC 150 AUTOSAR\_CP\_SWS\_SecureOnboardCommunicati

Software Cluster Connection SwCluC 016 AUTOSAR\_CP\_SWS\_SoftwareClusterConnection.p

SOME/IP Transport Protocol SomeIpTp 177 AUTOSAR\_CP\_SWS\_SOMEIPTransportProtocol.p

Synchronized Time-Base Manager StbM 160 AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseMana

RAM Test RamTst 093 AUTOSAR\_CP\_SWS\_RAMTest.pdf Memory Drivers

ent.pdf

pdf

on.pdf

Service Discovery Sd 171 AUTOSAR\_CP\_SWS\_ServiceDiscovery.pdf Communication

Socket Adaptor SoAd 056 AUTOSAR\_CP\_SWS\_SocketAdaptor.pdf Communication

SOME/IP Transformer SomeIpXf 174 AUTOSAR\_CP\_SWS\_SOMEIPTransformer.pdf Communication

SPI Handler Driver Spi 083 AUTOSAR\_CP\_SWS\_SPIHandlerDriver.pdf Communication

TCP/IP Stack TcpIp 170 AUTOSAR\_CP\_SWS\_TcpIp.pdf Communication

df

nicationManager.pdf

Memory Driver Mem 091 AUTOSAR\_CP\_SWS\_MemoryDriver.pdf Memory Drivers

Module short name

OS

8

SAE J1939 Diagnostic

Layer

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

AUTOSAR\_CP\_TR\_BSWModuleList

Abstraction

HW Abstraction

Communication Services

Specification document AUTOSAR SW

List of Basic Software Modules

Module abbreviation (API service prefix)

Module ID (uint16)

Time Service Tm 014 AUTOSAR\_CP\_SWS\_TimeService.pdf System Services

Time Sync Over CAN CanTSyn 161 AUTOSAR\_CP\_SWS\_TimeSyncOverCAN.pdf Communication

Time Sync Over Ethernet EthTSyn 164 AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet.pdf Communication

Time Sync Over FlexRay FrTSyn 163 AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay.pdf Communication

TTCAN Driver Ttcan 084 AUTOSAR\_CP\_SWS\_TTCANDriver.pdf Communication

TTCAN Interface TtcanIf 066 AUTOSAR\_CP\_SWS\_TTCANInterface.pdf Communication

V2X Data Manager V2xDM 186 AUTOSAR\_CP\_SWS\_V2XDataManager.pdf Off-board Comm.

Vehicle-2-X Basic Transport V2xBtp 183 AUTOSAR\_CP\_SWS\_V2XBasicTransport.pdf Off-board Comm.

Vehicle-2-X Facilities V2xFac 184 AUTOSAR\_CP\_SWS\_V2XFacilities.pdf Off-board Comm.

Vehicle-2-X GeoNetworking V2xGn 182 AUTOSAR\_CP\_SWS\_V2XGeoNetworking.pdf Off-board Comm.

Vehicle-2-X Management V2xM 185 AUTOSAR\_CP\_SWS\_V2XManagement.pdf Off-board Comm.

Watchdog Driver Wdg 102 AUTOSAR\_CP\_SWS\_WatchdogDriver.pdf Microcontroller

Watchdog Interface WdgIf 043 AUTOSAR\_CP\_SWS\_WatchdogInterface.pdf Onboard Device

Watchdog Manager WdgM 013 AUTOSAR\_CP\_SWS\_WatchdogManager.pdf System Services

Wireless Ethernet Driver WEth 087 AUTOSAR\_CP\_SWS\_WirelessEthernetDriver.pdf Wireless Comm.

Driver.pdf

XCP Xcp 212 AUTOSAR\_CP\_SWS\_XCP.pdf Communication

Driver WEthTrcv 074 AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiver

UDP Network Management UdpNm 033 AUTOSAR\_CP\_SWS\_UDPNetworkManagement.pd f

Module short name

Wireless Ethernet Transceiver

Document ID 150:

AUTOSAR\_CP\_TR\_BSWModuleList

List of libraries

Libraries abbreviation (API service prefix)

Libraries (Module) ID (uint16)

BSWMulticore Library Bmc 214 AUTOSAR\_CP\_SWS\_BSWMulticoreLibrary.pdf

E2E Library E2E 207 AUTOSAR\_CP\_SWS\_BulkNvDataManager.pdf

BFx Library Bfx 205 AUTOSAR\_CP\_SWS\_BFXLibrary.pdf

CRC Library Crc 201 AUTOSAR\_CP\_SWS\_CRCLibrary.pdf

EFx Library Efx 208 AUTOSAR\_CP\_SWS\_EFXLibrary.pdf IFl Library Ifl 209 AUTOSAR\_CP\_SWS\_IFLLibrary.pdf IFx Library Ifx 213 AUTOSAR\_CP\_SWS\_IFXLibrary.pdf MFl Library Mfl 210 AUTOSAR\_CP\_SWS\_MFLLibrary.pdf MFx Library Mfx 211 AUTOSAR\_CP\_SWS\_MFXLibrary.pdf

Specification document

Libraries short name

Document ID 150:

AUTOSAR\_CP\_TR\_BSWModuleList

List of special files

Short name (API service prefix)

File name Module

Memory Mapping MemMap (Prefix\_)MemMap.h 195 AUTOSAR\_CP\_SWS\_MemoryMapping.pdf Platform Types Platform Platform\_Types.h 199 AUTOSAR\_CP\_SWS\_PlatformTypes.pdf Standard Types Std Std\_Types.h 197 AUTOSAR\_CP\_SWS\_StandardTypes.pdf

Communication Stack Types Comtype ComStack\_Types.h 196 AUTOSAR\_CP\_SWS\_CommunicationStackTypes.pd

ID Specification document

f

AUTOSAR name