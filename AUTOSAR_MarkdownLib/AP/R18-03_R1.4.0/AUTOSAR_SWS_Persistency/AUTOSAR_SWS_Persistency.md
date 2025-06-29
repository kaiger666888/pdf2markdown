• Installation/update of persistent data

• Introduction of AUTOSAR model

• Rework of FileProxy/Stream API

Document ID 858: AUTOSAR\_SWS\_Persistency

• Data types supported by KeyValueStorage API

• Security added • Redundancy added

• Initial release

**Document Title** Specification of Persistency

**Document Change History**

— AUTOSAR CONFIDENTIAL —

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 858

**Document Status** Final

**Part of Standard Release** 18-03

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

1 of 52

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 52

writing from the publisher.

**Table of Contents**

3 of 52

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-5-1) 6

[3 Related documentation](#page-5-2) 6

[4 Constraints and assumptions](#page-6-0) 7

[5 Requirements Tracing](#page-6-3) 7

[6 Functional specification](#page-10-0) 11

[7 API specification](#page-18-0) 19

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[7.1 Type definitions](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.1 KeyValueStorage::Status](#page-18-2) . . . . . . . . . . . . . . . . . . . . 19 [7.1.2 BasicOperations::SeekDirection](#page-18-3) . . . . . . . . . . . . . . . . 19 [7.1.3 BasicOperations::OpenMode](#page-18-4) . . . . . . . . . . . . . . . . . . 19 [7.1.4 int\\_type](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.1.5 pos\\_type](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.1.6 off\\_type](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2 Class definitions](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.1 KeyValueStorage class](#page-20-1) . . . . . . . . . . . . . . . . . . . . . 21 [7.2.1.1 KeyValueStorage::KeyValueStorage](#page-20-2) . . . . . . . . . 21 [7.2.1.2 KeyValueStorage::~KeyValueStorage](#page-20-3) . . . . . . . . . 21 [7.2.1.3 KeyValueStorage::GetAllKeys](#page-21-0) . . . . . . . . . . . . . 22 [7.2.1.4 KeyValueStorage::HasKey](#page-21-1) . . . . . . . . . . . . . . . 22 [7.2.1.5 KeyValueStorage::GetValue](#page-21-2) . . . . . . . . . . . . . . 22 [7.2.1.6 KeyValueStorage::SetValue](#page-21-3) . . . . . . . . . . . . . . 22 [7.2.1.7 KeyValueStorage::RemoveKey](#page-22-0) . . . . . . . . . . . . 23

[6.1 General description](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [6.1.1 Architectural concepts](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . 12 [6.1.2 Design decisions](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [6.2 Security concepts](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [6.3 Redundancy concepts](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [6.4 Persistent data in Update and Configuration Management](#page-12-1) . . . . . . . 13 [6.4.1 Installation of Key-Value-Databases](#page-13-0) . . . . . . . . . . . . . . 14 [6.4.2 Installation of File-Proxies](#page-14-0) . . . . . . . . . . . . . . . . . . . . 15 [6.4.3 Update of Key-Value-Databases](#page-15-0) . . . . . . . . . . . . . . . . 16 [6.4.4 Update of File-Proxies](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . 17 [6.4.5 Uninstallation of Key-Value-Databases](#page-17-0) . . . . . . . . . . . . 18 [6.4.6 Uninstallation of File-Proxies](#page-17-1) . . . . . . . . . . . . . . . . . . 18 [6.5 Supported data types in KeyValueStorage](#page-17-2) . . . . . . . . . . . . . . . . 18

[3.1 Input documents & related standards and norms](#page-5-3) . . . . . . . . . . . . 6

[4.1 Limitations](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Constraints on Configuration](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . 7

[7.2.1.8 KeyValueStorage::RemoveAllKeys](#page-22-1) . . . . . . . . . . 23 [7.2.1.9 KeyValueStorage::SyncToStorage](#page-22-2) . . . . . . . . . . 23 [7.2.2 FileProxy](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.2.2.1 FileProxyAccessorFactory class](#page-24-1) . . . . . . . . . . . . 25

[7.2.2.2 BasicOperations class](#page-27-0) . . . . . . . . . . . . . . . . . 28

[7.2.2.3 ReadAccessor class](#page-31-0) . . . . . . . . . . . . . . . . . . 32

[7.2.2.4 ReadWriteAccessor class](#page-33-0) . . . . . . . . . . . . . . . 34 [7.2.2.5 WriteAccessor class](#page-33-1) . . . . . . . . . . . . . . . . . . 34

[7.2.3 Exceptions](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.2.3.1 LogicErrorException class](#page-36-1) . . . . . . . . . . . . . . . 37

— AUTOSAR CONFIDENTIAL —

4 of 52

[7.2.3.2 StorageLocationNotFoundException class](#page-37-1) . . . . . . 38 [7.2.3.2.1 StorageLocationNotFoundException Con-](#page-37-2)

[7.2.2.3.1 ReadAccessor::peek](#page-31-1) . . . . . . . . . . . . . . 32 [7.2.2.3.2 ReadAccessor::get](#page-31-2) . . . . . . . . . . . . . . . 32 [7.2.2.3.3 ReadAccessor::read](#page-31-3) . . . . . . . . . . . . . . . 32 [7.2.2.3.4 ReadAccessor::getline](#page-32-0) . . . . . . . . . . . . . 33 [7.2.2.3.5 ReadAccessor::operator»](#page-32-1) . . . . . . . . . . . . 33 [7.2.2.3.6 getline](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . 33

[7.2.2.5.1 WriteAccessor::fsync](#page-33-2) . . . . . . . . . . . . . . 34 [7.2.2.5.2 WriteAccessor::write](#page-33-3) . . . . . . . . . . . . . . 34 [7.2.2.5.3 WriteAccessor::flush](#page-34-0) . . . . . . . . . . . . . . 35 [7.2.2.5.4 WriteAccessor::operator«](#page-34-1) . . . . . . . . . . . . 35 [7.2.2.5.5 endl](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.2.2.5.6 flush](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . 36

[7.2.3.1.1 LogicErrorException Constructor](#page-36-2) . . . . . . . . 37 [7.2.3.1.2 LogicErrorException::what](#page-37-0) . . . . . . . . . . . 38

[7.2.3.2.2 StorageLocationNotFoundException::what](#page-37-3) . . 38

[structor](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . 38

Document ID 858: AUTOSAR\_SWS\_Persistency

[7.2.2.1.1 FileProxyAccessorFactory::GetAllKeys](#page-24-2) . . . . 25 [7.2.2.1.2 FileProxyAccessorFactory::DeleteKey](#page-24-3) . . . . . 25 [7.2.2.1.3 FileProxyAccessorFactory::HasKey](#page-24-4) . . . . . . 25 [7.2.2.1.4 FileProxyAccessorFactory::CreateRWAccess](#page-25-0) . 26 [7.2.2.1.5 FileProxyAccessorFactory::CreateReadAccess](#page-25-1) 26 [7.2.2.1.6 FileProxyAccessorFactory::CreateWriteAccess](#page-26-0) 27 [7.2.2.1.7 CreateFileAccessorFactory](#page-26-1) . . . . . . . . . . . 27

[7.2.2.2.1 BasicOperations::tell](#page-27-1) . . . . . . . . . . . . . . 28 [7.2.2.2.2 BasicOperations::seek](#page-27-2) . . . . . . . . . . . . . 28 [7.2.2.2.3 BasicOperations::good](#page-28-0) . . . . . . . . . . . . . 29 [7.2.2.2.4 BasicOperations::eof](#page-28-1) . . . . . . . . . . . . . . 29 [7.2.2.2.5 BasicOperations::fail](#page-28-2) . . . . . . . . . . . . . . 29 [7.2.2.2.6 BasicOperations::bad](#page-29-0) . . . . . . . . . . . . . . 30 [7.2.2.2.7 BasicOperations::operator!](#page-29-1) . . . . . . . . . . . 30 [7.2.2.2.8 BasicOperations::operator bool](#page-29-2) . . . . . . . . . 30 [7.2.2.2.9 BasicOperations::clear](#page-29-3) . . . . . . . . . . . . . 30 [7.2.2.2.10 operator| for BasicOperations::OpenMode](#page-30-0) . . 31 [7.2.2.2.11 operator& for BasicOperations::OpenMode](#page-30-1) . . 31

[7.2.3.3 PhysicalStorageErrorException class](#page-38-0) . . . . . . . . . 39

[A Not applicable requirements](#page-38-3) 39

[B Mentioned Class Tables](#page-39-0) 40

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

5 of 52

[7.2.3.3.1 PhysicalStorageErrorException Constructor](#page-38-1) . 39 [7.2.3.3.2 PhysicalStorageErrorException::what](#page-38-2) . . . . . 39

<span id="page-5-0"></span>**1 Introduction and functional overview**

<span id="page-5-1"></span>**2 Acronyms and Abbreviations**

included in the [\[1,](#page-5-4) AUTOSAR glossary].

<span id="page-5-2"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-5-5"></span>[2] Requirements on Persistency AUTOSAR\_RS\_Persistency

AUTOSAR\_RS\_General

<span id="page-5-9"></span>[6] Specification of Manifest

within the Adaptive Platform.

cycles.

cation.

<span id="page-5-4"></span>[1] Glossary

6 of 52

This document is the software specification of the Persistency functional cluster

Persistency offers mechanisms to Adaptive Applications to store information in the non-volatile memory of a machine. The data is available over boot and ignition

The Persistency functional cluster will typically be implemented as a library that runs within an Adaptive Application, with the rights of that Adaptive Appli-

There are no acronyms and abbreviations relevant within this document that are not

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-5-3"></span>**3.1 Input documents & related standards and norms**

<span id="page-5-6"></span>[3] General Requirements specific to Adaptive Platform

AUTOSAR\_RS\_UpdateAndConfigManagement

AUTOSAR\_TPS\_ManifestSpecification

AUTOSAR\_SWS\_AdaptivePlatformTypes

<span id="page-5-7"></span>[4] Requirements on Update and Configuration Management

<span id="page-5-8"></span>[5] Specification of Update and Configuration Management AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-5-10"></span>[7] Specification of Platform Types for Adaptive Platform

[\[SWS\\_PER\\_UNUSED\]](#page-38-4)

[\[SWS\\_PER\\_UNUSED\]](#page-38-4)

[\[SWS\\_PER\\_00147\]](#page-19-3) [\[SWS\\_PER\\_00172\]](#page-36-3)

[\[SWS\\_PER\\_00147\]](#page-19-3)

[\[SWS\\_PER\\_00133\]](#page-37-5) [\[SWS\\_PER\\_00134\]](#page-38-5) [\[SWS\\_PER\\_00172\]](#page-36-3) [\[SWS\\_PER\\_00173\]](#page-36-4) [\[SWS\\_PER\\_00174\]](#page-37-6) [\[SWS\\_PER\\_00175\]](#page-38-6)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-6-0"></span>**4 Constraints and assumptions**

• The interpretation of deployment related information in the AUTOSAR model is not yet covered in detail in this specification. Remarks are added to the relevant

<span id="page-6-4"></span>**[SWS\_PER\_00200]** d The Persistency cluster shall reject any configuration in which multiple [PersistencyPortPrototypeToKeyValueDatabaseMapping](#page-48-0)s map to

<span id="page-6-5"></span>**[SWS\_PER\_00201]** d The Persistency cluster shall reject any configuration in which multiple [PersistencyPortPrototypeToFileArrayMapping](#page-47-0)s map to the same

The following table references the features specified in [\[2\]](#page-5-5), [\[3\]](#page-5-6), [\[4\]](#page-5-7) and links to the

<span id="page-6-12"></span><span id="page-6-8"></span><span id="page-6-7"></span>**[RS\_AP\_00114]** C++ binding shall be compatible with C++11. [\[SWS\\_PER\\_UNUSED\]](#page-38-4) **[RS\_AP\_00115]** Standardized scope/namespace definition [\[SWS\\_PER\\_00002\]](#page-20-4) **[RS\_AP\_00116]** Header file name [\[SWS\\_PER\\_00146\]](#page-18-5)

<span id="page-6-6"></span>**[RS\_AP\_00117]** Class and structure names [\[SWS\\_PER\\_00146\]](#page-18-5)

<span id="page-6-9"></span>**[RS\_AP\_00118]** Exceptions [\[SWS\\_PER\\_00132\]](#page-37-4)

<span id="page-6-16"></span><span id="page-6-15"></span><span id="page-6-14"></span><span id="page-6-13"></span>**[RS\_AP\_00119]** Return values / application errors [\[SWS\\_PER\\_UNUSED\]](#page-38-4) **[RS\_AP\_00120]** Method and Function names [\[SWS\\_PER\\_UNUSED\]](#page-38-4) **[RS\_AP\_00121]** Parameter names [\[SWS\\_PER\\_UNUSED\]](#page-38-4) **[RS\_AP\_00122]** Type names [\[SWS\\_PER\\_UNUSED\]](#page-38-4)

— AUTOSAR CONFIDENTIAL —

**Feature Description Satisfied by**

source code portability for AUTOSAR Adaptive

<span id="page-6-10"></span>**[RS\_AP\_00111]** The AUTOSAR Adaptive platform shall support

<span id="page-6-11"></span>**[RS\_AP\_00113]** API specification shall comply with selected coding

applications.

guidelines.

the same [PersistencyKeyValueDatabase](#page-46-0). c*[\(RS\\_PER\\_00010\)](#page-9-0)*

<span id="page-6-1"></span>**4.1 Limitations**

chapters (e.g. [6.1.1\)](#page-11-0).

<span id="page-6-2"></span>**4.2 Constraints on Configuration**

[PersistencyFileArray](#page-44-0). c*[\(RS\\_PER\\_00010\)](#page-9-0)*

<span id="page-6-3"></span>**5 Requirements Tracing**

fulfillments of these.

7 of 52

> [\[SWS\\_PER\\_00106\]](#page-28-3) [\[SWS\\_PER\\_00107\]](#page-28-4) [\[SWS\\_PER\\_00108\]](#page-28-5) [\[SWS\\_PER\\_00110\]](#page-24-5) [\[SWS\\_PER\\_00111\]](#page-24-6) [\[SWS\\_PER\\_00112\]](#page-24-7) [\[SWS\\_PER\\_00113\]](#page-25-2) [\[SWS\\_PER\\_00114\]](#page-25-3) [\[SWS\\_PER\\_00115\]](#page-26-2) [\[SWS\\_PER\\_00116\]](#page-26-3) [\[SWS\\_PER\\_00119\]](#page-32-3) [\[SWS\\_PER\\_00122\]](#page-33-4) [\[SWS\\_PER\\_00124\]](#page-34-2) [\[SWS\\_PER\\_00125\]](#page-34-3) [\[SWS\\_PER\\_00126\]](#page-34-4) [\[SWS\\_PER\\_00127\]](#page-35-2) [\[SWS\\_PER\\_00128\]](#page-35-3) [\[SWS\\_PER\\_00140\]](#page-29-4) [\[SWS\\_PER\\_00141\]](#page-30-2) [\[SWS\\_PER\\_00142\]](#page-29-5) [\[SWS\\_PER\\_00143\]](#page-29-6) [\[SWS\\_PER\\_00144\]](#page-30-3) [\[SWS\\_PER\\_00145\]](#page-30-4) [\[SWS\\_PER\\_00148\]](#page-27-3) [\[SWS\\_PER\\_00160\]](#page-32-4) [\[SWS\\_PER\\_00161\]](#page-32-5) [\[SWS\\_PER\\_00162\]](#page-27-4) [\[SWS\\_PER\\_00163\]](#page-27-5) [\[SWS\\_PER\\_00164\]](#page-27-6) [\[SWS\\_PER\\_00165\]](#page-31-4) [\[SWS\\_PER\\_00166\]](#page-33-5) [\[SWS\\_PER\\_00167\]](#page-31-5) [\[SWS\\_PER\\_00168\]](#page-31-6) [\[SWS\\_PER\\_00169\]](#page-31-7) [\[SWS\\_PER\\_00170\]](#page-33-6) [\[SWS\\_PER\\_00171\]](#page-33-7) [\[SWS\\_PER\\_00176\]](#page-24-8) [\[SWS\\_PER\\_00302\]](#page-17-3) [\[SWS\\_PER\\_00303\]](#page-17-4) [\[SWS\\_PER\\_00304\]](#page-17-5)

> [\[SWS\\_PER\\_00042\]](#page-21-4) [\[SWS\\_PER\\_00043\]](#page-21-5) [\[SWS\\_PER\\_00044\]](#page-21-6) [\[SWS\\_PER\\_00046\]](#page-21-7) [\[SWS\\_PER\\_00047\]](#page-22-3) [\[SWS\\_PER\\_00048\]](#page-22-4) [\[SWS\\_PER\\_00049\]](#page-22-5) [\[SWS\\_PER\\_00052\]](#page-20-5) [\[SWS\\_PER\\_00500\]](#page-36-5)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-7-3"></span><span id="page-7-2"></span>**[RS\_AP\_00124]** Variable names [\[SWS\\_PER\\_UNUSED\]](#page-38-4) **[RS\_AP\_00125]** Enumerator and constant names [\[SWS\\_PER\\_UNUSED\]](#page-38-4)

<span id="page-7-0"></span>**[RS\_PER\_00001]** Persistency shall support storage of persistent

<span id="page-7-1"></span>**[RS\_PER\_00002]** Persistency shall support to retrieve data that has

8 of 52

been persistently stored on a platform instance

— AUTOSAR CONFIDENTIAL —

data

> [\[SWS\\_PER\\_00004\]](#page-18-6) [\[SWS\\_PER\\_00041\]](#page-20-6) [\[SWS\\_PER\\_00050\]](#page-20-7) [\[SWS\\_PER\\_00080\]](#page-20-8) [\[SWS\\_PER\\_00129\]](#page-33-8) [\[SWS\\_PER\\_00130\]](#page-33-9) [\[SWS\\_PER\\_00131\]](#page-31-8) [\[SWS\\_PER\\_00146\]](#page-18-5) [\[SWS\\_PER\\_00147\]](#page-19-3) [\[SWS\\_PER\\_00180\]](#page-19-4) [\[SWS\\_PER\\_00181\]](#page-19-5) [\[SWS\\_PER\\_00182\]](#page-19-6)

> [\[SWS\\_PER\\_00106\]](#page-28-3) [\[SWS\\_PER\\_00107\]](#page-28-4) [\[SWS\\_PER\\_00108\]](#page-28-5) [\[SWS\\_PER\\_00110\]](#page-24-5) [\[SWS\\_PER\\_00111\]](#page-24-6) [\[SWS\\_PER\\_00112\]](#page-24-7) [\[SWS\\_PER\\_00113\]](#page-25-2) [\[SWS\\_PER\\_00114\]](#page-25-3) [\[SWS\\_PER\\_00115\]](#page-26-2) [\[SWS\\_PER\\_00116\]](#page-26-3) [\[SWS\\_PER\\_00119\]](#page-32-3) [\[SWS\\_PER\\_00122\]](#page-33-4) [\[SWS\\_PER\\_00124\]](#page-34-2) [\[SWS\\_PER\\_00125\]](#page-34-3) [\[SWS\\_PER\\_00126\]](#page-34-4) [\[SWS\\_PER\\_00127\]](#page-35-2) [\[SWS\\_PER\\_00128\]](#page-35-3) [\[SWS\\_PER\\_00140\]](#page-29-4) [\[SWS\\_PER\\_00141\]](#page-30-2) [\[SWS\\_PER\\_00142\]](#page-29-5) [\[SWS\\_PER\\_00143\]](#page-29-6) [\[SWS\\_PER\\_00144\]](#page-30-3) [\[SWS\\_PER\\_00145\]](#page-30-4) [\[SWS\\_PER\\_00148\]](#page-27-3) [\[SWS\\_PER\\_00160\]](#page-32-4) [\[SWS\\_PER\\_00161\]](#page-32-5) [\[SWS\\_PER\\_00162\]](#page-27-4) [\[SWS\\_PER\\_00163\]](#page-27-5) [\[SWS\\_PER\\_00164\]](#page-27-6) [\[SWS\\_PER\\_00165\]](#page-31-4) [\[SWS\\_PER\\_00166\]](#page-33-5) [\[SWS\\_PER\\_00167\]](#page-31-5) [\[SWS\\_PER\\_00168\]](#page-31-6) [\[SWS\\_PER\\_00169\]](#page-31-7) [\[SWS\\_PER\\_00170\]](#page-33-6) [\[SWS\\_PER\\_00171\]](#page-33-7) [\[SWS\\_PER\\_00176\]](#page-24-8)

> [\[SWS\\_PER\\_00210\]](#page-11-3) [\[SWS\\_PER\\_00211\]](#page-11-4)

> [\[SWS\\_PER\\_00220\]](#page-12-2) [\[SWS\\_PER\\_00221\]](#page-12-3)

> [\[SWS\\_PER\\_00220\]](#page-12-2) [\[SWS\\_PER\\_00222\]](#page-12-4)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-8-3"></span>**[RS\_PER\_00003]** Persistency shall support identification of data using a unique identifier

<span id="page-8-4"></span>**[RS\_PER\_00004]** Persistency shall support access to file-like

<span id="page-8-0"></span>**[RS\_PER\_00005]** Persistency shall support encryption/decryption of

corruption in persistent memory

mechanisms if persistent data was corrupted

— AUTOSAR CONFIDENTIAL —

persistent data

<span id="page-8-1"></span>**[RS\_PER\_00008]** Persistency shall support detection of data

<span id="page-8-2"></span>**[RS\_PER\_00009]** Persistency shall support data recovery

9 of 52

structures

[\[SWS\\_PER\\_00201\]](#page-6-5)

[\[SWS\\_PER\\_00250\]](#page-13-1) [\[SWS\\_PER\\_00251\]](#page-13-2) [\[SWS\\_PER\\_00252\]](#page-13-3) [\[SWS\\_PER\\_00253\]](#page-13-4) [\[SWS\\_PER\\_00254\]](#page-13-5) [\[SWS\\_PER\\_00255\]](#page-13-6) [\[SWS\\_PER\\_00256\]](#page-13-7) [\[SWS\\_PER\\_00257\]](#page-13-8) [\[SWS\\_PER\\_00258\]](#page-14-1) [\[SWS\\_PER\\_00259\]](#page-14-2) [\[SWS\\_PER\\_00260\]](#page-14-3) [\[SWS\\_PER\\_00261\]](#page-14-4) [\[SWS\\_PER\\_00262\]](#page-14-5) [\[SWS\\_PER\\_00264\]](#page-14-6) [\[SWS\\_PER\\_00265\]](#page-14-7) [\[SWS\\_PER\\_00266\]](#page-14-8) [\[SWS\\_PER\\_00267\]](#page-14-9) [\[SWS\\_PER\\_00268\]](#page-15-1) [\[SWS\\_PER\\_00269\]](#page-15-2) [\[SWS\\_PER\\_00270\]](#page-15-3) [\[SWS\\_PER\\_00271\]](#page-15-4) [\[SWS\\_PER\\_00272\]](#page-15-5) [\[SWS\\_PER\\_00273\]](#page-15-6)

[\[SWS\\_PER\\_00250\]](#page-13-1) [\[SWS\\_PER\\_00251\]](#page-13-2) [\[SWS\\_PER\\_00274\]](#page-15-7) [\[SWS\\_PER\\_00275\]](#page-15-8) [\[SWS\\_PER\\_00276\]](#page-15-9) [\[SWS\\_PER\\_00277\]](#page-16-1) [\[SWS\\_PER\\_00278\]](#page-16-2) [\[SWS\\_PER\\_00279\]](#page-16-3) [\[SWS\\_PER\\_00280\]](#page-16-4) [\[SWS\\_PER\\_00281\]](#page-16-5) [\[SWS\\_PER\\_00282\]](#page-16-6) [\[SWS\\_PER\\_00283\]](#page-16-7) [\[SWS\\_PER\\_00284\]](#page-16-8) [\[SWS\\_PER\\_00285\]](#page-17-6)

[\[SWS\\_PER\\_00250\]](#page-13-1) [\[SWS\\_PER\\_00300\]](#page-17-7) [\[SWS\\_PER\\_00301\]](#page-17-8)

[\[SWS\\_PER\\_UNUSED\]](#page-38-4)

[\[SWS\\_PER\\_UNUSED\]](#page-38-4)

[\[SWS\\_PER\\_UNUSED\]](#page-38-4)

[\[SWS\\_PER\\_UNUSED\]](#page-38-4)

[\[SWS\\_PER\\_UNUSED\]](#page-38-4)

[\[SWS\\_PER\\_UNUSED\]](#page-38-4)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-9-0"></span>**[RS\_PER\_00010]** The layout of persistent data shall be configurable [\[SWS\\_PER\\_00200\]](#page-6-4)

<span id="page-9-1"></span>**[RS\_UCM\_00001]** UCM shall support installing new software on Adaptive Platform

<span id="page-9-2"></span>**[RS\_UCM\_00002]** UCM shall support reporting version information for an Adaptive Platform

<span id="page-9-3"></span>**[RS\_UCM\_00003]** UCM shall support updating installed software on

<span id="page-9-5"></span>**[RS\_UCM\_00005]** UCM shall make sure that persistent data owned by uninstalled software is deleted

<span id="page-9-6"></span>**[RS\_UCM\_00006]** UCM shall check Software Package authentication

<span id="page-9-7"></span>**[RS\_UCM\_00007]** UCM shall check that software dependencies are

<span id="page-9-8"></span>**[RS\_UCM\_00008]** UCM shall support a recovery mechanism in case of failed update process

<span id="page-9-9"></span>**[RS\_UCM\_00010]** UCM shall support reporting of Software Packages downloaded for Adaptive Platform

during processing using signature verification

— AUTOSAR CONFIDENTIAL —

Adaptive Platform

fulfilled

10 of 52

<span id="page-9-4"></span>**[RS\_UCM\_00004]** UCM shall support uninstalling software on Adaptive Platform

[\[SWS\\_PER\\_UNUSED\]](#page-38-4)

[\[SWS\\_PER\\_UNUSED\]](#page-38-4)

[\[SWS\\_PER\\_UNUSED\]](#page-38-4)

[\[SWS\\_PER\\_UNUSED\]](#page-38-4)

[\[SWS\\_PER\\_UNUSED\]](#page-38-4)

[\[SWS\\_PER\\_UNUSED\]](#page-38-4)

[\[SWS\\_PER\\_UNUSED\]](#page-38-4)

[\[SWS\\_PER\\_UNUSED\]](#page-38-4)

[\[SWS\\_PER\\_UNUSED\]](#page-38-4)

[\[SWS\\_PER\\_UNUSED\]](#page-38-4)

[\[SWS\\_PER\\_UNUSED\]](#page-38-4)

[\[SWS\\_PER\\_UNUSED\]](#page-38-4)

[\[SWS\\_PER\\_UNUSED\]](#page-38-4)

[\[SWS\\_PER\\_UNUSED\]](#page-38-4)

[\[SWS\\_PER\\_UNUSED\]](#page-38-4)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-10-2"></span>**[RS\_UCM\_00011]** UCM shall support reporting software versions

<span id="page-10-3"></span>**[RS\_UCM\_00012]** UCM shall check the consistency of Software Package during processing

and associated data

<span id="page-10-6"></span>**[RS\_UCM\_00015]** UCM shall remove all unneeded data after

<span id="page-10-4"></span>**[RS\_UCM\_00013]** UCM shall check that it has enough resources to

<span id="page-10-5"></span>**[RS\_UCM\_00014]** UCM shall check that correct amount of data has

<span id="page-10-7"></span>**[RS\_UCM\_00016]** UCM shall check installed software is consistent

<span id="page-10-8"></span>**[RS\_UCM\_00017]** UCM shall support installing and updating the

<span id="page-10-9"></span>**[RS\_UCM\_00018]** UCM shall announce when an application has

<span id="page-10-10"></span>**[RS\_UCM\_00019]** UCM shall support simultaneous transfer from

<span id="page-10-11"></span>**[RS\_UCM\_00020]** UCM shall support cancel of an update or install

<span id="page-10-12"></span>**[RS\_UCM\_00021]** UCM shall support atomic activation of installed or

<span id="page-10-14"></span>**[RS\_UCM\_00023]** UCM shall provide an interface to read progress of

<span id="page-10-16"></span>**[RS\_UCM\_00025]** UCM shall support efficient streaming of Software

<span id="page-10-15"></span>**[RS\_UCM\_00024]** UCM shall provide an interface to read internal

multiple clients

updated packages

<span id="page-10-13"></span>**[RS\_UCM\_00022]** UCM shall support logging of the update or installation process

operation

the update

status of UCM

Package data

<span id="page-10-0"></span>**6 Functional specification**

<span id="page-10-1"></span>**6.1 General description**

sistent memory.

11 of 52

when new versions are activated

which have been installed and will be activated

receive, process and store the Software Package

persistent data storage for an Adaptive Application

The functional cluster Persistency offers two different mechanisms to access per-

Key-Value-Storage offers access to one or multiple Key-Value-Databases for every [AdaptiveApplicationSwComponentType](#page-39-1). Every Key-Value-Database is represented by a [PortPrototype](#page-49-0) typed by a [PersistencyKeyValueDatabaseIn](#page-46-1)[terface](#page-46-1) in Application Design for the respective [AdaptiveApplicationSwCom-](#page-39-1)

A Key-Value database with predefined Key-Value pairs can be deployed with default data during installation or update of an Adaptive Application. This operation is triggered by the UCM module (see [\[5\]](#page-5-8)) during installation or update using the deployment

— AUTOSAR CONFIDENTIAL —

[ponentType](#page-39-1). Every Key-Value-Database can hold multiple Key-Value-Pairs.

been transferred for the Software Package

Software Package processing has finished

with provided Software Cluster Manifest

been installed, updated or uninstalled

information and data provided by the installation package of the Adaptive Application.

File-Proxies are represented by a [PortPrototype](#page-49-0) typed by a [Persistency-](#page-45-0)[FileProxyInterface](#page-45-0) in Application Design for the respective [AdaptiveApplica](#page-39-1)[tionSwComponentType](#page-39-1). Every File-Proxy can hold multiple files as described in [\[6\]](#page-5-9). Similar to the Key-Value Pairs mentioned above, additional files can be created by the implementation of the Adaptive Application using the Persistency API (see [7.2.2.1.4](#page-25-0)

A File-Proxy with predefined files with initial content can be deployed during installation or update. This operation is triggered by the UCM module too. All needed deployment information and files come with the installation package of the Adaptive Application.

Persistent data is always private to one application instance. This design decision was taken to prevent an additional communication path for applications besides the mechanisms provided by the functional cluster Communication Management. If persistent data needs to be shared between multiple applications it is the duty of an application

The API specification holds classes for Key-Value-Storage and File-Proxy access, taking the [shortName](#page-50-0) of [PortPrototype](#page-49-0) typed by a [PersistencyKeyValue-](#page-46-1)[DatabaseInterface](#page-46-1) or a [PersistencyFileProxyInterface](#page-45-0) as an std::string

Security requirements of the Key-Value-Storage and File-Proxy are modeled with the [CryptoNeed](#page-40-0) element from [\[6\]](#page-5-9). For details which security algorithms etc. are sup-

<span id="page-11-3"></span>**[SWS\_PER\_00210]** d The Persistency cluster shall encrypt data before storing it to the persistent memory according to the [CryptoNeedToCryptoJobMapping](#page-40-1). c

**[SWS\_PER\_00211]** d The Persistency cluster shall decrypt data after reading it from persistent memory according to the [CryptoNeedToCryptoJobMapping](#page-40-1). c

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

developer to provide Service Interfaces for communication.

See section [6.4.](#page-12-1)

and [7.2.2.1.6\)](#page-26-0).

See section [6.4.](#page-12-1)

<span id="page-11-0"></span>**6.1.1 Architectural concepts**

<span id="page-11-1"></span>**6.1.2 Design decisions**

<span id="page-11-2"></span>**6.2 Security concepts**

<span id="page-11-4"></span>*[\(RS\\_PER\\_00005\)](#page-8-0)*

*[\(RS\\_PER\\_00005\)](#page-8-0)*

12 of 52

input parameter (see [7.2.1.1](#page-20-2) and [7.2.2.1.7\)](#page-26-1).

ported refer to the [CryptoNeed](#page-40-0) element.

<span id="page-12-0"></span>**6.3 Redundancy concepts**

[tencyRedundancyEnum](#page-48-1) from [\[6\]](#page-5-9).

• Installation of new software

changed by an integrator

plication is installed

which includes the scenarios:

• Update of already installed software

• Uninstallation of installed software

Machine:

13 of 52

The implementer of the Persistency functional cluster shall take care of the error detection and error correction mechanisms which are implementation specific. The need of a Key-Value-Storage for redundancy can be modeled with element [Persis-](#page-48-1)

Since this specification makes no assumptions about the used memory technology in an Adaptive Platform and available error detection and correction mechanisms the requirements on the implementation of the Redundancy concept is rather unspecific.

<span id="page-12-2"></span>**[SWS\_PER\_00220]** d The Persistency cluster shall introduce redundant information for every Key-Value-Pair stored in a Key-Value-Database represented by a [PortPrototype](#page-49-0) typed by a [PersistencyKeyValueDatabaseInterface](#page-46-1) with a [PersistencyDataProvidedComSpec](#page-42-0) where [PersistencyDataProvidedCom-](#page-42-0)

<span id="page-12-3"></span>**[SWS\_PER\_00221]** d The Persistency cluster shall use the redundant information

**[SWS\_PER\_00222]** d The Persistency cluster shall use the redundant information

There are three main use cases in Update and Configuration Management for handling of Adaptive Applications over the lifecycle of a car, ECU or Adaptive

It is obvious that for all three use cases data in Persistency needs to be handled

• Deployment of persistent data that was defined by an application designer and

• Definition of update strategies for persistent data when a new version of an ap-

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

• Deployment of persistent data that was defined by an application designer

• Deployment of persistent data that was defined by an integrator

• Removing persistent data when an application is uninstalled

<span id="page-12-1"></span>**6.4 Persistent data in Update and Configuration Management**

[Spec](#page-42-0).[redundancy](#page-42-1) equals [redundant](#page-48-2). c*[\(RS\\_PER\\_00008,](#page-8-1) [RS\\_PER\\_00009\)](#page-8-2)*

<span id="page-12-4"></span>to detect data corruption in the persistent memory. c*[\(RS\\_PER\\_00008\)](#page-8-1)*

to correct corrupted data if possible. c*[\(RS\\_PER\\_00009\)](#page-8-2)*

Based on the fact that persistent data can and will be changed by Adaptive Applications during their execution, a flexible and fine-grained configuration approach is needed to define the actions taken for persistent data in the Update and Configu-

**[SWS\_PER\_00250]** d All actions concerning handling of persistent data during installation, update and uninstallation of Adaptive Applications described in this section [\(6.4\)](#page-12-1) shall be executed in the ProcessSwPackage method described in [\[5\]](#page-5-8). c

**[SWS\_PER\_00251]** d All specification items on the updateStrategy in this chapter [\(6.4\)](#page-12-1) shall always refer to the final updateStrategy in a given configuration (e.g. [PersistencyKeyValueDatabase](#page-46-0).[updateStrategy](#page-46-2) overrides [Persis](#page-46-1)[tencyKeyValueDatabaseInterface](#page-46-1).[updateStrategy](#page-46-3)). c*[\(RS\\_UCM\\_00001,](#page-9-1)*

<span id="page-13-3"></span>**[SWS\_PER\_00252]** d When installing a new Adaptive Application, for every [PersistencyDataElement](#page-42-2) in a [PersistencyKeyValueDatabaseInterface](#page-46-1) used in a [PortPrototype](#page-49-0), Persistency shall create an entry in the Key-Value-

<span id="page-13-4"></span>**[SWS\_PER\_00253]** d The created entry in the Key-Value-Database shall have the

<span id="page-13-5"></span>**[SWS\_PER\_00254]** d The created entry in the Key-Value-Database shall be of the

<span id="page-13-6"></span>**[SWS\_PER\_00255]** d The value of the created entry in the Key-Value-Database shall be taken from the [PersistencyDataRequiredComSpec](#page-43-0).[initValue](#page-43-1) referring to this [PersistencyDataElement](#page-42-2) in [dataElement](#page-43-2), if no [PersistencyKeyValue-](#page-47-1)[Pair](#page-47-1) with the same [shortName](#page-50-0) as the [PersistencyDataElement](#page-42-2) exists in the [PersistencyKeyValueDatabase](#page-46-0) that is mapped to the aggregating [PortProto](#page-49-0)[type](#page-49-0) typed by the [PersistencyKeyValueDatabaseInterface](#page-46-1) with a [Persis](#page-48-0)[tencyPortPrototypeToKeyValueDatabaseMapping](#page-48-0) in the context of the [Pro-](#page-49-1)

**[SWS\_PER\_00256]** d The value of the created entry in the Key-Value-Database shall be taken from the [PersistencyKeyValuePair](#page-47-1).[initValue](#page-47-2), if a [Persisten](#page-47-1)[cyKeyValuePair](#page-47-1) with the same [shortName](#page-50-0) as the [PersistencyDataElement](#page-42-2) exists in the [PersistencyKeyValueDatabase](#page-46-0) that is mapped to the aggregating [PortPrototype](#page-49-0) typed by the [PersistencyKeyValueDatabaseInterface](#page-46-1) with a [PersistencyPortPrototypeToKeyValueDatabaseMapping](#page-48-0) in the context of

**[SWS\_PER\_00257]** d If a [PersistencyDataElement](#page-42-2) exists that is neither refer[e](#page-43-0)nced by a [PersistencyDataRequiredComSpec](#page-43-0) with a [PersistencyDataRe-](#page-43-0)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[shortName](#page-50-0) of the [PersistencyDataElement](#page-42-2) as key. c*[\(RS\\_UCM\\_00001\)](#page-9-1)*

Database addressed by this [PortPrototype](#page-49-0). c*[\(RS\\_UCM\\_00001\)](#page-9-1)*

datatype defined in [PersistencyDataElement](#page-42-2). c*[\(RS\\_UCM\\_00001\)](#page-9-1)*

<span id="page-13-7"></span>[cess](#page-49-1) of this Adaptive Application. c*[\(RS\\_UCM\\_00001\)](#page-9-1)*

<span id="page-13-8"></span>the [Process](#page-49-1) of this Adaptive Application. c*[\(RS\\_UCM\\_00001\)](#page-9-1)*

<span id="page-13-1"></span>ration Management use cases.

*[RS\\_UCM\\_00002\)](#page-9-2)*

14 of 52

<span id="page-13-2"></span>*[\(RS\\_UCM\\_00001,](#page-9-1) [RS\\_UCM\\_00002,](#page-9-2) [RS\\_UCM\\_00003\)](#page-9-3)*

<span id="page-13-0"></span>**6.4.1 Installation of Key-Value-Databases**

[quiredComSpec](#page-43-0).[initValue](#page-43-1) nor a [PersistencyKeyValuePair](#page-47-1) with the same [shortName](#page-50-0) as the [PersistencyDataElement](#page-42-2) in the [PersistencyKeyValue-](#page-46-0)[Database](#page-46-0) that is mapped to the aggregating [PortPrototype](#page-49-0) typed by the [Per](#page-46-1)[sistencyKeyValueDatabaseInterface](#page-46-1) with a [PersistencyPortPrototype-](#page-48-0)[ToKeyValueDatabaseMapping](#page-48-0) in the context of the [Process](#page-49-1) of this Adaptive Application exists, no entry in the Key-Value-Database shall be created. c

**[SWS\_PER\_00258]** d Persistency shall reject any configuration in which incompatible [AutosarDataType](#page-39-2)s are given in the [PersistencyDataElement](#page-42-2) and the

<span id="page-14-2"></span>**[SWS\_PER\_00259]** d When installing a new Adaptive Application, for every [PersistencyKeyValuePair](#page-47-1) in a [PersistencyKeyValueDatabase](#page-46-0) that is mapped to a [PortPrototype](#page-49-0) typed by the [PersistencyKeyValueDatabaseIn](#page-46-1)[terface](#page-46-1) using a [PersistencyPortPrototypeToKeyValueDatabaseMapping](#page-48-0), Persistency shall create an entry in this Key-Value-Database if no [Persistency-](#page-42-2)[DataElement](#page-42-2) in the [PersistencyKeyValueDatabaseInterface](#page-46-1) exists with the

<span id="page-14-3"></span>**[SWS\_PER\_00260]** d The created entry in the Key-Value-Database shall have the

<span id="page-14-4"></span>**[SWS\_PER\_00261]** d The created entry in the Key-Value-Database shall be of the datatype defined in [PersistencyKeyValuePair](#page-47-1).[valueDataType](#page-47-3). c

**[SWS\_PER\_00262]** d The created entry in the Key-Value-Database shall have the

<span id="page-14-6"></span>**[SWS\_PER\_00264]** d If the final updateStrategy of an entry to be created is delete, no entry in the Key-Value-Database shall be created. c*[\(RS\\_UCM\\_00001\)](#page-9-1)*

<span id="page-14-7"></span>**[SWS\_PER\_00265]** d When installing a new Adaptive Application, for every [PersistencyFileProxy](#page-44-1) in a [PersistencyFileProxyInterface](#page-45-0) used in a [PortPrototype](#page-49-0), Persistency shall create an entry in the File-Proxy addressed by

<span id="page-14-8"></span>**[SWS\_PER\_00266]** d The created entry in the File-Proxy shall have the [Persisten-](#page-44-1)

<span id="page-14-9"></span>**[SWS\_PER\_00267]** d The content of the created entry in the File-Proxy shall be taken from a file in the Software Package addressed by [PersistencyFileProxy](#page-44-1).[con](#page-44-2)[tentUri](#page-44-2) if no [PersistencyFile](#page-43-3) with the same [shortName](#page-50-0) as the [Persistency-](#page-44-1)[FileProxy](#page-44-1) exists in the [PersistencyFileArray](#page-44-0) that is mapped to the aggregat[i](#page-47-0)ng [PortPrototype](#page-49-0) typed by the [PersistencyFileProxyInterface](#page-45-0) with a [Per-](#page-47-0)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

mapped [PersistencyKeyValuePair](#page-47-1).[valueDataType](#page-47-3). c*[\(RS\\_UCM\\_00001\)](#page-9-1)*

same [shortName](#page-50-0) as the [PersistencyKeyValuePair](#page-47-1). c*[\(RS\\_UCM\\_00001\)](#page-9-1)*

[shortName](#page-50-0) of the [PersistencyKeyValuePair](#page-47-1) as key. c*[\(RS\\_UCM\\_00001\)](#page-9-1)*

[PersistencyKeyValuePair](#page-47-1).[initValue](#page-47-2) as value. c*[\(RS\\_UCM\\_00001\)](#page-9-1)*

<span id="page-14-1"></span>*[\(RS\\_UCM\\_00001\)](#page-9-1)*

<span id="page-14-5"></span>*[\(RS\\_UCM\\_00001\)](#page-9-1)*

15 of 52

<span id="page-14-0"></span>**6.4.2 Installation of File-Proxies**

this [PortPrototype](#page-49-0). c*[\(RS\\_UCM\\_00001\)](#page-9-1)*

[cyFileProxy](#page-44-1).[fileName](#page-45-1) as key. c*[\(RS\\_UCM\\_00001\)](#page-9-1)*

[sistencyPortPrototypeToFileArrayMapping](#page-47-0) in the context of the [Process](#page-49-1) of

<span id="page-15-1"></span>**[SWS\_PER\_00268]** d The content of the created entry in the File-Proxy shall be taken from a file in the Software Package addressed by [PersistencyFile](#page-43-3).[contentUri](#page-44-3), if a [PersistencyFile](#page-43-3) with the same [shortName](#page-50-0) as the [PersistencyFileProxy](#page-44-1) exists in the [PersistencyFileArray](#page-44-0) that is mapped to the aggregating [PortPro](#page-49-0)[totype](#page-49-0) typed by the [PersistencyFileProxyInterface](#page-45-0) with a [Persistency-](#page-47-0)[PortPrototypeToFileArrayMapping](#page-47-0) in the context of the [Process](#page-49-1) of this Adap-

<span id="page-15-2"></span>**[SWS\_PER\_00269]** d When installing a new Adaptive Application, for every [PersistencyFile](#page-43-3) in a [PersistencyFileArray](#page-44-0) that is mapped to a [Persis](#page-45-0)[tencyFileProxyInterface](#page-45-0) using a [PersistencyPortPrototypeToFileAr](#page-47-0)[rayMapping](#page-47-0), Persistency shall create an entry in this File-Proxy if no [Persis](#page-44-1)[tencyFileProxy](#page-44-1) in the [PortPrototype](#page-49-0) typed by the [PersistencyFileProx](#page-45-0)[yInterface](#page-45-0) exists with the same [shortName](#page-50-0) as the [PersistencyFile](#page-43-3). c

<span id="page-15-3"></span>**[SWS\_PER\_00270]** d The created entry in the File-Proxy shall have the [Persisten-](#page-43-3)

<span id="page-15-4"></span>**[SWS\_PER\_00271]** d The content of the created entry in the File-Proxy shall be taken from a file in the Software Package addressed by the [PersistencyFile](#page-43-3).[conten-](#page-44-3)

<span id="page-15-5"></span>**[SWS\_PER\_00272]** d Persistency shall reject any configuration in which a [Per](#page-44-1)[sistencyFileProxy](#page-44-1) and a [PersistencyFile](#page-43-3) with the same fileName but different [shortName](#page-50-0)s exist that are mapped by a [PersistencyPortPrototype-](#page-47-0)[ToFileArrayMapping](#page-47-0) referring to the [PortPrototype](#page-49-0) typed by the [Persisten](#page-45-0)[cyFileProxyInterface](#page-45-0) and the [PersistencyFileArray](#page-44-0). c*[\(RS\\_UCM\\_00001\)](#page-9-1)*

<span id="page-15-6"></span>**[SWS\_PER\_00273]** d If the final updateStrategy of an entry to be created is

<span id="page-15-7"></span>**[SWS\_PER\_00274]** d When updating an Adaptive Application, for Key-Value-Databases the same requirements as described in [subsection](#page-13-0) [6.4.1](#page-13-0) shall apply but the

<span id="page-15-8"></span>**[SWS\_PER\_00275]** d If the final updateStrategy (enumeration [PersistencyEle](#page-43-4)[mentLevelUpdateStrategyEnum](#page-43-4)) of a [PersistencyDataElement](#page-42-2) or a [Per](#page-47-1)[sistencyKeyValuePair](#page-47-1) is overwrite, the entry to the Key-Value-Database shall be created and even overwrite an existing Key-Value-Pair with the same key. c

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

delete, no entry in the File-Proxy shall be created. c*[\(RS\\_UCM\\_00001\)](#page-9-1)*

final updateStrategy also needs to be respected. c*[\(RS\\_UCM\\_00002\)](#page-9-2)*

this Adaptive Application. c*[\(RS\\_UCM\\_00001\)](#page-9-1)*

tive Application. c*[\(RS\\_UCM\\_00001\)](#page-9-1)*

[cyFile](#page-43-3).[fileName](#page-44-4) as key. c*[\(RS\\_UCM\\_00001\)](#page-9-1)*

<span id="page-15-0"></span>**6.4.3 Update of Key-Value-Databases**

*[\(RS\\_UCM\\_00001\)](#page-9-1)*

<span id="page-15-9"></span>*[\(RS\\_UCM\\_00002\)](#page-9-2)*

16 of 52

[tUri](#page-44-3). c*[\(RS\\_UCM\\_00001\)](#page-9-1)*

**[SWS\_PER\_00276]** d If the final updateStrategy (enumeration [PersistencyEle](#page-43-4)[mentLevelUpdateStrategyEnum](#page-43-4)) of a [PersistencyDataElement](#page-42-2) or a [Per](#page-47-1)[sistencyKeyValuePair](#page-47-1) is keepExisting, an existing Key-Value-Pair with the same key shall be kept in the Key-Value-Database. If no Key-Value-Pair with the same key exists, the entry to the Key-Value-Database shall be created. c*[\(RS\\_UCM\\_00002\)](#page-9-2)*

<span id="page-16-1"></span>**[SWS\_PER\_00277]** d If the final updateStrategy (enumeration [PersistencyEle](#page-43-4)[mentLevelUpdateStrategyEnum](#page-43-4)) of a [PersistencyDataElement](#page-42-2) or a [Per](#page-47-1)[sistencyKeyValuePair](#page-47-1) is delete, an existing Key-Value-Pair with the same key shall be deleted and no entry to the Key-Value-Database shall be created. c

**[SWS\_PER\_00278]** d If the final updateStrategy (enumeration [Persistency-](#page-41-0)[CollectionLevelUpdateStrategyEnum](#page-41-0)) of a [PersistencyKeyValueDataba](#page-46-1)[seInterface](#page-46-1) or a [PersistencyKeyValueDatabase](#page-46-0) is keepExisting, all Key-Value-Pairs in the Key-Value-Database that are not explicitly modeled as [Persisten](#page-42-2)[cyDataElement](#page-42-2) or [PersistencyKeyValuePair](#page-47-1) shall be kept. c*[\(RS\\_UCM\\_00002\)](#page-9-2)*

<span id="page-16-3"></span>**[SWS\_PER\_00279]** d If the final updateStrategy (enumeration [Persistency-](#page-41-0)[CollectionLevelUpdateStrategyEnum](#page-41-0)) of a [PersistencyKeyValueDataba](#page-46-1)[seInterface](#page-46-1) or a [PersistencyKeyValueDatabase](#page-46-0) is delete, all Key-Value-Pairs in the Key-Value-Database that are not explicitly modeled as [Per](#page-42-2)[sistencyDataElement](#page-42-2) or [PersistencyKeyValuePair](#page-47-1) shall be deleted. c

<span id="page-16-4"></span>**[SWS\_PER\_00280]** d When updating an Adaptive Application, for File-Proxies the same requirements as described in [subsection](#page-14-0) [6.4.2](#page-14-0) shall apply but the final up-

<span id="page-16-5"></span>**[SWS\_PER\_00281]** d If the final updateStrategy (enumeration [PersistencyEle](#page-43-4)[mentLevelUpdateStrategyEnum](#page-43-4)) of a [PersistencyFileProxy](#page-44-1) or a [Persis](#page-43-3)[tencyFile](#page-43-3) is overwrite, the entry to the File-Proxy shall be created and even over-

<span id="page-16-6"></span>**[SWS\_PER\_00282]** d If the final updateStrategy (enumeration [PersistencyEle](#page-43-4)[mentLevelUpdateStrategyEnum](#page-43-4)) of a [PersistencyFileProxy](#page-44-1) or a [Persis](#page-43-3)[tencyFile](#page-43-3) is keepExisting, an existing entry with the same key shall be kept in the File-Proxy. If no entry with the same key exists, the entry to the File-Proxy shall be

<span id="page-16-7"></span>**[SWS\_PER\_00283]** d If the final updateStrategy (enumeration [PersistencyEle](#page-43-4)[mentLevelUpdateStrategyEnum](#page-43-4)) of a [PersistencyFileProxy](#page-44-1) or a [Persis](#page-43-3)[tencyFile](#page-43-3) is delete, an existing entry with the same key shall be deleted and no

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

dateStrategy also needs to be respected. c*[\(RS\\_UCM\\_00002\)](#page-9-2)*

write an existing entry with the same key. c*[\(RS\\_UCM\\_00002\)](#page-9-2)*

<span id="page-16-8"></span>entry to the File-Proxy shall be created. c*[\(RS\\_UCM\\_00002\)](#page-9-2)*

<span id="page-16-2"></span>*[\(RS\\_UCM\\_00002\)](#page-9-2)*

*[\(RS\\_UCM\\_00002\)](#page-9-2)*

<span id="page-16-0"></span>**6.4.4 Update of File-Proxies**

created. c*[\(RS\\_UCM\\_00002\)](#page-9-2)*

17 of 52

**[SWS\_PER\_00284]** d If the final updateStrategy (enumeration [PersistencyCol](#page-41-0)[lectionLevelUpdateStrategyEnum](#page-41-0)) of a [PersistencyFileProxyInterface](#page-45-0) or a [PersistencyFileArray](#page-44-0) is keepExisting, all entries in the File-Proxy that are not explicitly modeled as [PersistencyFileProxy](#page-44-1) or [PersistencyFile](#page-43-3) shall

<span id="page-17-6"></span>**[SWS\_PER\_00285]** d If the final updateStrategy (enumeration [PersistencyCol](#page-41-0)[lectionLevelUpdateStrategyEnum](#page-41-0)) of a [PersistencyFileProxyInterface](#page-45-0) or a [PersistencyFileArray](#page-44-0) is delete, all entries in the File-Proxy that are not explicitly modeled as [PersistencyFileProxy](#page-44-1) or [PersistencyFile](#page-43-3) shall be deleted.

<span id="page-17-7"></span>**[SWS\_PER\_00300]** d When deleting an Adaptive Application, Persistency shall delete all Key-Value-Databases used by this Adaptive Application from the

<span id="page-17-8"></span>**[SWS\_PER\_00301]** d When deleting an Adaptive Application, Persistency shall delete all File-Proxies used by this Adaptive Application from the Adap-

The Persistency cluster supports several data types for [PersistencyKeyVal](#page-46-0)[ueDatabase](#page-46-0)s, which can be used in templated functions for getting and setting the values of that database. See sections [7.2.1.5](#page-21-2) and [7.2.1.6.](#page-21-3) The following classes of

**[SWS\_PER\_00302]** d The Persistency cluster shall support all datatypes described in [\[7\]](#page-5-10) in templated functions for access to the [PersistencyKeyValueDatabase](#page-46-0). c

**[SWS\_PER\_00303]** d The Persistency cluster shall support byte arrays which contain streamed data types in templated functions for access to the [PersistencyKey-](#page-46-0)

<span id="page-17-5"></span>**[SWS\_PER\_00304]** d The Persistency cluster shall support all [Imple](#page-40-2)[mentationDataType](#page-40-2)s referred via [PersistencyKeyValueDatabaseInter](#page-46-1)[face](#page-46-1).[dataTypeForSerialization](#page-46-4) or via [PersistencyKeyValueDatabaseIn](#page-46-1)[terface](#page-46-1).[dataElement](#page-46-5) in the application design in templated functions for access to

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

the [PersistencyKeyValueDatabase](#page-46-0). See [\[6\]](#page-5-9). c*[\(RS\\_PER\\_00001\)](#page-7-0)*

be kept. c*[\(RS\\_UCM\\_00002\)](#page-9-2)*

<span id="page-17-0"></span>**6.4.5 Uninstallation of Key-Value-Databases**

Adaptive Machine. c*[\(RS\\_UCM\\_00003\)](#page-9-3)*

<span id="page-17-1"></span>**6.4.6 Uninstallation of File-Proxies**

tive Machine. c*[\(RS\\_UCM\\_00003\)](#page-9-3)*

[ValueDatabase](#page-46-0). c*[\(RS\\_PER\\_00001\)](#page-7-0)*

<span id="page-17-3"></span>data types are supported.

<span id="page-17-4"></span>*[\(RS\\_PER\\_00001\)](#page-7-0)*

18 of 52

<span id="page-17-2"></span>**6.5 Supported data types in KeyValueStorage**

c*[\(RS\\_UCM\\_00002\)](#page-9-2)*

<span id="page-18-0"></span>**7 API specification**

<span id="page-18-2"></span>**7.1.1 KeyValueStorage::Status**

*Type:* Scoped Enumeration of uint8\_t

*Syntax:* enum class Type : uint8\_t {

[subsection 7.2.1\)](#page-20-1).

KVS-storage

<span id="page-18-3"></span>**7.1.2 BasicOperations::SeekDirection**

*Syntax:* enum class SeekDirection {

(see [subsubsection 7.2.2.2\)](#page-27-0).

incorrect

*Type:* Scoped enumeration

kBeg, kEnd, kCur }; **Header file:** basic\_operations.h

<span id="page-18-4"></span>**7.1.3 BasicOperations::OpenMode**

19 of 52

kSuccess, kNotFound, kCheckSumError, kGeneralError,

}; **Header file:** key\_value\_storage.h

*Name:* **[SWS\_PER\_00004]** dKeyValueStorage::Statusc*[\(RS\\_PER\\_00003\)](#page-8-3)*

<span id="page-18-7"></span><span id="page-18-6"></span>kNotFound 1 - kCheckSumError 2 - kGeneralError 3 --

[kSuccess](#page-18-7) - indicates that the value was successfully restored from the

<span id="page-18-8"></span>**Table 7.1: KeyValueStorage::Status**

<span id="page-18-5"></span>kEnd 1 - kCur 2 --

**Table 7.2: BasicOperations::Type**

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

kCheckSumError - the key-value pair was found, but the checksum of it is

*Range:* kSuccess 0 --

*Description:* Defines the states of a KeyValueStorage::Status (see

kNotFound - requested key was not found

*Name:* **[SWS\_PER\_00146]** dBasicOperations::SeekDirectionc *[\(RS\\_PER\\_00003,](#page-8-3) [RS\\_AP\\_00117,](#page-6-6) [RS\\_AP\\_00116\)](#page-6-7)*

*Range:* kBeg 0 --

*Description:* Specification of seek direction. [BasicOperations::SeekDirection](#page-18-8)

kGeneralError - any other failure

<span id="page-18-1"></span>**7.1 Type definitions**

*Name:* **[SWS\_PER\_00147]** dBasicOperations::OpenModec*[\(RS\\_PER\\_00003,](#page-8-3)*

kBinary 1 << 1 - kIn 1 << 2 - kOut 1 << 3 - kTrunc 1 << 4 - kAte 1 << 5 --

*Range:* kApp 1 << 0 --

*Description:* How the file shall be opened. [BasicOperations::OpenMode](#page-19-7) (see

*Name:* **[SWS\_PER\_00180]** dint\_typec*[\(RS\\_PER\\_00003\)](#page-8-3)*

<span id="page-19-5"></span>*Name:* **[SWS\_PER\_00181]** dpos\_typec*[\(RS\\_PER\\_00003\)](#page-8-3)*

<span id="page-19-6"></span>*Name:* **[SWS\_PER\_00182]** doff\_typec*[\(RS\\_PER\\_00003\)](#page-8-3)*

*Description:* Indicate an offset (for certain file proxy functions)

*Description:* Specify position for certain file proxy functions.

*Description:* Indicate an output for certain file proxy functions.

<span id="page-19-4"></span>**Table 7.3: BasicOperations::OpenMode**

**Table 7.4: int\_type**

**Table 7.5: pos\_type**

**Table 7.6: off\_type**

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-19-7"></span><span id="page-19-3"></span>*[RS\\_AP\\_00117,](#page-6-6) [RS\\_AP\\_00116\)](#page-6-7)*

*Type:* Scoped enumeration uint8\_t

*Syntax:* class OpenMode : uint8\_t {

[subsubsection 7.2.2.2\)](#page-27-0).

kApp, kBinary, kIn, kOut, kTrunc, kAte }; **Header file:** basic\_operations.h

<span id="page-19-0"></span>**7.1.4 int\_type**

<span id="page-19-1"></span>**7.1.5 pos\_type**

<span id="page-19-2"></span>**7.1.6 off\_type**

20 of 52

*Type:* integer

*Type:* integer

*Type:* signed integer

<span id="page-20-0"></span>**7.2 Class definitions**

<span id="page-20-1"></span>**7.2.1 KeyValueStorage class**

*[\(RS\\_PER\\_00003\)](#page-8-3)*

<span id="page-20-4"></span>**[SWS\_PER\_00002]** d All specified classes within the Persistency specification shall

<span id="page-20-9"></span><span id="page-20-8"></span>**[SWS\_PER\_00080]** d The [KeyValueStorage](#page-20-9) class defined in the ara/per/key\_value\_storage.h header file shall define an interface to the

<span id="page-20-6"></span>**[SWS\_PER\_00041]** d The [KeyValueStorage](#page-20-9) class shall delete the following mem-

KeyValueStorage& operator=(const KeyValueStorage&) = delete; c

*Service name:* **[SWS\_PER\_00052]** dKeyValueStorage Constructorc*[\(RS\\_PER\\_00002\)](#page-7-1)*

[shortName](#page-50-0) of [PortPrototype](#page-49-0) typed by a [Per](#page-46-1)[sistencyKeyValueDatabaseInterface](#page-46-1)

<span id="page-20-10"></span>Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-20-5"></span>const std::string& database)

**Exceptions:** yes Check exceptions chapter [\(subsection 7.2.3\)](#page-36-0).

*Description:* Creates an instance of [KeyValueStorage](#page-20-9) which configures the storage

<span id="page-20-7"></span>**Table 7.7: KeyValueStorage Constructor**

*Service name:* **[SWS\_PER\_00050]** dKeyValueStorage Destructorc*[\(RS\\_PER\\_00003\)](#page-8-3)*

**Table 7.8: KeyValueStorage Destructor**

— AUTOSAR CONFIDENTIAL —

*Description:* [~KeyValueStorage](#page-20-10) deletes the [KeyValueStorage](#page-20-9) instance.

reside within the C++ namespace ara::per. c*[\(RS\\_AP\\_00115\)](#page-6-8)*

common key-value store functions. c*[\(RS\\_PER\\_00003\)](#page-8-3)*

<span id="page-20-2"></span>**7.2.1.1 KeyValueStorage::KeyValueStorage**

std::string&

location.

<span id="page-20-3"></span>**7.2.1.2 KeyValueStorage::~KeyValueStorage**

*Syntax:* ~KeyValueStorage()

*Syntax:* KeyValueStorage(

**Parameters (in):** const

**Parameters (inout):** None **Parameters (out):** None

**Return value:** None

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

21 of 52

ber functions as the class shall not be copyable or assignable. KeyValueStorage(const KeyValueStorage&) = delete;

<span id="page-21-0"></span>**7.2.1.3 KeyValueStorage::GetAllKeys**

<span id="page-21-1"></span>**7.2.1.4 KeyValueStorage::HasKey**

<span id="page-21-2"></span>**7.2.1.5 KeyValueStorage::GetValue**

<span id="page-21-3"></span>**7.2.1.6 KeyValueStorage::SetValue**

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

**Parameters (inout):** None **Parameters (out):** None

22 of 52

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

*Service name:* **[SWS\_PER\_00042]** dKeyValueStorage::GetAllKeysc*[\(RS\\_PER\\_00002\)](#page-7-1)*

**Exceptions:** yes Check exceptions chapter [\(subsection 7.2.3\)](#page-36-0).

*Description:* The [KeyValueStorage](#page-20-9) class shall provide a method to get a list of all

<span id="page-21-5"></span>**Table 7.9: KeyValueStorage::GetAllKeys**

*Service name:* **[SWS\_PER\_00043]** dKeyValueStorage::HasKeyc*[\(RS\\_PER\\_00002\)](#page-7-1)*

*Description:* The [KeyValueStorage](#page-20-9) class shall provide a method to determine

<span id="page-21-6"></span>**Table 7.10: KeyValueStorage::HasKey**

*Service name:* **[SWS\_PER\_00044]** d KeyValueStorage::GetValuec

const std::string& key, T& value) **Parameters (in):** const std::string& Value of the key associated with the value.

**Exceptions:** yes Check exceptions chapter [\(subsection 7.2.3\)](#page-36-0). **Return value:** Status Returns an enum of type Status. KeyValueStor-

*Description:* The [KeyValueStorage](#page-20-9) class shall provide a method to get the value

**Table 7.11: KeyValueStorage::GetValue**

*Service name:* **[SWS\_PER\_00046]** dKeyValueStorage::SetValuec*[\(RS\\_PER\\_00002\)](#page-7-1)*

<span id="page-21-7"></span>— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

age::Status.

**Parameters (in):** const std::string& Value of the key that shall be checked.

**Return value:** bool Returns if the key could be located.

ists in the dataset otherwise false.

<span id="page-21-4"></span>keys explicitly set in the dataset. It shall return the list of available keys.

whether the key exists in the dataset. It shall return true if the key ex-

*Syntax:* std::vector<std::string> GetAllKeys()

*Syntax:* bool HasKey(const std::string& key)

*[\(RS\\_PER\\_00002\)](#page-7-1) Syntax:* template <class T> Status GetValue(

**Parameters (in):** T& value of associated type.

assigned to the key.

**Return value:** std::vector<std::string> Vector of type std::string.

*Syntax:* template <class T> Status SetValue( const std::string& key,

**Parameters (in):** T& value of associated type.

*Syntax:* void RemoveKey(const std::string& key)

key and associated value.

<span id="page-22-4"></span>*[\(RS\\_PER\\_00002\)](#page-7-1)*

keys and associated values.

*Syntax:* void RemoveAllKeys(void)

**Exceptions:** yes Check exceptions chapter [\(subsection 7.2.3\)](#page-36-0). **Return value:** Status Returns an enum of type Status. KeyValueStor-

*Description:* The [KeyValueStorage](#page-20-9) class shall provide a method to assign the value to the key. It will be explicitly stored it in the dataset.

<span id="page-22-3"></span>**Table 7.12: KeyValueStorage::SetValue**

*Service name:* **[SWS\_PER\_00047]** dKeyValueStorage::RemoveKeyc*[\(RS\\_PER\\_00002\)](#page-7-1)*

**Parameters (in):** const std::string& Value of the key associated with the value.

*Description:* The [KeyValueStorage](#page-20-9) class shall provide a method that removes the

**Table 7.13: KeyValueStorage::RemoveKey**

*Service name:* **[SWS\_PER\_00048]** d KeyValueStorage::RemoveAllKeysc

*Description:* The [KeyValueStorage](#page-20-9) class shall provide a method that removes all

**Table 7.14: KeyValueStorage::RemoveAllKeys**

*Service name:* **[SWS\_PER\_00049]** dKeyValueStorage::SyncToStoragec

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

age::Status.

const T& value)

**Parameters (in):** const std::string&

<span id="page-22-0"></span>**7.2.1.7 KeyValueStorage::RemoveKey**

<span id="page-22-1"></span>**7.2.1.8 KeyValueStorage::RemoveAllKeys**

<span id="page-22-2"></span>**7.2.1.9 KeyValueStorage::SyncToStorage**

<span id="page-22-5"></span>*[\(RS\\_PER\\_00002\)](#page-7-1)*

*Syntax:* void SyncToStorage(void)

**Parameters (inout):** None **Parameters (out):** None

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

**Parameters (in):** None **Parameters (inout):** None

23 of 52

**Parameters (out):** None

**Return value:** None

24 of 52

**Exceptions:** yes Check exceptions chapter [\(subsection 7.2.3\)](#page-36-0).

key-value pairs to the physical storage.

*Description:* The [KeyValueStorage](#page-20-9) class shall provide a method to trigger flushing of

**Table 7.15: KeyValueStorage::SyncToStorage**

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-24-0"></span>**7.2.2 FileProxy**

*[RS\\_PER\\_00004\)](#page-8-4)*

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** std::vector

<span id="page-24-1"></span>**7.2.2.1 FileProxyAccessorFactory class**

<span id="page-24-2"></span>**7.2.2.1.1 FileProxyAccessorFactory::GetAllKeys**

<std::string>

<span id="page-24-3"></span>**7.2.2.1.2 FileProxyAccessorFactory::DeleteKey**

<span id="page-24-4"></span>**7.2.2.1.3 FileProxyAccessorFactory::HasKey**

**Parameters (in):** const std::string& key

**Parameters (inout):** None

25 of 52

**Parameters (in):** const std::string& key

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

class.

<span id="page-24-9"></span><span id="page-24-8"></span>**[SWS\_PER\_00176]** d The Persistency cluster shall provide an abstract class which creates objects to read or write memory blocks. This class shall be called [FileProxyAccessorFactory](#page-24-9) and shall be defined in the ara/per/file\_proxy\_accessor\_factory.h header. c*[\(RS\\_PER\\_00001,](#page-7-0)*

*Service name:* **[SWS\_PER\_00110]** dFileProxyAccessorFactory::GetAllKeysc

*Description:* The function returns a vector of available (file) identifiers within this proxy

<span id="page-24-6"></span>**Table 7.16: FileProxyAccessorFactory GetAllKeys**

*Service name:* **[SWS\_PER\_00111]** dFileProxyAccessorFactory::DeleteKeyc

*Description:* The function deletes a file with the given identifier from this accessor.

**Table 7.17: FileProxyAccessorFactory DeleteKey**

*Service name:* **[SWS\_PER\_00112]** dFileProxyAccessorFactory::HasKeyc

— AUTOSAR CONFIDENTIAL —

<span id="page-24-7"></span>*[\(RS\\_PER\\_00001,](#page-7-0) [RS\\_PER\\_00004\)](#page-8-4)*

*Syntax:* bool HasKey (const std::string& key)

Identifier of the file.

Identifier of the file.

Document ID 858: AUTOSAR\_SWS\_Persistency

*[\(RS\\_PER\\_00001,](#page-7-0) [RS\\_PER\\_00004\)](#page-8-4) Syntax:* void DeleteKey (const std::string& key)

Returns a vector of identifiers.

<span id="page-24-5"></span>*[\(RS\\_PER\\_00001,](#page-7-0) [RS\\_PER\\_00004\)](#page-8-4)*

*Syntax:* std::vector<std::string> GetAllKeys()

**Parameters (out):** None **Exceptions:** None

**Return value:** bool Returns true if the file exists, false otherwise. *Description:* Query if a file with the given identifier is available in the proxy.

<span id="page-25-0"></span>**7.2.2.1.4 FileProxyAccessorFactory::CreateRWAccess**

OpenMode const

<span id="page-25-1"></span>**7.2.2.1.5 FileProxyAccessorFactory::CreateReadAccess**

**Parameters (in):** std::string const& key

mode

<ReadWrite Accessor>

**Parameters (in):** BasicOperations::

**Return value:** std::unique\_ptr

**Parameters (in):** std::string const& key

mode

**Parameters (in):** BasicOperations::

**Parameters (inout):** None **Parameters (out):** None

26 of 52

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

**Table 7.18: FileProxyAccessorFactory HasKey**

*Service name:* **[SWS\_PER\_00113]** dFileProxyAccessorFactory::CreateRWAccessc

BasicOperations::OpenMode const mode = BasicOpera-

Identifier of the file.

that are not yet defined in the context of the File-Proxy the same error handling (setting of failbit) shall apply as defined in the C++ specification for std::fstream. If an accessor with a new key would be created the method shall check the attribute [PersistencyFileProxyInter](#page-45-0)[face](#page-45-0).[maxNumberOfFiles](#page-45-2) and set the failbit for the returned accessor

Mode with which the file shall be opened.

ReadWriteAccessor associated to the file.

*[\(RS\\_PER\\_00001,](#page-7-0) [RS\\_PER\\_00004\)](#page-8-4) Syntax:* std::unique\_ptr<ReadWriteAccessor> CreateRWAccess

BasicOperations::OpenMode::kIn)

*Description:* The function creates an accessor for reading and writing. For keys

**Table 7.19: FileProxyAccessorFactory CreateRWAccess**

*Service name:* **[SWS\_PER\_00114]** dFileProxyAccessorFactory::CreateReadAccessc

— AUTOSAR CONFIDENTIAL —

<span id="page-25-3"></span>BasicOperations::OpenMode const mode = BasicOpera-

Identifier of the file.

Mode with which the file shall be opened.

Document ID 858: AUTOSAR\_SWS\_Persistency

if the defined number is already reached.

*[\(RS\\_PER\\_00001,](#page-7-0) [RS\\_PER\\_00004\)](#page-8-4) Syntax:* std::unique\_ptr<ReadAccessor> CreateReadAccess (std::string const& key,

tions::OpenMode::kIn)

OpenMode const

<span id="page-25-2"></span>(std::string const& key,

tions::OpenMode::kOut |

ReadAccessor associated to the file.

defined in the context of the File-Proxy the same error handling (setting of failbit) shall apply as defined in the C++ specification for std::fstream.

BasicOperations::OpenMode const mode = BasicOpera-

Identifier of the file.

Mode with which the file shall be opened.

WriteAccessor associated to the file.

[sistencyFileProxyInterface](#page-45-0)

In case the proxy is not modelled.

Document ID 858: AUTOSAR\_SWS\_Persistency

not yet defined in the context of the File-Proxy the same error handling (setting of failbit) shall apply as defined in the C++ specification for std::fstream. If an accessor with a new key would be created the method shall check the attribute [PersistencyFileProxyInter](#page-45-0)[face](#page-45-0).[maxNumberOfFiles](#page-45-2) and set the failbit for the returned accessor

**Exceptions:** None

**Return value:** std::unique\_ptr

**Parameters (in):** std::string const& key

mode

**Parameters (in):** BasicOperations::

**Return value:** std::unique\_ptr

<span id="page-26-1"></span>**7.2.2.1.7 CreateFileAccessorFactory**

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** ara::per::

27 of 52

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

<ReadAccessor>

<span id="page-26-0"></span>**7.2.2.1.6 FileProxyAccessorFactory::CreateWriteAccess**

*Description:* The function creates an accessor for reading. For keys that are not yet

**Table 7.20: FileProxyAccessorFactory CreateReadAccess**

*Service name:* **[SWS\_PER\_00115]** dFileProxyAccessorFactory::Create-WriteAccessc*[\(RS\\_PER\\_00001,](#page-7-0) [RS\\_PER\\_00004\)](#page-8-4)*

*Description:* The function creates an accessor for writing. For keys that are

<span id="page-26-3"></span>**Table 7.21: FileProxyAccessorFactory CreateWriteAccess**

*Service name:* **[SWS\_PER\_00116]** dCreateFileAccessorFactoryc

FileAccessorFactory(std::string proxy) **Parameters (in):** std::string proxy [shortName](#page-50-0) of [PortPrototype](#page-49-0) typed by a [Per-](#page-45-0)

— AUTOSAR CONFIDENTIAL —

*[\(RS\\_PER\\_00001,](#page-7-0) [RS\\_PER\\_00004\)](#page-8-4) Syntax:* std::unique\_ptr<FileProxyAccessorFactory> Create-

if the defined number is already reached.

*Syntax:* std::unique\_ptr<WriteAccessor> CreateWriteAccess

<span id="page-26-2"></span>(std::string const& key,

tions::OpenMode::kOut)

OpenMode const

<WriteAccessor>

StorageLocation NotFound

Creates an instance of FileProxyAccessorFactory.

**Return value:** std::unique\_ptr

<span id="page-27-0"></span>**7.2.2.2 BasicOperations class**

<span id="page-27-1"></span>**7.2.2.2.1 BasicOperations::tell**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

*Syntax:* pos\_type tell()

<span id="page-27-2"></span>**7.2.2.2.2 BasicOperations::seek**

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

28 of 52

*[RS\\_PER\\_00004\)](#page-8-4)*

<FileProxy

AccessorFactory>

Factory class.

<span id="page-27-4"></span>*[RS\\_PER\\_00004\)](#page-8-4)*

*[RS\\_PER\\_00004\)](#page-8-4) Syntax:* void seek(pos\_type const pos)

<span id="page-27-6"></span>*[RS\\_PER\\_00004\)](#page-8-4)*

dir)

*Description:* The [FileProxyAccessorFactory](#page-24-9) function shall be used as factory to create objects to read and write persistent memory.

<span id="page-27-7"></span>**Table 7.22: CreateFileAccessorFactory**

<span id="page-27-3"></span>**[SWS\_PER\_00148]** d The Persistency cluster shall provide an abstract class for basic file accessor operations. This class shall be called [BasicOperations](#page-27-7) and shall be defined in the ara/per/basic\_operations.h header. c*[\(RS\\_PER\\_00001,](#page-7-0)*

*Service name:* **[SWS\_PER\_00162]** d BasicOperations::tellc*[\(RS\\_PER\\_00001,](#page-7-0)*

**Return value:** pos\_type Get the current position in bytes in the file from start. *Description:* The function returns the current position in bytes in the file from start.

<span id="page-27-5"></span>**Table 7.23: BasicOperations tell**

*Service name:* **[SWS\_PER\_00163]** d BasicOperations::seekc*[\(RS\\_PER\\_00001,](#page-7-0)*

**Parameters (in):** pos\_type const pos Sets position in bytes for seek from beginning of file.

**Table 7.24: BasicOperations seek**

*Service name:* **[SWS\_PER\_00164]** d BasicOperations::seekc*[\(RS\\_PER\\_00001,](#page-7-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* void seek(off\_type const off, SeekDirection const

*Description:* The function sets the position in bytes in the file from beginning.

Please note: This operator is not a member of the FileProxyAccessor-

Sets the direction for (from Begin, End or Current

**Parameters (in):** off\_type const pos Sets the relative position for seek to start.

position).

*Description:* The function sets the position in bytes in the file in relation to the SeekDi-

**Table 7.25: BasicOperations seek**

*Service name:* **[SWS\_PER\_00106]** d BasicOperations::goodc*[\(RS\\_PER\\_00001,](#page-7-0)*

**Table 7.26: BasicOperations good**

*Service name:* **[SWS\_PER\_00107]** d BasicOperations::eofc*[\(RS\\_PER\\_00001,](#page-7-0)*

**Table 7.27: BasicOperations eof**

*Service name:* **[SWS\_PER\_00108]** d BasicOperations::failc*[\(RS\\_PER\\_00001,](#page-7-0)*

**Return value:** bool Returns true if an error occurred during operation.

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

**Return value:** bool Returns true if end of file was reached.

**Parameters (in):** SeekDirection const dir

<span id="page-28-0"></span>**7.2.2.2.3 BasicOperations::good**

*Syntax:* bool good()

<span id="page-28-1"></span>**7.2.2.2.4 BasicOperations::eof**

*Syntax:* bool eof()

<span id="page-28-2"></span>**7.2.2.2.5 BasicOperations::fail**

*Syntax:* bool fail()

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

29 of 52

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

rection.

<span id="page-28-3"></span>*[RS\\_PER\\_00004\)](#page-8-4)*

*Description:* Returns true if no error occurred.

<span id="page-28-4"></span>*[RS\\_PER\\_00004\)](#page-8-4)*

*Description:* Returns true if end of file was reached.

<span id="page-28-5"></span>*[RS\\_PER\\_00004\)](#page-8-4)*

**Return value:** bool Returns true if no error occurred.

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

*Description:* Returns true if an error occurred during operation.

<span id="page-29-4"></span>*[RS\\_PER\\_00004\)](#page-8-4)*

of the stream.

<span id="page-29-0"></span>**7.2.2.2.6 BasicOperations::bad**

*Syntax:* bool bad()

<span id="page-29-1"></span>**7.2.2.2.7 BasicOperations::operator!**

*Syntax:* bool operator!()

<span id="page-29-2"></span>**7.2.2.2.8 BasicOperations::operator bool**

*Syntax:* explicit operator bool()

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

<span id="page-29-3"></span>**7.2.2.2.9 BasicOperations::clear**

30 of 52

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Table 7.28: BasicOperations fail**

*Service name:* **[SWS\_PER\_00140]** d BasicOperations::badc*[\(RS\\_PER\\_00001,](#page-7-0)*

**Return value:** bool Returns true if an error occurred during operation

**Table 7.29: BasicOperations bad**

*Service name:* **[SWS\_PER\_00142]** d BasicOperations::operator!c

**Return value:** bool Returns true if an error occurred during operation. *Description:* Synonym of fail(). Returns true if an error occurred during operation.

**Table 7.30: BasicOperations operator!**

*Service name:* **[SWS\_PER\_00143]** d BasicOperations::operator boolc

**Return value:** bool Returns false if an error occurred during operation. *Description:* Synonym of !fail(). Returns false if an error occurred during operation.

**Table 7.31: BasicOperations operator bool**

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-29-6"></span>*[\(RS\\_PER\\_00001,](#page-7-0) [RS\\_PER\\_00004\)](#page-8-4)*

<span id="page-29-5"></span>*[\(RS\\_PER\\_00001,](#page-7-0) [RS\\_PER\\_00004\)](#page-8-4)*

*Description:* Returns true if an error occurred during operation with a loss of integrity

with a loss of integrity of the stream.

*Service name:* **[SWS\_PER\_00141]** d BasicOperations::clearc*[\(RS\\_PER\\_00001,](#page-7-0)*

**Table 7.32: BasicOperations clear**

*Service name:* **[SWS\_PER\_00144]** doperator|c*[\(RS\\_PER\\_00001,](#page-7-0) [RS\\_PER\\_00004\)](#page-8-4)*

<span id="page-30-3"></span>(BasicOperations::OpenMode const& left, BasicOperations::OpenMode const& right)

**Table 7.33: operator| for BasicOperations::OpenMode**

*Service name:* **[SWS\_PER\_00145]** doperator&c*[\(RS\\_PER\\_00001,](#page-7-0) [RS\\_PER\\_00004\)](#page-8-4)*

<span id="page-30-4"></span>(BasicOperations::OpenMode const& left, BasicOperations::OpenMode const& right)

— AUTOSAR CONFIDENTIAL —

Left OpenMode modifiers.

Right OpenMode modifiers.

Please note: This operator is not a member of the BasicOperations class.

Left OpenMode modifiers.

Right OpenMode modifiers.

Returns intersection of OpenMode modifiers.

Document ID 858: AUTOSAR\_SWS\_Persistency

Returns merged OpenMode modifiers.

<span id="page-30-2"></span>*[RS\\_PER\\_00004\)](#page-8-4)*

<span id="page-30-0"></span>**7.2.2.2.10 operator| for BasicOperations::OpenMode**

*Syntax:* BasicOperations::OpenMode operator|

OpenMode const&

OpenMode const&

*Description:* Merge all OpenMode modifiers into one OpenMode object.

*Syntax:* void clear()

*Description:* Clears error flags.

**Parameters (in):** BasicOperations::

**Parameters (in):** BasicOperations::

**Return value:** BasicOperations::

**Parameters (in):** BasicOperations::

**Parameters (in):** BasicOperations::

**Return value:** BasicOperations::

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

31 of 52

left

right

OpenMode

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

left

right

OpenMode

<span id="page-30-1"></span>**7.2.2.2.11 operator& for BasicOperations::OpenMode**

*Syntax:* BasicOperations::OpenMode operator&

OpenMode const&

OpenMode const&

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

*Description:* Intersect all OpenMode modifiers into one OpenMode object.

<span id="page-31-0"></span>**7.2.2.3 ReadAccessor class**

c*[\(RS\\_PER\\_00001,](#page-7-0) [RS\\_PER\\_00004\)](#page-8-4)*

<span id="page-31-1"></span>**7.2.2.3.1 ReadAccessor::peek**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

<span id="page-31-2"></span>**7.2.2.3.2 ReadAccessor::get**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

<span id="page-31-3"></span>**7.2.2.3.3 ReadAccessor::read**

32 of 52

*Syntax:* int\_type get()

*Syntax:* int\_type peek()

defined in the ara/per/read\_accessor.h header.

<span id="page-31-5"></span>*[RS\\_PER\\_00004\)](#page-8-4)*

**Return value:** int\_type Returns the first char. *Description:* The function peeks the first char from the buffer.

<span id="page-31-6"></span>*[RS\\_PER\\_00004\)](#page-8-4)*

**Return value:** int\_type Returns the first char. *Description:* The function gets the first char from the buffer.

<span id="page-31-4"></span>*[RS\\_PER\\_00004\)](#page-8-4)*

ara::per::BasicOperations. c*[\(RS\\_PER\\_00003\)](#page-8-3)*

<span id="page-31-9"></span>**Table 7.34: operator& for BasicOperations::OpenMode**

<span id="page-31-7"></span>**[SWS\_PER\_00169]** d The Persistency cluster shall provide an abstract class for read accessor operations. This class shall be called [ReadAccessor](#page-31-9) and shall be

<span id="page-31-8"></span>**[SWS\_PER\_00131]** d The [ReadAccessor](#page-31-9) class shall inherit from class

*Service name:* **[SWS\_PER\_00167]** d ReadAccessor::peekc*[\(RS\\_PER\\_00001,](#page-7-0)*

**Table 7.35: ReadAccessor peek**

*Service name:* **[SWS\_PER\_00168]** d ReadAccessor::getc*[\(RS\\_PER\\_00001,](#page-7-0)*

**Table 7.36: ReadAccessor get**

*Service name:* **[SWS\_PER\_00165]** d ReadAccessor::readc*[\(RS\\_PER\\_00001,](#page-7-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

Please note: This operator is not a member of the BasicOperations class.

*Syntax:* pos\_type read(char\* const s,

that were read.

<span id="page-32-3"></span>*[RS\\_PER\\_00004\)](#page-8-4)*

char const delim) **Parameters (in):** char const delim Char that is used as delimiter.

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

<span id="page-32-0"></span>**7.2.2.3.4 ReadAccessor::getline**

**Parameters (inout):** None

**Exceptions:** None

**Parameters (in):** None **Parameters (inout):** None

**Exceptions:** None

**Parameters (inout):** ReadAccessor&

ifstream

<span id="page-32-2"></span>**7.2.2.3.6 getline**

33 of 52

<span id="page-32-1"></span>**7.2.2.3.5 ReadAccessor::operator»**

std::size\_t const n) **Parameters (in):** char\* const s Destination pointer for read bytes. **Parameters (in):** std::size\_t const n Number of bytes that should be read.

**Return value:** pos\_type Returns the actual number of read bytes.

*Description:* The function reads n bytes into char pointer and returns actual number

**Table 7.37: ReadAccessor read**

*Service name:* **[SWS\_PER\_00119]** d ReadAccessor::getlinec*[\(RS\\_PER\\_00001,](#page-7-0)*

**Parameters (out):** std::string& string Destination for next string that will be read.

<span id="page-32-4"></span>**Table 7.38: ReadAccessor getline**

*Service name:* **[SWS\_PER\_00160]** d ReadAccessor::operator»c

**Table 7.39: ReadAccessor operator»**

<span id="page-32-5"></span>std::string& string, char const delim)

— AUTOSAR CONFIDENTIAL —

ReadAccessor to be read from.

Document ID 858: AUTOSAR\_SWS\_Persistency

*Service name:* **[SWS\_PER\_00161]** dgetlinec*[\(RS\\_PER\\_00001,](#page-7-0) [RS\\_PER\\_00004\)](#page-8-4) Syntax:* ReadAccessor& getline(ReadAccessor& ifstream,

**Parameters (out):** std::string& string Destination for next string that will be read.

*Syntax:* ReadAccessor& getline(std::string& string,

**Return value:** ReadAccessor& Returns the ReadAccessor object. *Description:* The function reads the next string and stores it in string.

*[\(RS\\_PER\\_00001,](#page-7-0) [RS\\_PER\\_00004\)](#page-8-4) Syntax:* ReadAccessor& operator»(std::string& string)

**Return value:** ReadAccessor& Returns the ReadAccessor object. *Description:* The operator reads the next string and stores it in string.

**Parameters (in):** char const delim Char that is used as delimiter.

**Parameters (out):** std::string& string Destination for next string that will be read.

**Exceptions:** None

c*[\(RS\\_PER\\_00003\)](#page-8-3)*

*[RS\\_PER\\_00004\)](#page-8-4)*

<span id="page-33-1"></span>**7.2.2.5 WriteAccessor class**

<span id="page-33-2"></span>**7.2.2.5.1 WriteAccessor::fsync**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

<span id="page-33-3"></span>**7.2.2.5.2 WriteAccessor::write**

34 of 52

*Syntax:* void fsync()

age.

<span id="page-33-5"></span>*[RS\\_PER\\_00004\)](#page-8-4)*

ara::per::BasicOperations. c*[\(RS\\_PER\\_00003\)](#page-8-3)*

<span id="page-33-4"></span>*[RS\\_PER\\_00004\)](#page-8-4)*

<span id="page-33-0"></span>**7.2.2.4 ReadWriteAccessor class**

**Return value:** ReadAccessor& Returns the ReadAccessor object.

<span id="page-33-8"></span>shall be defined in the ara/per/read\_write\_accessor.h header.

ara::per::ReadAccessor and ara::per::WriteAccessor. c*[\(RS\\_PER\\_00003\)](#page-8-3)*

*Description:* The operator reads the next string from ifstream and stores it in string.

**Table 7.40: getline**

<span id="page-33-6"></span>**[SWS\_PER\_00170]** d The Persistency cluster shall provide an abstract class for read/write accessor operations. This class shall be called [ReadWriteAccessor](#page-33-10) and

**[SWS\_PER\_00129]** d The [ReadWriteAccessor](#page-33-10) class shall inherit from class

<span id="page-33-11"></span><span id="page-33-7"></span>**[SWS\_PER\_00171]** d The Persistency cluster shall provide an abstract class for write accessor operations. This class shall be called [WriteAccessor](#page-33-11) and shall be defined in the ara/per/write\_accessor.h header. c*[\(RS\\_PER\\_00001,](#page-7-0)*

<span id="page-33-9"></span>**[SWS\_PER\_00130]** d The [WriteAccessor](#page-33-11) class shall inherit from class

*Service name:* **[SWS\_PER\_00122]** d WriteAccessor::fsyncc*[\(RS\\_PER\\_00001,](#page-7-0)*

*Description:* The function flushes and force the OS to write its data to persistent stor-

**Table 7.41: WriteAccessor fsync**

*Service name:* **[SWS\_PER\_00166]** d WriteAccessor::writec*[\(RS\\_PER\\_00001,](#page-7-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-33-10"></span>Please note: This function is not a member of the ReadAccessor class.

*Syntax:* pos\_type write(char const\* const s, std::size\_t const

*Description:* The function writes n bytes from s and returns actual number of written

**Table 7.42: WriteAccessor write**

*Service name:* **[SWS\_PER\_00124]** d WriteAccessor::flushc*[\(RS\\_PER\\_00001,](#page-7-0)*

**Table 7.43: WriteAccessor flush**

*Service name:* **[SWS\_PER\_00125]** d WriteAccessor::operator«c

<span id="page-34-4"></span>**Table 7.44: WriteAccessor operator«**

*Service name:* **[SWS\_PER\_00126]** d WriteAccessor::operator«c

— AUTOSAR CONFIDENTIAL —

The string to be put into the WriteAccessor.

Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* WriteAccessor& operator«(std::string const& string)

<span id="page-34-3"></span>*[\(RS\\_PER\\_00001,](#page-7-0) [RS\\_PER\\_00004\)](#page-8-4)*

**Return value:** WriteAccessor& Returns the WriteAccessor object.

*[\(RS\\_PER\\_00001,](#page-7-0) [RS\\_PER\\_00004\)](#page-8-4) Syntax:* WriteAccessor& operator«(WriteAccessor& (\*op)(WriteAccessor&))

**Return value:** WriteAccessor& Returns the WriteAccessor object.

*Description:* The operator writes string to the WriteAccessor.

n)

bytes.

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

<span id="page-34-0"></span>**7.2.2.5.3 WriteAccessor::flush**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

*Syntax:* void flush()

<span id="page-34-1"></span>**7.2.2.5.4 WriteAccessor::operator«**

**Parameters (in):** std::string const&

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

35 of 52

string

**Parameters (in):** char const\* const s Source of bytes to write. **Parameters (in):** std::size\_t const n Number of bytes to write.

<span id="page-34-2"></span>*[RS\\_PER\\_00004\)](#page-8-4)*

*Description:* The function passes write buffer to OS.

**Return value:** pos\_type Number of actual written bytes.

*Description:* Operator overload for endl and flush (see below).

*Syntax:* WriteAccessor& endl(WriteAccessor&)

*Syntax:* WriteAccessor& flush(WriteAccessor&)

*Description:* The functions flush calls flush().

<span id="page-35-0"></span>**7.2.2.5.5 endl**

<span id="page-35-1"></span>**7.2.2.5.6 flush**

36 of 52

**Parameters (in):** None

**Parameters (out):** None **Exceptions:** None

**Parameters (in):** None

**Parameters (out):** None **Exceptions:** None

<span id="page-35-2"></span>**Table 7.45: WriteAccessor operator«**

**Table 7.46: endl**

**Table 7.47: flush**

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Service name:* **[SWS\_PER\_00128]** d flushc*[\(RS\\_PER\\_00001,](#page-7-0) [RS\\_PER\\_00004\)](#page-8-4)*

**Parameters (inout):** WriteAccessor& WriteAccessor object to be modified.

**Return value:** WriteAccessor& Returns the WriteAccessor object.

<span id="page-35-3"></span>Please note: This function is not a member of the WriteAccessor class.

Please note: This function is not a member of the WriteAccessor class.

*Service name:* **[SWS\_PER\_00127]** d endlc*[\(RS\\_PER\\_00001,](#page-7-0) [RS\\_PER\\_00004\)](#page-8-4)*

**Parameters (inout):** WriteAccessor& WriteAccessor object to be modified.

**Return value:** WriteAccessor& Returns the WriteAccessor object. *Description:* The function writes newline to the file and calls flush().

> Physical Storage Error

Exception

<span id="page-36-3"></span>**[SWS\_PER\_00172]** d The Persistency cluster shall provide exception classes as defined in this chapter. These classes shall be defined in the

Error

<span id="page-36-6"></span>To check which API can throw the [LogicErrorException](#page-36-6) exception check the Ex-

*Service name:* **[SWS\_PER\_00173]** dLogicErrorException Constructorc

*Description:* The [LogicErrorException](#page-36-6) class shall provide an exception which

**Table 7.48: LogicErrorException Constructor**

— AUTOSAR CONFIDENTIAL —

can be thrown by functions defined within the ara::per package. This

Document ID 858: AUTOSAR\_SWS\_Persistency

exception is raised when logical errors occur during runtime.

(const std::string& message);

Exception

Storage Location NotFound Exception

ara/per/per\_exceptions.h header. c*[\(RS\\_AP\\_00116,](#page-6-7) [RS\\_AP\\_00118\)](#page-6-9)*

KeyValueStorage::KeyValueStorage no yes yes KeyValueStorage::~KeyValueStorage no no no KeyValueStorage::GetAllKeys yes no yes KeyValueStorage::HasKey no no no KeyValueStorage::GetValue yes no no KeyValueStorage::SetValue yes no yes KeyValueStorage::RemoveKey no no no KeyValueStorage::RemoveAllKeys no no no KeyValueStorage::SyncToStorage yes no yes

<span id="page-36-5"></span>**[SWS\_PER\_00500] Exceptions mapping table** d

Exceptions Logic

<span id="page-36-0"></span>**7.2.3 Exceptions**

c*[\(RS\\_PER\\_00002\)](#page-7-1)*

<span id="page-36-1"></span>**7.2.3.1 LogicErrorException class**

ceptions mapping table chapter [\(subsection 7.2.3\)](#page-36-0).

<span id="page-36-4"></span>*[\(RS\\_AP\\_00118\)](#page-6-9)*

**Parameters (in):** const std::string& Error message.

<span id="page-36-2"></span>**7.2.3.1.1 LogicErrorException Constructor**

*Syntax:* LogicErrorException

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

37 of 52

<span id="page-37-0"></span>**7.2.3.1.2 LogicErrorException::what**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

38 of 52

*Syntax:* const char\* what();

<span id="page-37-4"></span>tion.

**Return value:** const char\* Reason of exception.

<span id="page-37-1"></span>**7.2.3.2 StorageLocationNotFoundException class**

*Service name:* **[SWS\_PER\_00132]** dLogicErrorException::whatc*[\(RS\\_AP\\_00118\)](#page-6-9)*

*Description:* This method gives access to the error message contained in the excep-

**Table 7.49: LogicErrorException::what**

<span id="page-37-7"></span>To check which API can throw the [StorageLocationNotFoundException](#page-37-7) excep-

*Service name:* **[SWS\_PER\_00174]** dStorageLocationNotFoundException Con-

*Description:* The [StorageLocationNotFoundException](#page-37-7) class shall provide an

found or not configured in the AUTOSAR model.

**Table 7.50: StorageLocationNotFoundException Constructor**

*Service name:* **[SWS\_PER\_00133]** dStorageLocationNotFoundException::whatc

*Description:* This method gives access to the error message contained in the excep-

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

exception which will be thrown if the requested storage location is not

(const std::string& location);

tion check the Exceptions mapping table chapter [\(subsection 7.2.3\)](#page-36-0).

<span id="page-37-2"></span>**7.2.3.2.1 StorageLocationNotFoundException Constructor**

<span id="page-37-6"></span>structorc*[\(RS\\_AP\\_00118\)](#page-6-9)*

*Syntax:* StorageLocationNotFoundException

**Parameters (in):** const std::string& Error message.

<span id="page-37-3"></span>**7.2.3.2.2 StorageLocationNotFoundException::what**

<span id="page-37-5"></span>*[\(RS\\_AP\\_00118\)](#page-6-9)*

**Return value:** const char\* Reason of exception.

*Syntax:* const char\* what();

tion.

**Table 7.51: StorageLocationNotFoundException::what**

<span id="page-38-7"></span>To check which API can throw the [PhysicalStorageErrorException](#page-38-7) exception

*Service name:* **[SWS\_PER\_00175]** dPhysicalStorageErrorException Con-

*Description:* The [PhysicalStorageErrorException](#page-38-7) class shall provide an ex-

**Table 7.52: PhysicalStorageErrorException Constructor**

*Service name:* **[SWS\_PER\_00134]** dPhysicalStorageErrorException::whatc

*Description:* This method gives access to the error message contained in the excep-

**Table 7.53: PhysicalStorageErrorException::what**

<span id="page-38-4"></span>**[SWS\_PER\_UNUSED]** d These requirements are not applicable to this specification. c*[\(RS\\_AP\\_00111,](#page-6-10) [RS\\_AP\\_00113,](#page-6-11) [RS\\_AP\\_00114,](#page-6-12) [RS\\_AP\\_00119,](#page-6-13) [RS\\_AP\\_00120,](#page-6-14) [RS\\_AP\\_00121,](#page-6-15) [RS\\_AP\\_00122,](#page-6-16) [RS\\_AP\\_00124,](#page-7-2) [RS\\_AP\\_00125,](#page-7-3) [RS\\_UCM\\_00004,](#page-9-4)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

ception which is thrown if a severe error which might happen during the operation, such as out of memory or writing/reading to the storage return

(const std::string& message);

check the Exceptions mapping table chapter [\(subsection 7.2.3\)](#page-36-0).

<span id="page-38-6"></span>structorc*[\(RS\\_AP\\_00118\)](#page-6-9)*

<span id="page-38-1"></span>**7.2.3.3.1 PhysicalStorageErrorException Constructor**

*Syntax:* PhysicalStorageErrorException

**Parameters (in):** const std::string& Error message.

an error.

<span id="page-38-2"></span>**7.2.3.3.2 PhysicalStorageErrorException::what**

*Syntax:* const char\* what();

tion.

<span id="page-38-3"></span>**A Not applicable requirements**

<span id="page-38-5"></span>*[\(RS\\_AP\\_00118\)](#page-6-9)*

**Return value:** const char\* Reason of exception.

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

39 of 52

<span id="page-38-0"></span>**7.2.3.3 PhysicalStorageErrorException class**

*[RS\\_UCM\\_00005,](#page-9-5) [RS\\_UCM\\_00006,](#page-9-6) [RS\\_UCM\\_00007,](#page-9-7) [RS\\_UCM\\_00008,](#page-9-8) [RS\\_UCM\\_00010,](#page-9-9) [RS\\_UCM\\_00011,](#page-10-2) [RS\\_UCM\\_00012,](#page-10-3) [RS\\_UCM\\_00013,](#page-10-4) [RS\\_UCM\\_00014,](#page-10-5) [RS\\_UCM\\_00015,](#page-10-6) [RS\\_UCM\\_00016,](#page-10-7) [RS\\_UCM\\_00017,](#page-10-8) [RS\\_UCM\\_00018,](#page-10-9) [RS\\_UCM\\_00019,](#page-10-10) [RS\\_UCM\\_00020,](#page-10-11) [RS\\_UCM\\_00021,](#page-10-12)*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure *Note* This meta-class represents the ability to support the formal modeling of application

**Tags:** atp.Status=draft; atp.recommendedPackage=AdaptiveApplicationSw

*CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*,

0..1 aggr This aggregation represents the internal behavior

the AUTOSAR adaptive platform.

Point.shortLabel; atp.Status=draft vh.latestBindingTime=preCompileTime

0..1 aggr The properties of this AutosarDataType.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=internalBehavior, variation

<span id="page-39-1"></span>of the AdaptiveApplicationSwComponentType for

Document ID 858: AUTOSAR\_SWS\_Persistency

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

<span id="page-39-2"></span>**Table B.1: AdaptiveApplicationSwComponentType**

**Table B.2: AutosarDataType**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* Abstract base class for user defined AUTOSAR data types for ECU software. *Base ARElement*, *ARObject*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-50-1)*

*Subclasses AbstractImplementationDataType*, *ApplicationDataType*

software on the AUTOSAR adaptive platform. Consequently, it shall only be used on

*[RS\\_UCM\\_00022,](#page-10-13) [RS\\_UCM\\_00023,](#page-10-14) [RS\\_UCM\\_00024,](#page-10-15) [RS\\_UCM\\_00025\)](#page-10-16)*

directly in the scope of describing specific meta-model semantics.

<span id="page-39-0"></span>**B Mentioned Class Tables**

ComponentTypes

AdaptiveSwcIn ternalBehavior

*Class AutosarDataType* **(abstract)**

SwDataDefPro

ps

*Attribute Type Mul. Kind Note*

internalBeh avior

swDataDef Props

40 of 52

*Class* **AdaptiveApplicationSwComponentType**

the AUTOSAR adaptive platform.

*[Referrable](#page-50-1)*, *SwComponentType*

*Attribute Type Mul. Kind Note*

*Class* **CryptoNeed**

primitiveFa mily

*Attribute Type Mul. Kind Note*

*Class* **CryptoNeedToCryptoJobMapping**

*Attribute Type Mul. Kind Note*

*Class* **ImplementationDataType**

dynamicArr aySizeProfil

e

41 of 52

job.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* This meta-class represents a statement regarding the applicable crypto use case.

**Tags:** atp.Status=draft; atp.recommendedPackage=CryptoNeeds *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*,

<span id="page-40-0"></span>*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-50-1)*

**Table B.3: CryptoNeed**

*Note* This meta-class represents the ability to define a mapping from crypto need to crypto

cryptoJob CryptoJob 1 ref This represents the crypto job part of the mapping

**Table B.4: CryptoNeedToCryptoJobMapping**

*Blueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-39-2)*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-50-1)*

— AUTOSAR CONFIDENTIAL —

String 0..1 attr Specifies the profile which the array will follow in

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Crypto

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-50-1)*

**Tags:** atp.ManifestKind=MachineManifest; atp.Status=draft

cryptoNeed [CryptoNeed](#page-40-0) 1 ref This represents the crypto need part of the

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes *Note* Describes a reusable data type on the implementation level. This will typically

**Tags:** atp.recommendedPackage=ImplementationDataTypes *Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *Atp*

correspond to a typedef in C-code.

*Attribute Type Mul. Kind Note*

String 1 attr This attribute represents the ability to specify the

<span id="page-40-1"></span>**Tags:** atp.Status=draft

algorithm family of the crypto need.

from crypto need to crypto job.

mapping from crypto need to crypto job.

case this data type is a variable size array.

Document ID 858: AUTOSAR\_SWS\_Persistency

**Tags:** atp.Status=draft

<span id="page-40-2"></span>**Tags:** atp.Status=draft

\* aggr Specifies an element of an array, struct, or union

ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a

ImplementationDataType representing a structure.

**Tags:** vh.latestBindingTime=preCompileTime

AUTOSAR toolchain is supposed to trigger data

Document ID 858: AUTOSAR\_SWS\_Persistency

data type.

SymbolProps 0..1 aggr This represents the SymbolProps for the

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

**Table B.5: ImplementationDataType**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

delete The update strategy is to delete all values on the level of the respective collection.

keepExisting The update strategy is to keep the existing values on the level of the respective

**Table B.6: PersistencyCollectionLevelUpdateStrategyEnum**

— AUTOSAR CONFIDENTIAL —

*Note* This enumeration provides possible values for the update strategy on

*Enumeration* **PersistencyCollectionLevelUpdateStrategyEnum**

interface/database level.

**Tags:** atp.Status=draft

collection.

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=0

*Literal Description*

The aggregation of

**Stereotypes:** atpVariation

ImplementationDataType.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

<span id="page-41-0"></span>type definitions.

*Attribute Type Mul. Kind Note*

Implementatio nDataTypeEle

ment

subElement (ordered)

symbolProp

s

42 of 52

*Class* **PersistencyDataElement**

updateStrat

dataElemen

t

43 of 52

egy

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Class* **PersistencyDataProvidedComSpec**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Base ARObject*, *PPortComSpec*

initValue ValueSpecifica tion

<span id="page-42-1"></span>redundancy [PersistencyRe](#page-48-1)

[m](#page-48-1)

[PersistencyDat](#page-42-2) [aElement](#page-42-2)

[dundancyEnu](#page-48-1)

[PersistencyEle](#page-43-4) [mentLevelUpd](#page-43-4) [ateStrategyEn](#page-43-4)

[um](#page-43-4)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

PersistencyDataElement represents also a key of the deployed PersistencyKeyValueDatabase and provides an initial value.

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*,

*Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-50-1)*

*Note* This meta-class represents the ability to formally specify a piece of data that is subject

**Table B.7: PersistencyDataElement**

*Note* This meta-class represents the ability to define port-specific attributes for supporting

**Table B.8: PersistencyDataProvidedComSpec**

— AUTOSAR CONFIDENTIAL —

1 ref This refrence represents the

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ComSpec

use cases of data persistency on the provided side.

<span id="page-42-2"></span>to persistency in the context of the enclosing PersistencyKeyValueDatabaseInterface.

1 attr This attribute shall be used to specify the update

PersistencyDataElement for which the PersistencyDataProvidedComSpec applies.

initial value for the PersistencyDataElement

Document ID 858: AUTOSAR\_SWS\_Persistency

0..1 aggr This aggregation represents the definition of an

PersistencyDataProvidedComSpec

0..1 attr This attribute represents a requirement towards the redundancy of storage.

referenced by the enclosing

<span id="page-42-0"></span>strategy of the respective PersistencyDataElement.

*Class* **PersistencyDataRequiredComSpec**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Enumeration* **PersistencyElementLevelUpdateStrategyEnum**

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=0

overwrite The update strategy is to overwrite the respective data item.

**Tags:** atp.Status=draft

*Base ARObject*, *RPortComSpec*

<span id="page-43-1"></span>initValue ValueSpecifica tion

*Literal Description*

*Class* **PersistencyFile**

44 of 52

deployment level.

Package=PersistencyFiles

*Attribute Type Mul. Kind Note*

[PersistencyDat](#page-42-2) [aElement](#page-42-2)

<span id="page-43-2"></span>dataElemen

t

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ComSpec

use cases of data persistency on the required side.

*Note* This meta-class represents the ability to define port-specific attributes for supporting

**Table B.9: PersistencyDataRequiredComSpec**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* This enumeration provides possible values for the update strategy on element level.

delete The update strategy is to delete the value of the respective data item.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Persistency *Note* This meta-class represents the model of a file as part of the persistency on

keepExisting The update strategy is to keep the existing value of the respective data item.

<span id="page-43-3"></span>**Table B.10: PersistencyElementLevelUpdateStrategyEnum**

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-50-1)*, *UploadablePackageElement*

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.ManifestKind=ApplicationManifest; atp.Status=draft; atp.recommended

Document ID 858: AUTOSAR\_SWS\_Persistency

1 ref This refrence represents the

**Tags:** atp.Status=draft

<span id="page-43-4"></span>**Tags:** atp.Status=draft

<span id="page-43-0"></span>PersistencyDataElement for which the PersistencyDataRequiredComSpec applies.

initial value for the PersistencyDataElement

0..1 aggr This aggregation represents the definition of an

PersistencyDataRequiredComSpec

referenced by the enclosing

*Attribute Type Mul. Kind Note*

[PersistencyEle](#page-43-4) [mentLevelUpd](#page-43-4) [ateStrategyEn](#page-43-4)

[um](#page-43-4)

*Class* **PersistencyFileArray**

PersistencyFileProxyInterface.

Package=PersistencyFileArrays

*Attribute Type Mul. Kind Note*

[PersistencyCol](#page-41-0) [lectionLevelUp](#page-41-0) [dateStrategyE](#page-41-0)

[num](#page-41-0)

*Class* **PersistencyFileProxy**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-50-1)*

updateStrat

updateStrat

egy

45 of 52

egy

<span id="page-44-3"></span>contentUri UriString 0..1 attr This attribute represents the URI that identifies the

<span id="page-44-0"></span>**Table B.11: PersistencyFile**

*Note* This meta-class comes with the ability to define an array of single files that creates the deployment-side counterpart to a PortPrototype typed by a

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-50-1)*, *UploadablePackageElement*

file [PersistencyFile](#page-43-3) \* aggr This aggregation represents the collection of files

uri UriString 1 attr This attribute holds the storage location for the

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

a whole.

system.

<span id="page-44-1"></span>**Table B.12: PersistencyFileArray**

*Note* This meta-class has the ability to represent a file at design time such that it is possible to configure the behavior for accessing the represented file at run-time.

<span id="page-44-2"></span>contentUri UriString 1 attr This attribute represents the URI that identifies the

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.ManifestKind=ApplicationManifest; atp.Status=draft; atp.recommended

**Tags:** atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Persistency

system.

**Tags:** atp.Status=draft

<span id="page-44-4"></span>fileName String 1 attr This attribute holds filename part of the storage

initial content of the PersistencyFile.

1 attr This attribute can be used to specify the update

strategy of the respective PersistencyFile.

aggregated by the PersistencyFileArray.

strategy of the respective PersistencyFileArray as

PersistencyFileArray, e.g. a directory on the file

1 attr This attribute can be used to specify the update

initial content of the PersistencyFile.

Document ID 858: AUTOSAR\_SWS\_Persistency

location for the PersistencyFile, e.g. file on the file

location for the PersistencyFileProxy, e.g. file on

strategy of the respective PersistencyFileProxy.

1 attr This attribute can be used to specify the update

*Attribute Type Mul. Kind Note*

[PersistencyEle](#page-43-4) [mentLevelUpd](#page-43-4) [ateStrategyEn](#page-43-4)

*Class* **PersistencyFileProxyInterface**

persistency use cases for files.

*Attribute Type Mul. Kind Note*

[um](#page-43-4)

encoding BaseTypeEnco

fileProxy [PersistencyFile](#page-44-1) [Proxy](#page-44-1)

<span id="page-45-2"></span>maxNumber OfFiles

updateStrat

egy

46 of 52

dingString

[PersistencyCol](#page-41-0) [lectionLevelUp](#page-41-0) [dateStrategyE](#page-41-0)

[num](#page-41-0)

updateStrat

egy

<span id="page-45-1"></span>fileName String 1 attr This attribute holds filename part of the storage

<span id="page-45-0"></span>**Table B.13: PersistencyFileProxy**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* This meta-class provides the ability to implement a PortInterface for supporting

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

*PersistencyInterface*, *PortInterface*, *[Referrable](#page-50-1)*

the file system.

**Tags:** atp.Status=draft; atp.recommendedPackage=PersistencyFileProxyInterfaces

*CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*,

0..1 attr This attribute supports the definition of an

encoding of the corresponding physical files.

The possible values of this attribute may be partially standardized by AUTOSAR. But it is also possible to extend the set of values in a custom way (provided that the custom values use a notation that ensures the absence of clashes with further extensions of the standardized values, e.g.

by using a company-specific prefix).

PersistencyFileProxys in the context of the enclosing PersistencyFileProxyInterface.

bound for the handling of files at run-time in the

\* aggr This aggregation represents the collection of

**Tags:** atp.Status=draft

context of the enclosing PersistencyFileProxyInterface.

strategy of the respective

1 attr This attribute can be used to specify the update

PersistencyFileProxyInterface as a whole.

Document ID 858: AUTOSAR\_SWS\_Persistency

PositiveInteger 0..1 attr This attribute represents the definition of an upper

**Table B.14: PersistencyFileProxyInterface**

— AUTOSAR CONFIDENTIAL —

*Class* **PersistencyKeyValueDatabase**

*Attribute Type Mul. Kind Note*

*Class* **PersistencyKeyValueDatabaseInterface**

*Attribute Type Mul. Kind Note*

[PersistencyDat](#page-42-2) [aElement](#page-42-2)

[Implementatio](#page-40-2) [nDataType](#page-40-2)

[PersistencyCol](#page-41-0) [lectionLevelUp](#page-41-0) [dateStrategyE](#page-41-0)

[num](#page-41-0)

persistency use cases for data.

[PersistencyKe](#page-47-1) [yValuePair](#page-47-1)

[PersistencyCol](#page-41-0) [lectionLevelUp](#page-41-0) [dateStrategyE](#page-41-0)

[num](#page-41-0)

Interfaces

level.

keyValuePa

<span id="page-46-2"></span>updateStrat

<span id="page-46-5"></span>dataElemen

<span id="page-46-4"></span>dataTypeFo rSerializatio

<span id="page-46-3"></span>updateStrat

t

n

egy

47 of 52

ir

egy

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Persistency

Package=PersistencyKeyValueDatabases

*Note* This meta-class represents the ability to model a key/value data base on deployment

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-50-1)*, *UploadablePackageElement*

uri UriString 0..1 attr This attribute holds the storage location for the

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* This meta-class provides the ability to implement a PortInterface for supporting

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

*PersistencyInterface*, *PortInterface*, *[Referrable](#page-50-1)*

**Table B.15: PersistencyKeyValueDatabase**

**Tags:** atp.Status=draft; atp.recommendedPackage=PersistencyKeyValueDatabase

*CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*,

\* ref This reference identifies

whole.

— AUTOSAR CONFIDENTIAL —

\* aggr This aggregation represents the collection of

the types already referenced as PersistencyDataElement.

1 attr This attribute shall be used to specify the update

PersistencyKeyValueDatabaseInterface as a

Document ID 858: AUTOSAR\_SWS\_Persistency

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

strategy of the respective

PersistencyDataElements in the context of the enclosing PersistencyKeyValueDatabaseInterface.

ImplementationDataTypes that shall be supported for storing in a key-value data base in addition to

**Tags:** atp.ManifestKind=ApplicationManifest; atp.Status=draft; atp.recommended

<span id="page-46-0"></span>\* aggr This aggregation represents the key-value-pairs

1 attr This attribute can be used to specify the update

PersistencyKeyValueDatabase as a whole.

PersistencyKeyValueDatabase / PersistencyFile,

owned by the enclosing PersistencyKeyValueDatabase

**Tags:** atp.Status=draft

strategy of the respective

<span id="page-46-1"></span>e.g. file on the file system.

*Attribute Type Mul. Kind Note*

of the deployment of persistency.

*Class* **PersistencyPortPrototypeToFileArrayMapping**

*Attribute Type Mul. Kind Note*

[PersistencyFile](#page-44-0)

[Array](#page-44-0)

*Attribute Type Mul. Kind Note*

[PersistencyEle](#page-43-4) [mentLevelUpd](#page-43-4) [ateStrategyEn](#page-43-4)

[Implementatio](#page-40-2) [nDataType](#page-40-2)

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-50-1)*

*Class* **PersistencyKeyValuePair**

<span id="page-47-2"></span>initValue ValueSpecifica tion

[um](#page-43-4)

updateStrat

<span id="page-47-3"></span>valueDataT

persistency FileArray

portPrototyp

e

48 of 52

egy

ype

<span id="page-47-1"></span>**Table B.16: PersistencyKeyValueDatabaseInterface**

*Note* This meta-class represents the ability to formally model a key-value pair in the context

**Table B.17: PersistencyKeyValuePair**

*Note* This meta-class represents the ability to define a mapping between an array of files

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-50-1)*, *UploadablePackageElement*

files.

[PortPrototype](#page-49-0) 0..1 iref This reference represents the mapped

process [Process](#page-49-1) 1 ref This reference represents the process required as

**Table B.18: PersistencyPortPrototypeToFileArrayMapping**

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.ManifestKind=ApplicationManifest; atp.Status=draft; atp.recommended

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Persistency

on deployment level to a given PortPrototype.

Package=PersistentFileProxyToFileMappings

1 aggr This aggregation represents the ability to define an

1 attr This attribute can be used to specify the update

1 ref This reference represents the data type applicable for the value of the key-value pair.

1 ref This reference represents the mapped array of

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

context for the mapping.

**Tags:** atp.Status=draft

Document ID 858: AUTOSAR\_SWS\_Persistency

PortPrototype.

**Tags:** atp.Status=draft

<span id="page-47-0"></span>**Tags:** atp.Status=draft

strategy of the respective PersistencyKeyValuePair.

initial value for the value side of the key-value pair.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Persistency

**Tags:** atp.ManifestKind=ApplicationManifest; atp.Status=draft

*Class* **PersistencyPortPrototypeToKeyValueDatabaseMapping**

*Attribute Type Mul. Kind Note*

[PersistencyKe](#page-46-0) [yValueDatabas](#page-46-0)

*Enumeration* **PersistencyRedundancyEnum**

**Tags:** atp.Status=draft

to integrator decisions.

element with respect to redundancy.

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=0

[e](#page-46-0)

*Literal Description*

keyValueSt orage

portPrototyp

e

49 of 52

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Persistency

and a key value database used in a persistent storage.

*Note* This meta-class represents the ability to define a mapping between a PortPrototype

Package=PersistentPortPrototypeToKeyValueDatabaseMappings *Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-50-1)*, *UploadablePackageElement*

**Tags:** atp.ManifestKind=ApplicationManifest; atp.Status=draft; atp.recommended

<span id="page-48-0"></span>storage.

process [Process](#page-49-1) 1 ref This reference represents the process required for

**Table B.19: PersistencyPortPrototypeToKeyValueDatabaseMapping**

none This value represents the requirement that a piece of data to be stored persistently

<span id="page-48-2"></span>redundant This value represents the requirement that a piece of data to be stored persistently

**Table B.20: PersistencyRedundancyEnum**

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

The nature of the redundant persistent storage is not further qualified and subject

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ComSpec *Note* This meta-class provides a way to specify the behavior of a given persistent data

shall not end up in a redundant persistent storage facility.

shall end up in a redundant persistent storage facility.

1 ref This reference represents the mapped key-value

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

context of the mapping.

<span id="page-48-1"></span>**Tags:** atp.Status=draft

[PortPrototype](#page-49-0) 0..1 iref This reference represents the affected Persistency PortPrototype

*Class PortPrototype* **(abstract)**

clientServer Annotation

delegatedP ortAnnotatio

ioHwAbstra ctionServer Annotation

modePortA nnotation

nvDataPort Annotation

parameterP ortAnnotatio

portPrototyp eProps

senderRece iverAnnotati

triggerPortA nnotation

application ModeMachi

ne

50 of 52

*Class* **Process**

n

n

on

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

the conditional existence of ports.

*Referrable*, *[Referrable](#page-50-1)*

*Attribute Type Mul. Kind Note*

ClientServerAn notation

DelegatedPort Annotation

IoHwAbstractio nServerAnnota

ModePortAnno

NvDataPortAn notation

ParameterPort Annotation

PortPrototypeP

SenderReceiv erAnnotation

TriggerPortAnn

Package=Processes

*Attribute Type Mul. Kind Note*

ModeDeclarati onGroupProtot

ype

otation

tion

tation

rops

<span id="page-49-0"></span>The aggregation of PortPrototypes is subject to variability with the purpose to support

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this mode port.

\* aggr Annotations on this non voilatile data port.

0..1 aggr This attribute allows for the definition of further

sender/receiver communication.

0..1 aggr Set of ApplicationStates (Modes) that are defined

Document ID 858: AUTOSAR\_SWS\_Persistency

qualification of the semantics of a PortPrototype.

\* aggr Annotations on this parameter port.

**Tags:** atp.Status=draft

\* aggr Collection of annotations of this ports

\* aggr Annotations on this trigger port.

<span id="page-49-1"></span>**Table B.21: PortPrototype**

*Note* This meta-class provides information required to execute the referenced executable.

*Base ARElement*, *ARObject*, *AtpClassifier*, *CollectableElement*, *Identifiable*, *Multilanguage*

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.ManifestKind=ApplicationManifest; atp.Status=draft; atp.recommended

for the process.

**Tags:** atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Process

*Referrable*, *PackageableElement*, *[Referrable](#page-50-1)*

\* aggr Annotation of this PortPrototype with respect to client/server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *Multilanguage*

design-time representation for the Process that

*Attribute Type Mul. Kind Note*

LogTraceDefa ultLogLevelEn

LogTraceLogM odeEnum

ModeDepende ntStartupConfi

g

*Base ARObject*

51 of 52

*Class Referrable* **(abstract)**

namespace borders).

*Attribute Type Mul. Kind Note*

um

logTraceDef aultLogLeve

logTraceFil ePath

logTraceLo gMode

logTracePro cessDesc

logTracePro cessId

modeDepen dentStartup Config

l

design ProcessDesign 0..1 ref This reference represents the identification of the

executable Executable 0..1 ref Reference to executable that is executed in the

process.

UriString 0..1 attr This attribute defines the destination file to which

String 0..1 attr This attribute identifies the process in the log and

\* aggr Applicable startup configurations.

**Tags:** atp.Status=draft

String 0..1 attr This attribute can be used to describe the

<span id="page-50-1"></span>**Table B.22: Process**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClient

<span id="page-50-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the

— AUTOSAR CONFIDENTIAL —

DebounceAlgorithmProps, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, EventHandler, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, LinSlaveConfigIdent, ModeTransition, *Multilanguage*

ServerEntry, BswVariableAccess, CouplingPortTrafficClassAssignment, Diagnostic

*Referrable*, PncMappingIdent, *SingleLanguageReferrable*, SocketConnectionBundle, SomeipRequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

reference.

*Note* Instances of this class can be referred to by their identifier (while adhering to

owns the reference.

**Tags:** atp.Status=draft

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

0..1 attr This attribute allows to set the initial log reporting

the logging information is passed.

messages provided by the process.

0..1 attr This attribute defines the destination of log

message in more detail.

trace message (ApplicationId).

level for a logTraceProcessId (ApplicationId).

logTraceProcessId that is used in the log and trace

object. It needs to be unique within its context and is intended for humans but even more for technical

Document ID 858: AUTOSAR\_SWS\_Persistency

**Tags:** xml.enforceMinMultiplicity=true;

xml.sequenceOffset=-100

\* aggr This specifies how the Referrable.shortName is

**Tags:** xml.sequenceOffset=-90

**Table B.23: Referrable**

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

composed of several shortNameFragments.

*Attribute Type Mul. Kind Note*

ShortNameFra

gment

shortName Fragment

52 of 52