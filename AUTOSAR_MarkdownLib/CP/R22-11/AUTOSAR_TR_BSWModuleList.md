List of Basic Software

• Removed Compiler Abstraction • Added Vehicle-2-X Data Manager • Added MACsec Key Agreement

• Added Data Distribution Service • Added Chinese Vehicle-2-X

• Added Bulk NvData Manager • Added BSW Multicore Library

• Corrected prefix for Crypto Driver

• Added Bus Mirroring • Added Key Manager • Removed LinNm

• Added AUTOSAR Run-Time Interface • Added Memory Driver, Memory Access

• New range for custom Complex Drivers • Added Software Cluster Connection • Added Intrusion Detection System

• Changed Document Status from Final to

Document ID 150:

AUTOSAR\_TR\_BSWModuleList

Modules

AUTOSAR AUTOSAR

published

R22-11

**Document Change History**

**Date Revision Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2022-11-24 R22-11 AUTOSAR

**Document Title**

**Document Responsibility Document Identification No**

**Part of AUTOSAR Standard Part of Standard Release**

**Document Owner**

**Document Status**

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

1

Classic Platform

• Added CAN XL

Manager

published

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

AUTOSAR\_TR\_BSWModuleList

• Added FlexRay AUTOSAR Transport

• Added new Timer Services "Tm"

• Added MemMap as special file

"FlexRay ISO Transport Layer"

• Added page "Special Files"

• Prepared new HW-Test

Interface/Manager

(FlsTst) corrected

• Added COMBased-Transformer

• Added SOME/IP-Transformer • Added Ethernet Switch Driver

• Added E2E-Transformer

• Added Large Data COM

"CorTst"

"Ocu"

"DoIP"

Layer

DLT rework

communication

**Date Revision Changed by Change Description**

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

• Simplified the Module List • Added new list for libraries • Legal disclaimer revised

Correction of LinNM classification

short name Camelcase adjusted

• ICC2 clustering updated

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

AUTOSAR\_TR\_BSWModuleList

• Add modules: Generic NM and Lin

• Change name: Generic NM to CAN

the EcuM entry

Driver"

255

R3.0 release

consistency

Generic NM • Add columns

Transceiver Driver

• Mapping to other releases • Legal disclaimer revised • "Advice for users" revised

added

**Date Revision Changed by Change Description**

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

AUTOSAR\_TR\_BSWModuleList

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

companies that have contributed to it shall not be liable for any use of the work.

The material contained in this work is protected by copyright and other types of

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

property rights. The commercial exploitation of the material contained in this

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

intellectual

4

writing from the publisher.

**Layer**

Services

Drivers

Services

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

Drivers

AUTOSAR\_TR\_BSWModuleList

Document ID 150:

not applicable Complex Drivers

HW Abstraction

HW Abstraction

HW Abstraction

**Specification document AUTOSAR SW** 

**List of Basic Software Modules** 

**Module abbreviation (API service prefix)**

**Module ID (uint16)**

ADC Driver Adc 123 AUTOSAR\_SWS\_ADCDriver.pdf I/O Drivers

AUTOSAR Run-Time Interface Arti 005 AUTOSAR\_SWS\_ClassicPlatformARTI.pdf System Services

BSW Mode Manager BswM 042 AUTOSAR\_SWS\_BSWModeManager.pdf System Services

BSW Scheduler Module SchM 130 "since Rel. 4.0 part of RTE" System Services

Bulk NvData Manager BndM 023 AUTOSAR\_SWS\_BulkNvDataManager.pdf Memory Services Bus Mirroring Mirror <sup>048</sup> AUTOSAR\_SWS\_ BusMirroring.pdf Communication

CAN Driver Can <sup>080</sup> AUTOSAR\_SWS\_CANDriver.pdf Communication

CAN Interface CanIf <sup>060</sup> AUTOSAR\_SWS\_CANInterface.pdf Communication

CAN Network Management CanNm <sup>031</sup> AUTOSAR\_SWS\_CANNetworkManagement.pdf Communication

CAN State Manager CanSM <sup>140</sup> AUTOSAR\_SWS\_CANStateManager.pdf Communication

