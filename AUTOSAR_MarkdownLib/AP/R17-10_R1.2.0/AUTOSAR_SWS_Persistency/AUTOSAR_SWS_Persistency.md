**Document Title** Specification of Persistency

**Document Change History**

— AUTOSAR CONFIDENTIAL —

• Introduction of AUTOSAR model

• Rework of FileProxy/Stream API

Document ID 858: AUTOSAR\_SWS\_Persistency

• Security added • Redundancy added

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 858

**Document Status** Final

**Part of Standard Release** 17-10

2017-10-27 17-10

2017-03-31 17-03

1 of 44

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

2 of 44

writing from the publisher.

**Table of Contents**

3 of 44

[1 Introduction and functional overview](#page-5-0) 6

[2 Related documentation](#page-5-1) 6

[3 Constraints and assumptions](#page-5-3) 6

[4 Requirements Tracing](#page-5-5) 6

[5 Functional specification](#page-8-0) 9

[6 API specification](#page-11-0) 12

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[6.1 Type definitions](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [6.1.1 KvsType::Type](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [6.1.2 KvsType::Status](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [6.1.3 BasicOperations::SeekDirection](#page-12-0) . . . . . . . . . . . . . . . . 13 [6.1.4 BasicOperations::OpenMode](#page-12-1) . . . . . . . . . . . . . . . . . . 13 [6.2 Class definitions](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [6.2.1 KvsType class](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [6.2.1.1 KvsType::KvsType](#page-14-2) . . . . . . . . . . . . . . . . . . . 15 [6.2.1.2 KvsType::KvsType \(void\)](#page-14-3) . . . . . . . . . . . . . . . . 15 [6.2.1.3 KvsType::KvsType \(Plain-old-datatype\)](#page-15-0) . . . . . . . . 16 [6.2.1.4 KvsType::~KvsType](#page-15-1) . . . . . . . . . . . . . . . . . . . 16 [6.2.1.5 KvsType::GetType](#page-15-2) . . . . . . . . . . . . . . . . . . . 16 [6.2.1.6 KvsType::GetSInt](#page-15-3) . . . . . . . . . . . . . . . . . . . . 16 [6.2.1.7 KvsType::GetUInt](#page-16-0) . . . . . . . . . . . . . . . . . . . . 17 [6.2.1.8 KvsType::GetSInt64](#page-16-1) . . . . . . . . . . . . . . . . . . 17 [6.2.1.9 KvsType::GetUInt64](#page-16-2) . . . . . . . . . . . . . . . . . . 17 [6.2.1.10 KvsType::GetFloat](#page-16-3) . . . . . . . . . . . . . . . . . . . 17 [6.2.1.11 KvsType::GetDouble](#page-17-0) . . . . . . . . . . . . . . . . . . 18 [6.2.1.12 KvsType::GetString](#page-17-1) . . . . . . . . . . . . . . . . . . . 18 [6.2.1.13 KvsType::GetBool](#page-17-2) . . . . . . . . . . . . . . . . . . . 18 [6.2.1.14 KvsType::GetBinary](#page-18-0) . . . . . . . . . . . . . . . . . . 19 [6.2.1.15 KvsType::GetStatus](#page-18-1) . . . . . . . . . . . . . . . . . . 19 [6.2.1.16 KvsType::GetKey](#page-18-2) . . . . . . . . . . . . . . . . . . . . 19 [6.2.1.17 KvsType::SetKey](#page-19-0) . . . . . . . . . . . . . . . . . . . . 20 [6.2.1.18 KvsType::IsSignedInteger](#page-19-1) . . . . . . . . . . . . . . . 20 [6.2.1.19 KvsType::IsUnsignedInteger](#page-19-2) . . . . . . . . . . . . . . 20

[5.1 General description](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [5.1.1 Architectural concepts](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . 10 [5.1.2 Design decisions](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.2 Security concepts](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.3 Redundancy concepts](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[2.1 Input documents & related standards and norms](#page-5-2) . . . . . . . . . . . . 6

[3.1 Limitations](#page-5-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

[6.2.1.20 KvsType::StoreArray](#page-19-3) . . . . . . . . . . . . . . . . . . 20 [6.2.1.21 KvsType::GetArray](#page-20-0) . . . . . . . . . . . . . . . . . . . 21 [6.2.1.22 KvsType::AddArrayItem](#page-20-1) . . . . . . . . . . . . . . . . 21 [6.2.2 KeyValueStorage class](#page-20-2) . . . . . . . . . . . . . . . . . . . . . 21 [6.2.2.1 KeyValueStorage::KeyValueStorage](#page-21-0) . . . . . . . . . 22 [6.2.2.2 KeyValueStorage::~KeyValueStorage](#page-21-1) . . . . . . . . . 22 [6.2.2.3 KeyValueStorage::GetAllKeys](#page-21-2) . . . . . . . . . . . . . 22 [6.2.2.4 KeyValueStorage::HasKey](#page-21-3) . . . . . . . . . . . . . . . 22 [6.2.2.5 KeyValueStorage::GetValue](#page-22-0) . . . . . . . . . . . . . . 23 [6.2.2.6 KeyValueStorage::SetValue](#page-22-1) . . . . . . . . . . . . . . 23 [6.2.2.7 KeyValueStorage::RemoveKey](#page-22-2) . . . . . . . . . . . . 23 [6.2.2.8 KeyValueStorage::RemoveAllKeys](#page-23-0) . . . . . . . . . . 24 [6.2.2.9 KeyValueStorage::SyncToStorage](#page-23-1) . . . . . . . . . . 24 [6.2.3 FileProxy](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [6.2.3.1 FileProxyAccessorFactory class](#page-24-1) . . . . . . . . . . . . 25

> [6.2.3.1.1 FileProxyAccessorFactory::GetAllKeys](#page-24-2) . . . . 25 [6.2.3.1.2 FileProxyAccessorFactory::DeleteKey](#page-24-3) . . . . . 25 [6.2.3.1.3 FileProxyAccessorFactory::HasKey](#page-24-4) . . . . . . 25 [6.2.3.1.4 FileProxyAccessorFactory::CreateRWAccess](#page-25-0) . 26 [6.2.3.1.5 FileProxyAccessorFactory::CreateReadAccess](#page-25-1) 26 [6.2.3.1.6 FileProxyAccessorFactory::CreateWriteAccess](#page-26-0) 27 [6.2.3.1.7 CreateFileAccessorFactory](#page-26-1) . . . . . . . . . . . 27

> [6.2.3.2.1 BasicOperations::tell](#page-27-1) . . . . . . . . . . . . . . 28 [6.2.3.2.2 BasicOperations::seek](#page-27-2) . . . . . . . . . . . . . 28 [6.2.3.2.3 BasicOperations::good](#page-28-0) . . . . . . . . . . . . . 29 [6.2.3.2.4 BasicOperations::eof](#page-28-1) . . . . . . . . . . . . . . 29 [6.2.3.2.5 BasicOperations::fail](#page-28-2) . . . . . . . . . . . . . . 29 [6.2.3.2.6 BasicOperations::bad](#page-29-0) . . . . . . . . . . . . . . 30 [6.2.3.2.7 BasicOperations::operator!](#page-29-1) . . . . . . . . . . . 30 [6.2.3.2.8 BasicOperations::operator bool](#page-29-2) . . . . . . . . . 30 [6.2.3.2.9 BasicOperations::clear](#page-29-3) . . . . . . . . . . . . . 30 [6.2.3.2.10 operator| for BasicOperations::OpenMode](#page-30-0) . . 31 [6.2.3.2.11 operator& for BasicOperations::OpenMode](#page-30-1) . . 31

[6.2.3.2 BasicOperations class](#page-27-0) . . . . . . . . . . . . . . . . . 28

[6.2.3.3 ReadAccessor class](#page-31-0) . . . . . . . . . . . . . . . . . . 32

[6.2.3.4 ReadWriteAccessor class](#page-32-1) . . . . . . . . . . . . . . . 33 [6.2.3.5 WriteAccessor class](#page-32-2) . . . . . . . . . . . . . . . . . . 33

— AUTOSAR CONFIDENTIAL —

4 of 44

[6.2.3.3.1 ReadAccessor::read](#page-31-1) . . . . . . . . . . . . . . . 32 [6.2.3.3.2 ReadAccessor::getline](#page-31-2) . . . . . . . . . . . . . 32 [6.2.3.3.3 ReadAccessor::operator»](#page-31-3) . . . . . . . . . . . . 32 [6.2.3.3.4 getline](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . 33

[6.2.3.5.1 WriteAccessor::fsync](#page-32-3) . . . . . . . . . . . . . . 33 [6.2.3.5.2 WriteAccessor::write](#page-33-0) . . . . . . . . . . . . . . 34 [6.2.3.5.3 WriteAccessor::flush](#page-33-1) . . . . . . . . . . . . . . 34 [6.2.3.5.4 WriteAccessor::operator«](#page-33-2) . . . . . . . . . . . . 34 [6.2.3.5.5 endl](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . 35

Document ID 858: AUTOSAR\_SWS\_Persistency

[6.2.3.5.6 flush](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . 35

[6.2.4.1.1 ExceptionLogicError Constructor](#page-36-0) . . . . . . . . 37 [6.2.4.1.2 ExceptionLogicError::what](#page-36-1) . . . . . . . . . . . 37

[6.2.4.2.2 ExceptionStorageLocationNotFound::what](#page-37-0) . . 38

[6.2.4.3.1 ExceptionPhysicalStorageError Constructor](#page-37-2) . 38 [6.2.4.3.2 ExceptionPhysicalStorageError::what](#page-37-3) . . . . . 38

[structor](#page-36-3) . . . . . . . . . . . . . . . . . . . . . . 37

[6.2.4 Exceptions](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [6.2.4.1 ExceptionLogicError class](#page-35-1) . . . . . . . . . . . . . . . 36

[6.2.4.2 ExceptionStorageLocationNotFound class](#page-36-2) . . . . . . 37 [6.2.4.2.1 ExceptionStorageLocationNotFound Con-](#page-36-3)

[6.2.4.3 ExceptionPhysicalError class](#page-37-1) . . . . . . . . . . . . . 38

[A Mentioned Class Tables](#page-38-0) 39

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

5 of 44

<span id="page-5-0"></span>**1 Introduction and functional overview**

<span id="page-5-2"></span>**2.1 Input documents & related standards and norms**

<span id="page-5-7"></span>[2] General Requirements specific to Adaptive Platform

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-5-3"></span>**3 Constraints and assumptions**

the Adaptive Platform.

<span id="page-5-1"></span>**2 Related documentation**

<span id="page-5-6"></span>[1] Requirements on Persistency AUTOSAR\_RS\_Persistency

AUTOSAR\_RS\_General

<span id="page-5-8"></span>[3] Specification of Manifest

<span id="page-5-4"></span>**3.1 Limitations**

plication.

ments of these.

6 of 44

chapters (e.g. [5.1.1\)](#page-9-0).

<span id="page-5-5"></span>**4 Requirements Tracing**

This document is the software specification of the Persistency functional cluster within

Persistency offers mechanisms to Adaptive Applications to store information in the non-volatile memory of a machine. The data is available over boot and ignition cycles.

• There is no possibility to model AUTOSAR data types for storage in Persistency. As a result with the methods offered by Persistency it is not possible to store Non-POD-types without a serialization algorithm implemented in the ap-

• The interpretation of deployment related information in the AUTOSAR model is not yet covered in detail in this specification. Remarks are added to the relevant

The following table references the features specified in [\[1\]](#page-5-6), [\[2\]](#page-5-7) and links to the fulfill-

<span id="page-5-9"></span>**[RS\_AP\_00115]** Standardized scope/namespace definition [\[SWS\\_PER\\_00002\]](#page-14-4)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

**Feature Description Satisfied by**

> [\[SWS\\_PER\\_00100\]](#page-12-2) [\[SWS\\_PER\\_00101\]](#page-12-3)

> [\[SWS\\_PER\\_00100\]](#page-12-2) [\[SWS\\_PER\\_00101\]](#page-12-3)

> [\[SWS\\_PER\\_00061\]](#page-37-4) [\[SWS\\_PER\\_00076\]](#page-36-5) [\[SWS\\_PER\\_00132\]](#page-36-6) [\[SWS\\_PER\\_00133\]](#page-37-5) [\[SWS\\_PER\\_00134\]](#page-38-1)

> [\[SWS\\_PER\\_00102\]](#page-27-3) [\[SWS\\_PER\\_00103\]](#page-27-4) [\[SWS\\_PER\\_00104\]](#page-27-5) [\[SWS\\_PER\\_00105\]](#page-27-6) [\[SWS\\_PER\\_00106\]](#page-28-3) [\[SWS\\_PER\\_00107\]](#page-28-4) [\[SWS\\_PER\\_00108\]](#page-28-5) [\[SWS\\_PER\\_00109\]](#page-24-5) [\[SWS\\_PER\\_00110\]](#page-24-6) [\[SWS\\_PER\\_00111\]](#page-24-7) [\[SWS\\_PER\\_00112\]](#page-24-8) [\[SWS\\_PER\\_00113\]](#page-25-2) [\[SWS\\_PER\\_00114\]](#page-25-3) [\[SWS\\_PER\\_00115\]](#page-26-2) [\[SWS\\_PER\\_00116\]](#page-26-3) [\[SWS\\_PER\\_00117\]](#page-31-4) [\[SWS\\_PER\\_00118\]](#page-31-5) [\[SWS\\_PER\\_00119\]](#page-31-6) [\[SWS\\_PER\\_00120\]](#page-32-4) [\[SWS\\_PER\\_00121\]](#page-32-5) [\[SWS\\_PER\\_00122\]](#page-32-6) [\[SWS\\_PER\\_00123\]](#page-33-3) [\[SWS\\_PER\\_00124\]](#page-33-4) [\[SWS\\_PER\\_00125\]](#page-33-5) [\[SWS\\_PER\\_00126\]](#page-34-2) [\[SWS\\_PER\\_00127\]](#page-34-3) [\[SWS\\_PER\\_00128\]](#page-34-4) [\[SWS\\_PER\\_00140\]](#page-29-4) [\[SWS\\_PER\\_00141\]](#page-29-5) [\[SWS\\_PER\\_00142\]](#page-29-6) [\[SWS\\_PER\\_00143\]](#page-29-7) [\[SWS\\_PER\\_00144\]](#page-30-2) [\[SWS\\_PER\\_00145\]](#page-30-3) [\[SWS\\_PER\\_00160\]](#page-31-7) [\[SWS\\_PER\\_00161\]](#page-32-7)

<span id="page-6-1"></span>**[RS\_AP\_00116]** Header file name [\[SWS\\_PER\\_00003\]](#page-11-4)

<span id="page-6-0"></span>**[RS\_AP\_00117]** Class and structure names [\[SWS\\_PER\\_00003\]](#page-11-4)

<span id="page-6-3"></span>**[RS\_AP\_00118]** Exceptions [\[SWS\\_PER\\_00060\]](#page-36-4)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-6-2"></span>**[RS\_PER\_00001]** Persistency shall support storage of persistent

data

7 of 44

> [\[SWS\\_PER\\_00012\]](#page-18-3) [\[SWS\\_PER\\_00014\]](#page-18-4) [\[SWS\\_PER\\_00015\]](#page-19-4) [\[SWS\\_PER\\_00019\]](#page-20-3) [\[SWS\\_PER\\_00042\]](#page-21-4) [\[SWS\\_PER\\_00043\]](#page-21-5) [\[SWS\\_PER\\_00044\]](#page-22-3) [\[SWS\\_PER\\_00046\]](#page-22-4) [\[SWS\\_PER\\_00047\]](#page-22-5) [\[SWS\\_PER\\_00048\]](#page-23-2) [\[SWS\\_PER\\_00049\]](#page-23-3) [\[SWS\\_PER\\_00052\]](#page-21-6) [\[SWS\\_PER\\_00500\]](#page-35-2)

> [\[SWS\\_PER\\_00003\]](#page-11-4) [\[SWS\\_PER\\_00004\]](#page-11-5) [\[SWS\\_PER\\_00005\]](#page-14-5) [\[SWS\\_PER\\_00006\]](#page-14-6) [\[SWS\\_PER\\_00007\]](#page-15-4) [\[SWS\\_PER\\_00008\]](#page-15-5) [\[SWS\\_PER\\_00010\]](#page-15-6) [\[SWS\\_PER\\_00013\]](#page-18-5) [\[SWS\\_PER\\_00016\]](#page-19-5) [\[SWS\\_PER\\_00017\]](#page-19-6) [\[SWS\\_PER\\_00018\]](#page-19-7) [\[SWS\\_PER\\_00020\]](#page-20-4) [\[SWS\\_PER\\_00041\]](#page-20-5) [\[SWS\\_PER\\_00050\]](#page-21-7) [\[SWS\\_PER\\_00051\]](#page-20-6) [\[SWS\\_PER\\_00100\]](#page-12-2) [\[SWS\\_PER\\_00101\]](#page-12-3) [\[SWS\\_PER\\_00129\]](#page-32-8) [\[SWS\\_PER\\_00130\]](#page-32-9) [\[SWS\\_PER\\_00131\]](#page-31-8) [\[SWS\\_PER\\_00150\]](#page-15-7) [\[SWS\\_PER\\_00151\]](#page-16-4) [\[SWS\\_PER\\_00152\]](#page-16-5) [\[SWS\\_PER\\_00153\]](#page-16-6) [\[SWS\\_PER\\_00154\]](#page-16-7) [\[SWS\\_PER\\_00155\]](#page-17-3) [\[SWS\\_PER\\_00156\]](#page-17-4) [\[SWS\\_PER\\_00157\]](#page-17-5)

<span id="page-7-1"></span>**[RS\_PER\_00002]** Persistency shall support to retrieve data that has

<span id="page-7-0"></span>**[RS\_PER\_00003]** Persistency shall support identification of data using a unique identifier

8 of 44

been persistently stored on a platform instance

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

> [\[SWS\\_PER\\_00102\]](#page-27-3) [\[SWS\\_PER\\_00103\]](#page-27-4) [\[SWS\\_PER\\_00104\]](#page-27-5) [\[SWS\\_PER\\_00105\]](#page-27-6) [\[SWS\\_PER\\_00106\]](#page-28-3) [\[SWS\\_PER\\_00107\]](#page-28-4) [\[SWS\\_PER\\_00108\]](#page-28-5) [\[SWS\\_PER\\_00109\]](#page-24-5) [\[SWS\\_PER\\_00110\]](#page-24-6) [\[SWS\\_PER\\_00111\]](#page-24-7) [\[SWS\\_PER\\_00112\]](#page-24-8) [\[SWS\\_PER\\_00113\]](#page-25-2) [\[SWS\\_PER\\_00114\]](#page-25-3) [\[SWS\\_PER\\_00115\]](#page-26-2) [\[SWS\\_PER\\_00116\]](#page-26-3) [\[SWS\\_PER\\_00117\]](#page-31-4) [\[SWS\\_PER\\_00118\]](#page-31-5) [\[SWS\\_PER\\_00119\]](#page-31-6) [\[SWS\\_PER\\_00120\]](#page-32-4) [\[SWS\\_PER\\_00121\]](#page-32-5) [\[SWS\\_PER\\_00122\]](#page-32-6) [\[SWS\\_PER\\_00123\]](#page-33-3) [\[SWS\\_PER\\_00124\]](#page-33-4) [\[SWS\\_PER\\_00125\]](#page-33-5) [\[SWS\\_PER\\_00126\]](#page-34-2) [\[SWS\\_PER\\_00127\]](#page-34-3) [\[SWS\\_PER\\_00128\]](#page-34-4) [\[SWS\\_PER\\_00140\]](#page-29-4) [\[SWS\\_PER\\_00141\]](#page-29-5) [\[SWS\\_PER\\_00142\]](#page-29-6) [\[SWS\\_PER\\_00143\]](#page-29-7) [\[SWS\\_PER\\_00144\]](#page-30-2) [\[SWS\\_PER\\_00145\]](#page-30-3) [\[SWS\\_PER\\_00160\]](#page-31-7) [\[SWS\\_PER\\_00161\]](#page-32-7)

> [\[SWS\\_PER\\_00210\]](#page-10-2) [\[SWS\\_PER\\_00211\]](#page-10-3)

> [\[SWS\\_PER\\_00200\]](#page-9-2) [\[SWS\\_PER\\_00201\]](#page-9-3)

> [\[SWS\\_PER\\_00220\]](#page-10-4) [\[SWS\\_PER\\_00221\]](#page-10-5)

> [\[SWS\\_PER\\_00220\]](#page-10-4) [\[SWS\\_PER\\_00222\]](#page-10-6)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-8-6"></span>**[RS\_PER\_00004]** Persistency shall support access to file-like

<span id="page-8-3"></span>**[RS\_PER\_00005]** Persistency shall support encryption/decryption of

<span id="page-8-2"></span>**[RS\_PER\_00007]** Persistency shall allow access to persistent data

corruption in persistent memory

<span id="page-8-4"></span>**[RS\_PER\_00008]** Persistency shall support detection of data

<span id="page-8-5"></span>**[RS\_PER\_00009]** Persistency shall support data recovery

<span id="page-8-0"></span>**5 Functional specification**

<span id="page-8-1"></span>**5.1 General description**

sistent memory.

9 of 44

only to authorized Adaptive Applications

mechanisms if persistent data was corrupted

The functional cluster Persistency offers two different mechanisms to access per-

— AUTOSAR CONFIDENTIAL —

persistent data

structures

Key-Value-Storage offers access to one or multiple Key-Value-Databases for every [AdaptiveApplicationSwComponentType](#page-38-2). Every Key-Value-Database is represented by a [PortPrototype](#page-42-0) typed by a [PersistencyKeyValueDatabaseIn](#page-41-0)[terface](#page-41-0) in Application Design for the respective [AdaptiveApplicationSwCom](#page-38-2)[ponentType](#page-38-2). Every Key-Value-Database can hold multiple Key-Value-Pairs. There is no mechanism to deploy a Key-Value Database that already contains Key-Value-Pairs defined in Application Design or Deployment. All Key-Value-Pairs need to be defined by the implementation of the Adaptive Application using the Persistency API (see

The File-Proxy is represented by a [PortPrototype](#page-42-0) typed by a [Persistency-](#page-40-0)[FileProxyInterface](#page-40-0) in Application Design for the respective [AdaptiveApplica](#page-38-2)[tionSwComponentType](#page-38-2). Every File-Proxy can hold multiple files as described in [\[3\]](#page-5-8). The deployment step of mapping existing [PersistencyFile](#page-39-0)s to a [PortPrototype](#page-42-0) typed by a [PersistencyFileProxyInterface](#page-40-0) using a [PersistencyFileProx](#page-40-1)[yToFileMapping](#page-40-1) is currently not addressed in the Persistency specification. Similar to the Key-Value Pairs mentioned above the single files need to be defined by the implementation of the Adaptive Application using the Persistency API (see [6.2.3.1.4](#page-25-0)

Persistent data is always private to one application instance. This design decision was taken to prevent an additional communication path for applications besides the mechanisms provided by the functional cluster Communication Management. If persistent data needs to be shared between multiple applications it is the duty of an application

**[SWS\_PER\_00200]** d The Persistency cluster shall reject any configuration in which multiple [PersistencyPortPrototypeToKeyValueDatabaseMapping](#page-41-1) map to the

<span id="page-9-3"></span>**[SWS\_PER\_00201]** d The Persistency cluster shall reject any configuration in which multiple [PersistencyFileProxyToFileMapping](#page-40-1) map to the same [Persisten-](#page-39-0)

Since there is currently no deployment step including code generation, the responsibil-

The API specification holds classes for Key-Value-Storage and File-Proxy access with a fixed API, taking the [shortName](#page-43-0) of [PortPrototype](#page-42-0) typed by a [Persisten](#page-41-0)[cyKeyValueDatabaseInterface](#page-41-0) or [PersistencyFileProxyInterface](#page-40-0) as an

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

ity to cover [\[SWS\\_PER\\_00200\]](#page-9-2) and [\[SWS\\_PER\\_00201\]](#page-9-3) lies with the integrator.

<span id="page-9-2"></span>developer to provide Service Interfaces for communication.

std::string input parameter (see [6.2.2.1](#page-21-0) and [6.2.3.1.7\)](#page-26-1).

same [PersistencyKeyValueDatabase](#page-41-2). c*[\(RS\\_PER\\_00007\)](#page-8-2)*

[6.2.2.6\)](#page-22-1).

and [6.2.3.1.6\)](#page-26-0).

<span id="page-9-0"></span>**5.1.1 Architectural concepts**

[cyFile](#page-39-0). c*[\(RS\\_PER\\_00007\)](#page-8-2)*

<span id="page-9-1"></span>**5.1.2 Design decisions**

10 of 44

<span id="page-10-0"></span>**5.2 Security concepts**

*[\(RS\\_PER\\_00005\)](#page-8-3)*

*[\(RS\\_PER\\_00005\)](#page-8-3)*

11 of 44

<span id="page-10-2"></span>ed refer to the [CryptoNeed](#page-39-1) element.

<span id="page-10-1"></span>**5.3 Redundancy concepts**

[PersistencyRedundancyEnum](#page-42-1) from [\[3\]](#page-5-8).

dundant c*[\(RS\\_PER\\_00008,](#page-8-4) [RS\\_PER\\_00009\)](#page-8-5)*

to correct corrupted data if possible. c*[\(RS\\_PER\\_00009\)](#page-8-5)*

Security requirements of the Key-Value-Storage and File-Proxy are modeled with the [CryptoNeed](#page-39-1) element from [\[3\]](#page-5-8). For details which security algorithms etc. are support-

**[SWS\_PER\_00210]** d The Persistency cluster shall encrypt data before storing it to the persistent memory according to the [CryptoNeedToCryptoJobMapping](#page-39-2). c

<span id="page-10-3"></span>**[SWS\_PER\_00211]** d The Persistency cluster shall decrypt data after reading it from persistent memory according to the [CryptoNeedToCryptoJobMapping](#page-39-2). c

The implementer of the AUTOSAR Adaptive Persistency cluster shall take care of the error detection and error correction mechanisms which are implementation specific. The need of a Key-Value-Storage for redundancy can be modeled with element

Since this specification makes no assumptions about the used memory technology in an Adaptive Platform and available error detection and correction mechanisms the requirements on the implementation of the Redundancy concept is rather unspecific.

<span id="page-10-4"></span>**[SWS\_PER\_00220]** d The Persistency cluster shall introduce redundant information for every Key-Value-Pair stored in a Key-Value-Database represented by a [Port-](#page-42-0)[Prototype](#page-42-0) typed by a [PersistencyKeyValueDatabaseInterface](#page-41-0) with a [Per](#page-42-2)[sistencyProvidedComSpec](#page-42-2) with [PersistencyRedundancyEnum](#page-42-1) equals to re-

<span id="page-10-5"></span>**[SWS\_PER\_00221]** d The Persistency cluster shall use the redundant information

<span id="page-10-6"></span>**[SWS\_PER\_00222]** d The Persistency cluster shall use the redundant information

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

to detect data corruption in the persistent memory. c*[\(RS\\_PER\\_00008\)](#page-8-4)*

<span id="page-11-0"></span>**6 API specification**

<span id="page-11-6"></span><span id="page-11-4"></span>*[RS\\_AP\\_00116\)](#page-6-1)*

*Type:* Scoped Enumeration of uint8\_t

*Syntax:* enum class Type : uint8\_t { kNotSupported,

> kFloat, kDouble, kSInt8, kSInt16, kSInt32, kSInt64, kUInt8, kUInt16, kUInt32, kUInt64, kString, kBinary, kBoolean, kObject, kNotSet };

**Header file:** kvstype.h

<span id="page-11-3"></span>**6.1.2 KvsType::Status**

12 of 44

*Name:* **[SWS\_PER\_00003]** dKvsType::Typec*[\(RS\\_PER\\_00003,](#page-7-0) [RS\\_AP\\_00117,](#page-6-0)*

kFloat 1 - kDouble 2 - kSInt8 3 - kSInt16 4 - kSInt32 5 - kSInt64 6 - kUInt8 7 - kUInt16 8 - kUInt32 9 - kUInt64 10 - kString 11 - kBinary 12 - kBoolean 13 - kObject 14 - kNotSet 15 --

*Range:* kNotSupported 0 --

*Description:* Defines the states of a [KvsType::Type](#page-11-6) (see [subsection 6.2.1\)](#page-14-1).

<span id="page-11-5"></span>*Name:* **[SWS\_PER\_00004]** dKvsType::Statusc*[\(RS\\_PER\\_00003\)](#page-7-0)*

*Type:* Scoped Enumeration of uint8\_t

**Table 6.1: KvsType::Type**

— AUTOSAR CONFIDENTIAL —

<span id="page-11-7"></span>Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-11-1"></span>**6.1 Type definitions**

<span id="page-11-2"></span>**6.1.1 KvsType::Type**

*Range:* kSuccess 0 --

*Description:* Defines the states of a [KvsType::Status](#page-11-7) (see [subsection 6.2.1\)](#page-14-1).

[kNotFound](#page-12-5) - requested key was not found

*Name:* **[SWS\_PER\_00100]** dBasicOperations::SeekDirectionc *[\(RS\\_PER\\_00003,](#page-7-0) [RS\\_AP\\_00117,](#page-6-0) [RS\\_AP\\_00116\)](#page-6-1)*

*Range:* beg 0 --

*Description:* Specification of seek direction. [BasicOperations::SeekDirection](#page-12-8)

*Name:* **[SWS\_PER\_00101]** dBasicOperations::OpenModec*[\(RS\\_PER\\_00003,](#page-7-0)*

*Range:* app 1 << 0 --

[kGeneralError](#page-12-7) - any other failure

*Syntax:* enum class Type : uint8\_t {

kSuccess, kNotFound, kCheckSumError, kGeneralError,

KVS-storage

<span id="page-12-0"></span>**6.1.3 BasicOperations::SeekDirection**

*Syntax:* enum class SeekDirection {

(see [subsubsection 6.2.3.2\)](#page-27-0).

<span id="page-12-3"></span>*[RS\\_AP\\_00117,](#page-6-0) [RS\\_AP\\_00116\)](#page-6-1)*

incorrect

*Type:* Scoped enumeration

beg, end, cur }; **Header file:** basicoperations.h

<span id="page-12-1"></span>**6.1.4 BasicOperations::OpenMode**

13 of 44

*Type:* Scoped enumeration uint8\_t

};

**Header file:** kvstype.h

<span id="page-12-7"></span><span id="page-12-6"></span><span id="page-12-5"></span><span id="page-12-4"></span>kNotFound 1 - kCheckSumError 2 - kGeneralError 3 --

[kSuccess](#page-12-4) - indicates that the value was successfully restored from the

<span id="page-12-8"></span>**Table 6.2: KvsType::Status**

<span id="page-12-2"></span>end 1 - cur 2 --

**Table 6.3: BasicOperations::Type**

binary 1 << 1 - in 1 << 2 - out 1 << 3 - trunc 1 << 4 - ate 1 << 5 --

— AUTOSAR CONFIDENTIAL —

<span id="page-12-9"></span>Document ID 858: AUTOSAR\_SWS\_Persistency

[kCheckSumError](#page-12-6) - the key-value pair was found, but the checksum of it is

*Syntax:* class OpenMode : uint8\_t {

[subsubsection 6.2.3.2\)](#page-27-0).

*Description:* How the file shall be opened. [BasicOperations::OpenMode](#page-12-9) (see

**Table 6.4: BasicOperations::OpenMode**

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

app, binary, in, out, trunc, ate }; **Header file:** basicoperations.h

14 of 44

<span id="page-14-0"></span>**6.2 Class definitions**

<span id="page-14-1"></span>**6.2.1 KvsType class**

the KvsType::Type enumeration.

<span id="page-14-2"></span>**6.2.1.1 KvsType::KvsType**

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

*Syntax:* KvsType(<Type> value)

**Parameters (in):** <Type> Value to be stored.

Supported types:

- bool - int8\_t - int16\_t - int32\_t - int64\_t - uint8\_t - uint16\_t - uint32\_t - uint64\_t - float - double - std::string

- char\*

<span id="page-14-3"></span>**6.2.1.2 KvsType::KvsType (void)**

*Syntax:* KvsType() **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

15 of 44

<span id="page-14-4"></span>**[SWS\_PER\_00002]** d All specified classes within the Persistency specification shall

<span id="page-14-7"></span>The [KvsType](#page-14-7) class shall provide constructor methods for every possible datatype in

<span id="page-14-5"></span>*Service name:* **[SWS\_PER\_00005]** dKvsType Constructorc*[\(RS\\_PER\\_00003\)](#page-7-0)*

*Description:* Creates an instance of [KvsType](#page-14-7) which can be used to store value(s).

<span id="page-14-6"></span>**Table 6.5: KvsType Constructor**

*Service name:* **[SWS\_PER\_00006]** dKvsType Constructorc*[\(RS\\_PER\\_00003\)](#page-7-0)*

*Description:* Creates an empty instance of [KvsType](#page-14-7) with the status kNotFound.

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

reside within the C++ namespace ara::per. c*[\(RS\\_AP\\_00115\)](#page-5-9)*

**Table 6.6: KvsType Constructor (void)**

<span id="page-15-8"></span>Pointer to data to be stored Length of the data to be stored.

*Service name:* **[SWS\_PER\_00007]** dKvsType Constructorc*[\(RS\\_PER\\_00003\)](#page-7-0)*

*Description:* Creates an instance of [KvsType](#page-14-7) which can be used to store value(s).

*Service name:* **[SWS\_PER\_00008]** dKvsType Destructorc*[\(RS\\_PER\\_00003\)](#page-7-0)*

<span id="page-15-5"></span>**Table 6.7: KvsType Constructor (POD)**

<span id="page-15-6"></span>**Table 6.8: KvsType Destructor**

<span id="page-15-7"></span>**Table 6.9: KvsType::GetType**

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Service name:* **[SWS\_PER\_00010]** dKvsType::GetTypec*[\(RS\\_PER\\_00003\)](#page-7-0)*

*Service name:* **[SWS\_PER\_00150]** dKvsType::GetSIntc*[\(RS\\_PER\\_00003\)](#page-7-0)*

*Syntax:* KvsType(void\* data, std::size\_t len)

<span id="page-15-0"></span>**6.2.1.3 KvsType::KvsType (Plain-old-datatype)**

<span id="page-15-4"></span>std::size\_t

*Description:* [~KvsType](#page-15-8) deletes the [KvsType](#page-14-7) instance.

**Return value:** [KvsType::Type](#page-11-6) Type of the [KvsType.](#page-11-6)

*Description:* Returns the type of the stored value.

*Syntax:* KvsType::Type GetType()

**Parameters (in):** void\*

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

<span id="page-15-1"></span>**6.2.1.4 KvsType::~KvsType**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

<span id="page-15-2"></span>**6.2.1.5 KvsType::GetType**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

<span id="page-15-3"></span>**6.2.1.6 KvsType::GetSInt**

**Parameters (in):** None **Parameters (inout):** None

16 of 44

*Syntax:* int32\_t GetSInt()

*Syntax:* ~KvsType()

**Parameters (out):** None

<span id="page-16-0"></span>**6.2.1.7 KvsType::GetUInt**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

<span id="page-16-1"></span>**6.2.1.8 KvsType::GetSInt64**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

<span id="page-16-2"></span>**6.2.1.9 KvsType::GetUInt64**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

<span id="page-16-3"></span>**6.2.1.10 KvsType::GetFloat**

17 of 44

**Exceptions:** yes Check exceptions chapter [\(subsection 6.2.4\)](#page-35-0).

*Service name:* **[SWS\_PER\_00151]** dKvsType::GetUIntc*[\(RS\\_PER\\_00003\)](#page-7-0)*

**Exceptions:** yes Check exceptions chapter [\(subsection 6.2.4\)](#page-35-0).

*Service name:* **[SWS\_PER\_00152]** dKvsType::GetSInt64c*[\(RS\\_PER\\_00003\)](#page-7-0)*

**Exceptions:** yes Check exceptions chapter [\(subsection 6.2.4\)](#page-35-0).

*Service name:* **[SWS\_PER\_00153]** dKvsType::GetUInt64c*[\(RS\\_PER\\_00003\)](#page-7-0)*

**Exceptions:** yes Check exceptions chapter [\(subsection 6.2.4\)](#page-35-0).

*Service name:* **[SWS\_PER\_00154]** dKvsType::GetFloatc*[\(RS\\_PER\\_00003\)](#page-7-0)*

**Table 6.13: KvsType::GetUInt64**

<span id="page-16-7"></span>— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-16-6"></span>**Table 6.12: KvsType::GetSInt64**

<span id="page-16-5"></span>**Table 6.11: KvsType::GetUInt**

<span id="page-16-4"></span>**Table 6.10: KvsType::GetSInt**

**Return value:** int32\_t Stored value.

**Return value:** uint32\_t Stored value.

**Return value:** int64\_t Stored value.

*Description:* Returns the stored value.

*Syntax:* uint32\_t GetUInt()

*Description:* Returns the stored value.

*Syntax:* int64\_t GetSInt64()

*Description:* Returns the stored value.

*Syntax:* uint64\_t GetUInt64()

*Description:* Returns the stored value.

**Return value:** uint64\_t Stored value.

*Syntax:* float GetFloat()

*Description:* Returns the stored value.

*Syntax:* double GetDouble()

*Description:* Returns the stored value.

*Syntax:* std::string GetString()

**Return value:** std::string Stored value.

**Return value:** bool Stored value.

*Description:* Returns the stored value.

*Description:* Returns the stored value.

**Return value:** float Stored value.

**Return value:** double Stored value.

**Exceptions:** yes Check exceptions chapter [\(subsection 6.2.4\)](#page-35-0).

*Service name:* **[SWS\_PER\_00155]** dKvsType::GetDoublec*[\(RS\\_PER\\_00003\)](#page-7-0)*

**Exceptions:** yes Check exceptions chapter [\(subsection 6.2.4\)](#page-35-0).

*Service name:* **[SWS\_PER\_00156]** dKvsType::GetStringc*[\(RS\\_PER\\_00003\)](#page-7-0)*

**Exceptions:** yes Check exceptions chapter [\(subsection 6.2.4\)](#page-35-0).

*Service name:* **[SWS\_PER\_00157]** dKvsType::GetBoolc*[\(RS\\_PER\\_00003\)](#page-7-0)*

**Exceptions:** yes Check exceptions chapter [\(subsection 6.2.4\)](#page-35-0).

**Table 6.17: KvsType::GetBool**

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-17-5"></span>**Table 6.16: KvsType::GetString**

<span id="page-17-4"></span>**Table 6.15: KvsType::GetDouble**

<span id="page-17-3"></span>**Table 6.14: KvsType::GetFloat**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

<span id="page-17-0"></span>**6.2.1.11 KvsType::GetDouble**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

<span id="page-17-1"></span>**6.2.1.12 KvsType::GetString**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

<span id="page-17-2"></span>**6.2.1.13 KvsType::GetBool**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

18 of 44

*Syntax:* bool GetBool()

<span id="page-18-0"></span>**6.2.1.14 KvsType::GetBinary**

**Parameters (inout):** None

**Return value:** None

Usage example:

3

5

*Description:* Returns the stored value.

<sup>4</sup> MyStructureWithPodData mystruct;

<span id="page-18-1"></span>**6.2.1.15 KvsType::GetStatus**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

<span id="page-18-2"></span>**6.2.1.16 KvsType::GetKey**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

19 of 44

<sup>1</sup> **struct** MyStructureWithPodData { .... }; <sup>2</sup> KeyValueStorage db("databasename.json");

*Syntax:* KvsType::Status GetStatus()

**Return value:** [KvsType::Status](#page-11-7) Status of the KvsType.

stored KVS-pair

**Return value:** std::string Key of the KvsType.

*Syntax:* std::string GetKey()

key.

<sup>6</sup> KvsType binary = db.getValue("my-binary-key"); <sup>7</sup> binary.GetBinary(&mystruct, **sizeof**(mystruct));

*Service name:* **[SWS\_PER\_00012]** dKvsType::GetBinaryc*[\(RS\\_PER\\_00002\)](#page-7-1)*

**Parameters (out):** void\* pointer where the data should be copied **Exceptions:** yes Check exceptions chapter [\(subsection 6.2.4\)](#page-35-0).

*Service name:* **[SWS\_PER\_00013]** dKvsType::GetStatusc*[\(RS\\_PER\\_00003\)](#page-7-0)*

*Description:* The [KvsType](#page-14-7) class shall provide a method to get the status of the KVS-

<span id="page-18-4"></span>**Table 6.19: KvsType::GetStatus**

*Description:* The [KvsType](#page-14-7) class shall provide a method to get the key of the KVS-Pair

**Table 6.20: KvsType::GetKey**

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Service name:* **[SWS\_PER\_00014]** dKvsType::GetKeyc*[\(RS\\_PER\\_00002\)](#page-7-1)*

<span id="page-18-5"></span>Pair. The status shall be checked by the client before trying to use the

**Table 6.18: KvsType::GetBinary**

<span id="page-18-3"></span>*Syntax:* void GetBinary(void \*data, std::size\_t len) **Parameters (in):** std::size\_t size of the data to be retrieved

<span id="page-19-0"></span>**6.2.1.17 KvsType::SetKey**

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

<span id="page-19-3"></span>**6.2.1.20 KvsType::StoreArray**

**Parameters (inout):** None **Parameters (out):** None

**Return value:** None

20 of 44

<span id="page-19-1"></span>**6.2.1.18 KvsType::IsSignedInteger**

<span id="page-19-2"></span>**6.2.1.19 KvsType::IsUnsignedInteger**

*Syntax:* bool IsSignedInteger()

**Return value:** bool return value

*Syntax:* bool IsUnsignedInteger()

**Return value:** bool return value

<span id="page-19-7"></span>array)

**Parameters (in):** const Array& Array to be stored

*Service name:* **[SWS\_PER\_00015]** dKvsType::SetKeyc*[\(RS\\_PER\\_00002\)](#page-7-1)*

*Description:* The [KvsType](#page-14-7) class shall provide a method to set the key of the KVS-Pair.

*Service name:* **[SWS\_PER\_00016] KvsType::IsSignedInteger** dc*[\(RS\\_PER\\_00003\)](#page-7-0)*

*Description:* The [KvsType](#page-14-7) class shall provide a method to check if the internal type is any of the signed integer types (8,16,32,64bit)

<span id="page-19-6"></span>**Table 6.22: KvsType::IsSignedInteger**

*Service name:* **[SWS\_PER\_00017] KvsType::IsUnsignedInteger** dc*[\(RS\\_PER\\_00003\)](#page-7-0)*

*Description:* The [KvsType](#page-14-7) class shall provide a method to check if the internal type is any of the unsigned integer types (8,16,32,64bit)

**Table 6.23: KvsType::IsUnsignedInteger**

*Service name:* **[SWS\_PER\_00018]** dKvsType::StoreArrayc*[\(RS\\_PER\\_00003\)](#page-7-0) Syntax:* template <class Array> void StoreArray(const Array&

**Exceptions:** yes Check exceptions chapter [\(subsection 6.2.4\)](#page-35-0).

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-19-5"></span>**Table 6.21: KvsType::SetKey**

<span id="page-19-4"></span>*Syntax:* void SetKey(const std::string& name) **Parameters (in):** std::string& Value of the key to be stored.

*Description:* The [KvsType](#page-14-7) class shall provide a template method to store an array of

<span id="page-20-3"></span>**Table 6.24: KvsType::StoreArray**

*Service name:* **[SWS\_PER\_00019]** dKvsType::GetArrayc*[\(RS\\_PER\\_00002\)](#page-7-1) Syntax:* template <class T> std::vector<T> GetArray()

**Exceptions:** yes Check exceptions chapter [\(subsection 6.2.4\)](#page-35-0).

*Description:* The [KvsType](#page-14-7) class shall provide a method to get an array. Returns a

<span id="page-20-4"></span>**Table 6.25: KvsType::GetArray**

*Service name:* **[SWS\_PER\_00020]** dKvsType::AddArrayItemc*[\(RS\\_PER\\_00003\)](#page-7-0)*

**Exceptions:** yes Check exceptions chapter [\(subsection 6.2.4\)](#page-35-0).

*Description:* The [KvsType](#page-14-7) class shall provide a method to add an element to the

kObject and the underlying types are not relevant.

<span id="page-20-7"></span>**Table 6.26: KvsType::AddArrayItem**

<span id="page-20-6"></span>**[SWS\_PER\_00051]** d The [KeyValueStorage](#page-20-7) class defined in the keyvaluestorage.h header file shall define an interface to the common key-

**[SWS\_PER\_00041]** d The [KeyValueStorage](#page-20-7) class shall delete the following mem-

KeyValueStorage& operator=(const KeyValueStorage&) = delete; c

— AUTOSAR CONFIDENTIAL —

**Parameters (in):** [KvsType&](#page-14-7) [KvsType](#page-14-7) where the array values are to be taken from.

**Return value:** std::vector<T> Template vector of structure <T>.

*Syntax:* void AddArrayItem(const KvsType& kvs)

ber functions as the class shall not be copyable or assignable. KeyValueStorage(const KeyValueStorage&) = delete;

structure.

StoreArray.

<span id="page-20-0"></span>**6.2.1.21 KvsType::GetArray**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

<span id="page-20-1"></span>**6.2.1.22 KvsType::AddArrayItem**

**Parameters (inout):** None **Parameters (out):** None

**Return value:** None

<span id="page-20-2"></span>**6.2.2 KeyValueStorage class**

*[\(RS\\_PER\\_00003\)](#page-7-0)*

21 of 44

<span id="page-20-5"></span>value store functions. c*[\(RS\\_PER\\_00003\)](#page-7-0)*

[integer, floating point, or KvsType]. The container shall be iterable and the elements are stored in the iteration order to the KVS internal data

vector of requested type. Supported types are [integer, floating point and KVSType]. Restores the items in same order as they were saved with

internal array container. Note: This function is used only if it's of type

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-21-8"></span>[shortName](#page-43-0) of [PortPrototype](#page-42-0) typed by a [Per](#page-41-0)[sistencyKeyValueDatabaseInterface](#page-41-0)

<span id="page-21-0"></span>**6.2.2.1 KeyValueStorage::KeyValueStorage**

std::string&

location.

<span id="page-21-1"></span>**6.2.2.2 KeyValueStorage::~KeyValueStorage**

*Syntax:* ~KeyValueStorage()

<span id="page-21-2"></span>**6.2.2.3 KeyValueStorage::GetAllKeys**

<span id="page-21-3"></span>**6.2.2.4 KeyValueStorage::HasKey**

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

22 of 44

*Syntax:* KeyValueStorage(

**Parameters (in):** const

**Parameters (inout):** None **Parameters (out):** None

**Return value:** None

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

*Service name:* **[SWS\_PER\_00052]** dKeyValueStorage Constructorc*[\(RS\\_PER\\_00002\)](#page-7-1)*

<span id="page-21-6"></span>const std::string& database)

**Exceptions:** yes Check exceptions chapter [\(subsection 6.2.4\)](#page-35-0).

*Description:* Creates an instance of [KeyValueStorage](#page-20-7) which configures the storage

<span id="page-21-7"></span>**Table 6.27: KeyValueStorage Constructor**

*Service name:* **[SWS\_PER\_00050]** dKeyValueStorage Destructorc*[\(RS\\_PER\\_00003\)](#page-7-0)*

<span id="page-21-4"></span>**Table 6.28: KeyValueStorage Destructor**

*Service name:* **[SWS\_PER\_00042]** dKeyValueStorage::GetAllKeysc*[\(RS\\_PER\\_00002\)](#page-7-1)*

**Exceptions:** yes Check exceptions chapter [\(subsection 6.2.4\)](#page-35-0).

*Description:* The [KeyValueStorage](#page-20-7) class shall provide a method to get a list of all

<span id="page-21-5"></span>**Table 6.29: KeyValueStorage::GetAllKeys**

*Service name:* **[SWS\_PER\_00043]** dKeyValueStorage::HasKeyc*[\(RS\\_PER\\_00002\)](#page-7-1)*

— AUTOSAR CONFIDENTIAL —

**Parameters (in):** const std::string& Value of the key that shall be checked.

keys explicitly set in the dataset. It shall return the list of available keys.

Document ID 858: AUTOSAR\_SWS\_Persistency

*Description:* [~KeyValueStorage](#page-21-8) deletes the [KeyValueStorage](#page-20-7) instance.

*Syntax:* std::vector<std::string> GetAllKeys()

*Syntax:* bool HasKey(const std::string& key)

**Return value:** std::vector<std::string> Vector of type std::string.

**Return value:** bool Returns if the key could be located.

ists in the dataset otherwise false.

const std::string& key)

<span id="page-22-4"></span>const std::string& key, const KvsType& value)

*Syntax:* void RemoveKey(const std::string& key)

<span id="page-22-3"></span>*[\(RS\\_PER\\_00002\)](#page-7-1)*

assigned to the key.

const KvsType&

<span id="page-22-0"></span>**6.2.2.5 KeyValueStorage::GetValue**

*Syntax:* KvsType GetValue(

<span id="page-22-1"></span>**6.2.2.6 KeyValueStorage::SetValue**

*Syntax:* void SetValue(

**Parameters (in):** const std::string&

<span id="page-22-2"></span>**6.2.2.7 KeyValueStorage::RemoveKey**

**Parameters (inout):** None **Parameters (out):** None

**Return value:** None

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

23 of 44

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

*Description:* The [KeyValueStorage](#page-20-7) class shall provide a method to determine

**Table 6.30: KeyValueStorage::HasKey**

*Service name:* **[SWS\_PER\_00044]** d KeyValueStorage::GetValuec

**Return value:** [KvsType](#page-14-7) Returns and object of type [KvsType](#page-14-7). If the key

*Description:* The [KeyValueStorage](#page-20-7) class shall provide a method to get the value

**Table 6.31: KeyValueStorage::GetValue**

*Service name:* **[SWS\_PER\_00046]** dKeyValueStorage::SetValuec*[\(RS\\_PER\\_00002\)](#page-7-1)*

**Exceptions:** yes Check exceptions chapter [\(subsection 6.2.4\)](#page-35-0).

*Description:* The [KeyValueStorage](#page-20-7) class shall provide a method to assign the value to the key. It will be explicitly stored it in the dataset.

<span id="page-22-5"></span>**Table 6.32: KeyValueStorage::SetValue**

*Service name:* **[SWS\_PER\_00047]** dKeyValueStorage::RemoveKeyc*[\(RS\\_PER\\_00002\)](#page-7-1)*

— AUTOSAR CONFIDENTIAL —

**Parameters (in):** const std::string& Value of the key associated with the value.

**Parameters (in):** const std::string& Value of the key associated with the value.

whether the key exists in the dataset. It shall return true if the key ex-

could not have been located, the function shall return a [KvsType](#page-14-7) with the status [kNotFound](#page-12-5).

Value of the key associated with the value. [KvsType](#page-14-7) containing the data to be stored.

Document ID 858: AUTOSAR\_SWS\_Persistency

*Description:* The [KeyValueStorage](#page-20-7) class shall provide a method that removes the

**Table 6.33: KeyValueStorage::RemoveKey**

*Service name:* **[SWS\_PER\_00048]** d KeyValueStorage::RemoveAllKeysc

*Description:* The [KeyValueStorage](#page-20-7) class shall provide a method that removes all

**Table 6.34: KeyValueStorage::RemoveAllKeys**

*Service name:* **[SWS\_PER\_00049]** dKeyValueStorage::SyncToStoragec

**Exceptions:** yes Check exceptions chapter [\(subsection 6.2.4\)](#page-35-0).

key-value pairs to the physical storage.

*Description:* The [KeyValueStorage](#page-20-7) class shall provide a method to trigger flushing of

**Table 6.35: KeyValueStorage::SyncToStorage**

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

key and associated value.

<span id="page-23-2"></span>*[\(RS\\_PER\\_00002\)](#page-7-1)*

keys and associated values.

*Syntax:* void RemoveAllKeys(void)

<span id="page-23-0"></span>**6.2.2.8 KeyValueStorage::RemoveAllKeys**

<span id="page-23-1"></span>**6.2.2.9 KeyValueStorage::SyncToStorage**

<span id="page-23-3"></span>*[\(RS\\_PER\\_00002\)](#page-7-1)*

*Syntax:* void SyncToStorage(void)

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None

**Return value:** None

24 of 44

<span id="page-24-0"></span>**6.2.3 FileProxy**

<span id="page-24-1"></span>**6.2.3.1 FileProxyAccessorFactory class**

<span id="page-24-2"></span>**6.2.3.1.1 FileProxyAccessorFactory::GetAllKeys**

<std::string>

<span id="page-24-3"></span>**6.2.3.1.2 FileProxyAccessorFactory::DeleteKey**

<span id="page-24-4"></span>**6.2.3.1.3 FileProxyAccessorFactory::HasKey**

**Parameters (in):** const std::string& key

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

25 of 44

**Parameters (in):** const std::string& key

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

class.

*Syntax:* std::vector<std::string> GetAllKeys()

*[\(RS\\_PER\\_00001,](#page-6-2) [RS\\_PER\\_00004\)](#page-8-6)*

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** std::vector

<span id="page-24-9"></span><span id="page-24-5"></span>**[SWS\_PER\_00109]** d The Persistency cluster shall provide an abstract class FileProxyAccessorFactory which creates objects to read or write memory blocks. c

<span id="page-24-6"></span>*Service name:* **[SWS\_PER\_00110]** d FileProxyAccessorFactory::GetAllKeysc*[\(RS\\_PER\\_00001,](#page-6-2) [RS\\_PER\\_00004\)](#page-8-6)*

*Description:* The function returns a vector of available (file) identifiers within this proxy

<span id="page-24-7"></span>**Table 6.36: FileProxyAccessorFactory GetAllKeys**

*Service name:* **[SWS\_PER\_00111]** d FileProxyAccessorFactory::DeleteKeyc

*Description:* The function deletes a file with the given identifier from this accessor.

**Table 6.37: FileProxyAccessorFactory DeleteKey**

*Service name:* **[SWS\_PER\_00112]** d FileProxyAccessorFactory::HasKeyc

— AUTOSAR CONFIDENTIAL —

<span id="page-24-8"></span>*[\(RS\\_PER\\_00001,](#page-6-2) [RS\\_PER\\_00004\)](#page-8-6)*

*Syntax:* bool HasKey (const std::string& key)

Identifier of the file.

Identifier of the file.

Document ID 858: AUTOSAR\_SWS\_Persistency

*[\(RS\\_PER\\_00001,](#page-6-2) [RS\\_PER\\_00004\)](#page-8-6) Syntax:* void DeleteKey (const std::string& key)

Returns a vector of identifiers.

**Return value:** bool Returns true if the file exists, false otherwise. *Description:* Query if a file with the given identifier is available in the proxy.

<span id="page-25-0"></span>**6.2.3.1.4 FileProxyAccessorFactory::CreateRWAccess**

OpenMode const

<span id="page-25-1"></span>**6.2.3.1.5 FileProxyAccessorFactory::CreateReadAccess**

tions::OpenMode::in)

OpenMode const

**Parameters (in):** std::string const& key

mode

<ReadWrite Accessor>

**Parameters (in):** BasicOperations::

**Return value:** std::unique\_ptr

**Parameters (in):** std::string const& key

mode

**Parameters (in):** BasicOperations::

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

26 of 44

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

**Table 6.38: FileProxyAccessorFactory HasKey**

*Service name:* **[SWS\_PER\_00113]** d FileProxyAccessorFacto-

*Description:* The function creates an accessor for reading and writing. For keys

**Table 6.39: FileProxyAccessorFactory CreateRWAccess**

*Service name:* **[SWS\_PER\_00114]** d FileProxyAccessorFacto-

— AUTOSAR CONFIDENTIAL —

*Syntax:* std::unique\_ptr<ReadAccessor> CreateReadAccess (std::string const& key,

<span id="page-25-3"></span>ry::CreateReadAccessc*[\(RS\\_PER\\_00001,](#page-6-2) [RS\\_PER\\_00004\)](#page-8-6)*

BasicOperations::OpenMode const mode = BasicOpera-

Identifier of the file.

Mode with which the file shall be opened.

Document ID 858: AUTOSAR\_SWS\_Persistency

if the defined number is already reached.

*Syntax:* std::unique\_ptr<ReadWriteAccessor> CreateRWAccess

BasicOperations::OpenMode::in)

(std::string const& key,

tions::OpenMode::out |

<span id="page-25-2"></span>ry::CreateRWAccessc*[\(RS\\_PER\\_00001,](#page-6-2) [RS\\_PER\\_00004\)](#page-8-6)*

BasicOperations::OpenMode const mode = BasicOpera-

Identifier of the file.

that are not yet defined in the context of the File-Proxy the same error handling (setting of failbit) shall apply as defined in the C++ specification for std::fstream. If an accessor with a new key would be created the method shall check the attribute [PersistencyFileProxyInter](#page-40-0)[face](#page-40-0).[maxNumberOfFiles](#page-40-2) and set the failbit for the returned accessor

Mode with which the file shall be opened.

ReadWriteAccessor associated to the file.

ReadAccessor associated to the file.

defined in the context of the File-Proxy the same error handling (setting of failbit) shall apply as defined in the C++ specification for std::fstream.

BasicOperations::OpenMode const mode = BasicOpera-

Identifier of the file.

Mode with which the file shall be opened.

WriteAccessor associated to the file.

[sistencyFileProxyInterface](#page-40-0)

In case the proxy is not modelled.

Creates an instance of FileProxyAccessorFactory.

Document ID 858: AUTOSAR\_SWS\_Persistency

fined in the context of the File-Proxy the same error handling (setting of failbit) shall apply as defined in the C++ specification for std::fstream. If an accessor with a new key would be created the method shall check the attribute [PersistencyFileProxyInterface](#page-40-0).[maxNum](#page-40-2)[berOfFiles](#page-40-2) and set the failbit for the returned accessor if the defined

**Return value:** std::unique\_ptr

**Parameters (in):** std::string const& key

mode

**Parameters (in):** BasicOperations::

**Return value:** std::unique\_ptr

<span id="page-26-1"></span>**6.2.3.1.7 CreateFileAccessorFactory**

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** ara::per::

27 of 44

**Return value:** std::unique\_ptr

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

<ReadAccessor>

<span id="page-26-0"></span>**6.2.3.1.6 FileProxyAccessorFactory::CreateWriteAccess**

*Description:* The function creates an accessor for reading. For keys that are not yet

**Table 6.40: FileProxyAccessorFactory CreateReadAccess**

*Service name:* **[SWS\_PER\_00115]** d FileProxyAccessorFactory ::CreateWriteAccessc*[\(RS\\_PER\\_00001,](#page-6-2) [RS\\_PER\\_00004\)](#page-8-6)*

*Description:* The function creates an accessor for writing. For keys that are not yet de-

<span id="page-26-3"></span>**Table 6.41: FileProxyAccessorFactory CreateWriteAccess**

*Service name:* **[SWS\_PER\_00116]** d CreateFileAccessorFactoryc

FileAccessorFactory(std::string proxy) **Parameters (in):** std::string proxy [shortName](#page-43-0) of [PortPrototype](#page-42-0) typed by a [Per-](#page-40-0)

— AUTOSAR CONFIDENTIAL —

*[\(RS\\_PER\\_00001,](#page-6-2) [RS\\_PER\\_00004\)](#page-8-6) Syntax:* std::unique\_ptr<FileProxyAccessorFactory> Create-

*Syntax:* std::unique\_ptr<WriteAccessor> CreateWriteAccess

<span id="page-26-2"></span>(std::string const& key,

tions::OpenMode::out)

OpenMode const

<WriteAccessor>

StorageLocation NotFound

AccessorFactory>

<FileProxy

number is already reached.

*Description:* The [FileProxyAccessorFactory](#page-24-9) function shall be used as factory to create objects to read and write persistent memory.

<span id="page-27-7"></span>**Table 6.42: CreateFileAccessorFactory**

<span id="page-27-3"></span>**[SWS\_PER\_00102]** d The Persistency cluster shall provide an abstract class for basic file accessor operations. This class shall be called [BasicOperations](#page-27-7) and shall be defined in the basicOperations.h header. c*[\(RS\\_PER\\_00001,](#page-6-2) [RS\\_PER\\_00004\)](#page-8-6)*

*Service name:* **[SWS\_PER\_00103]** d BasicOperations::tellc*[\(RS\\_PER\\_00001,](#page-6-2)*

**Return value:** std::size\_t Get the current position in byte in the file from start. *Description:* The function returns the current position in byte in the file from start.

<span id="page-27-5"></span>**Table 6.43: BasicOperations tell**

*Service name:* **[SWS\_PER\_00104]** d BasicOperations::seekc*[\(RS\\_PER\\_00001,](#page-6-2)*

**Table 6.44: BasicOperations seek**

*Service name:* **[SWS\_PER\_00105]** d BasicOperations::seekc*[\(RS\\_PER\\_00001,](#page-6-2)*

*Syntax:* void seek(std::size\_t const off, SeekDirection const

— AUTOSAR CONFIDENTIAL —

Seek direction.

Document ID 858: AUTOSAR\_SWS\_Persistency

Factory class.

<span id="page-27-4"></span>*[RS\\_PER\\_00004\)](#page-8-6)*

*[RS\\_PER\\_00004\)](#page-8-6) Syntax:* void seek(std::size\_t const pos)

<span id="page-27-6"></span>*[RS\\_PER\\_00004\)](#page-8-6)*

dir)

**Parameters (in):** SeekDirection const dir

**Parameters (inout):** None

28 of 44

**Parameters (in):** std::size\_t const pos Sets offset in bytes for seek start.

*Description:* The function sets the position in byte in the file from start.

**Parameters (in):** std::size\_t const pos Sets offset in bytes for seek start.

<span id="page-27-0"></span>**6.2.3.2 BasicOperations class**

<span id="page-27-1"></span>**6.2.3.2.1 BasicOperations::tell**

<span id="page-27-2"></span>**6.2.3.2.2 BasicOperations::seek**

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

*Syntax:* std::size\_t tell()

Please note: This operator is not a member of the FileProxyAccessor-

**Parameters (out):** None **Exceptions:** None **Return value:** None

<span id="page-28-0"></span>**6.2.3.2.3 BasicOperations::good**

*Syntax:* bool good()

<span id="page-28-1"></span>**6.2.3.2.4 BasicOperations::eof**

*Syntax:* bool eof()

<span id="page-28-2"></span>**6.2.3.2.5 BasicOperations::fail**

*Syntax:* bool fail()

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

29 of 44

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

position.

<span id="page-28-3"></span>*[RS\\_PER\\_00004\)](#page-8-6)*

<span id="page-28-4"></span>*[RS\\_PER\\_00004\)](#page-8-6)*

*Description:* Returns true if end of file was reached.

<span id="page-28-5"></span>*[RS\\_PER\\_00004\)](#page-8-6)*

*Description:* Returns true if an error occurred during operation.

*Description:* Returns true if no error occured.

**Return value:** bool Returns true if no error occured.

*Description:* The function sets the position in byte in the file in relation to the current

**Table 6.45: BasicOperations seek**

*Service name:* **[SWS\_PER\_00106]** d BasicOperations::goodc*[\(RS\\_PER\\_00001,](#page-6-2)*

**Table 6.46: BasicOperations good**

*Service name:* **[SWS\_PER\_00107]** d BasicOperations::eofc*[\(RS\\_PER\\_00001,](#page-6-2)*

**Table 6.47: BasicOperations eof**

*Service name:* **[SWS\_PER\_00108]** d BasicOperations::failc*[\(RS\\_PER\\_00001,](#page-6-2)*

**Return value:** bool Returns true if an error occurred during operation.

**Table 6.48: BasicOperations fail**

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

**Return value:** bool Returns true if end of file was reached.

<span id="page-29-0"></span>**6.2.3.2.6 BasicOperations::bad**

*Syntax:* bool bad()

<span id="page-29-1"></span>**6.2.3.2.7 BasicOperations::operator!**

*Syntax:* bool operator!()

<span id="page-29-2"></span>**6.2.3.2.8 BasicOperations::operator bool**

*Syntax:* explicit operator bool()

<span id="page-29-5"></span>*[RS\\_PER\\_00004\)](#page-8-6)*

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

<span id="page-29-3"></span>**6.2.3.2.9 BasicOperations::clear**

*Syntax:* void clear()

**Parameters (in):** None **Parameters (inout):** None

30 of 44

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

<span id="page-29-4"></span>*[RS\\_PER\\_00004\)](#page-8-6)*

of the stream.

*Service name:* **[SWS\_PER\_00140]** d BasicOperations::badc*[\(RS\\_PER\\_00001,](#page-6-2)*

**Return value:** bool Returns true if an error occurred during operation

**Table 6.49: BasicOperations bad**

*Service name:* **[SWS\_PER\_00142]** d BasicOperations::operator!c

**Return value:** bool Returns true if an error occurred during operation. *Description:* Synonym of fail(). Returns true if an error occurred during operation.

**Table 6.50: BasicOperations operator!**

*Service name:* **[SWS\_PER\_00143]** d BasicOperations::operator boolc

**Return value:** bool Returns false if an error occurred during operation. *Description:* Synonym of !fail(). Returns false if an error occurred during operation.

**Table 6.51: BasicOperations operator bool**

*Service name:* **[SWS\_PER\_00141]** d BasicOperations::clearc*[\(RS\\_PER\\_00001,](#page-6-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-29-7"></span>*[\(RS\\_PER\\_00001,](#page-6-2) [RS\\_PER\\_00004\)](#page-8-6)*

<span id="page-29-6"></span>*[\(RS\\_PER\\_00001,](#page-6-2) [RS\\_PER\\_00004\)](#page-8-6)*

*Description:* Returns true if an error occurred during operation with a loss of integrity

with a loss of integrity of the stream.

**Parameters (out):** None **Exceptions:** None **Return value:** None

*Description:* Clears error flags.

**Parameters (in):** BasicOperations::

**Parameters (in):** BasicOperations::

**Return value:** BasicOperations::

**Parameters (in):** BasicOperations::

**Parameters (in):** BasicOperations::

**Return value:** BasicOperations::

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

31 of 44

left

right

OpenMode

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

left

right

OpenMode

<span id="page-30-1"></span>**6.2.3.2.11 operator& for BasicOperations::OpenMode**

*Syntax:* BasicOperations::OpenMode operator&

OpenMode const&

OpenMode const&

*Description:* Intersect all OpenMode modifiers into one OpenMode object.

**Table 6.54: operator& for BasicOperations::OpenMode**

— AUTOSAR CONFIDENTIAL —

<span id="page-30-0"></span>**6.2.3.2.10 operator| for BasicOperations::OpenMode**

*Syntax:* BasicOperations::OpenMode operator|

OpenMode const&

OpenMode const&

*Description:* Merge all OpenMode modifiers into one OpenMode object.

**Table 6.52: BasicOperations clear**

*Service name:* **[SWS\_PER\_00144]** doperator|c*[\(RS\\_PER\\_00001,](#page-6-2) [RS\\_PER\\_00004\)](#page-8-6)*

<span id="page-30-2"></span>(BasicOperations::OpenMode const& left, BasicOperations::OpenMode const& right)

**Table 6.53: operator| for BasicOperations::OpenMode**

*Service name:* **[SWS\_PER\_00145]** doperator&c*[\(RS\\_PER\\_00001,](#page-6-2) [RS\\_PER\\_00004\)](#page-8-6)*

<span id="page-30-3"></span>(BasicOperations::OpenMode const& left, BasicOperations::OpenMode const& right)

Left OpenMode modifiers.

Right OpenMode modifiers.

Please note: This operator is not a member of the BasicOperations class.

Left OpenMode modifiers.

Right OpenMode modifiers.

Please note: This operator is not a member of the BasicOperations class.

Returns intersection of OpenMode modifiers.

Document ID 858: AUTOSAR\_SWS\_Persistency

Returns merged OpenMode modifiers.

<span id="page-31-0"></span>**6.2.3.3 ReadAccessor class**

defined in the readaccessor.h header.

ara::per::BasicOperations. c*[\(RS\\_PER\\_00003\)](#page-7-0)*

*[RS\\_PER\\_00004\)](#page-8-6) Syntax:* std::size\_t read(char\* const s,

that were read.

<span id="page-31-6"></span>*[RS\\_PER\\_00004\)](#page-8-6)*

char const delim) **Parameters (in):** char const delim Char that is used as delimiter.

std::size\_t const n) **Parameters (in):** char\* const s Destination pointer for read bytes. **Parameters (in):** std::size\_t const n Number of bytes that should be read.

<span id="page-31-8"></span>c*[\(RS\\_PER\\_00001,](#page-6-2) [RS\\_PER\\_00004\)](#page-8-6)*

<span id="page-31-1"></span>**6.2.3.3.1 ReadAccessor::read**

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

<span id="page-31-2"></span>**6.2.3.3.2 ReadAccessor::getline**

**Parameters (inout):** None

**Exceptions:** None

**Parameters (in):** None **Parameters (inout):** None

32 of 44

<span id="page-31-3"></span>**6.2.3.3.3 ReadAccessor::operator»**

<span id="page-31-9"></span><span id="page-31-4"></span>**[SWS\_PER\_00117]** d The Persistency cluster shall provide an abstract class for read accessor operations. This class shall be called [ReadAccessor](#page-31-9) and shall be

<span id="page-31-10"></span>**[SWS\_PER\_00131]** d The [ReadAccessor](#page-31-10) class shall inherit from class

<span id="page-31-5"></span>*Service name:* **[SWS\_PER\_00118]** d ReadAccessor::readc*[\(RS\\_PER\\_00001,](#page-6-2)*

**Return value:** std::size\_t Returns the actual number of read bytes.

*Description:* The function reads n bytes into char pointer and returns actual number

**Table 6.55: ReadAccessor read**

*Service name:* **[SWS\_PER\_00119]** d ReadAccessor::getlinec*[\(RS\\_PER\\_00001,](#page-6-2)*

**Parameters (out):** std::string& string Destination for next string that will be read.

<span id="page-31-7"></span>**Table 6.56: ReadAccessor getline**

*Service name:* **[SWS\_PER\_00160]** d ReadAccessor::operator»c

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* ReadAccessor& getline(std::string& string,

**Return value:** ReadAccessor& Returns the ReadAccessor object. *Description:* The function reads the next string and stores it in string.

*[\(RS\\_PER\\_00001,](#page-6-2) [RS\\_PER\\_00004\)](#page-8-6) Syntax:* ReadAccessor& operator»(std::string& string)

**Parameters (out):** std::string& string Destination for next string that will be read.

**Table 6.57: ReadAccessor operator»**

<span id="page-32-7"></span>std::string& string, char const delim)

ReadAccessor to be read from.

<span id="page-32-10"></span>Please note: This function is not a member of the ReadAccessor class.

*Service name:* **[SWS\_PER\_00161]** dgetlinec*[\(RS\\_PER\\_00001,](#page-6-2) [RS\\_PER\\_00004\)](#page-8-6) Syntax:* ReadAccessor& getline(ReadAccessor& ifstream,

**Parameters (out):** std::string& string Destination for next string that will be read.

*Description:* The operator reads the next string from ifstream and stores it in string.

<span id="page-32-11"></span>**Table 6.58: getline**

<span id="page-32-4"></span>**[SWS\_PER\_00120]** d The Persistency cluster shall provide an abstract class for read/write accessor operations. This class shall be called [ReadWriteAccessor](#page-32-10) and

**[SWS\_PER\_00129]** d The [ReadWriteAccessor](#page-32-11) class shall inherit from class

<span id="page-32-12"></span><span id="page-32-5"></span>**[SWS\_PER\_00121]** d The Persistency cluster shall provide an abstract class for write accessor operations. This class shall be called [WriteAccessor](#page-32-12) and shall be

<span id="page-32-9"></span>**[SWS\_PER\_00130]** d The [WriteAccessor](#page-32-13) class shall inherit from class

*Service name:* **[SWS\_PER\_00122]** d WriteAccessor::fsyncc*[\(RS\\_PER\\_00001,](#page-6-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

defined in the writeaccessor.h header. c*[\(RS\\_PER\\_00001,](#page-6-2) [RS\\_PER\\_00004\)](#page-8-6)*

ara::per::ReadAccessor and ara::per::WriteAccessor. c*[\(RS\\_PER\\_00003\)](#page-7-0)*

**Return value:** ReadAccessor& Returns the ReadAccessor object. *Description:* The operator reads the next string and stores it in string.

**Parameters (in):** char const delim Char that is used as delimiter.

**Return value:** ReadAccessor& Returns the ReadAccessor object.

**Exceptions:** None

**Parameters (inout):** ReadAccessor&

<span id="page-32-1"></span>**6.2.3.4 ReadWriteAccessor class**

**Exceptions:** None

c*[\(RS\\_PER\\_00003\)](#page-7-0)*

33 of 44

<span id="page-32-2"></span>**6.2.3.5 WriteAccessor class**

<span id="page-32-3"></span>**6.2.3.5.1 WriteAccessor::fsync**

ara::per::BasicOperations. c*[\(RS\\_PER\\_00003\)](#page-7-0)*

<span id="page-32-13"></span><span id="page-32-6"></span>*[RS\\_PER\\_00004\)](#page-8-6)*

ifstream

<span id="page-32-8"></span>shall be defined in the readwriteaccessor.h header.

<span id="page-32-0"></span>**6.2.3.3.4 getline**

*Syntax:* void fsync()

age.

<span id="page-33-3"></span>*[RS\\_PER\\_00004\)](#page-8-6)*

**Parameters (in):** char const\* const s Source of bytes to write. **Parameters (in):** std::size\_t const n Number of bytes to write.

<span id="page-33-4"></span>*[RS\\_PER\\_00004\)](#page-8-6)*

*Description:* The function passes write buffer to OS.

**Return value:** std::size\_t Number of actual written bytes.

const n)

bytes.

*Description:* The function flushes and force the OS to write its data to persistent stor-

**Table 6.59: WriteAccessor fsync**

*Service name:* **[SWS\_PER\_00123]** d WriteAccessor::writec*[\(RS\\_PER\\_00001,](#page-6-2)*

*Description:* The function writes n bytes from s and returns actual number of written

**Table 6.60: WriteAccessor write**

*Service name:* **[SWS\_PER\_00124]** d WriteAccessor::flushc*[\(RS\\_PER\\_00001,](#page-6-2)*

**Table 6.61: WriteAccessor flush**

*Service name:* **[SWS\_PER\_00125]** d WriteAccessor::operator«c

— AUTOSAR CONFIDENTIAL —

The string to be put into the WriteAccessor.

Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* WriteAccessor& operator«(std::string const& string)

<span id="page-33-5"></span>*[\(RS\\_PER\\_00001,](#page-6-2) [RS\\_PER\\_00004\)](#page-8-6)*

*Syntax:* std::size\_t write(char const\* const s, std::size\_t

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

<span id="page-33-0"></span>**6.2.3.5.2 WriteAccessor::write**

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

<span id="page-33-1"></span>**6.2.3.5.3 WriteAccessor::flush**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

*Syntax:* void flush()

<span id="page-33-2"></span>**6.2.3.5.4 WriteAccessor::operator«**

**Parameters (in):** std::string const&

**Parameters (inout):** None **Parameters (out):** None

34 of 44

string

**Exceptions:** None

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

**Parameters (in):** None

**Parameters (out):** None **Exceptions:** None

**Parameters (in):** None

**Parameters (out):** None **Exceptions:** None

<span id="page-34-0"></span>**6.2.3.5.5 endl**

<span id="page-34-1"></span>**6.2.3.5.6 flush**

35 of 44

**Return value:** WriteAccessor& Returns the WriteAccessor object.

*[\(RS\\_PER\\_00001,](#page-6-2) [RS\\_PER\\_00004\)](#page-8-6) Syntax:* WriteAccessor& operator«(WriteAccessor& (\*op)(WriteAccessor&))

**Return value:** WriteAccessor& Returns the WriteAccessor object.

*Description:* Operator overload for endl and flush (see below).

*Syntax:* WriteAccessor& endl(WriteAccessor&)

*Syntax:* WriteAccessor& flush(WriteAccessor&)

*Description:* The functions flush calls flush().

<span id="page-34-2"></span>**Table 6.62: WriteAccessor operator«**

*Service name:* **[SWS\_PER\_00126]** d WriteAccessor::operator«c

<span id="page-34-3"></span>**Table 6.63: WriteAccessor operator«**

**Table 6.64: endl**

**Table 6.65: flush**

— AUTOSAR CONFIDENTIAL —

*Service name:* **[SWS\_PER\_00128]** d flushc*[\(RS\\_PER\\_00001,](#page-6-2) [RS\\_PER\\_00004\)](#page-8-6)*

**Parameters (inout):** WriteAccessor& WriteAccessor object to be modified.

**Return value:** WriteAccessor& Returns the WriteAccessor object.

<span id="page-34-4"></span>Please note: This function is not a member of the WriteAccessor class.

Please note: This function is not a member of the WriteAccessor class.

Document ID 858: AUTOSAR\_SWS\_Persistency

*Service name:* **[SWS\_PER\_00127]** d endlc*[\(RS\\_PER\\_00001,](#page-6-2) [RS\\_PER\\_00004\)](#page-8-6)*

**Parameters (inout):** WriteAccessor& WriteAccessor object to be modified.

**Return value:** WriteAccessor& Returns the WriteAccessor object. *Description:* The function writes newline to the file and calls flush().

*Description:* The operator writes string to the WriteAccessor.

> Exception Physical Storage Error

Exception Storage Location NotFound

<span id="page-35-0"></span>**6.2.4 Exceptions**

c*[\(RS\\_PER\\_00002\)](#page-7-1)*

36 of 44

<span id="page-35-1"></span>**6.2.4.1 ExceptionLogicError class**

ceptions mapping table chapter [\(subsection 6.2.4\)](#page-35-0).

<span id="page-35-2"></span>**[SWS\_PER\_00500] Exceptions mapping table** d

Exceptions Exception

Logic Error

<span id="page-35-3"></span>To check which API can throw the [ExceptionLogicError](#page-35-3) exception check the Ex-

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

KvsType::KvsType no no no KvsType::~KvsType no no no KvsType::GetSInt yes no no KvsType::GetUInt yes no no KvsType::GetSInt64 yes no no KvsType::GetUInt64 yes no no KvsType::GetFloat yes no no KvsType::GetString yes no no KvsType::GetBool yes no no KvsType::GetBinary yes no no KvsType::GetStatus no no no KvsType::GetKey no no no KvsType::SetKey no no no KvsType::IsSignedInteger no no no KvsType::IsUnsignedInteger no no no KvsType::StoreArray no yes no KvsType::GetArray no yes no KeyValueStorage::KeyValueStorage no yes yes KeyValueStorage:: KeyValueStorage no no no KeyValueStorage::GetAllKeys yes no yes KeyValueStorage::HasKey no no no KeyValueStorage::GetValue no no no KeyValueStorage::SetValue yes no yes KeyValueStorage::RemoveKey no no no KeyValueStorage::RemoveAllKeys no no no KeyValueStorage::SyncToStorage yes no yes

<span id="page-36-0"></span>**6.2.4.1.1 ExceptionLogicError Constructor**

*Syntax:* ExceptionLogicError

<span id="page-36-1"></span>**6.2.4.1.2 ExceptionLogicError::what**

*Syntax:* const char\* what();

tion.

**Return value:** const char\* Reason of exception.

<span id="page-36-2"></span>**6.2.4.2 ExceptionStorageLocationNotFound class**

**Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

37 of 44

<span id="page-36-5"></span>*[\(RS\\_AP\\_00118\)](#page-6-3)*

**Parameters (in):** const std::string& Error message.

*Service name:* **[SWS\_PER\_00076]** dExceptionLogicError Constructorc

*Description:* The [ExceptionLogicError](#page-35-3) class shall provide an exception which

<span id="page-36-6"></span>**Table 6.66: ExceptionLogicError Constructor**

*Service name:* **[SWS\_PER\_00132]** dExceptionLogicError::whatc*[\(RS\\_AP\\_00118\)](#page-6-3)*

*Description:* This method gives access to the error message contained in the excep-

**Table 6.67: ExceptionLogicError::what**

<span id="page-36-7"></span>To check which API can throw the [ExceptionStorageLocationNotFound](#page-36-7) excep-

*Service name:* **[SWS\_PER\_00060]** dExceptionStorageLocationNotFound Con-

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

(const std::string& location);

tion check the Exceptions mapping table chapter [\(subsection 6.2.4\)](#page-35-0).

<span id="page-36-3"></span>**6.2.4.2.1 ExceptionStorageLocationNotFound Constructor**

<span id="page-36-4"></span>structorc*[\(RS\\_AP\\_00118\)](#page-6-3)*

*Syntax:* ExceptionStorageLocationNotFound

**Parameters (in):** const std::string& Error message.

shall be defined in file perexceptions.h.

can be thrown by functions defined within the ara::per package. This exception is raised when logical errors occur during runtime. The class

(const std::string& message);

*Description:* The [ExceptionStorageLocationNotFound](#page-36-7) class shall provide an

**Table 6.68: ExceptionStorageLocationNotFound Constructor**

*Service name:* **[SWS\_PER\_00133]** dExceptionStorageLocationNotFound::whatc

*Description:* This method gives access to the error message contained in the excep-

**Table 6.69: ExceptionStorageLocationNotFound::what**

<span id="page-37-6"></span>To check which API can throw the [ExceptionPhysicalStorageError](#page-37-6) exception

*Service name:* **[SWS\_PER\_00061]** dExceptionPhysicalStorageError Con-

*Description:* The [ExceptionPhysicalStorageError](#page-37-6) class shall provide an ex-

**Table 6.70: ExceptionPhysicalStorageError Constructor**

— AUTOSAR CONFIDENTIAL —

ception which is thrown if a severe error which might happen during the operation, such as out of memory or writing/reading to the storage return

Document ID 858: AUTOSAR\_SWS\_Persistency

an error. The class shall be defined in file perexceptions.h.

(const std::string& message);

check the Exceptions mapping table chapter [\(subsection 6.2.4\)](#page-35-0).

<span id="page-37-4"></span>structorc*[\(RS\\_AP\\_00118\)](#page-6-3)*

fined in file perexceptions.h.

<span id="page-37-0"></span>**6.2.4.2.2 ExceptionStorageLocationNotFound::what**

<span id="page-37-5"></span>*[\(RS\\_AP\\_00118\)](#page-6-3)*

**Return value:** const char\* Reason of exception.

<span id="page-37-2"></span>**6.2.4.3.1 ExceptionPhysicalStorageError Constructor**

*Syntax:* ExceptionPhysicalStorageError

**Parameters (in):** const std::string& Error message.

<span id="page-37-3"></span>**6.2.4.3.2 ExceptionPhysicalStorageError::what**

*Syntax:* const char\* what();

tion.

<span id="page-37-1"></span>**6.2.4.3 ExceptionPhysicalError class**

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None **Return value:** None

38 of 44

exception which will be thrown if the requested storage location is not found or not configured in the AUTOSAR model. The class shall be de-

*Service name:* **[SWS\_PER\_00134]** dExceptionPhysicalStorageError::whatc

*Description:* This method gives access to the error message contained in the excep-

**Table 6.71: ExceptionPhysicalStorageError::what**

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure *Note* This meta-class represents the ability to support the formal modeling of application

**Tags:** atp.Status=draft; atp.recommendedPackage=AdaptiveApplicationSw

**Table A.1: AdaptiveApplicationSwComponentType**

— AUTOSAR CONFIDENTIAL —

CollectableElement, Identifiable, MultilanguageReferrable, PackageableElement,

0..1 aggr This aggregation represents the internal behavior

the AUTOSAR adaptive platform.

Point.shortLabel; atp.Status=draft vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=internalBehavior, variation

<span id="page-38-2"></span>of the AdaptiveApplicationSwComponentType for

Document ID 858: AUTOSAR\_SWS\_Persistency

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

software on the AUTOSAR adaptive platform. Consequently, it shall only be used on

<span id="page-38-1"></span>*[\(RS\\_AP\\_00118\)](#page-6-3)*

**Return value:** const char\* Reason of exception.

directly in the scope of describing specific meta-model semantics.

*Syntax:* const char\* what();

tion.

<span id="page-38-0"></span>**A Mentioned Class Tables**

ComponentTypes

AdaptiveSwcInt ernalBehavior

internalBe havior

39 of 44

*Class* **AdaptiveApplicationSwComponentType**

the AUTOSAR adaptive platform.

[Referrable,](#page-43-1) SwComponentType *Attribute Type Mul. Kind Note*

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Exceptions:** None

*Class* **CryptoNeed**

primitiveFa mily

cryptoNee

d

40 of 44

*Attribute Type Mul. Kind Note*

*Class* **CryptoNeedToCryptoJobMapping**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

job.

*Class* **PersistencyFile**

deployment level.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* This meta-class represents a statement regarding the applicable crypto use case.

**Tags:** atp.Status=draft; atp.recommendedPackage=CryptoNeeds *Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, CollectableElement,

<span id="page-39-1"></span>Identifiable, MultilanguageReferrable, PackageableElement, [Referrable](#page-43-1)

**Table A.2: CryptoNeed**

*Note* This meta-class represents the ability to define a mapping from crypto need to crypto

cryptoJob CryptoJob 1 ref This represents the crypto job part of the mapping

<span id="page-39-0"></span>**Table A.3: CryptoNeedToCryptoJobMapping**

**Tags:** atp.Status=draft; atp.recommendedPackage=PersistencyFiles *Base* ARElement, ARObject, CollectableElement, Identifiable, MultilanguageReferrable, PackageableElement, [Referrable,](#page-43-1) UploadablePackageElement

path String 0..1 attr This attribute holds the absolute path to the

**Table A.4: PersistencyFile**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Persistency *Note* This meta-class represents the model of a file as part of the persistency on

[CryptoNeed](#page-39-1) 1 ref This represents the crypto need part of the

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Crypto

*Base* ARObject, Identifiable, MultilanguageReferrable, [Referrable](#page-43-1)

String 1 attr This attribute represents the ability to specify the

<span id="page-39-2"></span>**Tags:** atp.Status=draft

algorithm family of the crypto need.

from crypto need to crypto job.

mapping from crypto need to crypto job.

represented file on the file system.

Document ID 858: AUTOSAR\_SWS\_Persistency

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

*Class* **PersistencyFileProxyInterface**

persistency use cases for files.

*Attribute Type Mul. Kind Note*

*Class* **PersistencyFileProxyToFileMapping**

*Attribute Type Mul. Kind Note*

Mappings

Array

PersistencyFile

encoding BaseTypeEnco

<span id="page-40-2"></span>maxNumb erOfFiles

persistenc yFileArray

portPrototy

pe

41 of 44

dingString

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* This meta-class provides the ability to implement a PortInterface for supporting

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

PersistencyInterface, PortInterface, [Referrable](#page-43-1)

**Tags:** atp.Status=draft; atp.recommendedPackage=PersistencyFileProxyInterfaces

CollectableElement, Identifiable, MultilanguageReferrable, PackageableElement,

PositiveInteger 0..1 attr This attribute represents the definition of an upper

**Table A.5: PersistencyFileProxyInterface**

**Tags:** atp.Status=draft; atp.recommendedPackage=PersistentFileProxyToFile

files.

[PortPrototype](#page-42-0) 0..1 iref This reference represents the mapped

process Process 0..1 ref This reference represents the process required as

**Table A.6: PersistencyFileProxyToFileMapping**

— AUTOSAR CONFIDENTIAL —

*Base* ARElement, ARObject, CollectableElement, Identifiable, MultilanguageReferrable, PackageableElement, [Referrable,](#page-43-1) UploadablePackageElement

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Persistency *Note* This meta-class represents the ability to define a mapping between a file on

deployment level to a given PortPrototype.

<span id="page-40-1"></span>context of the enclosing PersistencyFileProxyInterface.

0..1 ref This reference represents the mapped array of

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

context for the mapping.

**Tags:** atp.Status=draft

Document ID 858: AUTOSAR\_SWS\_Persistency

PortPrototype.

<span id="page-40-0"></span>0..1 attr This attribute supports the definition of an

encoding of the corresponding physical files.

The possible values of this attribute may be partially standardized by AUTOSAR. But it is also possible to extend the set of values in a custom way (provided that the custom values use a notation that ensures the absence of clashes with further extensions of the standardized values, e.g.

bound for the handling of files at run-time in the

by using a company-specific prefix).

*Class* **PersistencyKeyValueDatabase**

*Attribute Type Mul. Kind Note* – – – – –

*Class* **PersistencyKeyValueDatabaseInterface**

persistency use cases for data.

*Attribute Type Mul. Kind Note* – – – – –

ValueDatabaseMappings

*Attribute Type Mul. Kind Note*

[PersistencyKey](#page-41-2) [ValueDatabase](#page-41-2)

keyValueS torage

persistenc yPortProtot

ype

42 of 44

Interfaces

<span id="page-41-2"></span>level.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Persistency

*Note* This meta-class represents the ability to model a key/value data base on deployment

*Base* ARElement, ARObject, CollectableElement, Identifiable, MultilanguageReferrable, PackageableElement, [Referrable,](#page-43-1) UploadablePackageElement

<span id="page-41-0"></span>**Table A.7: PersistencyKeyValueDatabase**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* This meta-class provides the ability to implement a PortInterface for supporting

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

**Table A.8: PersistencyKeyValueDatabaseInterface**

*Note* This meta-class represents the ability to define a mapping between a PortPrototype

*Base* ARElement, ARObject, CollectableElement, Identifiable, MultilanguageReferrable, PackageableElement, [Referrable,](#page-43-1) UploadablePackageElement

**Tags:** atp.Status=draft; atp.recommendedPackage=PersistentPortPrototypeToKey

<span id="page-41-1"></span>storage.

process Process 0..1 ref This reference represents the process required for

— AUTOSAR CONFIDENTIAL —

0..1 ref This reference represents the mapped key-value

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

context of the mapping.

**Tags:** atp.Status=draft

Document ID 858: AUTOSAR\_SWS\_Persistency

[PortPrototype](#page-42-0) 0..1 iref This reference represents the affected Persistency PortPrototype

PersistencyInterface, PortInterface, [Referrable](#page-43-1)

*Class* **PersistencyPortPrototypeToKeyValueDatabaseMapping**

and a key used in a persistent storage.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Persistency

**Tags:** atp.Status=draft; atp.recommendedPackage=PersistencyKeyValueDatabases

**Tags:** atp.Status=draft; atp.recommendedPackage=PersistencyKeyValueDatabase

CollectableElement, Identifiable, MultilanguageReferrable, PackageableElement,

*Attribute Type Mul. Kind Note*

*Class* **PersistencyProvidedComSpec**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Base* ARObject, PPortComSpec

[PersistencyRed](#page-42-1) [undancyEnum](#page-42-1)

*Enumeration* **PersistencyRedundancyEnum**

*Literal Description*

**Tags:** atp.Status=draft

to integrator decisions.

*Class* **PortPrototype (abstract)**

element with respect to redundancy.

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=0

the conditional existence of ports.

Referrable, [Referrable](#page-43-1) *Attribute Type Mul. Kind Note*

redundanc

y

43 of 44

**Table A.9: PersistencyPortPrototypeToKeyValueDatabaseMapping**

*Note* This meta-class represents the ability to define port-specific attributes for supporting

**Table A.10: PersistencyProvidedComSpec**

none This value represents the requirement that a piece of data to be stored persistently

redundant This value represents the requirement that a piece of data to be stored persistently

<span id="page-42-0"></span>**Table A.11: PersistencyRedundancyEnum**

*Base* ARObject, AtpBlueprintable, AtpFeature, AtpPrototype, Identifiable, Multilanguage

— AUTOSAR CONFIDENTIAL —

The nature of the redundant persistent storage is not further qualified and subject

The aggregation of PortPrototypes is subject to variability with the purpose to support

Document ID 858: AUTOSAR\_SWS\_Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ComSpec *Note* This meta-class provides a way to specify the behavior of a given persistent data

shall not end up in a redundant persistent storage facility.

shall end up in a redundant persistent storage facility.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

<span id="page-42-2"></span><span id="page-42-1"></span>0..1 attr This attribute represents a requirement towards the redundancy of storage.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ComSpec

use cases of data persistency on the provided side.

\* aggr Annotation of this PortPrototype with respect to client/server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this mode port.

\* aggr Annotations on this non voilatile data port.

0..1 aggr This attribute allows for the definition of further

sender/receiver communication.

qualification of the semantics of a PortPrototype.

object. It needs to be unique within its context and is intended for humans but even more for technical

**Tags:** xml.enforceMinMultiplicity=true;

composed of several shortNameFragments.

Document ID 858: AUTOSAR\_SWS\_Persistency

\* aggr This specifies how the Referrable.shortName is

**Tags:** xml.sequenceOffset=-90

xml.sequenceOffset=-100

\* aggr Annotations on this parameter port.

**Tags:** atp.Status=draft

\* aggr Collection of annotations of this ports

\* aggr Annotations on this trigger port.

<span id="page-43-1"></span>**Table A.12: PortPrototype**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

<span id="page-43-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the

**Table A.13: Referrable**

— AUTOSAR CONFIDENTIAL —

reference.

*Note* Instances of this class can be referred to by their identifier (while adhering to

*Attribute Type Mul. Kind Note*

ClientServerAnn

DelegatedPortA nnotation

IoHwAbstraction ServerAnnotatio

ModePortAnnot

NvDataPortAnn

ParameterPortA nnotation

PortPrototypePr

SenderReceiver Annotation

TriggerPortAnn

namespace borders).

ShortNameFrag

ment

*Attribute Type Mul. Kind Note*

otation

*Class* **Referrable (abstract)**

*Base* ARObject

otation

n

ation

otation

ops

clientServe rAnnotatio

delegated PortAnnota

ioHwAbstr actionServ erAnnotati

modePortA nnotation

nvDataPort Annotation

parameter PortAnnota

portPrototy peProps

senderRec eiverAnnot ation

triggerPort Annotation

shortName Fragment

44 of 44

tion

n

tion

on