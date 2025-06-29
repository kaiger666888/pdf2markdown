**Document Title** Technical Report on AUTOSAR Features

**Document Change History**

1 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

• Initial release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1104

2024-11-27 R24-11

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-7-0) 8

[2 Definition of terms and acronyms](#page-9-0) 10

[3 Related Documentation](#page-11-0) 12

[4 Features](#page-12-0) 13

[4.1 Level 1](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.1.1 \[FO\\_TR\\_FEAT\\_00064\] Basic\\_Functionality](#page-12-2) . . . . . . . . . . . 13 [4.1.2 \[FO\\_TR\\_FEAT\\_00122\] Communication](#page-13-0) . . . . . . . . . . . . . 14 [4.1.3 \[FO\\_TR\\_FEAT\\_00111\] Development](#page-14-0) . . . . . . . . . . . . . . 15 [4.1.4 \[FO\\_TR\\_FEAT\\_00086\] Diagnostic](#page-14-1) . . . . . . . . . . . . . . . . 15 [4.1.5 \[FO\\_TR\\_FEAT\\_00071\] Execution\\_Environment](#page-15-0) . . . . . . . . 16 [4.1.6 \[FO\\_TR\\_FEAT\\_00236\] Hardware\\_Support\\_IO](#page-15-1) . . . . . . . . . 16 [4.1.7 \[FO\\_TR\\_FEAT\\_00222\] Platform\\_Update](#page-16-0) . . . . . . . . . . . . 17 [4.1.8 \[FO\\_TR\\_FEAT\\_00043\] Safety](#page-16-1) . . . . . . . . . . . . . . . . . . 17 [4.1.9 \[FO\\_TR\\_FEAT\\_00207\] Security](#page-17-0) . . . . . . . . . . . . . . . . . 18 [4.1.10 \[FO\\_TR\\_FEAT\\_00096\] Standardized\\_Application\\_Interface](#page-18-0) . . 19 [4.1.11 \[FO\\_TR\\_FEAT\\_00055\] Storage](#page-18-1) . . . . . . . . . . . . . . . . . 19 [4.2 Level 2](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [4.2.1 \[FO\\_TR\\_FEAT\\_00107\] AIF\\_Method](#page-19-1) . . . . . . . . . . . . . . . 20 [4.2.2 \[FO\\_TR\\_FEAT\\_00202\] Automotive\\_API](#page-20-0) . . . . . . . . . . . . . 21 [4.2.3 \[FO\\_TR\\_FEAT\\_00218\] Certificate\\_Management](#page-20-1) . . . . . . . . 21 [4.2.4 \[FO\\_TR\\_FEAT\\_00205\] Charging](#page-21-0) . . . . . . . . . . . . . . . . . 22 [4.2.5 \[FO\\_TR\\_FEAT\\_00184\] Communication\\_State\\_Control](#page-21-1) . . . . 22 [4.2.6 \[FO\\_TR\\_FEAT\\_00186\] Container\\_PDU](#page-21-2) . . . . . . . . . . . . . 22 [4.2.7 \[FO\\_TR\\_FEAT\\_00210\] Cryptography](#page-22-0) . . . . . . . . . . . . . . 23 [4.2.8 \[FO\\_TR\\_FEAT\\_00117\] Debugging](#page-22-1) . . . . . . . . . . . . . . . . 23 [4.2.9 \[FO\\_TR\\_FEAT\\_00067\] Deterministic\\_Synchronisation](#page-23-0) . . . . . 24 [4.2.10 \[FO\\_TR\\_FEAT\\_00087\] Diagnostic\\_Communication](#page-23-1) . . . . . . 24 [4.2.11 \[FO\\_TR\\_FEAT\\_00091\] Diagnostic\\_Error\\_Memory](#page-24-0) . . . . . . . 25 [4.2.12 \[FO\\_TR\\_FEAT\\_00193\] E2E](#page-24-1) . . . . . . . . . . . . . . . . . . . 25 [4.2.13 \[FO\\_TR\\_FEAT\\_00221\] Firewall](#page-25-0) . . . . . . . . . . . . . . . . . . 26 [4.2.14 \[FO\\_TR\\_FEAT\\_00187\] Gateway\\_Support](#page-25-1) . . . . . . . . . . . . 26 [4.2.15 \[FO\\_TR\\_FEAT\\_00045\] Hardware\\_Test\\_Management](#page-26-0) . . . . . 27

[4.2.16 \[FO\\_TR\\_FEAT\\_00220\] Identity\\_and\\_Access\\_Management\\_](#page-26-1)

3 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

[4.2.17 \[FO\\_TR\\_FEAT\\_00132\] Intra\\_Machine\\_Communication](#page-26-2) . . . . 27 [4.2.18 \[FO\\_TR\\_FEAT\\_00209\] Intrusion\\_Detection\\_System](#page-27-0) . . . . . . 28 [4.2.19 \[FO\\_TR\\_FEAT\\_00219\] Key\\_Management](#page-27-1) . . . . . . . . . . . . 28

[IAM](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

[2.1 Acronyms and abbreviations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . 10

[1.1 Objectives](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.2 Scope](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.3 Motivation \(UseCase\)](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

[4.2.20 \[FO\\_TR\\_FEAT\\_00092\] Legislative\\_Diagnostics](#page-27-2) . . . . . . . . . 28 [4.2.21 \[FO\\_TR\\_FEAT\\_00112\] Logging](#page-28-0) . . . . . . . . . . . . . . . . . 29 [4.2.22 \[FO\\_TR\\_FEAT\\_00065\] Mathematical\\_Primitives](#page-29-0) . . . . . . . . 30 [4.2.23 \[FO\\_TR\\_FEAT\\_00120\] Measurement\\_and\\_Calibration](#page-29-1) . . . . 30 [4.2.24 \[FO\\_TR\\_FEAT\\_00073\] Mode\\_and\\_State\\_Management](#page-30-0) . . . . 31 [4.2.25 \[FO\\_TR\\_FEAT\\_00068\] Multi\\_Core](#page-30-1) . . . . . . . . . . . . . . . . 31 [4.2.26 \[FO\\_TR\\_FEAT\\_00179\] Network\\_Management](#page-31-0) . . . . . . . . . 32 [4.2.27 \[FO\\_TR\\_FEAT\\_00136\] Network\\_Technology](#page-31-1) . . . . . . . . . . 32 [4.2.28 \[FO\\_TR\\_FEAT\\_00056\] NVRAM\\_Access](#page-32-0) . . . . . . . . . . . . 33 [4.2.29 \[FO\\_TR\\_FEAT\\_00233\] Package\\_Authentication](#page-32-1) . . . . . . . . 33 [4.2.30 \[FO\\_TR\\_FEAT\\_00185\] Padding](#page-33-0) . . . . . . . . . . . . . . . . . 34 [4.2.31 \[FO\\_TR\\_FEAT\\_00059\] Persistency](#page-33-1) . . . . . . . . . . . . . . . 34 [4.2.32 \[FO\\_TR\\_FEAT\\_00110\] Physical\\_Dimensions\\_And\\_Units](#page-34-0) . . . 35 [4.2.33 \[FO\\_TR\\_FEAT\\_00232\] Rollback](#page-34-1) . . . . . . . . . . . . . . . . . 35 [4.2.34 \[FO\\_TR\\_FEAT\\_00072\] Runtime\\_Management](#page-34-2) . . . . . . . . . 35 [4.2.35 \[FO\\_TR\\_FEAT\\_00044\] Safe\\_Communication](#page-34-3) . . . . . . . . . . 35 [4.2.36 \[FO\\_TR\\_FEAT\\_00046\] Safe\\_Execution](#page-35-0) . . . . . . . . . . . . . 36 [4.2.37 \[FO\\_TR\\_FEAT\\_00052\] Safe\\_Memory](#page-35-1) . . . . . . . . . . . . . . 36 [4.2.38 \[FO\\_TR\\_FEAT\\_00066\] Scheduling](#page-36-0) . . . . . . . . . . . . . . . . 37 [4.2.39 \[FO\\_TR\\_FEAT\\_00195\] SecOC](#page-36-1) . . . . . . . . . . . . . . . . . . 37 [4.2.40 \[FO\\_TR\\_FEAT\\_00208\] Secure\\_Communication](#page-37-0) . . . . . . . . 38 [4.2.41 \[FO\\_TR\\_FEAT\\_00123\] Service\\_Oriented\\_Communication](#page-37-1) . . 38 [4.2.42 \[FO\\_TR\\_FEAT\\_00182\] Signalbased\\_Communication](#page-38-0) . . . . . 39 [4.2.43 \[FO\\_TR\\_FEAT\\_00230\] Software\\_Cluster\\_Update](#page-38-1) . . . . . . . 39 [4.2.44 \[FO\\_TR\\_FEAT\\_00078\] Software\\_Clustering](#page-39-0) . . . . . . . . . . 40 [4.2.45 \[FO\\_TR\\_FEAT\\_00235\] Suspend\\_Update](#page-39-1) . . . . . . . . . . . . 40 [4.2.46 \[FO\\_TR\\_FEAT\\_00196\] Time\\_Synchronization](#page-39-2) . . . . . . . . . 40 [4.2.47 \[FO\\_TR\\_FEAT\\_00119\] Timing\\_Analysis](#page-40-0) . . . . . . . . . . . . . 41 [4.2.48 \[FO\\_TR\\_FEAT\\_00115\] Tracing\\_and\\_Profiling](#page-40-1) . . . . . . . . . . 41 [4.2.49 \[FO\\_TR\\_FEAT\\_00250\] Trusted\\_Platform](#page-41-0) . . . . . . . . . . . . 42 [4.2.50 \[FO\\_TR\\_FEAT\\_00231\] Update\\_History](#page-41-1) . . . . . . . . . . . . . 42 [4.2.51 \[FO\\_TR\\_FEAT\\_00234\] Update\\_Status\\_Reporting](#page-41-2) . . . . . . . 42 [4.2.52 \[FO\\_TR\\_FEAT\\_00199\] V2X](#page-42-0) . . . . . . . . . . . . . . . . . . . 43 [4.2.53 \[FO\\_TR\\_FEAT\\_00097\] Vehicle\\_Domain\\_Interfaces](#page-42-1) . . . . . . 43 [4.2.54 \[FO\\_TR\\_FEAT\\_00223\] Vehicle\\_Software\\_Update](#page-43-0) . . . . . . . 44 [4.3 Level 3](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [4.3.1 \[FO\\_TR\\_FEAT\\_00098\] ADAS](#page-44-1) . . . . . . . . . . . . . . . . . . 45 [4.3.2 \[FO\\_TR\\_FEAT\\_00048\] Alive\\_Supervision](#page-44-2) . . . . . . . . . . . . 45 [4.3.3 \[FO\\_TR\\_FEAT\\_00109\] Application\\_Software\\_Design\\_Patterns](#page-45-0) 46 [4.3.4 \[FO\\_TR\\_FEAT\\_00075\] Application\\_State\\_Management](#page-45-1) . . . . 46 [4.3.5 \[FO\\_TR\\_FEAT\\_00118\] ARTI\\_Debugging](#page-45-2) . . . . . . . . . . . . 46 [4.3.6 \[FO\\_TR\\_FEAT\\_00116\] ARTI\\_Tracing](#page-46-0) . . . . . . . . . . . . . . 47 [4.3.7 \[FO\\_TR\\_FEAT\\_00101\] Body\\_And\\_Comfort](#page-46-1) . . . . . . . . . . . 47 [4.3.8 \[FO\\_TR\\_FEAT\\_00191\] Bus\\_Mirror](#page-46-2) . . . . . . . . . . . . . . . . 47 [4.3.9 \[FO\\_TR\\_FEAT\\_00157\] CAN](#page-47-0) . . . . . . . . . . . . . . . . . . . 48 [4.3.10 \[FO\\_TR\\_FEAT\\_00102\] Chassis](#page-47-1) . . . . . . . . . . . . . . . . . 48

4 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

[4.3.11 \[FO\\_TR\\_FEAT\\_00124\] DDS](#page-48-0) . . . . . . . . . . . . . . . . . . . 49 [4.3.12 \[FO\\_TR\\_FEAT\\_00049\] Deadline\\_Supervision](#page-48-1) . . . . . . . . . 49 [4.3.13 \[FO\\_TR\\_FEAT\\_00114\] Default\\_Error\\_Tracer](#page-48-2) . . . . . . . . . . 49 [4.3.14 \[FO\\_TR\\_FEAT\\_00178\] Deterministic\\_Communication](#page-49-0) . . . . . 50 [4.3.15 \[FO\\_TR\\_FEAT\\_00212\] Dig\\_Signatures](#page-49-1) . . . . . . . . . . . . . 50 [4.3.16 \[FO\\_TR\\_FEAT\\_00058\] EEPROM](#page-49-2) . . . . . . . . . . . . . . . . 50 [4.3.17 \[FO\\_TR\\_FEAT\\_00213\] Encryption\\_and\\_Decryption](#page-50-0) . . . . . . 51 [4.3.18 \[FO\\_TR\\_FEAT\\_00137\] Ethernet](#page-50-1) . . . . . . . . . . . . . . . . . 51 [4.3.19 \[FO\\_TR\\_FEAT\\_00060\] File\\_Storage](#page-51-0) . . . . . . . . . . . . . . . 52 [4.3.20 \[FO\\_TR\\_FEAT\\_00057\] Flash](#page-51-1) . . . . . . . . . . . . . . . . . . . 52 [4.3.21 \[FO\\_TR\\_FEAT\\_00156\] FlexRay](#page-52-0) . . . . . . . . . . . . . . . . . 53 [4.3.22 \[FO\\_TR\\_FEAT\\_00190\] Frame\\_Routing](#page-52-1) . . . . . . . . . . . . . 53 [4.3.23 \[FO\\_TR\\_FEAT\\_00106\] Fuel\\_Cell](#page-52-2) . . . . . . . . . . . . . . . . 53 [4.3.24 \[FO\\_TR\\_FEAT\\_00211\] Hashcodes](#page-53-0) . . . . . . . . . . . . . . . 54 [4.3.25 \[FO\\_TR\\_FEAT\\_00103\] HMI\\_Multimedia\\_And\\_Telematics](#page-53-1) . . . 54 [4.3.26 \[FO\\_TR\\_FEAT\\_00242\] I2C](#page-53-2) . . . . . . . . . . . . . . . . . . . . 54 [4.3.27 \[FO\\_TR\\_FEAT\\_00134\] Inter\\_Process\\_Communication](#page-54-0) . . . . 55 [4.3.28 \[FO\\_TR\\_FEAT\\_00133\] Inter\\_Runnable\\_Communication](#page-54-1) . . . . 55 [4.3.29 \[FO\\_TR\\_FEAT\\_00108\] Interface\\_Naming\\_Convention](#page-55-0) . . . . . 56 [4.3.30 \[FO\\_TR\\_FEAT\\_00135\] InterOSCommunication\\_IOC](#page-55-1) . . . . . . 56 [4.3.31 \[FO\\_TR\\_FEAT\\_00167\] IP](#page-55-2) . . . . . . . . . . . . . . . . . . . . . 56 [4.3.32 \[FO\\_TR\\_FEAT\\_00189\] IPDU\\_Routing](#page-56-0) . . . . . . . . . . . . . . 57 [4.3.33 \[FO\\_TR\\_FEAT\\_00206\] ISO15118\\_2](#page-56-1) . . . . . . . . . . . . . . . 57 [4.3.34 \[FO\\_TR\\_FEAT\\_00061\] Key\\_Value\\_Storage](#page-56-2) . . . . . . . . . . . 57 [4.3.35 \[FO\\_TR\\_FEAT\\_00151\] LIN](#page-57-0) . . . . . . . . . . . . . . . . . . . . 58 [4.3.36 \[FO\\_TR\\_FEAT\\_00113\] Log\\_and\\_Trace](#page-57-1) . . . . . . . . . . . . . 58 [4.3.37 \[FO\\_TR\\_FEAT\\_00050\] Logical\\_Supervision](#page-58-0) . . . . . . . . . . 59 [4.3.38 \[FO\\_TR\\_FEAT\\_00074\] Machine\\_State\\_Management](#page-58-1) . . . . . 59 [4.3.39 \[FO\\_TR\\_FEAT\\_00053\] Memory\\_Protection](#page-58-2) . . . . . . . . . . . 59 [4.3.40 \[FO\\_TR\\_FEAT\\_00216\] Message\\_Auth\\_Codes](#page-59-0) . . . . . . . . . 60 [4.3.41 \[FO\\_TR\\_FEAT\\_00237\] Modular\\_Software\\_Cluster\\_Support](#page-59-1) . 60 [4.3.42 \[FO\\_TR\\_FEAT\\_00076\] Network\\_State\\_Management](#page-59-2) . . . . . 60 [4.3.43 \[FO\\_TR\\_FEAT\\_00094\] OBD\\_on\\_UDS](#page-60-0) . . . . . . . . . . . . . . 61 [4.3.44 \[FO\\_TR\\_FEAT\\_00093\] OBDII](#page-60-1) . . . . . . . . . . . . . . . . . . 61

[4.3.45 \[FO\\_TR\\_FEAT\\_00104\] Occupant\\_And\\_Pedestrian\\_Safety\\_](#page-60-2)

5 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

[4.3.46 \[FO\\_TR\\_FEAT\\_00180\] Partial\\_Networking](#page-61-0) . . . . . . . . . . . 62 [4.3.47 \[FO\\_TR\\_FEAT\\_00062\] Persistency\\_Update](#page-61-1) . . . . . . . . . . 62 [4.3.48 \[FO\\_TR\\_FEAT\\_00105\] Powertrain](#page-61-2) . . . . . . . . . . . . . . . . 62 [4.3.49 \[FO\\_TR\\_FEAT\\_00217\] Random\\_Number\\_Generation](#page-62-0) . . . . . 63 [4.3.50 \[FO\\_TR\\_FEAT\\_00131\] Remote\\_IAM](#page-62-1) . . . . . . . . . . . . . . 63 [4.3.51 \[FO\\_TR\\_FEAT\\_00054\] Safe\\_Storage](#page-62-2) . . . . . . . . . . . . . . 63 [4.3.52 \[FO\\_TR\\_FEAT\\_00063\] Secure\\_Storage](#page-63-0) . . . . . . . . . . . . . 64 [4.3.53 \[FO\\_TR\\_FEAT\\_00198\] Secure\\_Time](#page-63-1) . . . . . . . . . . . . . . 64 [4.3.54 \[FO\\_TR\\_FEAT\\_00130\] Service\\_Discovery](#page-63-2) . . . . . . . . . . . 64 [4.3.55 \[FO\\_TR\\_FEAT\\_00188\] Signal\\_Routing](#page-63-3) . . . . . . . . . . . . . 64

[Systems](#page-60-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61

[4.3.56 \[FO\\_TR\\_FEAT\\_00129\] Signal\\_to\\_Service\\_Communication](#page-64-0) . . 65 [4.3.57 \[FO\\_TR\\_FEAT\\_00183\] Signalbased\\_Over\\_Ethernet](#page-64-1) . . . . . . 65 [4.3.58 \[FO\\_TR\\_FEAT\\_00127\] SOME\\_IP](#page-64-2) . . . . . . . . . . . . . . . . 65 [4.3.59 \[FO\\_TR\\_FEAT\\_00090\] SOVD](#page-65-0) . . . . . . . . . . . . . . . . . . 66 [4.3.60 \[FO\\_TR\\_FEAT\\_00243\] SPI](#page-65-1) . . . . . . . . . . . . . . . . . . . . 66 [4.3.61 \[FO\\_TR\\_FEAT\\_00047\] System\\_Health\\_Monitoring\\_SHM](#page-65-2) . . . 66 [4.3.62 \[FO\\_TR\\_FEAT\\_00241\] Time\\_Precision\\_Measurement](#page-66-0) . . . . 67 [4.3.63 \[FO\\_TR\\_FEAT\\_00197\] Time\\_Validation](#page-66-1) . . . . . . . . . . . . . 67 [4.3.64 \[FO\\_TR\\_FEAT\\_00240\] Timebase\\_Cloning](#page-66-2) . . . . . . . . . . . 67 [4.3.65 \[FO\\_TR\\_FEAT\\_00192\] Tunneling](#page-67-0) . . . . . . . . . . . . . . . . 68 [4.3.66 \[FO\\_TR\\_FEAT\\_00088\] UDS](#page-67-1) . . . . . . . . . . . . . . . . . . . 68 [4.3.67 \[FO\\_TR\\_FEAT\\_00224\] Update\\_Orchestration](#page-68-0) . . . . . . . . . 69 [4.3.68 \[FO\\_TR\\_FEAT\\_00200\] V2X\\_China](#page-68-1) . . . . . . . . . . . . . . . 69 [4.3.69 \[FO\\_TR\\_FEAT\\_00201\] V2X\\_Europe](#page-69-0) . . . . . . . . . . . . . . . 70 [4.3.70 \[FO\\_TR\\_FEAT\\_00077\] Vehicle\\_State\\_Management](#page-69-1) . . . . . . 70 [4.3.71 \[FO\\_TR\\_FEAT\\_00203\] VISS](#page-69-2) . . . . . . . . . . . . . . . . . . . 70 [4.3.72 \[FO\\_TR\\_FEAT\\_00181\] VNSM](#page-69-3) . . . . . . . . . . . . . . . . . . 70 [4.3.73 \[FO\\_TR\\_FEAT\\_00204\] VSS](#page-70-0) . . . . . . . . . . . . . . . . . . . 71 [4.3.74 \[FO\\_TR\\_FEAT\\_00051\] Watchdog](#page-70-1) . . . . . . . . . . . . . . . . 71 [4.3.75 \[FO\\_TR\\_FEAT\\_00249\] WWH\\_OBD](#page-70-2) . . . . . . . . . . . . . . . 71 [4.3.76 \[FO\\_TR\\_FEAT\\_00121\] XCP](#page-71-0) . . . . . . . . . . . . . . . . . . . 72 [4.3.77 \[FO\\_TR\\_FEAT\\_00095\] Zero\\_Emission](#page-71-1) . . . . . . . . . . . . . 72 [4.4 Level 4](#page-71-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [4.4.1 \[FO\\_TR\\_FEAT\\_00215\] Asymmetric\\_Encryption](#page-71-3) . . . . . . . . 72 [4.4.2 \[FO\\_TR\\_FEAT\\_00100\] Automated\\_Driving\\_Interfaces](#page-72-0) . . . . . 73 [4.4.3 \[FO\\_TR\\_FEAT\\_00229\] Backend\\_Connectivity](#page-72-1) . . . . . . . . . 73 [4.4.4 \[FO\\_TR\\_FEAT\\_00158\] CAN\\_Physical\\_Layer](#page-72-2) . . . . . . . . . . 73 [4.4.5 \[FO\\_TR\\_FEAT\\_00163\] CAN\\_Protocols](#page-73-0) . . . . . . . . . . . . . 74 [4.4.6 \[FO\\_TR\\_FEAT\\_00246\] CRC\\_Support](#page-73-1) . . . . . . . . . . . . . . 74 [4.4.7 \[FO\\_TR\\_FEAT\\_00126\] DDS\\_E2E](#page-74-0) . . . . . . . . . . . . . . . . 75 [4.4.8 \[FO\\_TR\\_FEAT\\_00125\] DDS\\_Security](#page-74-1) . . . . . . . . . . . . . . 75 [4.4.9 \[FO\\_TR\\_FEAT\\_00177\] DHCP](#page-74-2) . . . . . . . . . . . . . . . . . . 75 [4.4.10 \[FO\\_TR\\_FEAT\\_00089\] DoIP](#page-75-0) . . . . . . . . . . . . . . . . . . . 76 [4.4.11 \[FO\\_TR\\_FEAT\\_00139\] ETH](#page-75-1) . . . . . . . . . . . . . . . . . . . 76 [4.4.12 \[FO\\_TR\\_FEAT\\_00238\] Ethernet\\_Time\\_Sync](#page-76-0) . . . . . . . . . . 77 [4.4.13 \[FO\\_TR\\_FEAT\\_00239\] FlexRay\\_Time\\_Sync](#page-76-1) . . . . . . . . . . 77 [4.4.14 \[FO\\_TR\\_FEAT\\_00226\] HMI\\_Update\\_Approval](#page-76-2) . . . . . . . . . 77 [4.4.15 \[FO\\_TR\\_FEAT\\_00227\] HMI\\_Update\\_Notification](#page-77-0) . . . . . . . . 78 [4.4.16 \[FO\\_TR\\_FEAT\\_00244\] I2C\\_Controller](#page-77-1) . . . . . . . . . . . . . . 78 [4.4.17 \[FO\\_TR\\_FEAT\\_00245\] I2C\\_Target](#page-77-2) . . . . . . . . . . . . . . . . 78 [4.4.18 \[FO\\_TR\\_FEAT\\_00172\] ICMP](#page-77-3) . . . . . . . . . . . . . . . . . . . 78 [4.4.19 \[FO\\_TR\\_FEAT\\_00168\] IP\\_V4](#page-78-0) . . . . . . . . . . . . . . . . . . 79 [4.4.20 \[FO\\_TR\\_FEAT\\_00170\] IP\\_V6](#page-79-0) . . . . . . . . . . . . . . . . . . 80 [4.4.21 \[FO\\_TR\\_FEAT\\_00176\] IPSec](#page-79-1) . . . . . . . . . . . . . . . . . . 80 [4.4.22 \[FO\\_TR\\_FEAT\\_00138\] ITS\\_G5](#page-80-0) . . . . . . . . . . . . . . . . . 81 [4.4.23 \[FO\\_TR\\_FEAT\\_00152\] LIN\\_Master](#page-80-1) . . . . . . . . . . . . . . . 81

6 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

[4.4.24 \[FO\\_TR\\_FEAT\\_00154\] LIN\\_Slave](#page-81-0) . . . . . . . . . . . . . . . . 82 [4.4.25 \[FO\\_TR\\_FEAT\\_00145\] MACsec](#page-81-1) . . . . . . . . . . . . . . . . . 82 [4.4.26 \[FO\\_TR\\_FEAT\\_00251\] Resource\\_Partitioning](#page-82-0) . . . . . . . . . 83 [4.4.27 \[FO\\_TR\\_FEAT\\_00128\] SOME\\_IP\\_E2E](#page-82-1) . . . . . . . . . . . . . 83 [4.4.28 \[FO\\_TR\\_FEAT\\_00214\] Symmetric\\_Encryption](#page-83-0) . . . . . . . . . 84 [4.4.29 \[FO\\_TR\\_FEAT\\_00174\] TCP](#page-83-1) . . . . . . . . . . . . . . . . . . . 84 [4.4.30 \[FO\\_TR\\_FEAT\\_00146\] TSN](#page-84-0) . . . . . . . . . . . . . . . . . . . 85 [4.4.31 \[FO\\_TR\\_FEAT\\_00173\] UDP](#page-84-1) . . . . . . . . . . . . . . . . . . . 85 [4.4.32 \[FO\\_TR\\_FEAT\\_00247\] UDS\\_on\\_CAN](#page-84-2) . . . . . . . . . . . . . . 85 [4.4.33 \[FO\\_TR\\_FEAT\\_00248\] UDS\\_on\\_FlexRay](#page-85-0) . . . . . . . . . . . . 86 [4.4.34 \[FO\\_TR\\_FEAT\\_00225\] Update\\_Orchestration\\_Safety](#page-85-1) . . . . . 86 [4.4.35 \[FO\\_TR\\_FEAT\\_00099\] VMCI](#page-85-2) . . . . . . . . . . . . . . . . . . . 86 [4.4.36 \[FO\\_TR\\_FEAT\\_00228\] Wired\\_Connectivity](#page-86-0) . . . . . . . . . . . 87 [4.5 Level 5](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [4.5.1 \[FO\\_TR\\_FEAT\\_00169\] ARP](#page-86-2) . . . . . . . . . . . . . . . . . . . 87 [4.5.2 \[FO\\_TR\\_FEAT\\_00161\] CAN\\_2\\_0](#page-86-3) . . . . . . . . . . . . . . . . 87 [4.5.3 \[FO\\_TR\\_FEAT\\_00160\] CAN\\_FD](#page-87-0) . . . . . . . . . . . . . . . . . 88 [4.5.4 \[FO\\_TR\\_FEAT\\_00164\] CAN\\_NM](#page-87-1) . . . . . . . . . . . . . . . . 88 [4.5.5 \[FO\\_TR\\_FEAT\\_00166\] CAN\\_Time\\_Sync](#page-87-2) . . . . . . . . . . . . 88 [4.5.6 \[FO\\_TR\\_FEAT\\_00165\] CAN\\_TP](#page-88-0) . . . . . . . . . . . . . . . . . 89 [4.5.7 \[FO\\_TR\\_FEAT\\_00159\] CAN\\_XL](#page-88-1) . . . . . . . . . . . . . . . . . 89 [4.5.8 \[FO\\_TR\\_FEAT\\_00141\] ETH\\_100\\_BASE\\_T](#page-88-2) . . . . . . . . . . . 89 [4.5.9 \[FO\\_TR\\_FEAT\\_00140\] ETH\\_10\\_BASE\\_T1S](#page-88-3) . . . . . . . . . . 89 [4.5.10 \[FO\\_TR\\_FEAT\\_00144\] ETH\\_Switch](#page-89-0) . . . . . . . . . . . . . . . 90 [4.5.11 \[FO\\_TR\\_FEAT\\_00142\] ETH\\_XYZ\\_BASE\\_T1](#page-89-1) . . . . . . . . . . 90 [4.5.12 \[FO\\_TR\\_FEAT\\_00143\] Ethernet\\_Wake\\_on\\_data\\_line](#page-89-2) . . . . . 90 [4.5.13 \[FO\\_TR\\_FEAT\\_00149\] Ingress\\_Policing](#page-90-0) . . . . . . . . . . . . . 91 [4.5.14 \[FO\\_TR\\_FEAT\\_00153\] LIN\\_TP\\_Master](#page-90-1) . . . . . . . . . . . . . 91 [4.5.15 \[FO\\_TR\\_FEAT\\_00155\] LIN\\_TP\\_Slave](#page-90-2) . . . . . . . . . . . . . . 91 [4.5.16 \[FO\\_TR\\_FEAT\\_00171\] NDP](#page-90-3) . . . . . . . . . . . . . . . . . . . 91 [4.5.17 \[FO\\_TR\\_FEAT\\_00252\] Storage\\_Quota](#page-91-0) . . . . . . . . . . . . . 92 [4.5.18 \[FO\\_TR\\_FEAT\\_00175\] TLS](#page-91-1) . . . . . . . . . . . . . . . . . . . . 92 [4.5.19 \[FO\\_TR\\_FEAT\\_00148\] Traffic\\_Prioritization](#page-91-2) . . . . . . . . . . . 92 [4.5.20 \[FO\\_TR\\_FEAT\\_00150\] Transport\\_Protocol\\_1722\\_TP](#page-92-0) . . . . . 93 [4.5.21 \[FO\\_TR\\_FEAT\\_00147\] TSN\\_Profiles](#page-92-1) . . . . . . . . . . . . . . 93 [4.5.22 \[FO\\_TR\\_FEAT\\_00162\] TT\\_CAN](#page-92-2) . . . . . . . . . . . . . . . . . 93

7 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

This technical report provides information about the Features of the AUTOSAR Standard. An AUTOSAR Feature is a characteristic of the AUTOSAR Standard to satisfy a user objective. This document represents infomation of the AUTOSAR Features and its Branches of each Feature, presented in a graph (AUTOSAR Feature Graph or in short: Feature Graph) similar to a tree. The Feature Graph release in R24-11 is preliminary

As a goal, the sum of all AUTOSAR Features shall cover the whole AUTOSAR Standard. That means vice versa, everything in the AUTOSAR Standard shall be covered

The AUTOSAR Features cover a wide range of functionalities, from hardware abstraction and communication to safety, security, and system diagnostics, ensuring that au-

As a user of the AUTOSAR Standard, I want to select a consistent subset of AUTOSAR documents based on short and expressive terms. As an AUTOSAR developer (docowner), I want to analyze dependencies to other documents, and I also want to describe dependencies of my own document to other documents. As a product manager, I want to discuss and plan implementations based on standardized Features. As a concept owner, I want to identify the integrated Features and the respective documents in

Communication >Network Technology >CAN >(CAN 2.0 , CAN FD, CAN XL)

as a recommended pattern: If the user decide to select CAN, they automatically would get the Standard documents for CAN 2.0 and CAN FD. Optionally they can select the CAN XL which automatically selects Ethernet. Considering the resource consumption of the CAN XL-Feature and resulting additional costs of a product it makes sense to decide, if the CAN XL-Feature is required or not. Hardware extensions must be

8 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

<span id="page-7-0"></span>**1 Introduction**

<span id="page-7-1"></span>**1.1 Objectives**

<span id="page-7-2"></span>**1.2 Scope**

the Standard.

Example for Feature Branch:

by an AUTOSAR Feature.

<span id="page-7-3"></span>**1.3 Motivation (UseCase)**

In terms of use cases this means for example:

and will be developed further in the upcoming release

tomotive software is interoperable, reliable and future-proof.

foreseen as well. It does not make sense to select that Feature for a single ECU. Also, the respective communication partners should have selected that Feature as well.

It is helpful for a user to select this function under a single term and not to select several SWS elements, which always carries a high risk of forgetting or overlooking something.

9 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

<span id="page-9-0"></span>**2 Definition of terms and acronyms**

ADAS Advanced Driving Assistance Systems

BASE-T Ethernet standard for local area networks with twisted pair cabling

CAN XL Controller Area Network longer data frames and higher data rates

that are not included in the AUTOSAR glossary[\[1\]](#page-11-1).

<span id="page-9-1"></span>**2.1 Acronyms and abbreviations**

AIF Application InterFace AP see [\[1\]](#page-11-1) AUTOSAR Glossary API see [\[1\]](#page-11-1) AUTOSAR Glossary ARP see [\[1\]](#page-11-1) AUTOSAR Glossary ARTI see [\[1\]](#page-11-1) AUTOSAR Glossary

CAN see [\[1\]](#page-11-1) AUTOSAR Glossary

CP see [\[1\]](#page-11-1) AUTOSAR Glossary CRC see [\[1\]](#page-11-1) AUTOSAR Glossary

DDS see [\[1\]](#page-11-1) AUTOSAR Glossary DHCP see [\[1\]](#page-11-1) AUTOSAR Glossary DoIP see [\[1\]](#page-11-1) AUTOSAR Glossary DTC see [\[1\]](#page-11-1) AUTOSAR Glossary E2E see [\[1\]](#page-11-1) AUTOSAR Glossary E2EXF End-to-End Extension Framework ECU see [\[1\]](#page-11-1) AUTOSAR Glossary EEPROM see [\[1\]](#page-11-1) AUTOSAR Glossary

FC see [\[1\]](#page-11-1) AUTOSAR Glossary FO see [\[1\]](#page-11-1) AUTOSAR Glossary Hardware Support IO (Input Output) Hardware Support Input Output HMI Human Machine Interface I2C Inter-Integrated Circuit

IAM Identity and Access Management ICMP see [\[1\]](#page-11-1) AUTOSAR Glossary IDS Intrusion Detection System

IP see [\[1\]](#page-11-1) AUTOSAR Glossary IP V4 Internet Protocol version 4 IP V6 Internet Protocol version 6

IOC Inter-Operating System Communication

IPDU Interaction Layer Protocol Data Unit

5

10 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

ETH Ethernet

CXPI Clock Extension Peripheral Interface

CAN FD Controller Area Network Flexible Data-Rate CAN NM Controller Area Network Network Management CAN TP Controller Area Network Transport Protocol

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to the Feature Graph

4

SCREIAM Service Communication Registration, Interaction, and Application Management

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

11 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

IPSec Internet Protocol Security LIN see [\[1\]](#page-11-1) AUTOSAR Glossary MACsec Media Access Control Security MMU see [\[1\]](#page-11-1) AUTOSAR Glossary MPU see [\[1\]](#page-11-1) AUTOSAR Glossary NDP Neighbor Discovery Protocol

NVM non-volatile memory NVRAM see [\[1\]](#page-11-1) AUTOSAR Glossary OBD see [\[1\]](#page-11-1) AUTOSAR Glossary OBDII On-Board Diagnostics II PDU see [\[1\]](#page-11-1) AUTOSAR Glossary

SecOC Secure Onboard Communication SHM see [\[1\]](#page-11-1) AUTOSAR Glossary SOME/IP see [\[1\]](#page-11-1) AUTOSAR Glossary

SOVD Service Oriented Vehicle Diagnostics

TT CAN Time Triggered Controller Area Network

SPI see [\[1\]](#page-11-1) AUTOSAR Glossary TCP see [\[1\]](#page-11-1) AUTOSAR Glossary TLS see [\[1\]](#page-11-1) AUTOSAR Glossary

TSN see [\[1\]](#page-11-1) AUTOSAR Glossary

UDP see [\[1\]](#page-11-1) AUTOSAR Glossary UDS see [\[1\]](#page-11-1) AUTOSAR Glossary V2X see [\[1\]](#page-11-1) AUTOSAR Glossary VISS see [\[1\]](#page-11-1) AUTOSAR Glossary VMCI Vehicle Motion Control Interface VSS Vehicle Signal Specification

TP Transport Protocol

WETH Wake-Up-Ethernet

XCP see [\[1\]](#page-11-1) AUTOSAR Glossary

<span id="page-11-0"></span>**3 Related Documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_MOD\_Features

<span id="page-11-3"></span>[3] AUTOSAR Feature Model Exchange Format

AUTOSAR\_FO\_TPS\_FeatureModelExchangeFormat

12 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

<span id="page-11-2"></span>[2] AUTOSAR Feature Model

<span id="page-11-1"></span>[1] Glossary

<span id="page-12-3"></span>This chapter descibes the AUTOSAR Features and its Branches, presented in a Feature Graph. The complete Feature Graph is published separately in the Feature Model documentation [\[2\]](#page-11-2). The Feature Graph complies to the AUTOSAR Feature Model Ex-

**Figure 4.1: Legend for Feature Graph figures**

The following chapters present the AUTOSAR Features level by level, starting with root level 1. The Features are ordered alphabetically. Each Feature begins with its name, a graphical representation of its children, followed by a table of the Feature's attributes.

> FO\_TR\_FEAT\_00043 Safety

<span id="page-12-4"></span>FO\_TR\_FEAT\_00064 Basic\_Functionality

**Figure 4.3: Feature FO\_TR\_FEAT\_00064**

13 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

**Figure 4.2: AR\_Features**

FO\_TR\_FEAT\_00042 AUTOSAR\_Features

> FO\_TR\_FEAT\_00055 Storage

FO\_TR\_FEAT\_00066 Scheduling

FO\_TR\_FEAT\_00071 Execution\_Environment FO\_TR\_FEAT\_00207 Security

FO\_TR\_FEAT\_00122 Communication

FO\_TR\_FEAT\_00068 Multi\_Core

FO\_TR\_FEAT\_00236 Hardware\_Support\_IO

To read the figures in this document properly, please see the legend below:

<span id="page-12-0"></span>**4 Features**

change Format [\[3\]](#page-11-3).

FO\_TR\_FEAT\_00111 Development

<span id="page-12-1"></span>**4.1 Level 1**

FO\_TR\_FEAT\_00086 Diagnostic

FO\_TR\_FEAT\_00067 Deterministic\_Synchronisation

FO\_TR\_FEAT\_00096 Standardized\_Application\_Interface FO\_TR\_FEAT\_00064 Basic\_Functionality

<span id="page-12-2"></span>**4.1.1 [FO\_TR\_FEAT\_00064] Basic\_Functionality**

FO\_TR\_FEAT\_00222 Platform\_Update

FO\_TR\_FEAT\_00065 Mathematical\_Primitives

*Short Name:* FO\_TR\_FEAT\_00064 *Long Name:* Basic\_Functionality

<span id="page-13-0"></span>**4.1.2 [FO\_TR\_FEAT\_00122] Communication**

FO\_TR\_FEAT\_00186 Container\_PDU

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00042\] AUTOSAR\\_Features](#page-12-3)

FO\_TR\_FEAT\_00182 Signalbased\_Communication

FO\_TR\_FEAT\_00199 V2X

*Short Name:* FO\_TR\_FEAT\_00122 *Long Name:* Communication *Obligation:* Optional

FO\_TR\_FEAT\_00185 Padding

FO\_TR\_FEAT\_00184 Communication\_State\_Control

FO\_TR\_FEAT\_00132 Intra\_Machine\_Communication

*Description:* The Basic Functionality represents the essential services and capabilities as a

• [\[FO\\_TR\\_FEAT\\_00066\] Scheduling](#page-36-2)

• [\[FO\\_TR\\_FEAT\\_00068\] Multi\\_Core](#page-30-2) **Table 4.1: Details FO\_TR\_FEAT\_00064**

> <span id="page-13-1"></span>FO\_TR\_FEAT\_00122 Communication

> FO\_TR\_FEAT\_00196 Time\_Synchronization

**Figure 4.4: Feature FO\_TR\_FEAT\_00122**

FO\_TR\_FEAT\_00136 Network\_Technology

• [\[FO\\_TR\\_FEAT\\_00132\] Intra\\_Machine\\_Communication](#page-26-3)

• [\[FO\\_TR\\_FEAT\\_00182\] Signalbased\\_Communication](#page-38-2) • [\[FO\\_TR\\_FEAT\\_00184\] Communication\\_State\\_Control](#page-21-3)

• [\[FO\\_TR\\_FEAT\\_00136\] Network\\_Technology](#page-31-2) • [\[FO\\_TR\\_FEAT\\_00179\] Network\\_Management](#page-31-3)

FO\_TR\_FEAT\_00193 E2E

between different software components, Electronic Control Units (ECUs), and external

FO\_TR\_FEAT\_00123 Service\_Oriented\_Communication FO\_TR\_FEAT\_00179 Network\_Management FO\_TR\_FEAT\_00202 Automotive\_API

FO\_TR\_FEAT\_00187 Gateway\_Support

FO\_TR\_FEAT\_00195 SecOC

FO\_TR\_FEAT\_00205 Charging

*Description:* This Feature describes mechanisms and protocols that enable data exchange

• [\[FO\\_TR\\_FEAT\\_00185\] Padding](#page-33-2)

• [\[FO\\_TR\\_FEAT\\_00193\] E2E](#page-24-2) • [\[FO\\_TR\\_FEAT\\_00195\] SecOC](#page-36-3)

• [\[FO\\_TR\\_FEAT\\_00199\] V2X](#page-42-2)

• [\[FO\\_TR\\_FEAT\\_00186\] Container\\_PDU](#page-21-4) • [\[FO\\_TR\\_FEAT\\_00187\] Gateway\\_Support](#page-25-2)

• [\[FO\\_TR\\_FEAT\\_00202\] Automotive\\_API](#page-20-2)

**Table 4.2: Details FO\_TR\_FEAT\_00122**

14 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

• [\[FO\\_TR\\_FEAT\\_00205\] Charging](#page-21-5)

• [\[FO\\_TR\\_FEAT\\_00196\] Time\\_Synchronization](#page-39-3)

*Sub Features:* • [\[FO\\_TR\\_FEAT\\_00123\] Service\\_Oriented\\_Communication](#page-37-2)

systems within an automotive environment.

::Deinitialize() ) *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00042\] AUTOSAR\\_Features](#page-12-3)

*Sub Features:* • [\[FO\\_TR\\_FEAT\\_00065\] Mathematical\\_Primitives](#page-29-2)

foundation for developing and operating automotive software applications. Furthermore initialization and shutdown at runtime. (Eg. ara::core::Initialize() and

• [\[FO\\_TR\\_FEAT\\_00067\] Deterministic\\_Synchronisation](#page-23-2)

*Obligation:* Mandatory

FO\_TR\_FEAT\_00115 Tracing\_and\_Profiling

FO\_TR\_FEAT\_00091 Diagnostic\_Error\_Memory

<span id="page-14-0"></span>**4.1.3 [FO\_TR\_FEAT\_00111] Development**

*Short Name:* FO\_TR\_FEAT\_00111 *Long Name:* Development *Obligation:* Optional

<span id="page-14-1"></span>**4.1.4 [FO\_TR\_FEAT\_00086] Diagnostic**

FO\_TR\_FEAT\_00092 Legislative\_Diagnostics

*Short Name:* FO\_TR\_FEAT\_00086

*Long Name:* Diagnostic *Obligation:* Optional

FO\_TR\_FEAT\_00117 Debugging

FO\_TR\_FEAT\_00112 Logging

• [\[FO\\_TR\\_FEAT\\_00115\] Tracing\\_and\\_Profiling](#page-40-2)

• [\[FO\\_TR\\_FEAT\\_00120\] Measurement\\_and\\_Calibration](#page-29-3)

**Figure 4.5: Feature FO\_TR\_FEAT\_00111**

*Description:* This Feature facilitates and enhances the software development process for

• [\[FO\\_TR\\_FEAT\\_00117\] Debugging](#page-22-2)

• [\[FO\\_TR\\_FEAT\\_00119\] Timing\\_Analysis](#page-40-3)

**Table 4.3: Details FO\_TR\_FEAT\_00111**

FO\_TR\_FEAT\_00087 Diagnostic\_Communication

**Figure 4.6: Feature FO\_TR\_FEAT\_00086**

*Description:* This Feature ensures that diagnostic information is consistently represented,that it

5

15 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

legislative requirements.

allows for effective maintenance and troubleshooting, and that it complies with

<span id="page-14-3"></span>FO\_TR\_FEAT\_00086 Diagnostic

automotive systems.

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00042\] AUTOSAR\\_Features](#page-12-3)

*Sub Features:* • [\[FO\\_TR\\_FEAT\\_00112\] Logging](#page-28-1)

<span id="page-14-2"></span>FO\_TR\_FEAT\_00111 Development

FO\_TR\_FEAT\_00120 Measurement\_and\_Calibration AUTOSAR FO R24-11

FO\_TR\_FEAT\_00119 Timing\_Analysis

<span id="page-15-2"></span>FO\_TR\_FEAT\_00073 Mode\_and\_State\_Management

mechanisms that enable the execution of automotive software components on

facilitates interaction between the software applications and the vehicle's hardware

• [\[FO\\_TR\\_FEAT\\_00073\] Mode\\_and\\_State\\_Management](#page-30-3)

• [\[FO\\_TR\\_FEAT\\_00078\] Software\\_Clustering](#page-39-4)

**Table 4.5: Details FO\_TR\_FEAT\_00071**

*Description:* The Hardware Support IO (Input Output) in AUTOSAR refers to the Feature that

5

16 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

4

**Table 4.4: Details FO\_TR\_FEAT\_00086**

FO\_TR\_FEAT\_00072 Runtime\_Management

*Description:* The Execution Environment describes the underlying infrastructure and support

Electronic Control Units (ECUs).

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00042\] AUTOSAR\\_Features](#page-12-3) *Sub Features:* • [\[FO\\_TR\\_FEAT\\_00072\] Runtime\\_Management](#page-34-4)

<span id="page-15-1"></span>**4.1.6 [FO\_TR\_FEAT\_00236] Hardware\_Support\_IO**

components.

*Short Name:* FO\_TR\_FEAT\_00236 *Long Name:* Hardware\_Support\_IO

*Obligation:* Optional

**Figure 4.7: Feature FO\_TR\_FEAT\_00071**

FO\_TR\_FEAT\_00071 Execution\_Environment

• [\[FO\\_TR\\_FEAT\\_00091\] Diagnostic\\_Error\\_Memory](#page-24-3) • [\[FO\\_TR\\_FEAT\\_00092\] Legislative\\_Diagnostics](#page-27-3)

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00042\] AUTOSAR\\_Features](#page-12-3)

<span id="page-15-0"></span>**4.1.5 [FO\_TR\_FEAT\_00071] Execution\_Environment**

FO\_TR\_FEAT\_00078 Software\_Clustering

*Short Name:* FO\_TR\_FEAT\_00071 *Long Name:* Execution\_Environment

*Obligation:* Optional

*Sub Features:* • [\[FO\\_TR\\_FEAT\\_00087\] Diagnostic\\_Communication](#page-23-3)

*Applies to:* AP, CP

FO\_TR\_FEAT\_00230 Software\_Cluster\_Update

4

**Table 4.6: Details FO\_TR\_FEAT\_00236**

FO\_TR\_FEAT\_00231 Update\_History

**Figure 4.8: Feature FO\_TR\_FEAT\_00222**

*Description:* The Platform Update in AUTOSAR ensures that vehicle software remains up-to-date and functional through a managed process of updates

• [\[FO\\_TR\\_FEAT\\_00231\] Update\\_History](#page-41-3)

• [\[FO\\_TR\\_FEAT\\_00235\] Suspend\\_Update](#page-39-5) **Table 4.7: Details FO\_TR\_FEAT\_00222**

> FO\_TR\_FEAT\_00046 Safe\_Execution

**Figure 4.9: Feature FO\_TR\_FEAT\_00043**

17 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

<span id="page-16-2"></span>FO\_TR\_FEAT\_00043 Safety

> FO\_TR\_FEAT\_00052 Safe\_Memory

FO\_TR\_FEAT\_00044 Safe\_Communication

• [\[FO\\_TR\\_FEAT\\_00232\] Rollback](#page-34-5)

• [\[FO\\_TR\\_FEAT\\_00230\] Software\\_Cluster\\_Update](#page-38-3)

• [\[FO\\_TR\\_FEAT\\_00233\] Package\\_Authentication](#page-32-2) • [\[FO\\_TR\\_FEAT\\_00234\] Update\\_Status\\_Reporting](#page-41-4)

FO\_TR\_FEAT\_00222 Platform\_Update

> <span id="page-16-3"></span>FO\_TR\_FEAT\_00223 Vehicle\_Software\_Update

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00042\] AUTOSAR\\_Features](#page-12-3)

FO\_TR\_FEAT\_00234 Update\_Status\_Reporting

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00042\] AUTOSAR\\_Features](#page-12-3)

*Sub Features:* • [\[FO\\_TR\\_FEAT\\_00223\] Vehicle\\_Software\\_Update](#page-43-1)

<span id="page-16-0"></span>**4.1.7 [FO\_TR\_FEAT\_00222] Platform\_Update**

FO\_TR\_FEAT\_00233 Package\_Authentication

*Short Name:* FO\_TR\_FEAT\_00222 *Long Name:* Platform\_Update

*Obligation:* Optional

<span id="page-16-1"></span>**4.1.8 [FO\_TR\_FEAT\_00043] Safety**

FO\_TR\_FEAT\_00045 Hardware\_Test\_Management

«relation» Rollback

FO\_TR\_FEAT\_00232 Rollback

FO\_TR\_FEAT\_00235 Suspend\_Update

AUTOSAR FO R24-11

FO\_TR\_FEAT\_00232 Rollback

*Short Name:* FO\_TR\_FEAT\_00043

<span id="page-17-0"></span>**4.1.9 [FO\_TR\_FEAT\_00207] Security**

«relation» Package\_Authentication

> FO\_TR\_FEAT\_00219 Key\_Management

*Short Name:* FO\_TR\_FEAT\_00207

*Long Name:* Security *Obligation:* Optional

FO\_TR\_FEAT\_00250 Trusted\_Platform

FO\_TR\_FEAT\_00233 Package\_Authentication

*Relations:* [\[FO\\_TR\\_FEAT\\_00232\] Rollback](#page-34-5)

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00042\] AUTOSAR\\_Features](#page-12-3) *Sub Features:* • [\[FO\\_TR\\_FEAT\\_00044\] Safe\\_Communication](#page-34-6)

*Description:* Safety according to ISO26262. The underlying structure follows annex D of

• [\[FO\\_TR\\_FEAT\\_00045\] Hardware\\_Test\\_Management](#page-26-4)

• [\[FO\\_TR\\_FEAT\\_00046\] Safe\\_Execution](#page-35-2) • [\[FO\\_TR\\_FEAT\\_00052\] Safe\\_Memory](#page-35-3) **Table 4.8: Details FO\_TR\_FEAT\_00043**

> FO\_TR\_FEAT\_00209 Intrusion\_Detection\_System

**Figure 4.10: Feature FO\_TR\_FEAT\_00207**

*Description:* The Security Feature encompasses various mechanisms and protocols designed to

• [\[FO\\_TR\\_FEAT\\_00210\] Cryptography](#page-22-3)

• [\[FO\\_TR\\_FEAT\\_00219\] Key\\_Management](#page-27-5)

• [\[FO\\_TR\\_FEAT\\_00250\] Trusted\\_Platform](#page-41-5) **Table 4.9: Details FO\_TR\_FEAT\_00207**

18 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

• [\[FO\\_TR\\_FEAT\\_00221\] Firewall](#page-25-3)

and its communication from unauthorized access.

• [\[FO\\_TR\\_FEAT\\_00209\] Intrusion\\_Detection\\_System](#page-27-4)

• [\[FO\\_TR\\_FEAT\\_00220\] Identity\\_and\\_Access\\_Management\\_IAM](#page-26-5)

• [\[FO\\_TR\\_FEAT\\_00218\] Certificate\\_Management](#page-20-3)

<span id="page-17-1"></span>FO\_TR\_FEAT\_00207 Security

> FO\_TR\_FEAT\_00210 Cryptography

protect the ECU's sensible resources (e.g. cryptographic keys), the vehicle's network

FO\_TR\_FEAT\_00218 Certificate\_Management FO\_TR\_FEAT\_00221 Firewall

FO\_TR\_FEAT\_00208 Secure\_Communication

ISO26262-6:2018.

FO\_TR\_FEAT\_00220 Identity\_and\_Access\_Management\_IAM

*Relations:* [\[FO\\_TR\\_FEAT\\_00233\] Package\\_Authentication](#page-32-2) *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00042\] AUTOSAR\\_Features](#page-12-3) *Sub Features:* • [\[FO\\_TR\\_FEAT\\_00208\] Secure\\_Communication](#page-37-3)

*Long Name:* Safety *Obligation:* Optional

*Applies to:* FO

<span id="page-18-2"></span>FO\_TR\_FEAT\_00107 AIF\_Method

<span id="page-18-0"></span>**4.1.10 [FO\_TR\_FEAT\_00096] Standardized\_Application\_Interface**

FO\_TR\_FEAT\_00097 Vehicle\_Domain\_Interfaces

**Figure 4.11: Feature FO\_TR\_FEAT\_00096**

*Description:* This Feature contains definitions for commonly agreed interface definitions to ensure interoperability between applications.

• [\[FO\\_TR\\_FEAT\\_00107\] AIF\\_Method](#page-19-2)

**Table 4.10: Details FO\_TR\_FEAT\_00096**

<span id="page-18-3"></span>FO\_TR\_FEAT\_00055 Storage

**Figure 4.12: Feature FO\_TR\_FEAT\_00055**

5

19 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

• [\[FO\\_TR\\_FEAT\\_00110\] Physical\\_Dimensions\\_And\\_Units](#page-34-7)

FO\_TR\_FEAT\_00059 Persistency

FO\_TR\_FEAT\_00096 Standardized\_Application\_Interface

FO\_TR\_FEAT\_00110 Physical\_Dimensions\_And\_Units

*Long Name:* Standardized\_Application\_Interface

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00042\] AUTOSAR\\_Features](#page-12-3)

*Sub Features:* • [\[FO\\_TR\\_FEAT\\_00097\] Vehicle\\_Domain\\_Interfaces](#page-42-3)

FO\_TR\_FEAT\_00056 NVRAM\_Access

*Short Name:* FO\_TR\_FEAT\_00096

<span id="page-18-1"></span>**4.1.11 [FO\_TR\_FEAT\_00055] Storage**

*Short Name:* FO\_TR\_FEAT\_00055

*Long Name:* Storage *Obligation:* Optional

*Obligation:* Optional

*Applies to:* AP, CP

automotive systems, which allows preservation of critical information even in the event

FO\_TR\_FEAT\_00109 Application\_Software\_Design\_Patterns

• [\[FO\\_TR\\_FEAT\\_00109\] Application\\_Software\\_Design\\_Patterns](#page-45-3)

4 *Description:* The Feature Storage ensures the reliable and efficient management of data within

> • [\[FO\\_TR\\_FEAT\\_00059\] Persistency](#page-33-3) **Table 4.11: Details FO\_TR\_FEAT\_00055**

> > <span id="page-19-2"></span>FO\_TR\_FEAT\_00107 AIF\_Method

**Figure 4.13: Feature FO\_TR\_FEAT\_00107**

*Description:* This Feature describes a collection of methods for Interfaces between software

**Table 4.12: Details FO\_TR\_FEAT\_00107**

20 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00096\] Standardized\\_Application\\_Interface](#page-18-2) *Sub Features:* • [\[FO\\_TR\\_FEAT\\_00108\] Interface\\_Naming\\_Convention](#page-55-3)

applications and components within an automotive system.

of power loss. *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00042\] AUTOSAR\\_Features](#page-12-3) *Sub Features:* • [\[FO\\_TR\\_FEAT\\_00056\] NVRAM\\_Access](#page-32-3)

> FO\_TR\_FEAT\_00108 Interface\_Naming\_Convention

<span id="page-19-1"></span>**4.2.1 [FO\_TR\_FEAT\_00107] AIF\_Method**

*Short Name:* FO\_TR\_FEAT\_00107

*Long Name:* AIF\_Method *Obligation:* Optional

*Applies to:* AP, CP

<span id="page-19-0"></span>**4.2 Level 2**

FO\_TR\_FEAT\_00204 VSS

application programming interfaces that enable the development of automotive

<span id="page-20-2"></span>FO\_TR\_FEAT\_00202 Automotive\_API

**Figure 4.14: Feature FO\_TR\_FEAT\_00202**

*Description:* The Automotive API (Application Programming Interface) refers to standardized

**Table 4.13: Details FO\_TR\_FEAT\_00202**

<span id="page-20-3"></span>• [\[FO\\_TR\\_FEAT\\_00204\] VSS](#page-70-3)

*Description:* The Certificate Management involves the processes and technologies used to

**Table 4.14: Details FO\_TR\_FEAT\_00218**

21 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

manage digital certificates.

software applications.

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00122\] Communication](#page-13-1)

<span id="page-20-1"></span>**4.2.3 [FO\_TR\_FEAT\_00218] Certificate\_Management**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00207\] Security](#page-17-1)

*Sub Features:* • [\[FO\\_TR\\_FEAT\\_00203\] VISS](#page-69-4)

<span id="page-20-0"></span>**4.2.2 [FO\_TR\_FEAT\_00202] Automotive\_API**

*Short Name:* FO\_TR\_FEAT\_00202 *Long Name:* Automotive\_API *Obligation:* Optional

*Short Name:* FO\_TR\_FEAT\_00218 *Long Name:* Certificate\_Management

*Obligation:* Optional

FO\_TR\_FEAT\_00203 VISS

<span id="page-21-0"></span>**4.2.4 [FO\_TR\_FEAT\_00205] Charging**

*Short Name:* FO\_TR\_FEAT\_00205

*Short Name:* FO\_TR\_FEAT\_00184

*Obligation:* Optional

*Long Name:* Communication\_State\_Control

<span id="page-21-2"></span>**4.2.6 [FO\_TR\_FEAT\_00186] Container\_PDU**

*Short Name:* FO\_TR\_FEAT\_00186 *Long Name:* Container\_PDU *Obligation:* Optional

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00122\] Communication](#page-13-1) *Sub Features:* [\[FO\\_TR\\_FEAT\\_00206\] ISO15118\\_2](#page-56-3)

<span id="page-21-1"></span>**4.2.5 [FO\_TR\_FEAT\_00184] Communication\_State\_Control**

channels or protocols.

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00122\] Communication](#page-13-1)

*Long Name:* Charging *Obligation:* Optional

*Applies to:* CP

FO\_TR\_FEAT\_00206 ISO15118\_2

**Figure 4.15: Feature FO\_TR\_FEAT\_00205**

**Table 4.15: Details FO\_TR\_FEAT\_00205**

*Description:* The Communication State Control refers to the mechanisms and protocols used to

**Table 4.16: Details FO\_TR\_FEAT\_00184**

<span id="page-21-4"></span>5

22 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

<span id="page-21-3"></span>manage the communication states of the network and individual communication

*Description:* The Charging Feature manages the charging protocol of electric vehicles.

<span id="page-21-5"></span>FO\_TR\_FEAT\_00205 Charging

FO\_TR\_FEAT\_00212 Dig\_Signatures

4

**Table 4.17: Details FO\_TR\_FEAT\_00186**

FO\_TR\_FEAT\_00211 Hashcodes

**Figure 4.16: Feature FO\_TR\_FEAT\_00210**

*Description:* The Cryptography in AUTOSAR refers to the techniques and methods used to secure

• [\[FO\\_TR\\_FEAT\\_00212\] Dig\\_Signatures](#page-49-3)

**Table 4.18: Details FO\_TR\_FEAT\_00210**

FO\_TR\_FEAT\_00118 ARTI\_Debugging

**Figure 4.17: Feature FO\_TR\_FEAT\_00117**

23 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

<span id="page-22-2"></span>FO\_TR\_FEAT\_00117 Debugging

• [\[FO\\_TR\\_FEAT\\_00216\] Message\\_Auth\\_Codes](#page-59-3)

• [\[FO\\_TR\\_FEAT\\_00213\] Encryption\\_and\\_Decryption](#page-50-2)

• [\[FO\\_TR\\_FEAT\\_00217\] Random\\_Number\\_Generation](#page-62-3)

data communication and storage.

<span id="page-22-3"></span>FO\_TR\_FEAT\_00210 Cryptography

encapsulate multiple individual PDUs into a single container for transmission.

*Description:* The Container PDU (Protocol Data Unit) refers to a data structure used to

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00122\] Communication](#page-13-1)

FO\_TR\_FEAT\_00213 Encryption\_and\_Decryption

<span id="page-22-0"></span>**4.2.7 [FO\_TR\_FEAT\_00210] Cryptography**

*Short Name:* FO\_TR\_FEAT\_00210 *Long Name:* Cryptography *Obligation:* Optional

<span id="page-22-1"></span>**4.2.8 [FO\_TR\_FEAT\_00117] Debugging**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00207\] Security](#page-17-1) *Sub Features:* • [\[FO\\_TR\\_FEAT\\_00211\] Hashcodes](#page-53-3)

FO\_TR\_FEAT\_00217 Random\_Number\_Generation AUTOSAR FO R24-11

FO\_TR\_FEAT\_00216 Message\_Auth\_Codes

*Short Name:* FO\_TR\_FEAT\_00117

*Short Name:* FO\_TR\_FEAT\_00067

*Obligation:* Optional

*Long Name:* Deterministic\_Synchronisation

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00111\] Development](#page-14-2) *Sub Features:* [\[FO\\_TR\\_FEAT\\_00118\] ARTI\\_Debugging](#page-45-4)

<span id="page-23-0"></span>**4.2.9 [FO\_TR\_FEAT\_00067] Deterministic\_Synchronisation**

automotive systems. *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00064\] Basic\\_Functionality](#page-12-4)

<span id="page-23-1"></span>**4.2.10 [FO\_TR\_FEAT\_00087] Diagnostic\_Communication**

FO\_TR\_FEAT\_00088 UDS

*Description:* The Debugging in the AUTOSAR context refers to the process of identifying,

**Table 4.19: Details FO\_TR\_FEAT\_00117**

*Description:* This Feature contains the coordination and timing control mechanisms to ensure

**Table 4.20: Details FO\_TR\_FEAT\_00067**

FO\_TR\_FEAT\_00087 Diagnostic\_Communication

**Figure 4.18: Feature FO\_TR\_FEAT\_00087**

24 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

analyzing, and resolving defects or issues within automotive software systems.

<span id="page-23-2"></span>predictable and reliable operation of concurrent tasks and communication in

<span id="page-23-3"></span>FO\_TR\_FEAT\_00090 SOVD

*Long Name:* Debugging *Obligation:* Optional

*Short Name:* FO\_TR\_FEAT\_00087 *Long Name:* Diagnostic\_Communication

*Short Name:* FO\_TR\_FEAT\_00091 *Long Name:* Diagnostic\_Error\_Memory

*Obligation:* Optional

*Applies to:* CP, AP

<span id="page-24-1"></span>**4.2.12 [FO\_TR\_FEAT\_00193] E2E**

*Long Name:* E2E *Obligation:* Optional

*Short Name:* FO\_TR\_FEAT\_00193

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00086\] Diagnostic](#page-14-3) *Sub Features:* • [\[FO\\_TR\\_FEAT\\_00088\] UDS](#page-67-2)

<span id="page-24-0"></span>**4.2.11 [FO\_TR\_FEAT\_00091] Diagnostic\_Error\_Memory**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00086\] Diagnostic](#page-14-3)

the checks.

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00122\] Communication](#page-13-1)

*Restrictions:* • [\[FO\\_TR\\_FEAT\\_00182\] Signalbased\\_Communication](#page-38-2)

*Description:* The Diagnostic\_Communication describes the communication between Diagnostics clients and servers according ISO-14229.

**Table 4.21: Details FO\_TR\_FEAT\_00087**

*Description:* This Feature ensures that fault information is recorded accurately and that it can be

<span id="page-24-2"></span>**Table 4.22: Details FO\_TR\_FEAT\_00091**

*Description:* The E2E (End-to-End) Protection is a set of mechanisms and protocols designed to

**Table 4.23: Details FO\_TR\_FEAT\_00193**

25 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

• [\[FO\\_TR\\_FEAT\\_00127\] SOME\\_IP](#page-64-3) • [\[FO\\_TR\\_FEAT\\_00124\] DDS](#page-48-3)

accessed for diagnostics and repairs by managing the storage and retrieval of Diagnostic Trouble Codes (DTCs) and error information within the vehicle's ECUs.

detect communication faults in intra vehicle comunication and to return the results of

<span id="page-24-3"></span>• [\[FO\\_TR\\_FEAT\\_00090\] SOVD](#page-65-3)

*Obligation:* Optional

*Applies to:* CP, AP

<span id="page-25-0"></span>**4.2.13 [FO\_TR\_FEAT\_00221] Firewall**

*Short Name:* FO\_TR\_FEAT\_00221

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00207\] Security](#page-17-1)

<span id="page-25-1"></span>**4.2.14 [FO\_TR\_FEAT\_00187] Gateway\_Support**

FO\_TR\_FEAT\_00192 Tunneling

<span id="page-25-2"></span>FO\_TR\_FEAT\_00187 Gateway\_Support

FO\_TR\_FEAT\_00189 IPDU\_Routing

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00122\] Communication](#page-13-1) *Sub Features:* • [\[FO\\_TR\\_FEAT\\_00188\] Signal\\_Routing](#page-63-4)

*Short Name:* FO\_TR\_FEAT\_00187 *Long Name:* Gateway\_Support

*Obligation:* Optional

*Description:* The Firewall is a security system that monitors and controls incoming and outgoing

**Table 4.24: Details FO\_TR\_FEAT\_00221**

<span id="page-25-3"></span>network traffic based on predetermined security rules.

FO\_TR\_FEAT\_00188 Signal\_Routing

data between different communication networks or protocols within a vehicle.

**Figure 4.19: Feature FO\_TR\_FEAT\_00187**

*Description:* The Gateway Support describes the functionalities to facilitate routing and transfer of

• [\[FO\\_TR\\_FEAT\\_00189\] IPDU\\_Routing](#page-56-4) • [\[FO\\_TR\\_FEAT\\_00190\] Frame\\_Routing](#page-52-3) • [\[FO\\_TR\\_FEAT\\_00191\] Bus\\_Mirror](#page-46-3) • [\[FO\\_TR\\_FEAT\\_00192\] Tunneling](#page-67-3) **Table 4.25: Details FO\_TR\_FEAT\_00187**

26 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

*Long Name:* Firewall *Obligation:* Optional

> FO\_TR\_FEAT\_00191 Bus\_Mirror

AUTOSAR FO R24-11

FO\_TR\_FEAT\_00190 Frame\_Routing

<span id="page-26-0"></span>**4.2.15 [FO\_TR\_FEAT\_00045] Hardware\_Test\_Management**

*Description:* This Feature represents a built-in test at startup or cyclically.

<span id="page-26-4"></span>**Table 4.26: Details FO\_TR\_FEAT\_00045**

<span id="page-26-1"></span>**4.2.16 [FO\_TR\_FEAT\_00220] Identity\_and\_Access\_Management\_IAM**

*Description:* The Identity and Access Management (IAM) focuses on identifying and controlling

**Table 4.27: Details FO\_TR\_FEAT\_00220**

FO\_TR\_FEAT\_00133 Inter\_Runnable\_Communication

**Figure 4.20: Feature FO\_TR\_FEAT\_00132**

*Description:* This Feature describes the data exchange mechanisms and protocols within a single

5

27 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

vehicle's electronic system

FO\_TR\_FEAT\_00132 Intra\_Machine\_Communication

> <span id="page-26-3"></span>FO\_TR\_FEAT\_00134 Inter\_Process\_Communication

<span id="page-26-5"></span>who has access to the vehicle's network and ECU's resources.

*Short Name:* FO\_TR\_FEAT\_00045 *Long Name:* Hardware\_Test\_Management

*Short Name:* FO\_TR\_FEAT\_00220

*Obligation:* Optional

*Long Name:* Identity\_and\_Access\_Management\_IAM

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00207\] Security](#page-17-1)

FO\_TR\_FEAT\_00135 InterOSCommunication\_IOC

*Short Name:* FO\_TR\_FEAT\_00132

*Obligation:* Optional

*Long Name:* Intra\_Machine\_Communication

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00122\] Communication](#page-13-1)

<span id="page-26-2"></span>**4.2.17 [FO\_TR\_FEAT\_00132] Intra\_Machine\_Communication**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00043\] Safety](#page-16-2)

*Obligation:* Optional

*Applies to:* CP

<span id="page-27-4"></span>4

**Table 4.28: Details FO\_TR\_FEAT\_00132**

*Description:* The Intrusion Detection System (IDS) monitors the vehicle's network and ECU's

*Description:* The Key Management encompasses the methods and processes for handling cryptographic keys throughout their lifecycle.

**Table 4.30: Details FO\_TR\_FEAT\_00219**

FO\_TR\_FEAT\_00092 Legislative\_Diagnostics

**Figure 4.21: Feature FO\_TR\_FEAT\_00092**

28 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

FO\_TR\_FEAT\_00094 OBD\_on\_UDS

<span id="page-27-3"></span>FO\_TR\_FEAT\_00095 Zero\_Emission

**Table 4.29: Details FO\_TR\_FEAT\_00209**

• [\[FO\\_TR\\_FEAT\\_00134\] Inter\\_Process\\_Communication](#page-54-3) • [\[FO\\_TR\\_FEAT\\_00135\] InterOSCommunication\\_IOC](#page-55-4)

<span id="page-27-5"></span>resources for suspicious activities and potential security breaches.

*Sub Features:* • [\[FO\\_TR\\_FEAT\\_00133\] Inter\\_Runnable\\_Communication](#page-54-2)

<span id="page-27-0"></span>**4.2.18 [FO\_TR\_FEAT\_00209] Intrusion\_Detection\_System**

*Short Name:* FO\_TR\_FEAT\_00209 *Long Name:* Intrusion\_Detection\_System

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00207\] Security](#page-17-1)

<span id="page-27-1"></span>**4.2.19 [FO\_TR\_FEAT\_00219] Key\_Management**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00207\] Security](#page-17-1)

<span id="page-27-2"></span>**4.2.20 [FO\_TR\_FEAT\_00092] Legislative\_Diagnostics**

FO\_TR\_FEAT\_00093 OBDII

*Short Name:* FO\_TR\_FEAT\_00219 *Long Name:* Key\_Management

*Obligation:* Optional

FO\_TR\_FEAT\_00249 WWH\_OBD

*Obligation:* Optional

mandated by regulatory authorities to ensure that vehicles comply with environmental

FO\_TR\_FEAT\_00114 Default\_Error\_Tracer

*Short Name:* FO\_TR\_FEAT\_00092 *Long Name:* Legislative\_Diagnostics

<span id="page-28-0"></span>**4.2.21 [FO\_TR\_FEAT\_00112] Logging**

*Short Name:* FO\_TR\_FEAT\_00112

*Long Name:* Logging *Obligation:* Optional

*Description:* This Feature describes the standardized diagnostic protocols and procedures

• [\[FO\\_TR\\_FEAT\\_00094\] OBD\\_on\\_UDS](#page-60-4) • [\[FO\\_TR\\_FEAT\\_00249\] WWH\\_OBD](#page-70-4)

• [\[FO\\_TR\\_FEAT\\_00095\] Zero\\_Emission](#page-71-4) **Table 4.31: Details FO\_TR\_FEAT\_00092**

> <span id="page-28-1"></span>FO\_TR\_FEAT\_00112 Logging

**Figure 4.22: Feature FO\_TR\_FEAT\_00112**

*Description:* This Feature allows capturing and recording of system events and messages during

**Table 4.32: Details FO\_TR\_FEAT\_00112**

29 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

• [\[FO\\_TR\\_FEAT\\_00114\] Default\\_Error\\_Tracer](#page-48-4)

and safety regulations.

FO\_TR\_FEAT\_00113 Log\_and\_Trace

operation. *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00111\] Development](#page-14-2) *Sub Features:* • [\[FO\\_TR\\_FEAT\\_00113\] Log\\_and\\_Trace](#page-57-2)

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00086\] Diagnostic](#page-14-3) *Sub Features:* • [\[FO\\_TR\\_FEAT\\_00093\] OBDII](#page-60-3)

*Obligation:* Optional

*Applies to:* CP, AP

<span id="page-29-0"></span>**4.2.22 [FO\_TR\_FEAT\_00065] Mathematical\_Primitives**

e.g. libraries *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00064\] Basic\\_Functionality](#page-12-4)

<span id="page-29-1"></span>**4.2.23 [FO\_TR\_FEAT\_00120] Measurement\_and\_Calibration**

*Description:* This Feautre is baisc to perform mathematical computations efficiently and accurately,

<span id="page-29-2"></span>**Table 4.33: Details FO\_TR\_FEAT\_00065**

FO\_TR\_FEAT\_00121 XCP

**Figure 4.23: Feature FO\_TR\_FEAT\_00120**

*Description:* The Measurement and Calibration in the AUTOSAR context refer to the processes

parameters to optimize performance (calibration).

**Table 4.34: Details FO\_TR\_FEAT\_00120**

30 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

and tools used to gather data from the automotive system (measurement) and adjust

<span id="page-29-3"></span>FO\_TR\_FEAT\_00120 Measurement\_and\_Calibration

*Short Name:* FO\_TR\_FEAT\_00065 *Long Name:* Mathematical\_Primitives

*Short Name:* FO\_TR\_FEAT\_00120

*Obligation:* Optional

*Long Name:* Measurement\_and\_Calibration

*Sub Features:* [\[FO\\_TR\\_FEAT\\_00121\] XCP](#page-71-5)

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00111\] Development](#page-14-2)

*Obligation:* Optional

FO\_TR\_FEAT\_00075 Application\_State\_Management

modes and states of the automotive system. In AP the Mode Management is

• [\[FO\\_TR\\_FEAT\\_00075\] Application\\_State\\_Management](#page-45-5) • [\[FO\\_TR\\_FEAT\\_00076\] Network\\_State\\_Management](#page-59-4) • [\[FO\\_TR\\_FEAT\\_00077\] Vehicle\\_State\\_Management](#page-69-5)

<span id="page-30-0"></span>**4.2.24 [FO\_TR\_FEAT\_00073] Mode\_and\_State\_Management**

FO\_TR\_FEAT\_00074 Machine\_State\_Management

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00071\] Execution\\_Environment](#page-15-2) *Sub Features:* • [\[FO\\_TR\\_FEAT\\_00074\] Machine\\_State\\_Management](#page-58-3)

micro controller.

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00064\] Basic\\_Functionality](#page-12-4)

FO\_TR\_FEAT\_00073 Mode\_and\_State\_Management

**Figure 4.24: Feature FO\_TR\_FEAT\_00073**

*Description:* This Feature describes mechanisms and services that handle the different operational

<span id="page-30-2"></span>**Table 4.35: Details FO\_TR\_FEAT\_00073**

*Description:* The Feature Multi-Core describes the distribution of applications to multiple cores of a

**Table 4.36: Details FO\_TR\_FEAT\_00068**

31 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

implemented, in CP the Statemanament.

FO\_TR\_FEAT\_00076 Network\_State\_Management

*Short Name:* FO\_TR\_FEAT\_00073

<span id="page-30-1"></span>**4.2.25 [FO\_TR\_FEAT\_00068] Multi\_Core**

*Short Name:* FO\_TR\_FEAT\_00068

*Long Name:* Multi\_Core *Obligation:* Optional

*Applies to:* CP

*Obligation:* Optional

*Long Name:* Mode\_and\_State\_Management

<span id="page-30-3"></span>AUTOSAR FO R24-11

FO\_TR\_FEAT\_00077 Vehicle\_State\_Management

<span id="page-31-3"></span>FO\_TR\_FEAT\_00181 VNSM

configure, and monitor the state and operation of the network within a vehicle.

FO\_TR\_FEAT\_00179 Network\_Management

**Figure 4.25: Feature FO\_TR\_FEAT\_00179**

*Description:* The Network Management describes mechanisms and protocols used to control,

**Table 4.37: Details FO\_TR\_FEAT\_00179**

FO\_TR\_FEAT\_00136 Network\_Technology

**Figure 4.26: Feature FO\_TR\_FEAT\_00136**

5

32 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

• [\[FO\\_TR\\_FEAT\\_00181\] VNSM](#page-69-6)

FO\_TR\_FEAT\_00156 FlexRay

*Description:* This Feature represents communication protocols, hardware, and software

FO\_TR\_FEAT\_00137 Ethernet

<span id="page-31-2"></span>FO\_TR\_FEAT\_00151 LIN

infrastructure that facilitate data exchange between ECUs in automotive systems.

FO\_TR\_FEAT\_00157 CAN

FO\_TR\_FEAT\_00243 SPI

<span id="page-31-0"></span>**4.2.26 [FO\_TR\_FEAT\_00179] Network\_Management**

*Short Name:* FO\_TR\_FEAT\_00179 *Long Name:* Network\_Management

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00122\] Communication](#page-13-1)

<span id="page-31-1"></span>**4.2.27 [FO\_TR\_FEAT\_00136] Network\_Technology**

FO\_TR\_FEAT\_00178 Deterministic\_Communication

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00122\] Communication](#page-13-1)

*Sub Features:* • [\[FO\\_TR\\_FEAT\\_00180\] Partial\\_Networking](#page-61-3)

*Obligation:* Optional

FO\_TR\_FEAT\_00167 IP

*Obligation:* Optional

*Short Name:* FO\_TR\_FEAT\_00136 *Long Name:* Network\_Technology

FO\_TR\_FEAT\_00242 I2C

FO\_TR\_FEAT\_00180 Partial\_Networking

4

**Table 4.38: Details FO\_TR\_FEAT\_00136**

<span id="page-32-3"></span>FO\_TR\_FEAT\_00056 NVRAM\_Access

**Figure 4.27: Feature FO\_TR\_FEAT\_00056**

*Description:* The NVRAM Access (non-volatile random-access memory) is used to store data which are retained across power cycles.

• [\[FO\\_TR\\_FEAT\\_00058\] EEPROM](#page-49-5)

**Table 4.39: Details FO\_TR\_FEAT\_00056**

<span id="page-32-2"></span>5

33 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

• [\[FO\\_TR\\_FEAT\\_00178\] Deterministic\\_Communication](#page-49-4)

FO\_TR\_FEAT\_00058 EEPROM

• [\[FO\\_TR\\_FEAT\\_00151\] LIN](#page-57-3) • [\[FO\\_TR\\_FEAT\\_00156\] FlexRay](#page-52-4) • [\[FO\\_TR\\_FEAT\\_00157\] CAN](#page-47-2) • [\[FO\\_TR\\_FEAT\\_00167\] IP](#page-55-5)

• [\[FO\\_TR\\_FEAT\\_00242\] I2C](#page-53-4) • [\[FO\\_TR\\_FEAT\\_00243\] SPI](#page-65-4)

*Sub Features:* • [\[FO\\_TR\\_FEAT\\_00137\] Ethernet](#page-50-3)

<span id="page-32-0"></span>**4.2.28 [FO\_TR\_FEAT\_00056] NVRAM\_Access**

*Short Name:* FO\_TR\_FEAT\_00056 *Long Name:* NVRAM\_Access

*Short Name:* FO\_TR\_FEAT\_00233 *Long Name:* Package\_Authentication

*Obligation:* Optional

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00055\] Storage](#page-18-3) *Sub Features:* • [\[FO\\_TR\\_FEAT\\_00057\] Flash](#page-51-2)

<span id="page-32-1"></span>**4.2.29 [FO\_TR\_FEAT\_00233] Package\_Authentication**

*Obligation:* Optional

FO\_TR\_FEAT\_00057 Flash

4 *Description:* The Package Authentication involves verifying the integrity and authenticity of the software update packages before they are applied.

<span id="page-33-2"></span>**Table 4.40: Details FO\_TR\_FEAT\_00233**

*Description:* The Padding refers to the practice of adding extra bits or bytes to a data packet or

**Table 4.41: Details FO\_TR\_FEAT\_00185**

<span id="page-33-3"></span>FO\_TR\_FEAT\_00059 Persistency

**Figure 4.28: Feature FO\_TR\_FEAT\_00059**

*Description:* This Feature ensures that the system can resume operations seamlessly by retaining

• [\[FO\\_TR\\_FEAT\\_00061\] Key\\_Value\\_Storage](#page-56-5) • [\[FO\\_TR\\_FEAT\\_00062\] Persistency\\_Update](#page-61-4) • [\[FO\\_TR\\_FEAT\\_00063\] Secure\\_Storage](#page-63-5) **Table 4.42: Details FO\_TR\_FEAT\_00059**

34 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

message to ensure it meets a required size or alignment.

FO\_TR\_FEAT\_00061 Key\_Value\_Storage

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00222\] Platform\\_Update](#page-16-3)

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00122\] Communication](#page-13-1)

FO\_TR\_FEAT\_00060 File\_Storage

necessary information.

<span id="page-33-0"></span>**4.2.30 [FO\_TR\_FEAT\_00185] Padding**

*Short Name:* FO\_TR\_FEAT\_00185

<span id="page-33-1"></span>**4.2.31 [FO\_TR\_FEAT\_00059] Persistency**

*Short Name:* FO\_TR\_FEAT\_00059

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00055\] Storage](#page-18-3)

*Sub Features:* • [\[FO\\_TR\\_FEAT\\_00060\] File\\_Storage](#page-51-3)

*Long Name:* Persistency *Obligation:* Optional

*Long Name:* Padding *Obligation:* Optional

> FO\_TR\_FEAT\_00062 Persistency\_Update

AUTOSAR FO R24-11

FO\_TR\_FEAT\_00063 Secure\_Storage

<span id="page-34-0"></span>**4.2.32 [FO\_TR\_FEAT\_00110] Physical\_Dimensions\_And\_Units**

<span id="page-34-7"></span>and their units.

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00222\] Platform\\_Update](#page-16-3)

<span id="page-34-2"></span>**4.2.34 [FO\_TR\_FEAT\_00072] Runtime\_Management**

<span id="page-34-3"></span>**4.2.35 [FO\_TR\_FEAT\_00044] Safe\_Communication**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00071\] Execution\\_Environment](#page-15-2)

*Description:* This Feature defines a collection of standardized definitions of physical dimensions

<span id="page-34-5"></span>**Table 4.43: Details FO\_TR\_FEAT\_00110**

*Description:* The Rollback refers to the ability to revert to a previous version of the software if the latest update fails or causes issues.

<span id="page-34-4"></span>**Table 4.44: Details FO\_TR\_FEAT\_00232**

*Description:* This Feature describes set of services and mechanisms that oversee the execution lifecycle of software components on the ECUs.

**Table 4.45: Details FO\_TR\_FEAT\_00072**

*Description:* The Safe Communication enables detection of faults during information exchange.

<span id="page-34-6"></span>5

35 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00096\] Standardized\\_Application\\_Interface](#page-18-2)

*Short Name:* FO\_TR\_FEAT\_00110

<span id="page-34-1"></span>**4.2.33 [FO\_TR\_FEAT\_00232] Rollback**

*Short Name:* FO\_TR\_FEAT\_00232

*Short Name:* FO\_TR\_FEAT\_00072 *Long Name:* Runtime\_Management

*Short Name:* FO\_TR\_FEAT\_00044 *Long Name:* Safe\_Communication

*Obligation:* Optional

*Applies to:* AP, CP

*Obligation:* Optional

*Long Name:* Rollback *Obligation:* Optional

*Obligation:* Optional

*Applies to:* FO

*Long Name:* Physical\_Dimensions\_And\_Units

FO\_TR\_FEAT\_00048 Alive\_Supervision

4

**Table 4.46: Details FO\_TR\_FEAT\_00044**

FO\_TR\_FEAT\_00047 System\_Health\_Monitoring\_SHM

**Figure 4.29: Feature FO\_TR\_FEAT\_00046**

• [\[FO\\_TR\\_FEAT\\_00048\] Alive\\_Supervision](#page-44-3) • [\[FO\\_TR\\_FEAT\\_00049\] Deadline\\_Supervision](#page-48-5) • [\[FO\\_TR\\_FEAT\\_00050\] Logical\\_Supervision](#page-58-4)

*Description:* The Safe Execution enables the detection of faults and provides reactions.

• [\[FO\\_TR\\_FEAT\\_00051\] Watchdog](#page-70-5)

**Table 4.47: Details FO\_TR\_FEAT\_00046**

<span id="page-35-3"></span>FO\_TR\_FEAT\_00052 Safe\_Memory

**Figure 4.30: Feature FO\_TR\_FEAT\_00052**

36 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

FO\_TR\_FEAT\_00054 Safe\_Storage

*Sub Features:* • [\[FO\\_TR\\_FEAT\\_00047\] System\\_Health\\_Monitoring\\_SHM](#page-65-5)

FO\_TR\_FEAT\_00053 Memory\_Protection

<span id="page-35-2"></span>FO\_TR\_FEAT\_00046 Safe\_Execution

*Relations:* [\[FO\\_TR\\_FEAT\\_00193\] E2E](#page-24-2) *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00043\] Safety](#page-16-2)

<span id="page-35-0"></span>**4.2.36 [FO\_TR\_FEAT\_00046] Safe\_Execution**

FO\_TR\_FEAT\_00049 Deadline\_Supervision

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00043\] Safety](#page-16-2)

<span id="page-35-1"></span>**4.2.37 [FO\_TR\_FEAT\_00052] Safe\_Memory**

*Short Name:* FO\_TR\_FEAT\_00046 *Long Name:* Safe\_Execution *Obligation:* Optional

*Applies to:* AP, CP

FO\_TR\_FEAT\_00051 Watchdog

AUTOSAR FO R24-11

FO\_TR\_FEAT\_00050 Logical\_Supervision

*Short Name:* FO\_TR\_FEAT\_00052 *Long Name:* Safe\_Memory *Obligation:* Optional

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00043\] Safety](#page-16-2)

<span id="page-36-0"></span>**4.2.38 [FO\_TR\_FEAT\_00066] Scheduling**

*Short Name:* FO\_TR\_FEAT\_00066

*Long Name:* Scheduling *Obligation:* Mandatory

*Applies to:* CP

<span id="page-36-1"></span>**4.2.39 [FO\_TR\_FEAT\_00195] SecOC**

*Long Name:* SecOC *Obligation:* Optional

*Short Name:* FO\_TR\_FEAT\_00195

*Applies to:* AP, CP

*Description:* The Safe Memory includes volatile and non-volatile memory.

• [\[FO\\_TR\\_FEAT\\_00054\] Safe\\_Storage](#page-62-4) **Table 4.48: Details FO\_TR\_FEAT\_00052**

*Description:* This feature manages the execution order and timing of threads or tasks within the

<span id="page-36-3"></span>**Table 4.49: Details FO\_TR\_FEAT\_00066**

*Description:* The SecOC (Secure Onboard Communication) Feature is an AUTOSAR module

**Table 4.50: Details FO\_TR\_FEAT\_00195**

37 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

<span id="page-36-2"></span>system. It ensures that resources like CPU time are efficiently allocated, coordinating task execution based on priority, deadlines, or specific conditions. By organizing when and how tasks are run, Scheduling ensures system responsiveness, balancing the

designed to ensure the authenticity and integrity of communication within a vehicle's

workload to meet performance, real-time, and safety requirements.

*Sub Features:* • [\[FO\\_TR\\_FEAT\\_00053\] Memory\\_Protection](#page-58-5)

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00064\] Basic\\_Functionality](#page-12-4)

network. *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00122\] Communication](#page-13-1)

<span id="page-37-0"></span>**4.2.40 [FO\_TR\_FEAT\_00208] Secure\_Communication**

*Restrictions:* • [\[FO\\_TR\\_FEAT\\_00145\] MACsec](#page-81-2)

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00207\] Security](#page-17-1)

FO\_TR\_FEAT\_00129 Signal\_to\_Service\_Communication

*Short Name:* FO\_TR\_FEAT\_00123

*Obligation:* Optional

*Long Name:* Service\_Oriented\_Communication

*Sub Features:* • [\[FO\\_TR\\_FEAT\\_00124\] DDS](#page-48-3)

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00122\] Communication](#page-13-1)

*Description:* The Secure Communication ensures that data exchanged between ECUs and other components within the vehicle is protected.

<span id="page-37-3"></span>• [\[FO\\_TR\\_FEAT\\_00125\] DDS\\_Security](#page-74-3)

**Table 4.51: Details FO\_TR\_FEAT\_00208**

FO\_TR\_FEAT\_00124 DDS

between software components through well-defined services.

• [\[FO\\_TR\\_FEAT\\_00129\] Signal\\_to\\_Service\\_Communication](#page-64-4)

**Figure 4.31: Feature FO\_TR\_FEAT\_00123**

*Description:* This Feature refers to a communication paradigm that focuses on the interaction

• [\[FO\\_TR\\_FEAT\\_00127\] SOME\\_IP](#page-64-3)

• [\[FO\\_TR\\_FEAT\\_00131\] Remote\\_IAM](#page-62-5) **Table 4.52: Details FO\_TR\_FEAT\_00123**

38 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

• [\[FO\\_TR\\_FEAT\\_00130\] Service\\_Discovery](#page-63-6)

FO\_TR\_FEAT\_00123 Service\_Oriented\_Communication

> FO\_TR\_FEAT\_00127 SOME\_IP

<span id="page-37-2"></span>FO\_TR\_FEAT\_00130 Service\_Discovery

• [\[FO\\_TR\\_FEAT\\_00195\] SecOC](#page-36-3) • [\[FO\\_TR\\_FEAT\\_00176\] IPSec](#page-79-2) • [\[FO\\_TR\\_FEAT\\_00175\] TLS](#page-91-3) • [\[FO\\_TR\\_FEAT\\_00221\] Firewall](#page-25-3)

<span id="page-37-1"></span>**4.2.41 [FO\_TR\_FEAT\_00123] Service\_Oriented\_Communication**

*Short Name:* FO\_TR\_FEAT\_00208 *Long Name:* Secure\_Communication

*Obligation:* Optional

FO\_TR\_FEAT\_00131 Remote\_IAM

FO\_TR\_FEAT\_00183 Signalbased\_Over\_Ethernet

«restriction» Signalbased\_Over\_Ethernet

FO\_TR\_FEAT\_00182 Signalbased\_Communication

**Figure 4.32: Feature FO\_TR\_FEAT\_00182**

*Description:* Signalbased Communication refers to a method of data exchange where individual signals are transmitted over the vehicle network.

**Table 4.53: Details FO\_TR\_FEAT\_00182**

• [\[FO\\_TR\\_FEAT\\_00183\] Signalbased\\_Over\\_Ethernet](#page-64-5)

• [\[FO\\_TR\\_FEAT\\_00151\] LIN](#page-57-3) • [\[FO\\_TR\\_FEAT\\_00156\] FlexRay](#page-52-4)

*Description:* The Software Cluster Update involves updating specific groups of software

<span id="page-38-3"></span>components or clusters within a vehicle's systems.

**Table 4.54: Details FO\_TR\_FEAT\_00230**

39 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

«restriction» FlexRay

<span id="page-38-0"></span>**4.2.42 [FO\_TR\_FEAT\_00182] Signalbased\_Communication**

FO\_TR\_FEAT\_00156 FlexRay

«restriction» CAN

*Short Name:* FO\_TR\_FEAT\_00182 *Long Name:* Signalbased\_Communication

*Short Name:* FO\_TR\_FEAT\_00230 *Long Name:* Software\_Cluster\_Update

*Obligation:* Mandatory

*Restrictions:* • [\[FO\\_TR\\_FEAT\\_00157\] CAN](#page-47-2)

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00122\] Communication](#page-13-1)

<span id="page-38-1"></span>**4.2.43 [FO\_TR\_FEAT\_00230] Software\_Cluster\_Update**

*Relations:* [\[FO\\_TR\\_FEAT\\_00062\] Persistency\\_Update](#page-61-4) *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00222\] Platform\\_Update](#page-16-3)

*Sub Features:* [\[FO\\_TR\\_FEAT\\_00183\] Signalbased\\_Over\\_Ethernet](#page-64-5)

*Obligation:* Optional

FO\_TR\_FEAT\_00157 CAN

<span id="page-38-2"></span>AUTOSAR FO R24-11

FO\_TR\_FEAT\_00151 LIN

«restriction» LIN

<span id="page-39-0"></span>**4.2.44 [FO\_TR\_FEAT\_00078] Software\_Clustering**

*Short Name:* FO\_TR\_FEAT\_00078 *Long Name:* Software\_Clustering

<span id="page-39-1"></span>**4.2.45 [FO\_TR\_FEAT\_00235] Suspend\_Update**

*Short Name:* FO\_TR\_FEAT\_00235 *Long Name:* Suspend\_Update

*Obligation:* Optional

FO\_TR\_FEAT\_00241 Time\_Precision\_Measurement

*Obligation:* Optional

FO\_TR\_FEAT\_00237 Modular\_Software\_Cluster\_Support

**Figure 4.33: Feature FO\_TR\_FEAT\_00078**

<span id="page-39-5"></span>**Table 4.55: Details FO\_TR\_FEAT\_00078**

components based on their functionality, dependencies, and communication needs.

FO\_TR\_FEAT\_00198 Secure\_Time

FO\_TR\_FEAT\_00240 Timebase\_Cloning

*Description:* The Software Clustering describes the organization and grouping of software

*Description:* This Feature allows to suspend and resume updates of the vehicle software or

**Table 4.56: Details FO\_TR\_FEAT\_00235**

<span id="page-39-3"></span>FO\_TR\_FEAT\_00196 Time\_Synchronization

**Figure 4.34: Feature FO\_TR\_FEAT\_00196**

40 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

software-platform.

FO\_TR\_FEAT\_00197 Time\_Validation

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00222\] Platform\\_Update](#page-16-3)

<span id="page-39-2"></span>**4.2.46 [FO\_TR\_FEAT\_00196] Time\_Synchronization**

*Sub Features:* [\[FO\\_TR\\_FEAT\\_00237\] Modular\\_Software\\_Cluster\\_Support](#page-59-5)

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00071\] Execution\\_Environment](#page-15-2)

<span id="page-39-4"></span>FO\_TR\_FEAT\_00078 Software\_Clustering

*Short Name:* FO\_TR\_FEAT\_00196 *Long Name:* Time\_Synchronization

*Description:* The Time Synchronization ensures that all ECUs in the vehicle have a consistent and

• [\[FO\\_TR\\_FEAT\\_00198\] Secure\\_Time](#page-63-7)

• [\[FO\\_TR\\_FEAT\\_00240\] Timebase\\_Cloning](#page-66-5) **Table 4.57: Details FO\_TR\_FEAT\_00196**

*Description:* This Feature analyzes the timing behavior of software components to ensure real-time

**Table 4.58: Details FO\_TR\_FEAT\_00119**

FO\_TR\_FEAT\_00116 ARTI\_Tracing

**Figure 4.35: Feature FO\_TR\_FEAT\_00115**

5

41 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

<span id="page-40-2"></span>FO\_TR\_FEAT\_00115 Tracing\_and\_Profiling

performance requirements.

<span id="page-40-3"></span>• [\[FO\\_TR\\_FEAT\\_00241\] Time\\_Precision\\_Measurement](#page-66-4)

accurate sense of time.

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00122\] Communication](#page-13-1) *Sub Features:* • [\[FO\\_TR\\_FEAT\\_00197\] Time\\_Validation](#page-66-3)

<span id="page-40-0"></span>**4.2.47 [FO\_TR\_FEAT\_00119] Timing\_Analysis**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00111\] Development](#page-14-2)

<span id="page-40-1"></span>**4.2.48 [FO\_TR\_FEAT\_00115] Tracing\_and\_Profiling**

*Short Name:* FO\_TR\_FEAT\_00119 *Long Name:* Timing\_Analysis *Obligation:* Optional

*Short Name:* FO\_TR\_FEAT\_00115 *Long Name:* Tracing\_and\_Profiling

*Obligation:* Optional

*Obligation:* Optional

4 *Description:* This Feature is a set of techniques and tools used to monitor, record, and analyze the execution behavior of software components.

<span id="page-41-5"></span>**Table 4.59: Details FO\_TR\_FEAT\_00115**

*Description:* This feature ensures the authenticity and integrity of executed code and configurations

<span id="page-41-3"></span>and enables compliance with security standards.

**Table 4.60: Details FO\_TR\_FEAT\_00250**

*Description:* The Update History involves tracking and recording details about past software

**Table 4.61: Details FO\_TR\_FEAT\_00231**

*Description:* The Update Status Reporting involves communicating the current status and progress

**Table 4.62: Details FO\_TR\_FEAT\_00234**

42 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

<span id="page-41-4"></span>of the software update process.

within the system. By implementing robust verification mechanisms, it safeguards against unauthorized modifications and ensures that only validated software components are executed. This feature establishes a secure execution environment

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00111\] Development](#page-14-2) *Sub Features:* [\[FO\\_TR\\_FEAT\\_00116\] ARTI\\_Tracing](#page-46-4)

<span id="page-41-0"></span>**4.2.49 [FO\_TR\_FEAT\_00250] Trusted\_Platform**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00207\] Security](#page-17-1)

<span id="page-41-1"></span>**4.2.50 [FO\_TR\_FEAT\_00231] Update\_History**

updates. *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00222\] Platform\\_Update](#page-16-3)

<span id="page-41-2"></span>**4.2.51 [FO\_TR\_FEAT\_00234] Update\_Status\_Reporting**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00222\] Platform\\_Update](#page-16-3)

*Short Name:* FO\_TR\_FEAT\_00231 *Long Name:* Update\_History *Obligation:* Mandatory

*Short Name:* FO\_TR\_FEAT\_00234 *Long Name:* Update\_Status\_Reporting

*Obligation:* Mandatory

*Short Name:* FO\_TR\_FEAT\_00250 *Long Name:* Trusted\_Platform

*Obligation:* Optional

FO\_TR\_FEAT\_00201 V2X\_Europe

<span id="page-42-2"></span>FO\_TR\_FEAT\_00199 V2X

**Figure 4.36: Feature FO\_TR\_FEAT\_00199**

*Description:* The V2X (Vehicle-to-Everything) communication refers to the exchange of information

• [\[FO\\_TR\\_FEAT\\_00201\] V2X\\_Europe](#page-69-7) **Table 4.63: Details FO\_TR\_FEAT\_00199**

between a vehicle and various entities in its environment.

FO\_TR\_FEAT\_00102 Chassis

**Figure 4.37: Feature FO\_TR\_FEAT\_00097**

*Description:* This Feature facilitates communication and integration between various vehicle

5

43 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00096\] Standardized\\_Application\\_Interface](#page-18-2)

FO\_TR\_FEAT\_00097 Vehicle\_Domain\_Interfaces

> FO\_TR\_FEAT\_00098 ADAS

domains to ensure interoperability and consistency across different ECUs and software components, enabling seamless interaction and data exchange.

<span id="page-42-3"></span>FO\_TR\_FEAT\_00101 Body\_And\_Comfort

FO\_TR\_FEAT\_00103 HMI\_Multimedia\_And\_Telematics

<span id="page-42-0"></span>**4.2.52 [FO\_TR\_FEAT\_00199] V2X**

*Short Name:* FO\_TR\_FEAT\_00199

FO\_TR\_FEAT\_00104 Occupant\_And\_Pedestrian\_Safety\_Systems

*Short Name:* FO\_TR\_FEAT\_00097 *Long Name:* Vehicle\_Domain\_Interfaces

*Obligation:* Optional

*Applies to:* AP, CP

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00122\] Communication](#page-13-1) *Sub Features:* • [\[FO\\_TR\\_FEAT\\_00200\] V2X\\_China](#page-68-2)

<span id="page-42-1"></span>**4.2.53 [FO\_TR\_FEAT\_00097] Vehicle\_Domain\_Interfaces**

FO\_TR\_FEAT\_00105 Powertrain

*Long Name:* V2X *Obligation:* Optional

FO\_TR\_FEAT\_00106 Fuel\_Cell

FO\_TR\_FEAT\_00200 V2X\_China

4

• [\[FO\\_TR\\_FEAT\\_00102\] Chassis](#page-47-3)

• [\[FO\\_TR\\_FEAT\\_00105\] Powertrain](#page-61-5) • [\[FO\\_TR\\_FEAT\\_00106\] Fuel\\_Cell](#page-52-5) **Table 4.64: Details FO\_TR\_FEAT\_00097**

> FO\_TR\_FEAT\_00224 Update\_Orchestration

**Figure 4.38: Feature FO\_TR\_FEAT\_00223**

components of the vehicle's electronic systems.

**Table 4.65: Details FO\_TR\_FEAT\_00223**

44 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

*Description:* The Vehicle Software Update refers to the capability to update the software

<span id="page-43-1"></span>FO\_TR\_FEAT\_00223 Vehicle\_Software\_Update

• [\[FO\\_TR\\_FEAT\\_00101\] Body\\_And\\_Comfort](#page-46-5)

• [\[FO\\_TR\\_FEAT\\_00103\] HMI\\_Multimedia\\_And\\_Telematics](#page-53-5)

• [\[FO\\_TR\\_FEAT\\_00104\] Occupant\\_And\\_Pedestrian\\_Safety\\_Systems](#page-60-5)

*Sub Features:* • [\[FO\\_TR\\_FEAT\\_00098\] ADAS](#page-44-4)

<span id="page-43-0"></span>**4.2.54 [FO\_TR\_FEAT\_00223] Vehicle\_Software\_Update**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00222\] Platform\\_Update](#page-16-3) *Sub Features:* [\[FO\\_TR\\_FEAT\\_00224\] Update\\_Orchestration](#page-68-3)

*Short Name:* FO\_TR\_FEAT\_00223 *Long Name:* Vehicle\_Software\_Update

*Obligation:* Optional

<span id="page-44-0"></span>**4.3 Level 3**

<span id="page-44-1"></span>**4.3.1 [FO\_TR\_FEAT\_00098] ADAS**

*Short Name:* FO\_TR\_FEAT\_00098

*Sub Features:* • [\[FO\\_TR\\_FEAT\\_00099\] VMCI](#page-85-3)

<span id="page-44-2"></span>**4.3.2 [FO\_TR\_FEAT\_00048] Alive\_Supervision**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00046\] Safe\\_Execution](#page-35-2)

*Short Name:* FO\_TR\_FEAT\_00048 *Long Name:* Alive\_Supervision

*Obligation:* Optional

*Long Name:* ADAS *Obligation:* Optional

*Applies to:* AP, CP

FO\_TR\_FEAT\_00099 VMCI

<span id="page-44-4"></span>FO\_TR\_FEAT\_00098 ADAS

**Figure 4.39: Feature FO\_TR\_FEAT\_00098**

human error, and enhance overall vehicle control.

**Table 4.66: Details FO\_TR\_FEAT\_00098**

*Description:* This Feature ensures the continuous and correct operation of software tasks and

**Table 4.67: Details FO\_TR\_FEAT\_00048**

45 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

<span id="page-44-3"></span>• [\[FO\\_TR\\_FEAT\\_00100\] Automated\\_Driving\\_Interfaces](#page-72-3)

functions within ECU. It helps to detect and handle failures promptly.

*Description:* The ADAS (Advanced Driving Assistance Systems) utilize data from sensors,

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00097\] Vehicle\\_Domain\\_Interfaces](#page-42-3)

FO\_TR\_FEAT\_00100 Automated\_Driving\_Interfaces

cameras, and other sources to assist the driver in making informed decisions, reduce

<span id="page-45-0"></span>**4.3.3 [FO\_TR\_FEAT\_00109] Application\_Software\_Design\_Patterns**

abstraction pattern for solutions.

*Description:* This Feature describes standardized, reusable solutions to common software design

**Table 4.68: Details FO\_TR\_FEAT\_00109**

*Description:* This Feature refers to the control and coordination of the different operational states of

<span id="page-45-4"></span>**Table 4.69: Details FO\_TR\_FEAT\_00075**

*Description:* The ARTI Debugging (AUTOSAR Runtime Interface Debugging) refers to a set of

**Table 4.70: Details FO\_TR\_FEAT\_00118**

46 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

standardized interfaces and tools within the AUTOSAR framework.

<span id="page-45-3"></span>challenges encountered in automotive software development. It representens a

<span id="page-45-5"></span>software applications within an ECU. it contains tasks like managing transitions between states such as initialization, active operation, standby, and shutdown.

*Short Name:* FO\_TR\_FEAT\_00109

*Short Name:* FO\_TR\_FEAT\_00075

*Obligation:* Optional

*Long Name:* Application\_State\_Management

<span id="page-45-2"></span>**4.3.5 [FO\_TR\_FEAT\_00118] ARTI\_Debugging**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00117\] Debugging](#page-22-2)

*Short Name:* FO\_TR\_FEAT\_00118 *Long Name:* ARTI\_Debugging

*Obligation:* Optional

*Applies to:* CP

*Obligation:* Optional

*Applies to:* CP

*Long Name:* Application\_Software\_Design\_Patterns

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00107\] AIF\\_Method](#page-19-2)

<span id="page-45-1"></span>**4.3.4 [FO\_TR\_FEAT\_00075] Application\_State\_Management**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00073\] Mode\\_and\\_State\\_Management](#page-30-3)

<span id="page-46-0"></span>**4.3.6 [FO\_TR\_FEAT\_00116] ARTI\_Tracing**

*Description:* The ARTI Tracing (AUTOSAR Runtime Interface Tracing) refers to a standardized

**Table 4.71: Details FO\_TR\_FEAT\_00116**

*Description:* This Feature describes interface definitions for body and comfort control software

<span id="page-46-3"></span>**Table 4.72: Details FO\_TR\_FEAT\_00101**

*Description:* The Bus Mirror is a Feature that allows the replication of messages from one network

**Table 4.73: Details FO\_TR\_FEAT\_00191**

47 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

control, and door systems.

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00097\] Vehicle\\_Domain\\_Interfaces](#page-42-3)

bus to another. *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00187\] Gateway\\_Support](#page-25-2)

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00115\] Tracing\\_and\\_Profiling](#page-40-2)

<span id="page-46-1"></span>**4.3.7 [FO\_TR\_FEAT\_00101] Body\_And\_Comfort**

*Short Name:* FO\_TR\_FEAT\_00101 *Long Name:* Body\_And\_Comfort

<span id="page-46-2"></span>**4.3.8 [FO\_TR\_FEAT\_00191] Bus\_Mirror**

*Short Name:* FO\_TR\_FEAT\_00191

*Long Name:* Bus\_Mirror *Obligation:* Optional

*Obligation:* Optional

*Applies to:* CP

<span id="page-46-4"></span>method for capturing and analyzing the execution behavior of software components.

<span id="page-46-5"></span>managing vehicle body functions and comfort Features, such as lighting, climate

*Short Name:* FO\_TR\_FEAT\_00116 *Long Name:* ARTI\_Tracing *Obligation:* Optional

*Applies to:* AP, CP

FO\_TR\_FEAT\_00163 CAN\_Protocols

and devices with each other without a host computer. This Feature has to be

<span id="page-47-2"></span>FO\_TR\_FEAT\_00157 CAN

**Figure 4.40: Feature FO\_TR\_FEAT\_00157**

*Description:* The CAN (Controller Area Network) describes the communcation of microcontrollers

<span id="page-47-3"></span>• [\[FO\\_TR\\_FEAT\\_00163\] CAN\\_Protocols](#page-73-2) **Table 4.74: Details FO\_TR\_FEAT\_00157**

*Description:* This Feature is a collection of interface definitions related to chassis domain, including suspension, braking, and stability control.

**Table 4.75: Details FO\_TR\_FEAT\_00102**

48 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00097\] Vehicle\\_Domain\\_Interfaces](#page-42-3)

according ISO 11898 and other external specifications.

<span id="page-47-0"></span>**4.3.9 [FO\_TR\_FEAT\_00157] CAN**

*Short Name:* FO\_TR\_FEAT\_00157

<span id="page-47-1"></span>**4.3.10 [FO\_TR\_FEAT\_00102] Chassis**

*Short Name:* FO\_TR\_FEAT\_00102

*Long Name:* Chassis *Obligation:* Optional

*Applies to:* CP

*Long Name:* CAN *Obligation:* Optional

FO\_TR\_FEAT\_00158 CAN\_Physical\_Layer

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00136\] Network\\_Technology](#page-31-2) *Sub Features:* • [\[FO\\_TR\\_FEAT\\_00158\] CAN\\_Physical\\_Layer](#page-72-4)

FO\_TR\_FEAT\_00126 DDS\_E2E

<span id="page-48-3"></span>FO\_TR\_FEAT\_00124 DDS

**Figure 4.41: Feature FO\_TR\_FEAT\_00124**

*Description:* The DDS (Data Distribution Service) is a middleware protocol and API standard for

<span id="page-48-5"></span>• [\[FO\\_TR\\_FEAT\\_00126\] DDS\\_E2E](#page-74-4)

**Table 4.76: Details FO\_TR\_FEAT\_00124**

*Description:* This Feature checks if the execution time between two Checkpoints is within minimum/ maximum time limit for real time performance.

**Table 4.77: Details FO\_TR\_FEAT\_00049**

*Description:* This Feature standardized mechanism for tracking and recording errors that occur

<span id="page-48-4"></span>5

49 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

during the software's execution.

data-centric communication. *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00123\] Service\\_Oriented\\_Communication](#page-37-2)

*Sub Features:* • [\[FO\\_TR\\_FEAT\\_00125\] DDS\\_Security](#page-74-3)

<span id="page-48-1"></span>**4.3.12 [FO\_TR\_FEAT\_00049] Deadline\_Supervision**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00046\] Safe\\_Execution](#page-35-2)

<span id="page-48-2"></span>**4.3.13 [FO\_TR\_FEAT\_00114] Default\_Error\_Tracer**

<span id="page-48-0"></span>**4.3.11 [FO\_TR\_FEAT\_00124] DDS**

*Short Name:* FO\_TR\_FEAT\_00124

*Short Name:* FO\_TR\_FEAT\_00049 *Long Name:* Deadline\_Supervision

*Short Name:* FO\_TR\_FEAT\_00114 *Long Name:* Default\_Error\_Tracer

*Obligation:* Optional

*Obligation:* Optional

*Long Name:* DDS *Obligation:* Optional

FO\_TR\_FEAT\_00125 DDS\_Security

<span id="page-49-4"></span>4

**Table 4.78: Details FO\_TR\_FEAT\_00114**

*Description:* The Deterministic Communication refers to the ability to guarantee that data is

transmitted within a predictable and bounded timeframe.

<span id="page-49-3"></span>**Table 4.79: Details FO\_TR\_FEAT\_00178**

*Description:* The Digital Signatures are cryptographic techniques used to validate the authenticity and integrity of a message or document.

<span id="page-49-5"></span>**Table 4.80: Details FO\_TR\_FEAT\_00212**

*Description:* The EEPROM (Electrically Erasable Programmable Read-Only Memory) is a type of

**Table 4.81: Details FO\_TR\_FEAT\_00058**

50 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

ideal for data where persistence is crucial.

non-volatile memory, which retains stored data even when the power is turned off,

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00112\] Logging](#page-28-1)

*Restrictions:* [\[FO\\_TR\\_FEAT\\_00156\] FlexRay](#page-52-4)

<span id="page-49-1"></span>**4.3.15 [FO\_TR\_FEAT\_00212] Dig\_Signatures**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00210\] Cryptography](#page-22-3)

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00056\] NVRAM\\_Access](#page-32-3)

*Short Name:* FO\_TR\_FEAT\_00212 *Long Name:* Dig\_Signatures *Obligation:* Optional

<span id="page-49-2"></span>**4.3.16 [FO\_TR\_FEAT\_00058] EEPROM**

*Short Name:* FO\_TR\_FEAT\_00058

*Long Name:* EEPROM *Obligation:* Optional

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00136\] Network\\_Technology](#page-31-2)

*Short Name:* FO\_TR\_FEAT\_00178 *Long Name:* Deterministic\_Communication

*Obligation:* Optional

<span id="page-49-0"></span>**4.3.14 [FO\_TR\_FEAT\_00178] Deterministic\_Communication**

FO\_TR\_FEAT\_00138 ITS\_G5

FO\_TR\_FEAT\_00145 MACsec

<span id="page-50-2"></span>FO\_TR\_FEAT\_00215 Asymmetric\_Encryption

encrypted data (unreadable format) and decrypt data (readable format).

FO\_TR\_FEAT\_00213 Encryption\_and\_Decryption

**Figure 4.42: Feature FO\_TR\_FEAT\_00213**

*Description:* The "Encryption and Decryption" are processes used to convert plaintext data into an

**Table 4.82: Details FO\_TR\_FEAT\_00213**

FO\_TR\_FEAT\_00238 Ethernet\_Time\_Sync

> FO\_TR\_FEAT\_00139 ETH

**Figure 4.43: Feature FO\_TR\_FEAT\_00137**

51 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

• [\[FO\\_TR\\_FEAT\\_00215\] Asymmetric\\_Encryption](#page-71-6)

<span id="page-50-3"></span>FO\_TR\_FEAT\_00137 Ethernet

<span id="page-50-0"></span>**4.3.17 [FO\_TR\_FEAT\_00213] Encryption\_and\_Decryption**

FO\_TR\_FEAT\_00214 Symmetric\_Encryption

*Short Name:* FO\_TR\_FEAT\_00213 *Long Name:* Encryption\_and\_Decryption

<span id="page-50-1"></span>**4.3.18 [FO\_TR\_FEAT\_00137] Ethernet**

FO\_TR\_FEAT\_00146 TSN

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00210\] Cryptography](#page-22-3)

*Sub Features:* • [\[FO\\_TR\\_FEAT\\_00214\] Symmetric\\_Encryption](#page-83-2)

*Obligation:* Optional

*Short Name:* FO\_TR\_FEAT\_00137

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00136\] Network\\_Technology](#page-31-2)

*Sub Features:* • [\[FO\\_TR\\_FEAT\\_00138\] ITS\\_G5](#page-80-2)

<span id="page-51-0"></span>**4.3.19 [FO\_TR\_FEAT\_00060] File\_Storage**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00059\] Persistency](#page-33-3)

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00056\] NVRAM\\_Access](#page-32-3)

*Short Name:* FO\_TR\_FEAT\_00060

*Long Name:* File\_Storage *Obligation:* Optional

<span id="page-51-1"></span>**4.3.20 [FO\_TR\_FEAT\_00057] Flash**

*Long Name:* Flash *Obligation:* Optional

*Short Name:* FO\_TR\_FEAT\_00057

*Description:* This Feature describes a high-speed, standardized communication protocol used for data exchange within the vehicle network.

> • [\[FO\\_TR\\_FEAT\\_00238\] Ethernet\\_Time\\_Sync](#page-76-3) **Table 4.83: Details FO\_TR\_FEAT\_00137**

*Description:* The File Storage is storing data in a file-based format on non-volatile memory to

*Description:* This Feature is used as a type of non-volatile storage to store data that must be retained even when the power is turned off.

**Table 4.85: Details FO\_TR\_FEAT\_00057**

52 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

<span id="page-51-2"></span>**Table 4.84: Details FO\_TR\_FEAT\_00060**

<span id="page-51-3"></span>ensure that important information is preserved across power cycles.

• [\[FO\\_TR\\_FEAT\\_00139\] ETH](#page-75-2) • [\[FO\\_TR\\_FEAT\\_00145\] MACsec](#page-81-2) • [\[FO\\_TR\\_FEAT\\_00146\] TSN](#page-84-3)

*Long Name:* Ethernet *Obligation:* Optional

<span id="page-52-0"></span>**4.3.21 [FO\_TR\_FEAT\_00156] FlexRay**

*Short Name:* FO\_TR\_FEAT\_00156

<span id="page-52-1"></span>**4.3.22 [FO\_TR\_FEAT\_00190] Frame\_Routing**

*Short Name:* FO\_TR\_FEAT\_00190 *Long Name:* Frame\_Routing *Obligation:* Multiple

<span id="page-52-2"></span>**4.3.23 [FO\_TR\_FEAT\_00106] Fuel\_Cell**

*Short Name:* FO\_TR\_FEAT\_00106

*Long Name:* Fuel\_Cell *Obligation:* Optional

*Long Name:* FlexRay *Obligation:* Optional FO\_TR\_FEAT\_00239 FlexRay\_Time\_Sync

**Figure 4.44: Feature FO\_TR\_FEAT\_00156**

*Description:* The FlexRay is a high-speed, deterministic, and fault-tolerant automotive network protocol designed for advanced control systems.

<span id="page-52-3"></span>**Table 4.86: Details FO\_TR\_FEAT\_00156**

*Description:* The Frame Routing describes the routing of entire frames between different

**Table 4.87: Details FO\_TR\_FEAT\_00190**

<span id="page-52-5"></span>5

53 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

networking protocols.

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00187\] Gateway\\_Support](#page-25-2)

communication networks,where a frame is a structured data packet used in

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00136\] Network\\_Technology](#page-31-2) *Sub Features:* [\[FO\\_TR\\_FEAT\\_00239\] FlexRay\\_Time\\_Sync](#page-76-4)

<span id="page-52-4"></span>FO\_TR\_FEAT\_00156 FlexRay

4 *Description:* This Feature describes the interface definitions according the integration and control

<span id="page-53-3"></span>**Table 4.88: Details FO\_TR\_FEAT\_00106**

*Description:* The Hashcodes are fixed-size numerical values derived from input data of arbitrary

**Table 4.89: Details FO\_TR\_FEAT\_00211**

*Description:* This Feature describes interface definitions related to the user and device Interfaces

**Table 4.90: Details FO\_TR\_FEAT\_00103**

<span id="page-53-4"></span>FO\_TR\_FEAT\_00242 I2C

**Figure 4.45: Feature FO\_TR\_FEAT\_00242**

54 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

as in multimedia systems, telematics services, enhancing user experience and

FO\_TR\_FEAT\_00245 I2C\_Target

<span id="page-53-5"></span>size through a hash function.

<span id="page-53-1"></span>**4.3.25 [FO\_TR\_FEAT\_00103] HMI\_Multimedia\_And\_Telematics**

connectivity.

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00097\] Vehicle\\_Domain\\_Interfaces](#page-42-3)

FO\_TR\_FEAT\_00244 I2C\_Controller

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00210\] Cryptography](#page-22-3)

of the fuel cell systems.

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00097\] Vehicle\\_Domain\\_Interfaces](#page-42-3)

*Applies to:* CP

<span id="page-53-0"></span>**4.3.24 [FO\_TR\_FEAT\_00211] Hashcodes**

*Short Name:* FO\_TR\_FEAT\_00211

*Short Name:* FO\_TR\_FEAT\_00103

*Obligation:* Optional

*Applies to:* CP

<span id="page-53-2"></span>**4.3.26 [FO\_TR\_FEAT\_00242] I2C**

*Long Name:* HMI\_Multimedia\_And\_Telematics

*Long Name:* Hashcodes *Obligation:* Optional

*Short Name:* FO\_TR\_FEAT\_00242

*Short Name:* FO\_TR\_FEAT\_00134

*Short Name:* FO\_TR\_FEAT\_00133

*Obligation:* Optional

*Long Name:* Inter\_Runnable\_Communication

*Obligation:* Optional

*Long Name:* Inter\_Process\_Communication

*Description:* I2C (Inter-Integrated Circuit) is a synchronous, multi-controller/multi-target,

• [\[FO\\_TR\\_FEAT\\_00245\] I2C\\_Target](#page-77-5) **Table 4.91: Details FO\_TR\_FEAT\_00242**

*Description:* This Feature describes mechanisms that enable data exchange between different

**Table 4.92: Details FO\_TR\_FEAT\_00134**

*Description:* This Feature describes data exchange between different runnables within the same

**Table 4.93: Details FO\_TR\_FEAT\_00133**

55 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

intra-board communication.

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00136\] Network\\_Technology](#page-31-2) *Sub Features:* • [\[FO\\_TR\\_FEAT\\_00244\] I2C\\_Controller](#page-77-4)

<span id="page-54-0"></span>**4.3.27 [FO\_TR\_FEAT\_00134] Inter\_Process\_Communication**

their own memory space.

*Relations:* [\[FO\\_TR\\_FEAT\\_00071\] Execution\\_Environment](#page-15-2) *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00132\] Intra\\_Machine\\_Communication](#page-26-3)

<span id="page-54-1"></span>**4.3.28 [FO\_TR\_FEAT\_00133] Inter\_Runnable\_Communication**

software component. *Relations:* [\[FO\\_TR\\_FEAT\\_00071\] Execution\\_Environment](#page-15-2) *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00132\] Intra\\_Machine\\_Communication](#page-26-3)

single-ended, serial communication bus for attaching lower-speed peripheral integrated circuits (ICs) to processors and microcontrollers in short-distance,

<span id="page-54-3"></span>processes running on the same ECU. Processes are independent execution units with

<span id="page-54-2"></span>ECU. Runnables are the smallest schedulable units of code within an AUTOSAR

*Long Name:* I2C *Obligation:* Optional

<span id="page-55-0"></span>**4.3.29 [FO\_TR\_FEAT\_00108] Interface\_Naming\_Convention**

*Description:* The Interface Naming Convention is a standardation for naming the interfaces

**Table 4.94: Details FO\_TR\_FEAT\_00108**

*Description:* The IOC (Inter-Operating System Communication) enables the communication

**Table 4.95: Details FO\_TR\_FEAT\_00135**

FO\_TR\_FEAT\_00172 ICMP

**Figure 4.46: Feature FO\_TR\_FEAT\_00167**

5

56 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

*Description:* The IP (Internet Protocol) in the AUTOSAR context refers to the suite of communication protocols.

<span id="page-55-5"></span>FO\_TR\_FEAT\_00167 IP

> FO\_TR\_FEAT\_00168 IP\_V4

FO\_TR\_FEAT\_00170 IP\_V6

FO\_TR\_FEAT\_00173 UDP

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00132\] Intra\\_Machine\\_Communication](#page-26-3)

FO\_TR\_FEAT\_00176 IPSec

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00136\] Network\\_Technology](#page-31-2)

<span id="page-55-4"></span>between different operating systems within the same ECU.

easily understandable naming.

<span id="page-55-3"></span>between software components and modules to achieve consisten, descriptive and

*Short Name:* FO\_TR\_FEAT\_00108

*Short Name:* FO\_TR\_FEAT\_00135 *Long Name:* InterOSCommunication\_IOC

*Obligation:* Optional

<span id="page-55-2"></span>**4.3.31 [FO\_TR\_FEAT\_00167] IP**

FO\_TR\_FEAT\_00174 TCP

*Short Name:* FO\_TR\_FEAT\_00167

*Long Name:* IP *Obligation:* Optional

FO\_TR\_FEAT\_00177 DHCP

*Obligation:* Optional

*Applies to:* FO

*Long Name:* Interface\_Naming\_Convention

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00107\] AIF\\_Method](#page-19-2)

*Relations:* [\[FO\\_TR\\_FEAT\\_00068\] Multi\\_Core](#page-30-2)

<span id="page-55-1"></span>**4.3.30 [FO\_TR\_FEAT\_00135] InterOSCommunication\_IOC**

4

<span id="page-56-4"></span>**Table 4.96: Details FO\_TR\_FEAT\_00167**

*Description:* The IPDU Routing (Interaction Layer Protocol Data Unit Routing) involves routing of entire PDUs between networks. PDUs are larger data.

<span id="page-56-3"></span>**Table 4.97: Details FO\_TR\_FEAT\_00189**

*Description:* The Charging protocol for the European market, focusing on conductive charging.

**Table 4.98: Details FO\_TR\_FEAT\_00206**

*Description:* This Feature is a unique identifier associated with a specific piece of data (the value).

<span id="page-56-5"></span>5

57 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

This approach is simpler and often faster than file-based storage.

• [\[FO\\_TR\\_FEAT\\_00170\] IP\\_V6](#page-79-3) • [\[FO\\_TR\\_FEAT\\_00172\] ICMP](#page-77-6) • [\[FO\\_TR\\_FEAT\\_00173\] UDP](#page-84-4) • [\[FO\\_TR\\_FEAT\\_00174\] TCP](#page-83-3) • [\[FO\\_TR\\_FEAT\\_00176\] IPSec](#page-79-2) • [\[FO\\_TR\\_FEAT\\_00177\] DHCP](#page-74-5)

*Sub Features:* • [\[FO\\_TR\\_FEAT\\_00168\] IP\\_V4](#page-78-1)

<span id="page-56-0"></span>**4.3.32 [FO\_TR\_FEAT\_00189] IPDU\_Routing**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00187\] Gateway\\_Support](#page-25-2)

*Short Name:* FO\_TR\_FEAT\_00189 *Long Name:* IPDU\_Routing *Obligation:* Multiple

<span id="page-56-1"></span>**4.3.33 [FO\_TR\_FEAT\_00206] ISO15118\_2**

*Short Name:* FO\_TR\_FEAT\_00206

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00205\] Charging](#page-21-5)

<span id="page-56-2"></span>**4.3.34 [FO\_TR\_FEAT\_00061] Key\_Value\_Storage**

*Short Name:* FO\_TR\_FEAT\_00061 *Long Name:* Key\_Value\_Storage

*Obligation:* Optional

*Long Name:* ISO15118\_2 *Obligation:* Optional

*Applies to:* CP

4

**Table 4.99: Details FO\_TR\_FEAT\_00061**

<span id="page-57-3"></span>FO\_TR\_FEAT\_00151 LIN

**Figure 4.47: Feature FO\_TR\_FEAT\_00151**

*Description:* The LIN (Local Interconnect Network) is a low-cost, low-speed communication

<span id="page-57-2"></span>• [\[FO\\_TR\\_FEAT\\_00154\] LIN\\_Slave](#page-81-3) **Table 4.100: Details FO\_TR\_FEAT\_00151**

*Description:* This Feature nables comprehensive tracking of software execution and performance, facilitating in-depth analysis and optimization.

**Table 4.101: Details FO\_TR\_FEAT\_00113**

58 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

FO\_TR\_FEAT\_00154 LIN\_Slave

protocol used in automotive networks for ECU and sensors communcation..

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00059\] Persistency](#page-33-3)

FO\_TR\_FEAT\_00152 LIN\_Master

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00136\] Network\\_Technology](#page-31-2) *Sub Features:* • [\[FO\\_TR\\_FEAT\\_00152\] LIN\\_Master](#page-80-3)

<span id="page-57-0"></span>**4.3.35 [FO\_TR\_FEAT\_00151] LIN**

*Short Name:* FO\_TR\_FEAT\_00151

<span id="page-57-1"></span>**4.3.36 [FO\_TR\_FEAT\_00113] Log\_and\_Trace**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00112\] Logging](#page-28-1)

*Short Name:* FO\_TR\_FEAT\_00113 *Long Name:* Log\_and\_Trace *Obligation:* Optional

*Long Name:* LIN *Obligation:* Optional

<span id="page-58-0"></span>**4.3.37 [FO\_TR\_FEAT\_00050] Logical\_Supervision**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00046\] Safe\\_Execution](#page-35-2)

<span id="page-58-1"></span>**4.3.38 [FO\_TR\_FEAT\_00074] Machine\_State\_Management**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00073\] Mode\\_and\\_State\\_Management](#page-30-3)

FO\_TR\_FEAT\_00246 CRC\_Support

<span id="page-58-2"></span>**4.3.39 [FO\_TR\_FEAT\_00053] Memory\_Protection**

*Short Name:* FO\_TR\_FEAT\_00053 *Long Name:* Memory\_Protection

*Obligation:* Optional

*Description:* This Feature checks if the software (Supervised Entity or set of Supervised Entities) is

**Table 4.102: Details FO\_TR\_FEAT\_00050**

*Description:* This Feature refers to the mechanisms and services responsible for handling the

**Table 4.103: Details FO\_TR\_FEAT\_00074**

<span id="page-58-5"></span>FO\_TR\_FEAT\_00053 Memory\_Protection

**Figure 4.48: Feature FO\_TR\_FEAT\_00053**

5

59 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

various operational states of an ECU or the entire system, defining states, handling transitions, monitoring and reporting states, enforcing state-specific behaviors, and managing errors, it ensures system stability, reliability, adaptability and efficiency.

> FO\_TR\_FEAT\_00251 Resource\_Partitioning

<span id="page-58-4"></span><span id="page-58-3"></span>executed in the sequence defined by the developed code.

*Short Name:* FO\_TR\_FEAT\_00050 *Long Name:* Logical\_Supervision

*Short Name:* FO\_TR\_FEAT\_00074 *Long Name:* Machine\_State\_Management

*Obligation:* Optional

*Obligation:* Optional

managed that way that it preserves system integrity and prevents unintended access or accidental corruption. Examples are Means like CRC, MMU, MPU or redundant

4 *Description:* This Feature ensures that the main memory used by various software components is

<span id="page-59-3"></span>• [\[FO\\_TR\\_FEAT\\_00251\] Resource\\_Partitioning](#page-82-2)

**Table 4.104: Details FO\_TR\_FEAT\_00053**

*Description:* The Message Authentication Codes are cryptographic tools used to verify the authenticity and integrity of data.

*Description:* The Modular Software Cluster Support enables the effective management and

**Table 4.106: Details FO\_TR\_FEAT\_00237**

<span id="page-59-4"></span>5

60 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

<span id="page-59-5"></span>integration of software organized into modular clusters. (CP Flex)

<span id="page-59-1"></span>**4.3.41 [FO\_TR\_FEAT\_00237] Modular\_Software\_Cluster\_Support**

**Table 4.105: Details FO\_TR\_FEAT\_00216**

storage.

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00052\] Safe\\_Memory](#page-35-3) *Sub Features:* • [\[FO\\_TR\\_FEAT\\_00246\] CRC\\_Support](#page-73-3)

<span id="page-59-0"></span>**4.3.40 [FO\_TR\_FEAT\_00216] Message\_Auth\_Codes**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00210\] Cryptography](#page-22-3)

*Short Name:* FO\_TR\_FEAT\_00216 *Long Name:* Message\_Auth\_Codes

*Short Name:* FO\_TR\_FEAT\_00237

*Short Name:* FO\_TR\_FEAT\_00076 *Long Name:* Network\_State\_Management

*Obligation:* Optional

*Obligation:* Optional

*Applies to:* CP

*Long Name:* Modular\_Software\_Cluster\_Support

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00078\] Software\\_Clustering](#page-39-4)

<span id="page-59-2"></span>**4.3.42 [FO\_TR\_FEAT\_00076] Network\_State\_Management**

*Obligation:* Optional

*Applies to:* AP, CP

4 *Description:* This Feature refers to the mechanisms and services that handle the various states

**Table 4.107: Details FO\_TR\_FEAT\_00076**

*Description:* The OBD-on-UDS (On-Board Diagnostics on Unified Diagnostic Services) is a

<span id="page-60-3"></span>**Table 4.108: Details FO\_TR\_FEAT\_00094**

*Description:* The OBDII (On-Board Diagnostics II) describes a global standard for monitoring and

**Table 4.109: Details FO\_TR\_FEAT\_00093**

<span id="page-60-5"></span>5

61 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

<span id="page-60-2"></span>**4.3.45 [FO\_TR\_FEAT\_00104] Occupant\_And\_Pedestrian\_Safety\_Systems**

reporting the performance of emission control systems.

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00092\] Legislative\\_Diagnostics](#page-27-3)

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00092\] Legislative\\_Diagnostics](#page-27-3)

*Relations:* [\[FO\\_TR\\_FEAT\\_00075\] Application\\_State\\_Management](#page-45-5) *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00073\] Mode\\_and\\_State\\_Management](#page-30-3)

<span id="page-60-0"></span>**4.3.43 [FO\_TR\_FEAT\_00094] OBD\_on\_UDS**

*Restrictions:* [\[FO\\_TR\\_FEAT\\_00088\] UDS](#page-67-2)

*Short Name:* FO\_TR\_FEAT\_00094 *Long Name:* OBD\_on\_UDS *Obligation:* Optional

*Applies to:* CP, AP

<span id="page-60-1"></span>**4.3.44 [FO\_TR\_FEAT\_00093] OBDII**

*Long Name:* OBDII *Obligation:* Optional

*Applies to:* CP, AP

*Short Name:* FO\_TR\_FEAT\_00093

*Short Name:* FO\_TR\_FEAT\_00104

*Obligation:* Optional

*Long Name:* Occupant\_And\_Pedestrian\_Safety\_Systems

handling error states and recovery processes are part of it.

and transitions of the in-vehicle communication network. Jobs like managing the network's operational states such as normal operation, sleep, and wake-up, as well as

<span id="page-60-4"></span>diagnostic protocol that integrates traditional OBD-II with the more advanced UDS protocol, allowing for more detailed vehicle diagnostics and fault detection.

4 *Description:* This Feature describes interface definitions related to the safety of individuals like airbags, seatbelts, and collision detection.

<span id="page-61-3"></span>**Table 4.110: Details FO\_TR\_FEAT\_00104**

*Description:* The Partial Networking Feature activates parts of the network as needed, allowing inactive sections to remain in low-power states.

<span id="page-61-4"></span>**Table 4.111: Details FO\_TR\_FEAT\_00180**

*Description:* This Feature descripes the update of persistent data stored in non-volatile memory (NVM) within automotive systems.

<span id="page-61-5"></span>**Table 4.112: Details FO\_TR\_FEAT\_00062**

*Description:* This Feature desribes the interface definitions related to propulsion functions like

**Table 4.113: Details FO\_TR\_FEAT\_00105**

62 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00097\] Vehicle\\_Domain\\_Interfaces](#page-42-3)

engine, transmission, and hybrid/electric drive components.

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00097\] Vehicle\\_Domain\\_Interfaces](#page-42-3)

<span id="page-61-0"></span>**4.3.46 [FO\_TR\_FEAT\_00180] Partial\_Networking**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00179\] Network\\_Management](#page-31-3)

<span id="page-61-1"></span>**4.3.47 [FO\_TR\_FEAT\_00062] Persistency\_Update**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00059\] Persistency](#page-33-3)

*Short Name:* FO\_TR\_FEAT\_00180 *Long Name:* Partial\_Networking

*Short Name:* FO\_TR\_FEAT\_00062 *Long Name:* Persistency\_Update

<span id="page-61-2"></span>**4.3.48 [FO\_TR\_FEAT\_00105] Powertrain**

*Short Name:* FO\_TR\_FEAT\_00105

*Long Name:* Powertrain *Obligation:* Optional

*Applies to:* CP

*Obligation:* Optional

*Obligation:* Optional

*Applies to:* CP

<span id="page-62-0"></span>**4.3.49 [FO\_TR\_FEAT\_00217] Random\_Number\_Generation**

*Description:* The Random Number Generation provides unpredictable and high-quality numbers crucial for various cryptographic operations.

<span id="page-62-5"></span><span id="page-62-3"></span>**Table 4.114: Details FO\_TR\_FEAT\_00217**

*Description:* The Remote IAM provides access control on inter-ECU service communication based

<span id="page-62-4"></span>**Table 4.115: Details FO\_TR\_FEAT\_00131**

*Description:* This Feature ensures that data stored in non-volatile memory (NVM) is reliably

• [\[FO\\_TR\\_FEAT\\_00056\] NVRAM\\_Access](#page-32-3)

**Table 4.116: Details FO\_TR\_FEAT\_00054**

63 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

preserved and protected against corruption and data loss.

*Relations:* [\[FO\\_TR\\_FEAT\\_00220\] Identity\\_and\\_Access\\_Management\\_IAM](#page-26-5) *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00123\] Service\\_Oriented\\_Communication](#page-37-2)

*Short Name:* FO\_TR\_FEAT\_00217

*Obligation:* Optional

*Long Name:* Random\_Number\_Generation

<span id="page-62-1"></span>**4.3.50 [FO\_TR\_FEAT\_00131] Remote\_IAM**

<span id="page-62-2"></span>**4.3.51 [FO\_TR\_FEAT\_00054] Safe\_Storage**

*Relations:* • [\[FO\\_TR\\_FEAT\\_00059\] Persistency](#page-33-3)

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00052\] Safe\\_Memory](#page-35-3)

*Short Name:* FO\_TR\_FEAT\_00054 *Long Name:* Safe\_Storage *Obligation:* Optional

*Applies to:* FO

*Short Name:* FO\_TR\_FEAT\_00131 *Long Name:* Remote\_IAM *Obligation:* Optional

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00210\] Cryptography](#page-22-3)

on whitelists.

<span id="page-63-0"></span>**4.3.52 [FO\_TR\_FEAT\_00063] Secure\_Storage**

*Description:* This Feature represents methods and mechanisms for securely storing data in

*Relations:* • [\[FO\\_TR\\_FEAT\\_00216\] Message\\_Auth\\_Codes](#page-59-3)

information. *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00196\] Time\\_Synchronization](#page-39-3)

<span id="page-63-2"></span>**4.3.54 [FO\_TR\_FEAT\_00130] Service\_Discovery**

<span id="page-63-3"></span>**4.3.55 [FO\_TR\_FEAT\_00188] Signal\_Routing**

*Short Name:* FO\_TR\_FEAT\_00188 *Long Name:* Signal\_Routing *Obligation:* Multiple

<span id="page-63-6"></span>network.

*Short Name:* FO\_TR\_FEAT\_00130 *Long Name:* Service\_Discovery

*Obligation:* Optional

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00059\] Persistency](#page-33-3)

<span id="page-63-1"></span>**4.3.53 [FO\_TR\_FEAT\_00198] Secure\_Time**

*Short Name:* FO\_TR\_FEAT\_00198 *Long Name:* Secure\_Time *Obligation:* Optional

<span id="page-63-5"></span>non-volatile memory (NVM) within automotive systems.

<span id="page-63-7"></span>• [\[FO\\_TR\\_FEAT\\_00214\] Symmetric\\_Encryption](#page-83-2)

**Table 4.117: Details FO\_TR\_FEAT\_00063**

*Description:* The Secure Time Feature involves protecting the integrity and authenticity of time

*Description:* This Feature describes mechanisms for discovering available services within the

**Table 4.119: Details FO\_TR\_FEAT\_00130**

<span id="page-63-4"></span>5

64 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00123\] Service\\_Oriented\\_Communication](#page-37-2)

**Table 4.118: Details FO\_TR\_FEAT\_00198**

*Short Name:* FO\_TR\_FEAT\_00063 *Long Name:* Secure\_Storage *Obligation:* Optional

4 *Description:* The Signal Routing describes the process of transferring individual signals from one communication network to another.

**Table 4.120: Details FO\_TR\_FEAT\_00188**

*Description:* This Feature translates traditional signal-based communication into a service-oriented

**Table 4.121: Details FO\_TR\_FEAT\_00129**

*Description:* The Signalbased Over Ethernet refers to communication data over Ethernet networks with high bandwidth and scalability of Ethernet.

• [\[FO\\_TR\\_FEAT\\_00186\] Container\\_PDU](#page-21-4)

**Table 4.122: Details FO\_TR\_FEAT\_00183**

FO\_TR\_FEAT\_00173 UDP

**Figure 4.49: Feature FO\_TR\_FEAT\_00127**

65 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

FO\_TR\_FEAT\_00174 TCP

«restriction» TCP

<span id="page-64-3"></span>FO\_TR\_FEAT\_00127 SOME\_IP

> «restriction» UDP

> > FO\_TR\_FEAT\_00128 SOME\_IP\_E2E

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00187\] Gateway\\_Support](#page-25-2)

*Short Name:* FO\_TR\_FEAT\_00129

*Short Name:* FO\_TR\_FEAT\_00183 *Long Name:* Signalbased\_Over\_Ethernet

<span id="page-64-2"></span>**4.3.58 [FO\_TR\_FEAT\_00127] SOME\_IP**

FO\_TR\_FEAT\_00220 Identity\_and\_Access\_Management\_IAM

*Obligation:* Optional

*Obligation:* Optional

*Long Name:* Signal\_to\_Service\_Communication

<span id="page-64-5"></span><span id="page-64-4"></span>model.

<span id="page-64-1"></span>**4.3.57 [FO\_TR\_FEAT\_00183] Signalbased\_Over\_Ethernet**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00182\] Signalbased\\_Communication](#page-38-2)

«relation» Identity\_and\_Access\_Management\_IAM

*Relations:* • [\[FO\\_TR\\_FEAT\\_00137\] Ethernet](#page-50-3)

<span id="page-64-0"></span>**4.3.56 [FO\_TR\_FEAT\_00129] Signal\_to\_Service\_Communication**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00123\] Service\\_Oriented\\_Communication](#page-37-2)

*Short Name:* FO\_TR\_FEAT\_00127

*Restrictions:* • [\[FO\\_TR\\_FEAT\\_00173\] UDP](#page-84-4)

*Sub Features:* [\[FO\\_TR\\_FEAT\\_00128\] SOME\\_IP\\_E2E](#page-82-3)

*Description:* The SOME/IP (Scalable service-Oriented MiddlewarE over IP) is a communication

<span id="page-65-3"></span>**Table 4.123: Details FO\_TR\_FEAT\_00127**

*Description:* The Service Oriented Vehicle Diagnostics (SOVD) is a Diagnostics API for Software

<span id="page-65-4"></span>**Table 4.124: Details FO\_TR\_FEAT\_00090**

*Description:* The Serial Peripheral Interface (SPI) is a standard for synchronous serial

**Table 4.125: Details FO\_TR\_FEAT\_00243**

<span id="page-65-5"></span>5

66 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

integrated circuits. *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00136\] Network\\_Technology](#page-31-2)

<span id="page-65-2"></span>**4.3.61 [FO\_TR\_FEAT\_00047] System\_Health\_Monitoring\_SHM**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00087\] Diagnostic\\_Communication](#page-23-3)

• [\[FO\\_TR\\_FEAT\\_00174\] TCP](#page-83-3) *Relations:* [\[FO\\_TR\\_FEAT\\_00220\] Identity\\_and\\_Access\\_Management\\_IAM](#page-26-5) *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00123\] Service\\_Oriented\\_Communication](#page-37-2)

protocol designed for service-oriented communication over IP networks.

Defined Vehicle (SDV) that shall follow the APIs specifications released by ASAM.

communication for short-distance wired communication between the ECU and

*Long Name:* SOME\_IP *Obligation:* Optional

<span id="page-65-0"></span>**4.3.59 [FO\_TR\_FEAT\_00090] SOVD**

*Long Name:* SOVD *Obligation:* Optional

<span id="page-65-1"></span>**4.3.60 [FO\_TR\_FEAT\_00243] SPI**

*Long Name:* SPI *Obligation:* Optional

*Short Name:* FO\_TR\_FEAT\_00243

*Short Name:* FO\_TR\_FEAT\_00047

*Obligation:* Optional

*Long Name:* System\_Health\_Monitoring\_SHM

*Short Name:* FO\_TR\_FEAT\_00090

monitoring, detecting, diagnosing, and responding of automotive systems to faults for

<span id="page-66-4"></span>Base compared to the Global Time Base. It is an optional recording mechanism

4 *Description:* The System Health Monitoring is an essential for safe execution by continuously

a robust system and archieving safety standards.

**Table 4.126: Details FO\_TR\_FEAT\_00047**

*Description:* The Time\_Precision\_Measurement enables to verify the precision of each Local Time

<span id="page-66-3"></span>supported for Time Slaves and Time Gateways.

**Table 4.127: Details FO\_TR\_FEAT\_00241**

*Description:* The Time Validation ensures that the time information used by ECUs is accurate and

**Table 4.128: Details FO\_TR\_FEAT\_00197**

*Description:* The Timebase\_Cloning provides means to clone a Time Base by copying its current

**Table 4.129: Details FO\_TR\_FEAT\_00240**

67 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

<span id="page-66-5"></span>value, User Data and rate correction to another Time Base.

*Relations:* [\[FO\\_TR\\_FEAT\\_00193\] E2E](#page-24-2)

*Short Name:* FO\_TR\_FEAT\_00241

*Obligation:* Optional

*Long Name:* Time\_Precision\_Measurement

<span id="page-66-1"></span>**4.3.63 [FO\_TR\_FEAT\_00197] Time\_Validation**

reliable. *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00196\] Time\\_Synchronization](#page-39-3)

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00196\] Time\\_Synchronization](#page-39-3)

<span id="page-66-2"></span>**4.3.64 [FO\_TR\_FEAT\_00240] Timebase\_Cloning**

*Short Name:* FO\_TR\_FEAT\_00240 *Long Name:* Timebase\_Cloning

*Obligation:* Optional

*Short Name:* FO\_TR\_FEAT\_00197 *Long Name:* Time\_Validation *Obligation:* Optional

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00046\] Safe\\_Execution](#page-35-2)

<span id="page-66-0"></span>**4.3.62 [FO\_TR\_FEAT\_00241] Time\_Precision\_Measurement**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00196\] Time\\_Synchronization](#page-39-3)

FO\_TR\_FEAT\_00247 UDS\_on\_CAN

communication between ECUs and diagnostic tools. It supports reading and clearing

error codes, retrieving ECU information, and performing routine tests.

<span id="page-67-0"></span>**4.3.65 [FO\_TR\_FEAT\_00192] Tunneling**

*Short Name:* FO\_TR\_FEAT\_00192

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00187\] Gateway\\_Support](#page-25-2)

*Description:* The Tunneling involves encapsulating data from one network protocol within the data

**Table 4.130: Details FO\_TR\_FEAT\_00192**

FO\_TR\_FEAT\_00089 DoIP

**Figure 4.50: Feature FO\_TR\_FEAT\_00088**

*Description:* The Unified Diagnostic Services is a standardized protocol for diagnostic

• [\[FO\\_TR\\_FEAT\\_00247\] UDS\\_on\\_CAN](#page-84-5) • [\[FO\\_TR\\_FEAT\\_00248\] UDS\\_on\\_FlexRay](#page-85-4) **Table 4.131: Details FO\_TR\_FEAT\_00088**

68 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00087\] Diagnostic\\_Communication](#page-23-3)

<span id="page-67-2"></span>FO\_TR\_FEAT\_00088 UDS

<span id="page-67-3"></span>packets of another protocol to traverse different types of networks.

*Long Name:* Tunneling *Obligation:* Optional

<span id="page-67-1"></span>**4.3.66 [FO\_TR\_FEAT\_00088] UDS**

FO\_TR\_FEAT\_00248 UDS\_on\_FlexRay

*Short Name:* FO\_TR\_FEAT\_00088

*Sub Features:* • [\[FO\\_TR\\_FEAT\\_00089\] DoIP](#page-75-3)

*Long Name:* UDS *Obligation:* Optional

*Applies to:* CP, AP

FO\_TR\_FEAT\_00228 Wired\_Connectivity

FO\_TR\_FEAT\_00226 HMI\_Update\_Approval

<span id="page-68-0"></span>**4.3.67 [FO\_TR\_FEAT\_00224] Update\_Orchestration**

FO\_TR\_FEAT\_00225 Update\_Orchestration\_Safety

FO\_TR\_FEAT\_00224 Update\_Orchestration

**Figure 4.51: Feature FO\_TR\_FEAT\_00224**

*Description:* The Update Orchestration involves the coordination and management of the entire

• [\[FO\\_TR\\_FEAT\\_00226\] HMI\\_Update\\_Approval](#page-76-5) • [\[FO\\_TR\\_FEAT\\_00227\] HMI\\_Update\\_Notification](#page-77-7) • [\[FO\\_TR\\_FEAT\\_00228\] Wired\\_Connectivity](#page-86-4) • [\[FO\\_TR\\_FEAT\\_00229\] Backend\\_Connectivity](#page-72-5)

<span id="page-68-2"></span>**Table 4.132: Details FO\_TR\_FEAT\_00224**

*Description:* The V2X\_China refers to the standards, protocols, and technologies specific to V2X

**Table 4.133: Details FO\_TR\_FEAT\_00200**

69 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

communication in China.

software update process. *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00223\] Vehicle\\_Software\\_Update](#page-43-1) *Sub Features:* • [\[FO\\_TR\\_FEAT\\_00225\] Update\\_Orchestration\\_Safety](#page-85-5)

FO\_TR\_FEAT\_00227 HMI\_Update\_Notification

*Short Name:* FO\_TR\_FEAT\_00224 *Long Name:* Update\_Orchestration

<span id="page-68-1"></span>**4.3.68 [FO\_TR\_FEAT\_00200] V2X\_China**

*Short Name:* FO\_TR\_FEAT\_00200

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00199\] V2X](#page-42-2)

*Long Name:* V2X\_China *Obligation:* Optional

*Obligation:* Mandatory

<span id="page-68-3"></span>AUTOSAR FO R24-11

FO\_TR\_FEAT\_00229 Backend\_Connectivity

<span id="page-69-0"></span>**4.3.69 [FO\_TR\_FEAT\_00201] V2X\_Europe**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00199\] V2X](#page-42-2)

*Description:* The V2X\_Europe refers to the standards, protocols, and technologies specific to V2X

**Table 4.134: Details FO\_TR\_FEAT\_00201**

*Description:* This Feature involves overseeing the different operational states of the entire vehicle

<span id="page-69-4"></span>**Table 4.135: Details FO\_TR\_FEAT\_00077**

*Description:* The VISS (Vehicle Information Service Specification) is a standardized API that provides access to vehicle data.

**Table 4.136: Details FO\_TR\_FEAT\_00203**

<span id="page-69-6"></span>5

70 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

system, by coordinating interaction between various ECUs and subsystems.

Examples can be This includes managing states such as driving, parking, diagnostics,

<span id="page-69-7"></span><span id="page-69-5"></span>communication in Europe.

<span id="page-69-1"></span>**4.3.70 [FO\_TR\_FEAT\_00077] Vehicle\_State\_Management**

and shutdown. *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00073\] Mode\\_and\\_State\\_Management](#page-30-3)

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00202\] Automotive\\_API](#page-20-2)

*Short Name:* FO\_TR\_FEAT\_00201

*Short Name:* FO\_TR\_FEAT\_00077 *Long Name:* Vehicle\_State\_Management

*Obligation:* Optional

<span id="page-69-2"></span>**4.3.71 [FO\_TR\_FEAT\_00203] VISS**

*Long Name:* VISS *Obligation:* Mandatory

*Short Name:* FO\_TR\_FEAT\_00203

<span id="page-69-3"></span>**4.3.72 [FO\_TR\_FEAT\_00181] VNSM**

*Long Name:* VNSM *Obligation:* Optional

*Short Name:* FO\_TR\_FEAT\_00181

*Long Name:* V2X\_Europe *Obligation:* Optional

4 *Description:* The VNSM (Vehicle Network State Manager) manages the overseeing the state of the

<span id="page-70-3"></span>**Table 4.137: Details FO\_TR\_FEAT\_00181**

*Description:* The VSS (Vehicle Signal Specification) defines a standardized model for representing

**Table 4.138: Details FO\_TR\_FEAT\_00204**

*Description:* The Watchdog Feature is to detect and respond to system failures or malfunctions,

**Table 4.139: Details FO\_TR\_FEAT\_00051**

*Description:* The WWH-OBD protocol (World-Wide Harmonized On-Board Diagnostics)

and supports advanced diagnostic communication.

5

71 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

<span id="page-70-4"></span>ensuring that the system can recover from errors and maintain safe operation.

standardizes global emissions diagnostics, enabling real-time monitoring and fault detection in vehicles. It ensures compliance with international emissions regulations

<span id="page-70-5"></span>vehicle signals and data.

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00202\] Automotive\\_API](#page-20-2)

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00046\] Safe\\_Execution](#page-35-2)

entire vehicle network.

*Relations:* [\[FO\\_TR\\_FEAT\\_00187\] Gateway\\_Support](#page-25-2) *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00179\] Network\\_Management](#page-31-3)

<span id="page-70-0"></span>**4.3.73 [FO\_TR\_FEAT\_00204] VSS**

*Long Name:* VSS *Obligation:* Mandatory

*Short Name:* FO\_TR\_FEAT\_00204

<span id="page-70-1"></span>**4.3.74 [FO\_TR\_FEAT\_00051] Watchdog**

*Short Name:* FO\_TR\_FEAT\_00051

<span id="page-70-2"></span>**4.3.75 [FO\_TR\_FEAT\_00249] WWH\_OBD**

*Short Name:* FO\_TR\_FEAT\_00249

*Long Name:* WWH\_OBD *Obligation:* Optional

*Applies to:* CP

*Long Name:* Watchdog *Obligation:* Optional

<span id="page-71-5"></span>4

**Table 4.140: Details FO\_TR\_FEAT\_00249**

*Description:* The XCP (Universal Measurement and Calibration Protocol) Feature represents a

*Description:* The Zero Emission diagnostics ensure that all critical parameters and systems of

<span id="page-71-6"></span>**Table 4.142: Details FO\_TR\_FEAT\_00095**

*Description:* The Asymmetric Encryption uses a pair of keys: a public key for encryption and a

**Table 4.143: Details FO\_TR\_FEAT\_00215**

72 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

private key for decryption. *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00213\] Encryption\\_and\\_Decryption](#page-50-2)

goals and legal requirements.

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00092\] Legislative\\_Diagnostics](#page-27-3)

<span id="page-71-3"></span>**4.4.1 [FO\_TR\_FEAT\_00215] Asymmetric\_Encryption**

*Short Name:* FO\_TR\_FEAT\_00215 *Long Name:* Asymmetric\_Encryption

*Obligation:* Optional

**Table 4.141: Details FO\_TR\_FEAT\_00121**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00120\] Measurement\\_and\\_Calibration](#page-29-3)

<span id="page-71-4"></span>protocol used for measuring and calibrating parameters within the vehicle's ECUs.

zero-emission vehicles, such as electric or hydrogen fuel cell vehicles, are monitored to comply with regulatory standards for zero emissions, supporting environmental

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00092\] Legislative\\_Diagnostics](#page-27-3)

<span id="page-71-0"></span>**4.3.76 [FO\_TR\_FEAT\_00121] XCP**

*Long Name:* XCP *Obligation:* Optional

*Short Name:* FO\_TR\_FEAT\_00121

<span id="page-71-1"></span>**4.3.77 [FO\_TR\_FEAT\_00095] Zero\_Emission**

*Restrictions:* [\[FO\\_TR\\_FEAT\\_00088\] UDS](#page-67-2)

<span id="page-71-2"></span>**4.4 Level 4**

*Short Name:* FO\_TR\_FEAT\_00095 *Long Name:* Zero\_Emission *Obligation:* Optional

<span id="page-72-0"></span>**4.4.2 [FO\_TR\_FEAT\_00100] Automated\_Driving\_Interfaces**

<span id="page-72-5"></span><span id="page-72-3"></span>automated driving.

*Description:* This Feature describes a collection of sensor interface definitions for enabling

**Table 4.144: Details FO\_TR\_FEAT\_00100**

*Description:* The Backend Connectivity uses wireless communication to deliver software updates to

**Table 4.145: Details FO\_TR\_FEAT\_00229**

<span id="page-72-4"></span>FO\_TR\_FEAT\_00158 CAN\_Physical\_Layer

**Figure 4.52: Feature FO\_TR\_FEAT\_00158**

*Description:* This Feature defines the hardware aspects of the CAN network, including signal levels, bit timing, connectors, and noise immunity.

5

73 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

FO\_TR\_FEAT\_00160 CAN\_FD

FO\_TR\_FEAT\_00162 TT\_CAN

*Short Name:* FO\_TR\_FEAT\_00100

*Short Name:* FO\_TR\_FEAT\_00229 *Long Name:* Backend\_Connectivity

*Obligation:* Multiple

FO\_TR\_FEAT\_00161 CAN\_2\_0

*Short Name:* FO\_TR\_FEAT\_00158 *Long Name:* CAN\_Physical\_Layer

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00157\] CAN](#page-47-2)

*Obligation:* Mandatory

*Obligation:* Optional

*Applies to:* AP

*Long Name:* Automated\_Driving\_Interfaces

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00098\] ADAS](#page-44-4)

<span id="page-72-1"></span>**4.4.3 [FO\_TR\_FEAT\_00229] Backend\_Connectivity**

<span id="page-72-2"></span>**4.4.4 [FO\_TR\_FEAT\_00158] CAN\_Physical\_Layer**

the vehicle. *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00224\] Update\\_Orchestration](#page-68-3)

> FO\_TR\_FEAT\_00159 CAN\_XL

FO\_TR\_FEAT\_00165 CAN\_TP

4

**Table 4.146: Details FO\_TR\_FEAT\_00158**

FO\_TR\_FEAT\_00164 CAN\_NM

**Figure 4.53: Feature FO\_TR\_FEAT\_00163**

communication standards that describes CAN specific network layers.

*Description:* The CAN (Controller Area Network) protocols in AUTOSAR provide robust

• [\[FO\\_TR\\_FEAT\\_00165\] CAN\\_TP](#page-88-5)

• [\[FO\\_TR\\_FEAT\\_00166\] CAN\\_Time\\_Sync](#page-87-5) **Table 4.147: Details FO\_TR\_FEAT\_00163**

*Description:* The Feature CRC (Cyclic Redundancy Check) enables protection of certain values by

<span id="page-73-3"></span>5

74 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

detecting alteration.

<span id="page-73-2"></span>FO\_TR\_FEAT\_00163 CAN\_Protocols

• [\[FO\\_TR\\_FEAT\\_00160\] CAN\\_FD](#page-87-3) • [\[FO\\_TR\\_FEAT\\_00161\] CAN\\_2\\_0](#page-86-5) • [\[FO\\_TR\\_FEAT\\_00162\] TT\\_CAN](#page-92-3)

*Sub Features:* • [\[FO\\_TR\\_FEAT\\_00159\] CAN\\_XL](#page-88-4)

<span id="page-73-0"></span>**4.4.5 [FO\_TR\_FEAT\_00163] CAN\_Protocols**

FO\_TR\_FEAT\_00166 CAN\_Time\_Sync

*Short Name:* FO\_TR\_FEAT\_00163 *Long Name:* CAN\_Protocols *Obligation:* Optional

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00157\] CAN](#page-47-2) *Sub Features:* • [\[FO\\_TR\\_FEAT\\_00164\] CAN\\_NM](#page-87-4)

<span id="page-73-1"></span>**4.4.6 [FO\_TR\_FEAT\_00246] CRC\_Support**

*Short Name:* FO\_TR\_FEAT\_00246 *Long Name:* CRC\_Support *Obligation:* Optional

*Applies to:* AP. CP

<span id="page-74-4"></span>4

**Table 4.148: Details FO\_TR\_FEAT\_00246**

*Description:* The DDS E2E (End-to-End) ensures reliable and timely data delivery through

*Description:* This Feature provides security mechanisms for DDS communication, including authentication, encryption, and access control.

<span id="page-74-5"></span>**Table 4.150: Details FO\_TR\_FEAT\_00125**

*Description:* The DHCP (Dynamic Host Configuration Protocol) is a network management protocol

**Table 4.151: Details FO\_TR\_FEAT\_00177**

75 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

used to automate the process of configuring devices on IP networks.

<span id="page-74-3"></span>**Table 4.149: Details FO\_TR\_FEAT\_00126**

end-to-end mechanisms.

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00053\] Memory\\_Protection](#page-58-5)

<span id="page-74-0"></span>**4.4.7 [FO\_TR\_FEAT\_00126] DDS\_E2E**

*Short Name:* FO\_TR\_FEAT\_00126

*Relations:* [\[FO\\_TR\\_FEAT\\_00193\] E2E](#page-24-2) *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00124\] DDS](#page-48-3)

<span id="page-74-1"></span>**4.4.8 [FO\_TR\_FEAT\_00125] DDS\_Security**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00124\] DDS](#page-48-3)

*Short Name:* FO\_TR\_FEAT\_00125 *Long Name:* DDS\_Security *Obligation:* Optional

<span id="page-74-2"></span>**4.4.9 [FO\_TR\_FEAT\_00177] DHCP**

*Long Name:* DHCP *Obligation:* Optional

*Short Name:* FO\_TR\_FEAT\_00177

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00167\] IP](#page-55-5)

*Long Name:* DDS\_E2E *Obligation:* Optional

<span id="page-75-0"></span>**4.4.10 [FO\_TR\_FEAT\_00089] DoIP**

*Long Name:* DoIP *Obligation:* Optional

*Applies to:* CP, AP

<span id="page-75-1"></span>**4.4.11 [FO\_TR\_FEAT\_00139] ETH**

FO\_TR\_FEAT\_00143 Ethernet\_Wake\_on\_data\_line

*Long Name:* ETH *Obligation:* Multiple

*Short Name:* FO\_TR\_FEAT\_00139

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00137\] Ethernet](#page-50-3)

*Sub Features:* • [\[FO\\_TR\\_FEAT\\_00140\] ETH\\_10\\_BASE\\_T1S](#page-88-6)

*Short Name:* FO\_TR\_FEAT\_00089

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00088\] UDS](#page-67-2)

*Description:* An Extension of Unified Diagnostic Services (UDS) is Diagnostics over IP (DoIP), that

**Table 4.152: Details FO\_TR\_FEAT\_00089**

specified in ISO-13400-2.

FO\_TR\_FEAT\_00144 ETH\_Switch

**Figure 4.54: Feature FO\_TR\_FEAT\_00139**

*Description:* The ETH (Ethernet) descibes the context encompasses various Ethernet technologies

• [\[FO\\_TR\\_FEAT\\_00141\] ETH\\_100\\_BASE\\_T](#page-88-7) • [\[FO\\_TR\\_FEAT\\_00142\] ETH\\_XYZ\\_BASE\\_T1](#page-89-3)

• [\[FO\\_TR\\_FEAT\\_00144\] ETH\\_Switch](#page-89-5) **Table 4.153: Details FO\_TR\_FEAT\_00139**

76 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

<span id="page-75-2"></span>FO\_TR\_FEAT\_00139 ETH

FO\_TR\_FEAT\_00141 ETH\_100\_BASE\_T

<span id="page-75-3"></span>allows diagnostic networks, facilitating faster and more flexible diagnostics as

FO\_TR\_FEAT\_00140 ETH\_10\_BASE\_T1S

and functionalities tailored for automotive networks. Diagnostics over IP

• [\[FO\\_TR\\_FEAT\\_00143\] Ethernet\\_Wake\\_on\\_data\\_line](#page-89-4)

AUTOSAR FO R24-11

FO\_TR\_FEAT\_00142 ETH\_XYZ\_BASE\_T1

<span id="page-76-0"></span>**4.4.12 [FO\_TR\_FEAT\_00238] Ethernet\_Time\_Sync**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00137\] Ethernet](#page-50-3)

<span id="page-76-1"></span>**4.4.13 [FO\_TR\_FEAT\_00239] FlexRay\_Time\_Sync**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00156\] FlexRay](#page-52-4)

<span id="page-76-2"></span>**4.4.14 [FO\_TR\_FEAT\_00226] HMI\_Update\_Approval**

*Short Name:* FO\_TR\_FEAT\_00239 *Long Name:* FlexRay\_Time\_Sync

*Short Name:* FO\_TR\_FEAT\_00226 *Long Name:* HMI\_Update\_Approval

*Obligation:* Mandatory

*Obligation:* Optional

*Applies to:* CP

*Relations:* [\[FO\\_TR\\_FEAT\\_00196\] Time\\_Synchronization](#page-39-3)

*Description:* The Ethernet Time Sync realizes the Ethernet-specific time synchronization protocol.

<span id="page-76-3"></span>**Table 4.154: Details FO\_TR\_FEAT\_00238**

*Description:* The FlexRay Time Sync realizes the FlexRay-specific time synchronization protocol.

**Table 4.155: Details FO\_TR\_FEAT\_00239**

**Table 4.156: Details FO\_TR\_FEAT\_00226**

77 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

Time-Base Manager (-> StbM).

*Description:* The HMI Update Approval involves obtaining user consent through the

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00224\] Update\\_Orchestration](#page-68-3)

*Relations:* [\[FO\\_TR\\_FEAT\\_00196\] Time\\_Synchronization](#page-39-3)

<span id="page-76-4"></span>An access to the synchronized time base by the SWCs requires the Synchronized

<span id="page-76-5"></span>Human-Machine Interface (HMI) before proceeding with a software update.

*Short Name:* FO\_TR\_FEAT\_00238 *Long Name:* Ethernet\_Time\_Sync

*Obligation:* Optional

*Applies to:* AP, CP

<span id="page-77-0"></span>**4.4.15 [FO\_TR\_FEAT\_00227] HMI\_Update\_Notification**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00224\] Update\\_Orchestration](#page-68-3)

*Description:* The HMI Update Notification provides alerts and information to the user through the

**Table 4.157: Details FO\_TR\_FEAT\_00227**

*Description:* A device controlling other devices (Targets). Further it initiates a transfer, generates

**Table 4.158: Details FO\_TR\_FEAT\_00244**

*Description:* A device being addressed by a Controller device. Formerly known as "Slave".

<span id="page-77-6"></span>**Table 4.159: Details FO\_TR\_FEAT\_00245**

*Description:* The ICMP (Internet Control Message Protocol) is used by network devices to send

78 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

communicating with another IP address. 5

error messages and operational information indicating success or failure when

<span id="page-77-5"></span>clock signals and terminates a transfer. Formerly known as "Master".

<span id="page-77-7"></span><span id="page-77-4"></span>Human-Machine Interface (HMI) about the status and details of software updates.

*Short Name:* FO\_TR\_FEAT\_00227 *Long Name:* HMI\_Update\_Notification

<span id="page-77-1"></span>**4.4.16 [FO\_TR\_FEAT\_00244] I2C\_Controller**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00242\] I2C](#page-53-4)

<span id="page-77-2"></span>**4.4.17 [FO\_TR\_FEAT\_00245] I2C\_Target**

*Short Name:* FO\_TR\_FEAT\_00245

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00242\] I2C](#page-53-4)

*Long Name:* I2C\_Target *Obligation:* Optional

<span id="page-77-3"></span>**4.4.18 [FO\_TR\_FEAT\_00172] ICMP**

*Long Name:* ICMP *Obligation:* Optional

*Short Name:* FO\_TR\_FEAT\_00172

*Short Name:* FO\_TR\_FEAT\_00244 *Long Name:* I2C\_Controller *Obligation:* Optional

*Obligation:* Mandatory

FO\_TR\_FEAT\_00159 CAN\_XL

«restriction» CAN\_XL

4

**Table 4.160: Details FO\_TR\_FEAT\_00172**

FO\_TR\_FEAT\_00169 ARP

**Figure 4.55: Feature FO\_TR\_FEAT\_00168**

*Description:* The IP\_V4 (Internet Protocol version 4) Feature is the fourth version of the Internet

**Table 4.161: Details FO\_TR\_FEAT\_00168**

79 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

• [\[FO\\_TR\\_FEAT\\_00159\] CAN\\_XL](#page-88-4)

Protocol. It is one of the core protocols of internet protokol suite, using 32-bit

«restriction» Ethernet

<span id="page-78-1"></span>FO\_TR\_FEAT\_00168 IP\_V4

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00167\] IP](#page-55-5)

FO\_TR\_FEAT\_00137 Ethernet

*Short Name:* FO\_TR\_FEAT\_00168

addresses

*Restrictions:* • [\[FO\\_TR\\_FEAT\\_00137\] Ethernet](#page-50-3)

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00167\] IP](#page-55-5) *Sub Features:* [\[FO\\_TR\\_FEAT\\_00169\] ARP](#page-86-6)

*Long Name:* IP\_V4 *Obligation:* Optional

<span id="page-78-0"></span>**4.4.19 [FO\_TR\_FEAT\_00168] IP\_V4**

FO\_TR\_FEAT\_00159 CAN\_XL

«restriction» CAN\_XL

Protocol, designed to address the limitations of IPv4, such as address exhaustion,

security of data communications over an IP network through cryptographic security

<span id="page-79-0"></span>**4.4.20 [FO\_TR\_FEAT\_00170] IP\_V6**

FO\_TR\_FEAT\_00137 Ethernet

*Short Name:* FO\_TR\_FEAT\_00170

*Restrictions:* • [\[FO\\_TR\\_FEAT\\_00137\] Ethernet](#page-50-3)

services.

*Restrictions:* • [\[FO\\_TR\\_FEAT\\_00168\] IP\\_V4](#page-78-1)

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00167\] IP](#page-55-5)

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00167\] IP](#page-55-5) *Sub Features:* [\[FO\\_TR\\_FEAT\\_00171\] NDP](#page-90-4)

<span id="page-79-1"></span>**4.4.21 [FO\_TR\_FEAT\_00176] IPSec**

*Long Name:* IPSec *Obligation:* Optional

*Short Name:* FO\_TR\_FEAT\_00176

*Long Name:* IP\_V6 *Obligation:* Optional FO\_TR\_FEAT\_00171 NDP

**Figure 4.56: Feature FO\_TR\_FEAT\_00170**

*Description:* The IP\_V6 (Internet Protocol version 6) is the most recent version of the Internet

• [\[FO\\_TR\\_FEAT\\_00159\] CAN\\_XL](#page-88-4)

<span id="page-79-2"></span>**Table 4.162: Details FO\_TR\_FEAT\_00170**

*Description:* The IPSec (Internet Protocol Security) is a suite of protocols designed to ensure the

**Table 4.163: Details FO\_TR\_FEAT\_00176**

80 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

• [\[FO\\_TR\\_FEAT\\_00170\] IP\\_V6](#page-79-3)

using 128-bit addresses.

«restriction» Ethernet

<span id="page-79-3"></span>FO\_TR\_FEAT\_00170 IP\_V6

<span id="page-80-0"></span>**4.4.22 [FO\_TR\_FEAT\_00138] ITS\_G5**

*Long Name:* ITS\_G5 *Obligation:* Multiple

*Applies to:* CP, AP

*Short Name:* FO\_TR\_FEAT\_00138

802.11p.

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00137\] Ethernet](#page-50-3)

<span id="page-80-1"></span>**4.4.23 [FO\_TR\_FEAT\_00152] LIN\_Master**

*Short Name:* FO\_TR\_FEAT\_00152

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00151\] LIN](#page-57-3)

*Long Name:* LIN\_Master *Obligation:* Optional

*Description:* This Feature represents Wake-Up and Sleep Funcktionality of Ethernet technology to

**Table 4.164: Details FO\_TR\_FEAT\_00138**

FO\_TR\_FEAT\_00153 LIN\_TP\_Master

**Figure 4.57: Feature FO\_TR\_FEAT\_00152**

*Description:* The LIN master is the primary controller in a LIN network. It initiates communication,

**Table 4.165: Details FO\_TR\_FEAT\_00152**

81 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

synchronization.

*Sub Features:* [\[FO\\_TR\\_FEAT\\_00153\] LIN\\_TP\\_Master](#page-90-5)

schedules the data frame transmissions, and ensures the network's overall

<span id="page-80-3"></span>FO\_TR\_FEAT\_00152 LIN\_Master

<span id="page-80-2"></span>manage the power consumption of automotive networks dynamically according IEEE

<span id="page-81-0"></span>**4.4.24 [FO\_TR\_FEAT\_00154] LIN\_Slave**

*Short Name:* FO\_TR\_FEAT\_00154

<span id="page-81-1"></span>**4.4.25 [FO\_TR\_FEAT\_00145] MACsec**

*Short Name:* FO\_TR\_FEAT\_00145

*Long Name:* MACsec *Obligation:* Optional

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00151\] LIN](#page-57-3)

*Sub Features:* [\[FO\\_TR\\_FEAT\\_00155\] LIN\\_TP\\_Slave](#page-90-6)

*Restrictions:* [\[FO\\_TR\\_FEAT\\_00219\] Key\\_Management](#page-27-5) *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00137\] Ethernet](#page-50-3)

*Long Name:* LIN\_Slave *Obligation:* Optional

FO\_TR\_FEAT\_00155 LIN\_TP\_Slave

**Figure 4.58: Feature FO\_TR\_FEAT\_00154**

*Description:* The LIN slave is a secondary device on the LIN network that respond to the LIN

<span id="page-81-2"></span>**Table 4.166: Details FO\_TR\_FEAT\_00154**

*Description:* The MACsec (Media Access Control Security) is a security protocol that provides data

**Table 4.167: Details FO\_TR\_FEAT\_00145**

82 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

confidentiality, integrity, and origin authenticity for Ethernet frames.

master's requests.

<span id="page-81-3"></span>FO\_TR\_FEAT\_00154 LIN\_Slave

FO\_TR\_FEAT\_00207 Security

<span id="page-82-2"></span>«relation» Security

into distinct groups, ensuring that software components are allocated and limited to specific resource sets. By isolating resources, the feature enhances system stability and security, preventing unintended interference or resource contention between different applications. Resource Partitioning also supports safety by containing potential misbehavior, ensuring that critical tasks have the resources they need while

<span id="page-82-0"></span>**4.4.26 [FO\_TR\_FEAT\_00251] Resource\_Partitioning**

FO\_TR\_FEAT\_00252 Storage\_Quota

**Figure 4.59: Feature FO\_TR\_FEAT\_00251**

*Description:* This feature enables the partitioning of system resources such as CPU time and RAM

maintaining overall system integrity.

*Description:* This Feautre ensures the end-to-end data delivery reliability for SOME/IP

**Table 4.169: Details FO\_TR\_FEAT\_00128**

83 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

<span id="page-82-3"></span>communication, managing message integrity and error handling.

• [\[FO\\_TR\\_FEAT\\_00207\] Security](#page-17-1)

**Table 4.168: Details FO\_TR\_FEAT\_00251**

«relation» Scheduling

FO\_TR\_FEAT\_00251 Resource\_Partitioning

FO\_TR\_FEAT\_00066 Scheduling

*Short Name:* FO\_TR\_FEAT\_00251 *Long Name:* Resource\_Partitioning

*Relations:* • [\[FO\\_TR\\_FEAT\\_00066\] Scheduling](#page-36-2)

<span id="page-82-1"></span>**4.4.27 [FO\_TR\_FEAT\_00128] SOME\_IP\_E2E**

*Relations:* [\[FO\\_TR\\_FEAT\\_00193\] E2E](#page-24-2) *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00127\] SOME\\_IP](#page-64-3)

*Short Name:* FO\_TR\_FEAT\_00128 *Long Name:* SOME\_IP\_E2E *Obligation:* Optional

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00053\] Memory\\_Protection](#page-58-5) *Sub Features:* [\[FO\\_TR\\_FEAT\\_00252\] Storage\\_Quota](#page-91-4)

*Obligation:* Optional

<span id="page-83-0"></span>**4.4.28 [FO\_TR\_FEAT\_00214] Symmetric\_Encryption**

*Description:* The Symmetric Encryption uses the same key for both encryption and decryption, especially for large amounts of data.

<span id="page-83-2"></span>**Table 4.170: Details FO\_TR\_FEAT\_00214**

FO\_TR\_FEAT\_00175 TLS

**Figure 4.60: Feature FO\_TR\_FEAT\_00174**

*Description:* The TCP (Transmission Control Protocol) is a connection-oriented protocol of data

**Table 4.171: Details FO\_TR\_FEAT\_00174**

84 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

between applications running on hosts communicating over an IP network.

<span id="page-83-3"></span>FO\_TR\_FEAT\_00174 TCP

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00213\] Encryption\\_and\\_Decryption](#page-50-2)

*Short Name:* FO\_TR\_FEAT\_00214 *Long Name:* Symmetric\_Encryption

*Obligation:* Optional

<span id="page-83-1"></span>**4.4.29 [FO\_TR\_FEAT\_00174] TCP**

*Short Name:* FO\_TR\_FEAT\_00174

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00167\] IP](#page-55-5) *Sub Features:* [\[FO\\_TR\\_FEAT\\_00175\] TLS](#page-91-3)

*Long Name:* TCP *Obligation:* Optional

<span id="page-84-0"></span>**4.4.30 [FO\_TR\_FEAT\_00146] TSN**

*Short Name:* FO\_TR\_FEAT\_00146

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00137\] Ethernet](#page-50-3) *Sub Features:* • [\[FO\\_TR\\_FEAT\\_00147\] TSN\\_Profiles](#page-92-4)

*Long Name:* TSN *Obligation:* Optional

<span id="page-84-1"></span>**4.4.31 [FO\_TR\_FEAT\_00173] UDP**

*Long Name:* UDP *Obligation:* Optional

*Short Name:* FO\_TR\_FEAT\_00173

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00167\] IP](#page-55-5)

<span id="page-84-2"></span>**4.4.32 [FO\_TR\_FEAT\_00247] UDS\_on\_CAN**

*Short Name:* FO\_TR\_FEAT\_00247 *Long Name:* UDS\_on\_CAN *Obligation:* Optional

FO\_TR\_FEAT\_00147 TSN\_Profiles

<span id="page-84-3"></span>FO\_TR\_FEAT\_00146 TSN

**Figure 4.61: Feature FO\_TR\_FEAT\_00146**

• [\[FO\\_TR\\_FEAT\\_00148\] Traffic\\_Prioritization](#page-91-5)

<span id="page-84-4"></span>• [\[FO\\_TR\\_FEAT\\_00150\] Transport\\_Protocol\\_1722\\_TP](#page-92-5)

• [\[FO\\_TR\\_FEAT\\_00149\] Ingress\\_Policing](#page-90-7)

**Table 4.172: Details FO\_TR\_FEAT\_00146**

*Description:* The UDP (User Datagram Protocol) is a connectionless protocol that provides a

lightweight way to send datagrams over an IP network.

**Table 4.173: Details FO\_TR\_FEAT\_00173**

<span id="page-84-5"></span>5

85 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

*Description:* The TSN (Time-Sensitive Networking) describes IEEE standards to support deterministic real-time communication.

FO\_TR\_FEAT\_00148 Traffic\_Prioritization

FO\_TR\_FEAT\_00149 Ingress\_Policing

AUTOSAR FO R24-11

FO\_TR\_FEAT\_00150 Transport\_Protocol\_1722\_TP

4 *Description:* The UDSonCAN protocol facilitates Diagnsotics Communication over the CAN bus,

**Table 4.174: Details FO\_TR\_FEAT\_00247**

*Description:* The UDSonFR protocol enables Unified Diagnostic Services (UDS) over the FlexRay

**Table 4.175: Details FO\_TR\_FEAT\_00248**

*Description:* The Update Orchestration Safety ensures that the software update process does not compromise the safety of the vehicle.

**Table 4.176: Details FO\_TR\_FEAT\_00225**

<span id="page-85-3"></span>5

86 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

<span id="page-85-5"></span>time-critical environments according to ISO-14229-4.

*Applies to:* CP

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00088\] UDS](#page-67-2)

<span id="page-85-0"></span>**4.4.33 [FO\_TR\_FEAT\_00248] UDS\_on\_FlexRay**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00088\] UDS](#page-67-2)

*Short Name:* FO\_TR\_FEAT\_00225 *Long Name:* Update\_Orchestration\_Safety

*Obligation:* Mandatory

<span id="page-85-2"></span>**4.4.35 [FO\_TR\_FEAT\_00099] VMCI**

*Long Name:* VMCI *Obligation:* Optional

*Short Name:* FO\_TR\_FEAT\_00099

<span id="page-85-1"></span>**4.4.34 [FO\_TR\_FEAT\_00225] Update\_Orchestration\_Safety**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00224\] Update\\_Orchestration](#page-68-3)

*Short Name:* FO\_TR\_FEAT\_00248 *Long Name:* UDS\_on\_FlexRay

*Obligation:* Optional

*Applies to:* CP

enabling advanced diagnostics, ECU reprogramming, and fault detection in automotive systems. It ensures standardized, efficient communication between

<span id="page-85-4"></span>network, supporting high-speed diagnostics, ECU reprogramming, and fault management in complex automotive systems. It ensures reliable communication in

diagnostic tools and vehicle ECUs according to ISO-14229-3.

4 *Description:* The VMCI (Vehicle Motion Control Interface) is a standardized interface for controlling

**Table 4.177: Details FO\_TR\_FEAT\_00099**

*Description:* The Wired Connectivity desribes the physical connections to transfer software

**Table 4.178: Details FO\_TR\_FEAT\_00228**

*Description:* The ARP (Address Resolution Protocol) is a protocol used to map IP addresses to the

<span id="page-86-5"></span>**Table 4.179: Details FO\_TR\_FEAT\_00169**

*Description:* This Feature is the classical version of CAN, providing robust error detection, standard and extended frames, and efficient arbitration. 5

87 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

<span id="page-86-6"></span>physical MAC addresses.

steering.

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00098\] ADAS](#page-44-4)

<span id="page-86-0"></span>**4.4.36 [FO\_TR\_FEAT\_00228] Wired\_Connectivity**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00224\] Update\\_Orchestration](#page-68-3)

*Short Name:* FO\_TR\_FEAT\_00228 *Long Name:* Wired\_Connectivity

*Obligation:* Multiple

<span id="page-86-2"></span>**4.5.1 [FO\_TR\_FEAT\_00169] ARP**

*Long Name:* ARP *Obligation:* Optional

*Short Name:* FO\_TR\_FEAT\_00169

<span id="page-86-3"></span>**4.5.2 [FO\_TR\_FEAT\_00161] CAN\_2\_0**

*Short Name:* FO\_TR\_FEAT\_00161

*Long Name:* CAN\_2\_0 *Obligation:* Mandatory

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00168\] IP\\_V4](#page-78-1)

<span id="page-86-1"></span>**4.5 Level 5**

*Applies to:* CP

and coordinating vehicle motion including managing acceleration, braking, and

<span id="page-86-4"></span>updates to the vehicle. (e.g. USB, Ethernet, or dedicated diagnostic ports)

<span id="page-87-3"></span>4

**Table 4.180: Details FO\_TR\_FEAT\_00161**

*Description:* The CAN FD is an extension of CAN protocol that enhances data transfer efficiency by

<span id="page-87-4"></span>**Table 4.181: Details FO\_TR\_FEAT\_00160**

*Description:* The CAN NM - Network Management coordinates transitions between the wake up

**Table 4.182: Details FO\_TR\_FEAT\_00164**

*Description:* The CAN Time Sync realizes the CAN-specific time synchronization protocol. An

**Table 4.183: Details FO\_TR\_FEAT\_00166**

88 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

Time-Base Manager (-> StbM).

*Relations:* [\[FO\\_TR\\_FEAT\\_00196\] Time\\_Synchronization](#page-39-3)

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00163\] CAN\\_Protocols](#page-73-2)

<span id="page-87-5"></span>access to the synchronized time base by the SWCs requires the Synchronized

and sleep state of the network.

allowing flexible data rates and larger data payloads within the same frame.

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00158\] CAN\\_Physical\\_Layer](#page-72-4)

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00158\] CAN\\_Physical\\_Layer](#page-72-4)

*Relations:* [\[FO\\_TR\\_FEAT\\_00179\] Network\\_Management](#page-31-3) *Parent Feature:* [\[FO\\_TR\\_FEAT\\_00163\] CAN\\_Protocols](#page-73-2)

<span id="page-87-0"></span>**4.5.3 [FO\_TR\_FEAT\_00160] CAN\_FD**

*Short Name:* FO\_TR\_FEAT\_00160

<span id="page-87-1"></span>**4.5.4 [FO\_TR\_FEAT\_00164] CAN\_NM**

*Short Name:* FO\_TR\_FEAT\_00164

<span id="page-87-2"></span>**4.5.5 [FO\_TR\_FEAT\_00166] CAN\_Time\_Sync**

*Short Name:* FO\_TR\_FEAT\_00166 *Long Name:* CAN\_Time\_Sync

*Obligation:* Optional

*Applies to:* CP

*Long Name:* CAN\_NM *Obligation:* Optional

*Long Name:* CAN\_FD *Obligation:* Mandatory

<span id="page-88-0"></span>**4.5.6 [FO\_TR\_FEAT\_00165] CAN\_TP**

<span id="page-88-1"></span>**4.5.7 [FO\_TR\_FEAT\_00159] CAN\_XL**

*Long Name:* CAN\_XL *Obligation:* Optional

*Short Name:* FO\_TR\_FEAT\_00159

*Relations:* [\[FO\\_TR\\_FEAT\\_00137\] Ethernet](#page-50-3)

<span id="page-88-2"></span>**4.5.8 [FO\_TR\_FEAT\_00141] ETH\_100\_BASE\_T**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00139\] ETH](#page-75-2)

<span id="page-88-3"></span>**4.5.9 [FO\_TR\_FEAT\_00140] ETH\_10\_BASE\_T1S**

*Short Name:* FO\_TR\_FEAT\_00140 *Long Name:* ETH\_10\_BASE\_T1S

*Obligation:* Multiple

*Short Name:* FO\_TR\_FEAT\_00141 *Long Name:* ETH\_100\_BASE\_T

*Obligation:* Multiple

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00158\] CAN\\_Physical\\_Layer](#page-72-4)

*Long Name:* CAN\_TP *Obligation:* Optional

*Short Name:* FO\_TR\_FEAT\_00165

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00163\] CAN\\_Protocols](#page-73-2)

*Description:* The CAN TP - Transport Protocol is responsible for segmenting the data in the Tx

<span id="page-88-4"></span>**Table 4.184: Details FO\_TR\_FEAT\_00165**

*Description:* The CAN XL enhances the CAN protocol by supporting longer data frames and higher data rates while maintaining backward compatibility

<span id="page-88-7"></span>**Table 4.185: Details FO\_TR\_FEAT\_00159**

*Description:* The ETH\_100\_BASE\_T (100BASE-T) is a high-speed Ethernet network connection providing 100 Mbps over twisted pair cables.

**Table 4.186: Details FO\_TR\_FEAT\_00141**

*Description:* ETH\_10\_BASE\_T1S (10BASE-T1S) is a standardized Ethernet physical layer

<span id="page-88-6"></span>5

89 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

specification for automotive networks providing a 10 Mbps Ethernet connection.

<span id="page-88-5"></span>direction, collecting data in the Rx direction and monitoring the data stream.

<span id="page-89-5"></span>4

**Table 4.187: Details FO\_TR\_FEAT\_00140**

*Description:* The ETH Switch (Ethernet Switch) describes the connection to multiple Ethernet

**Table 4.188: Details FO\_TR\_FEAT\_00144**

*Description:* The ETH\_XYZ\_BASE\_T1 (Placeholder for various higher-speed Ethernet standards,

**Table 4.189: Details FO\_TR\_FEAT\_00142**

*Description:* This Feature allows the Ethernet network to wake up from a low-power state when

**Table 4.190: Details FO\_TR\_FEAT\_00143**

90 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

data is detected on the line.

<span id="page-89-4"></span>single twisted pair cable.

<span id="page-89-2"></span>**4.5.12 [FO\_TR\_FEAT\_00143] Ethernet\_Wake\_on\_data\_line**

such as 1000BASE-T1, 2.5GBASE-T1, etc.) higher-speed Ethernet standards designed for automotive use, offering speeds from 1 Gbps to multiple Gbps over a

<span id="page-89-3"></span>devices within a vehicle, managing data traffic efficiently.

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00139\] ETH](#page-75-2)

<span id="page-89-0"></span>**4.5.10 [FO\_TR\_FEAT\_00144] ETH\_Switch**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00139\] ETH](#page-75-2)

<span id="page-89-1"></span>**4.5.11 [FO\_TR\_FEAT\_00142] ETH\_XYZ\_BASE\_T1**

*Short Name:* FO\_TR\_FEAT\_00144

*Short Name:* FO\_TR\_FEAT\_00142 *Long Name:* ETH\_XYZ\_BASE\_T1

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00139\] ETH](#page-75-2)

*Short Name:* FO\_TR\_FEAT\_00143 *Long Name:* Ethernet\_Wake\_on\_data\_line

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00139\] ETH](#page-75-2)

*Obligation:* Optional

*Obligation:* Multiple

*Long Name:* ETH\_Switch *Obligation:* Optional

<span id="page-90-0"></span>**4.5.13 [FO\_TR\_FEAT\_00149] Ingress\_Policing**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00146\] TSN](#page-84-3)

<span id="page-90-1"></span>**4.5.14 [FO\_TR\_FEAT\_00153] LIN\_TP\_Master**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00152\] LIN\\_Master](#page-80-3)

<span id="page-90-2"></span>**4.5.15 [FO\_TR\_FEAT\_00155] LIN\_TP\_Slave**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00154\] LIN\\_Slave](#page-81-3)

*Short Name:* FO\_TR\_FEAT\_00155 *Long Name:* LIN\_TP\_Slave *Obligation:* Optional

<span id="page-90-3"></span>**4.5.16 [FO\_TR\_FEAT\_00171] NDP**

*Long Name:* NDP *Obligation:* Optional

*Short Name:* FO\_TR\_FEAT\_00171

*Short Name:* FO\_TR\_FEAT\_00153 *Long Name:* LIN\_TP\_Master *Obligation:* Optional

*Description:* This Feature monitors and regulates the flow of incoming network traffic to fullfill

*Description:* This TP (Transport Protocol)-Feature is an extension of the LIN master to handle larger data packets across multiple LIN frames.

<span id="page-90-6"></span>**Table 4.192: Details FO\_TR\_FEAT\_00153**

*Description:* This TP (Transport Protocol)-Feature is an extension of the LIN slave to handle larger data packets across multiple LIN frames.

<span id="page-90-4"></span>**Table 4.193: Details FO\_TR\_FEAT\_00155**

*Description:* The NDP (Neighbor Discovery Protocol) is a protocol used in IPv6 to discover other

5

91 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

devices on the network.

**Table 4.191: Details FO\_TR\_FEAT\_00149**

<span id="page-90-7"></span><span id="page-90-5"></span>compliance requirements.

*Short Name:* FO\_TR\_FEAT\_00149 *Long Name:* Ingress\_Policing *Obligation:* Optional

<span id="page-91-4"></span>4

**Table 4.194: Details FO\_TR\_FEAT\_00171**

*Description:* This Features ensures that software uses storage initially allocated for it.

<span id="page-91-3"></span>**Table 4.195: Details FO\_TR\_FEAT\_00252**

*Description:* The TLS (Transport Layer Security) is a protocol that provides privacy and data

<span id="page-91-5"></span>integrity between two communicating applications.

**Table 4.196: Details FO\_TR\_FEAT\_00175**

*Description:* This Feature describes the assignment of different levels of priority to various types of

**Table 4.197: Details FO\_TR\_FEAT\_00148**

92 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

network traffic to ensure that critical data gets transmitted with higher prioritiy.

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00251\] Resource\\_Partitioning](#page-82-2)

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00170\] IP\\_V6](#page-79-3)

<span id="page-91-0"></span>**4.5.17 [FO\_TR\_FEAT\_00252] Storage\_Quota**

*Short Name:* FO\_TR\_FEAT\_00252 *Long Name:* Storage\_Quota *Obligation:* Optional

*Applies to:* AP

<span id="page-91-1"></span>**4.5.18 [FO\_TR\_FEAT\_00175] TLS**

*Long Name:* TLS *Obligation:* Optional

*Short Name:* FO\_TR\_FEAT\_00175

*Short Name:* FO\_TR\_FEAT\_00148 *Long Name:* Traffic\_Prioritization

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00146\] TSN](#page-84-3)

*Obligation:* Optional

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00174\] TCP](#page-83-3)

<span id="page-91-2"></span>**4.5.19 [FO\_TR\_FEAT\_00148] Traffic\_Prioritization**

<span id="page-92-0"></span>**4.5.20 [FO\_TR\_FEAT\_00150] Transport\_Protocol\_1722\_TP**

<span id="page-92-3"></span>over Ethernet.

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00158\] CAN\\_Physical\\_Layer](#page-72-4)

*Description:* This Feature represents the requirements of the IEEE 1722 TP (Transport Protocol)

**Table 4.198: Details FO\_TR\_FEAT\_00150**

*Description:* This Feature provides tools and protocols to ensure deterministic data transmission

**Table 4.199: Details FO\_TR\_FEAT\_00147**

*Description:* The Time Triggered CAN is an extension of the CAN protocol that adds time-triggered

**Table 4.200: Details FO\_TR\_FEAT\_00162**

93 of 93 Document ID 1104: AUTOSAR\_FO\_TR\_Features

communication capabilities for applications. (Old Technology)

<span id="page-92-4"></span>delivery of audio and video streams.

<span id="page-92-5"></span>for Audio/Video Bridging (AVB) over Ethernet to ensure timely and synchronized

*Short Name:* FO\_TR\_FEAT\_00150 *Long Name:* Transport\_Protocol\_1722\_TP

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00146\] TSN](#page-84-3)

<span id="page-92-1"></span>**4.5.21 [FO\_TR\_FEAT\_00147] TSN\_Profiles**

*Parent Feature:* [\[FO\\_TR\\_FEAT\\_00146\] TSN](#page-84-3)

*Short Name:* FO\_TR\_FEAT\_00147 *Long Name:* TSN\_Profiles *Obligation:* Optional

<span id="page-92-2"></span>**4.5.22 [FO\_TR\_FEAT\_00162] TT\_CAN**

*Short Name:* FO\_TR\_FEAT\_00162

*Long Name:* TT\_CAN *Obligation:* Optional

*Obligation:* Optional