CAN Tranceiver Driver CanTrcv <sup>070</sup> AUTOSAR\_SWS\_CANTransceiverDriver.pdf Communication

CAN Transport Layer CanTp <sup>035</sup> AUTOSAR\_SWS\_CANTransportLayer.pdf Communication

CAN XL Driver CanXL <sup>085</sup> AUTOSAR\_SWS\_ CANXLDriver.pdf Communication

CAN XL Transceiver Driver CanXLTrcv <sup>072</sup> AUTOSAR\_SWS\_ CANXLTransceiverDriver.pdf Communication

CellularV2X Driver CV2x <sup>189</sup> AUTOSAR\_SWS\_CellularV2XDriver.pdf Wireless Comm.

Chinese Vehicle-2-X Management CnV2xM <sup>193</sup> AUTOSAR\_SWS\_ChineseV2XManagement.pdf Off-board Comm.

Chinese Vehicle-2-X Message CnV2xMsg <sup>190</sup> AUTOSAR\_SWS\_ChineseV2XMessage.pdf Off-board Comm.

Chinese Vehicle-2-X Network CnV2xNet <sup>191</sup> AUTOSAR\_SWS\_ChineseV2XNetwork.pdf Off-board Comm.

Chinese Vehicle-2-X Security CnV2xSec <sup>192</sup> AUTOSAR\_SWS\_ChineseV2XSecurity.pdf Off-board Comm.

COM Com <sup>050</sup> AUTOSAR\_SWS\_COM.pdf Communication

COM Based Transformer ComXf <sup>175</sup> AUTOSAR\_SWS\_COMBasedTransformer.pdf Communication

COM Manager ComM 012 AUTOSAR\_SWS\_COMManager.pdf System Services

Core Test CorTst <sup>103</sup> AUTOSAR\_SWS\_CoreTest.pdf Microcontroller

Crypto Driver Crypto 114 AUTOSAR\_SWS\_CryptoDriver.pdf Crypto Drivers

255; 2048- 4095

no prefix (AUTOSAR interface)

**Module short name**

Complex Drivers

**Layer**

Abstraction

Communication Services

Communication Services

Services

Services

Services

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

AUTOSAR\_TR\_BSWModuleList

HW Abstraction

Document ID 150:

**Specification document AUTOSAR SW** 

**List of Basic Software Modules** 

**Module abbreviation (API service prefix)**

**Module ID (uint16)**

Service Dds <sup>047</sup> AUTOSAR\_SWS\_ClassicPlatformDataDistributionS

Manager Dcm <sup>053</sup> AUTOSAR\_SWS\_DiagnosticCommunicationManag

Crypto Interface CryIf <sup>112</sup> AUTOSAR\_SWS\_CryptoInterface.pdf Crypto HW

Crypto Service Manager Csm 110 AUTOSAR\_SWS\_CryptoServiceManager.pdf Crypto Services

ervice.pdf

Default Error Tracer Det 015 AUTOSAR\_SWS\_DefaultErrorTracer.pdf System Services

er.pdf

Diagnostic Event Manager Dem 054 AUTOSAR\_SWS\_DiagnosticEventManager.pdf System Services Diagnostic Log and Trace Dlt <sup>055</sup> AUTOSAR\_SWS\_DiagnosticLogAndTrace.pdf Communication

Diagnostic over IP DoIP <sup>173</sup> AUTOSAR\_SWS\_DiagnosticOverIP.pdf Communication

E2E Transformer E2EXf <sup>176</sup> AUTOSAR\_SWS\_E2ETransformer.pdf Communication

ECU State Manager EcuM 010 AUTOSAR\_SWS\_ECUStateManager.pdf System Services

EEPROM Abstraction Ea <sup>040</sup> AUTOSAR\_SWS\_EEPROMAbstraction.pdf Memory HW

EEPROM Driver Eep 090 AUTOSAR\_SWS\_EEPROMDriver.pdf Memory Drivers Ethernet Driver Eth <sup>088</sup> AUTOSAR\_SWS\_EthernetDriver.pdf Communication

Ethernet Interface EthIf <sup>065</sup> AUTOSAR\_SWS\_EthernetInterface.pdf Communication

Ethernet State Manager EthSM <sup>143</sup> AUTOSAR\_SWS\_EthernetStateManager.pdf Communication

Ethernet Switch Driver EthSwt <sup>089</sup> AUTOSAR\_SWS\_EthernetSwitchDriver.pdf Communication

Ethernet Transceiver Driver EthTrcv <sup>073</sup> AUTOSAR\_SWS\_EthernetTransceiverDriver.pdf Communication

Flash Driver Fls 092 AUTOSAR\_SWS\_FlashDriver.pdf Memory Drivers

Flash Test FlsTst 104 AUTOSAR\_SWS\_FlashTest.pdf Memory Drivers

Layer FrArTp <sup>038</sup> AUTOSAR\_SWS\_FlexRayARTransportLayer.pdf Communication

FlexRay Driver Fr <sup>081</sup> AUTOSAR\_SWS\_FlexRayDriver.pdf Communication

FlexRay Interface FrIf <sup>061</sup> AUTOSAR\_SWS\_FlexRayInterface.pdf Communication

FlexRay ISO Transport Layer FrTp <sup>036</sup> AUTOSAR\_SWS\_FlexRayISOTransportLayer.pdf Communication

Flash EEPROM Emulation Fee <sup>021</sup> AUTOSAR\_SWS\_FlashEEPROMEmulation.pdf Memory HW

DIO Driver Dio 120 AUTOSAR\_SWS\_DIODriver.pdf I/O Drivers

**Module short name**

Data Distribution

Diagnostic Communication

FlexRay AUTOSAR Transport

**Layer**

Services

Services

Drivers

Abstraction

Services

Services

Drivers

Services

Services

Drivers

Abstraction

Abstraction

OS

AUTOSAR\_TR\_BSWModuleList

Communication Services

Document ID 150:

HW Abstraction

HW Abstraction

HW Abstraction

**Specification document AUTOSAR SW** 

er.pdf Crypto Services

<sup>001</sup> AUTOSAR\_SWS\_OS.pdf System Services -

<sup>254</sup> AUTOSAR\_SWS\_IOHardwareAbstraction.pdf I/O HW

**List of Basic Software Modules** 

**Module abbreviation (API service prefix)**

no prefix (AUTOSAR interface)

**Module ID (uint16)**

FlexRay Network Management FrNm <sup>032</sup> AUTOSAR\_SWS\_FlexRayNetworkManagement.pdf Communication

FlexRay State Manager FrSM <sup>142</sup> AUTOSAR\_SWS\_FlexRayStateManager.pdf Communication

FlexRay Tranceiver Driver FrTrcv <sup>071</sup> AUTOSAR\_SWS\_FlexRayTransceiverDriver.pdf Communication

Function Inhibition Manager FiM 011 AUTOSAR\_SWS\_FunctionInhibitionManager.pdf System Services GPT Driver Gpt <sup>100</sup> AUTOSAR\_SWS\_GPTDriver.pdf Microcontroller

IPDU Multiplexer IpduM <sup>052</sup> AUTOSAR\_SWS\_IPDUMultiplexer.pdf Communication

Key Manager KeyM 109 AUTOSAR\_SWS\_KeyManager.pdf Crypto Services Large Data COM LdCom <sup>049</sup> AUTOSAR\_SWS\_LargeDataCOM.pdf Communication

LIN Driver Lin <sup>082</sup> AUTOSAR\_SWS\_LINDriver.pdf Communication

LIN Interface LinIf <sup>062</sup> AUTOSAR\_SWS\_LINInterface.pdf Communication

LIN State Manager LinSM <sup>141</sup> AUTOSAR\_SWS\_LINStateManager.pdf Communication

LIN Transceiver Driver LinTrcv <sup>064</sup> AUTOSAR\_SWS\_LINTransceiverDriver.pdf Communication

MACsec Key Agreement Mka <sup>151</sup> AUTOSAR\_SWS\_MACsecKeyAgreement.pdf Communication

MCU Driver Mcu <sup>101</sup> AUTOSAR\_SWS\_MCUDriver.pdf Microcontroller

Memory Abstraction Interface MemIf <sup>022</sup> AUTOSAR\_SWS\_MemoryAbstractionInterface.pdf Memory HW

Memory Access MemAcc <sup>041</sup> AUTOSAR\_SWS\_MemoryAccess.pdf Memory HW

Memory Driver Mem 091 AUTOSAR\_SWS\_MemoryDriver.pdf Memory Drivers

NVRAM Manager NvM 020 AUTOSAR\_SWS\_NVRAMManager.pdf Memory Services

f

OCU Driver Ocu 125 AUTOSAR\_SWS\_OCUDriver.pdf I/O Drivers

Network Management Interface Nm <sup>029</sup> AUTOSAR\_SWS\_NetworkManagementInterface.pd

Os

(not used as API prefix)

ICU Driver Icu 122 AUTOSAR\_SWS\_ICUDriver.pdf I/O Drivers

Manager IdsM <sup>108</sup> AUTOSAR\_SWS\_IntrusionDetectionSystemManag

**Module short name**

Intrusion Detection System

IO HW Abstraction

OS

**Layer**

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

Services

Services

Services

Drivers

Services

AUTOSAR\_TR\_BSWModuleList

HW Abstraction

Document ID 150:

pdf System Services

Communication Services

**Specification document AUTOSAR SW** 

**List of Basic Software Modules** 

**Module abbreviation (API service prefix)**

**Module ID (uint16)**

PDU Router PduR <sup>051</sup> AUTOSAR\_SWS\_PDURouter.pdf Communication

Port Driver Port 124 AUTOSAR\_SWS\_PortDriver.pdf I/O Drivers

PWM Driver Pwm 121 AUTOSAR\_SWS\_PWMDriver.pdf I/O Drivers

pdf

df

SAE J1939 Request Manager J1939Rm <sup>059</sup> AUTOSAR\_SWS\_SAEJ1939RequestManager.pdf Communication

SAE J1939 Transport Layer J1939Tp <sup>037</sup> AUTOSAR\_SWS\_SAEJ1939TransportLayer.pdf Communication

Service Discovery Sd <sup>171</sup> AUTOSAR\_SWS\_ServiceDiscovery.pdf Communication

Socket Adaptor SoAd <sup>056</sup> AUTOSAR\_SWS\_SocketAdaptor.pdf Communication

Software Cluster Connection SwCluC 016 AUTOSAR\_SWS\_SoftwareClusterConnection.pdf System Services SOME/IP Transformer SomeIpXf <sup>174</sup> AUTOSAR\_SWS\_SOMEIPTransformer.pdf Communication

.pdf

SPI Handler Driver Spi <sup>083</sup> AUTOSAR\_SWS\_SPIHandlerDriver.pdf Communication

TCP/IP Stack TcpIp <sup>170</sup> AUTOSAR\_SWS\_TcpIp.pdf Communication

Time Service Tm 014 AUTOSAR\_SWS\_TimeService.pdf System Services Time Sync Over CAN CanTSyn <sup>161</sup> AUTOSAR\_SWS\_TimeSyncOverCAN.pdf Communication

Time Sync Over Ethernet EthTSyn <sup>164</sup> AUTOSAR\_SWS\_TimeSyncOverEthernet.pdf Communication

Time Sync Over FlexRay FrTSyn <sup>163</sup> AUTOSAR\_SWS\_TimeSyncOverFlexRay.pdf Communication

TTCAN Driver Ttcan <sup>084</sup> AUTOSAR\_SWS\_TTCANDriver.pdf Communication

TTCAN Interface TtcanIf <sup>066</sup> AUTOSAR\_SWS\_TTCANInterface.pdf Communication

UDP Network Management UdpNm <sup>033</sup> AUTOSAR\_SWS\_UDPNetworkManagement.pdf Communication

RTE Rte 002 AUTOSAR\_SWS\_RTE.pdf RTE

Communication Manager J1939Dcm <sup>058</sup> AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunica

SAE J1939 Network Management J1939Nm <sup>034</sup> AUTOSAR\_SWS\_SAEJ1939NetworkManagement.

Secure Onboard Communication SecOC <sup>150</sup> AUTOSAR\_SWS\_SecureOnboardCommunication.p

SOME/IP Transport Protocol SomeIpTp <sup>177</sup> AUTOSAR\_SWS\_SOMEIPTransportProtocol

Synchronized Time-Base Manager StbM <sup>160</sup> AUTOSAR\_SWS\_SynchronizedTimeBaseManager.

RAM Test RamTst 093 AUTOSAR\_SWS\_RAMTest.pdf Memory Drivers

tionManager.pdf

**Module short name**

SAE J1939 Diagnostic

**Layer**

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

**Specification document AUTOSAR SW** 

**List of Basic Software Modules** 

**Module abbreviation (API service prefix)**

**Module ID (uint16)**

V2X Data Manager V2xDM <sup>186</sup> AUTOSAR\_SWS\_V2XDataManager.pdf Off-board Comm.

Vehicle-2-X Basic Transport V2xBtp <sup>183</sup> AUTOSAR\_SWS\_V2XBasicTransport.pdf Off-board Comm.

Vehicle-2-X Facilities V2xFac <sup>184</sup> AUTOSAR\_SWS\_V2XFacilities.pdf Off-board Comm.

Vehicle-2-X GeoNetworking V2xGn <sup>182</sup> AUTOSAR\_SWS\_V2XGeoNetworking.pdf Off-board Comm.

Vehicle-2-X Management V2xM <sup>185</sup> AUTOSAR\_SWS\_V2XManagement.pdf Off-board Comm.

Watchdog Driver Wdg <sup>102</sup> AUTOSAR\_SWS\_WatchdogDriver.pdf Microcontroller

Watchdog Interface WdgIf <sup>043</sup> AUTOSAR\_SWS\_WatchdogInterface.pdf Onboard Device

Watchdog Manager WdgM 013 AUTOSAR\_SWS\_WatchdogManager.pdf System Services Wireless Ethernet Driver WEth <sup>087</sup> AUTOSAR\_SWS\_WirelessEthernetDriver.pdf Wireless Comm.

er.pdf

XCP Xcp <sup>212</sup> AUTOSAR\_SWS\_XCP.pdf Communication

Driver WEthTrcv <sup>074</sup> AUTOSAR\_SWS\_WirelessEthernetTransceiverDriv

**Module short name**

Wireless Ethernet Transceiver

Document ID 150:

AUTOSAR\_TR\_BSWModuleList

**List of libraries** 

**Libraries abbreviation (API service prefix)**

**Libraries (Module) ID (uint16)**

BFx Library Bfx 205 AUTOSAR\_SWS\_BFXLibrary.pdf

CRC Library Crc 201 AUTOSAR\_SWS\_CRCLibrary.pdf E2E Library E2E 207 AUTOSAR\_SWS\_E2ELibrary.pdf EFx Library Efx 208 AUTOSAR\_SWS\_EFXLibrary.pdf IFl Library Ifl 209 AUTOSAR\_SWS\_IFLLibrary.pdf IFx Library Ifx 213 AUTOSAR\_SWS\_IFXLibrary.pdf MFl Library Mfl 210 AUTOSAR\_SWS\_MFLLibrary.pdf MFx Library Mfx 211 AUTOSAR\_SWS\_MFXLibrary.pdf

BSWMulticore Library Bmc 214 AUTOSAR\_SWS\_BSWMulticoreLibrary.pdf

**Specification document**

**Libraries short name**

Document ID 150:

AUTOSAR\_TR\_BSWModuleList

**List of special files**

**Short name (API service prefix)**

**File name Module** 

Memory Mapping MemMap (Prefix\_)MemMap.h 195 AUTOSAR\_SWS\_MemoryMapping.pdf Platform Types Platform Platform\_Types.h 199 AUTOSAR\_SWS\_PlatformTypes.pdf Standard Types Std Std\_Types.h 197 AUTOSAR\_SWS\_StandardTypes.pdf

Communication Stack Types Comtype ComStack\_Types.h 196 AUTOSAR\_SWS\_CommunicationStackTypes.pdf

**ID Specification document**

**AUTOSAR name**