**Document Title** Specification of Persistency

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 858

**Document Status** Final

**Part of Standard Release** 17-03

2017-03-31 17-03

1 of 17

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

2 of 17

writing from the publisher.

**Table of Contents**

3 of 17

[1 Introduction and functional overview](#page-3-0) 4

[2 Related documentation](#page-3-1) 4

[3 Constraints and assumptions](#page-3-3) 4

[4 Requirements Tracing](#page-3-5) 4

[5 API specification](#page-5-0) 6

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[5.1 Class definitions](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [5.1.1 KvsType class](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [5.1.2 KeyValueStorageBase class](#page-10-0) . . . . . . . . . . . . . . . . . . 11 [5.1.3 KeyValueStorage class](#page-12-0) . . . . . . . . . . . . . . . . . . . . . 13 [5.1.4 arafstream class](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.5 araifstream class](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.6 araofstream class](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.1.7 logic error](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.1.8 storage location not found](#page-16-0) . . . . . . . . . . . . . . . . . . . . 17 [5.1.9 physical storage error](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . 17

[2.1 Input documents & related standards and norms](#page-3-2) . . . . . . . . . . . . 4

[3.1 Limitations](#page-3-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4

<span id="page-3-0"></span>**1 Introduction and functional overview**

the Adaptive Platform.

<span id="page-3-1"></span>**2 Related documentation**

<span id="page-3-6"></span>[1] Requirements on Persistency AUTOSAR\_RS\_Persistency

AUTOSAR\_RS\_General

in upcoming releases

<span id="page-3-5"></span>**4 Requirements Tracing**

<span id="page-3-4"></span>**3.1 Limitations**

ments of these.

4 of 17

This document is the software specification of the Persistency functional cluster within

Persistency offers mechanisms to Adaptive Applications to store information in the non-volatile memory of a machine. The data is available over boot and ignition cycles.

• Specification is currently very close to a particular implemententation, users can

• APIs are not modeled and are expected to be formulated in a more abstract form

• The persistency API is not able to handle concurrent access to one persistent storage location. Data can only be shared between multiple applications in read

only mode where no applications writes to that persistent storage location.

The following table references the features specified in [\[1\]](#page-3-6), [\[2\]](#page-3-7) and links to the fulfill-

<span id="page-3-10"></span><span id="page-3-9"></span><span id="page-3-8"></span>**[RS\_AP\_00115]** Standardized scope/namespace definition [\[SWS\\_PER\\_00002\]](#page-5-2) **[RS\_AP\_00116]** Header file name [\[SWS\\_PER\\_00003\]](#page-6-1) **[RS\_AP\_00117]** Class and structure names [\[SWS\\_PER\\_00003\]](#page-6-1)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

**Feature Description Satisfied by**

Persistency offers a library-based approach to access the non-volatile memory.

<span id="page-3-2"></span>**2.1 Input documents & related standards and norms**

<span id="page-3-7"></span>[2] General Requirements specific to Adaptive Platform

expect that the level of abstraction will increase

<span id="page-3-3"></span>**3 Constraints and assumptions**

> [\[SWS\\_PER\\_00061\]](#page-16-3) [\[SWS\\_PER\\_00062\]](#page-7-0) [\[SWS\\_PER\\_00066\]](#page-11-0) [\[SWS\\_PER\\_00069\]](#page-11-1) [\[SWS\\_PER\\_00070\]](#page-10-1) [\[SWS\\_PER\\_00071\]](#page-8-0) [\[SWS\\_PER\\_00072\]](#page-10-2) [\[SWS\\_PER\\_00073\]](#page-12-2) [\[SWS\\_PER\\_00074\]](#page-9-0) [\[SWS\\_PER\\_00075\]](#page-9-1) [\[SWS\\_PER\\_00076\]](#page-15-1)

> [\[SWS\\_PER\\_00021\]](#page-12-3) [\[SWS\\_PER\\_00022\]](#page-13-1) [\[SWS\\_PER\\_00023\]](#page-13-2) [\[SWS\\_PER\\_00024\]](#page-13-3) [\[SWS\\_PER\\_00025\]](#page-14-1) [\[SWS\\_PER\\_00026\]](#page-14-2) [\[SWS\\_PER\\_00027\]](#page-14-3) [\[SWS\\_PER\\_00028\]](#page-15-2) [\[SWS\\_PER\\_00029\]](#page-15-3) [\[SWS\\_PER\\_00053\]](#page-12-4) [\[SWS\\_PER\\_00054\]](#page-13-4) [\[SWS\\_PER\\_00055\]](#page-13-5) [\[SWS\\_PER\\_00056\]](#page-14-4) [\[SWS\\_PER\\_00057\]](#page-15-4) [\[SWS\\_PER\\_00058\]](#page-15-5)

> [\[SWS\\_PER\\_00011\]](#page-7-1) [\[SWS\\_PER\\_00012\]](#page-8-1) [\[SWS\\_PER\\_00014\]](#page-8-2) [\[SWS\\_PER\\_00019\]](#page-9-2) [\[SWS\\_PER\\_00042\]](#page-10-3) [\[SWS\\_PER\\_00043\]](#page-10-4) [\[SWS\\_PER\\_00044\]](#page-10-5) [\[SWS\\_PER\\_00045\]](#page-11-2) [\[SWS\\_PER\\_00052\]](#page-12-5)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-4-1"></span>**[RS\_AP\_00118]** Exceptions [\[SWS\\_PER\\_00060\]](#page-16-2)

on a platform instance persistently over boot and

<span id="page-4-2"></span>**[RS\_PER\_00001]** Adaptive Applications shall be able to store data

<span id="page-4-0"></span>**[RS\_PER\_00002]** Adaptive Applications shall be able to retrieve data

5 of 17

persistently stored on a platform instance.

— AUTOSAR CONFIDENTIAL —

ignition cycles.

> [\[SWS\\_PER\\_00003\]](#page-6-1) [\[SWS\\_PER\\_00004\]](#page-6-2) [\[SWS\\_PER\\_00005\]](#page-7-2) [\[SWS\\_PER\\_00006\]](#page-7-3) [\[SWS\\_PER\\_00007\]](#page-7-4) [\[SWS\\_PER\\_00010\]](#page-7-5) [\[SWS\\_PER\\_00013\]](#page-8-3) [\[SWS\\_PER\\_00015\]](#page-9-3) [\[SWS\\_PER\\_00016\]](#page-9-4) [\[SWS\\_PER\\_00017\]](#page-9-5) [\[SWS\\_PER\\_00018\]](#page-9-6) [\[SWS\\_PER\\_00020\]](#page-9-7) [\[SWS\\_PER\\_00040\]](#page-10-6) [\[SWS\\_PER\\_00041\]](#page-10-7) [\[SWS\\_PER\\_00046\]](#page-11-3) [\[SWS\\_PER\\_00047\]](#page-11-4) [\[SWS\\_PER\\_00048\]](#page-11-5) [\[SWS\\_PER\\_00049\]](#page-11-6) [\[SWS\\_PER\\_00050\]](#page-11-7) [\[SWS\\_PER\\_00051\]](#page-12-6) [\[SWS\\_PER\\_00059\]](#page-10-8) [\[SWS\\_PER\\_00077\]](#page-10-9) [\[SWS\\_PER\\_00078\]](#page-7-6)

> [\[SWS\\_PER\\_00021\]](#page-12-3) [\[SWS\\_PER\\_00022\]](#page-13-1) [\[SWS\\_PER\\_00023\]](#page-13-2) [\[SWS\\_PER\\_00024\]](#page-13-3) [\[SWS\\_PER\\_00025\]](#page-14-1) [\[SWS\\_PER\\_00026\]](#page-14-2) [\[SWS\\_PER\\_00027\]](#page-14-3) [\[SWS\\_PER\\_00028\]](#page-15-2) [\[SWS\\_PER\\_00029\]](#page-15-3) [\[SWS\\_PER\\_00053\]](#page-12-4) [\[SWS\\_PER\\_00054\]](#page-13-4) [\[SWS\\_PER\\_00055\]](#page-13-5) [\[SWS\\_PER\\_00056\]](#page-14-4) [\[SWS\\_PER\\_00057\]](#page-15-4) [\[SWS\\_PER\\_00058\]](#page-15-5)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-5-3"></span>**[RS\_PER\_00003]** Adaptive Applications shall be able to access data identified by a unique identifier

<span id="page-5-4"></span>**[RS\_PER\_00004]** Adaptive Applications shall be able to access file-like structures.

<span id="page-5-2"></span>**[SWS\_PER\_00002]** d All specified classes within the Persistency specification shall

— AUTOSAR CONFIDENTIAL —

reside within the C++ namespace ara::per. c*[\(RS\\_AP\\_00115\)](#page-3-8)*

<span id="page-5-0"></span>**5 API specification**

<span id="page-5-1"></span>**5.1 Class definitions**

6 of 17

kNotSupported = 0,

kFloat, kDouble, kSInt8, kSInt16, kSInt32, kSInt64, kUInt8, kUInt16, kUInt32, kUInt64, kString, kBinary, kBoolean, kObject, kNotSet

<span id="page-6-1"></span>**[SWS\_PER\_00003]** d The KvsType class defined in the kvstype.h header file shall define a container class for storing different kinds of data inside. The type of the data

**[SWS\_PER\_00004]** d The KvsType class shall provide an enumeration to get the

• kSuccess indicates that the value was successfully restored from the KVS-

• kSuccessDefaultValue indicates that the requested value wasn't found, but

• kCheckSumError the key-value pair was found, but the checksum of it is incor-

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-6-0"></span>**5.1.1 KvsType class**

class KvsType {

};

Status of an access to the KVS.

kSuccess = 0,

kCheckSumError, kGeneralError

kNotFound,

storage.

rect.

7 of 17

enum class Status : uint8\_t {

kSuccessDefaultValue,

a default value could be restored.

• kGeneralError any other failure.

• kNotFound requested key was not found.

};

};

itself is defined by the Type-Enumeration member.

enum class Type : uint8\_t {

<span id="page-6-2"></span>c*[\(RS\\_PER\\_00003,](#page-5-3) [RS\\_AP\\_00117,](#page-3-9) [RS\\_AP\\_00116\)](#page-3-10)*

<span id="page-7-2"></span>**[SWS\_PER\_00005]** d The KvsType class shall provide constructor methods for every

• Value: The value that is of type Type to construct a new KvsType object.

<span id="page-7-3"></span>**[SWS\_PER\_00006]** d The KvsType class shall provide a default constructor method,

<span id="page-7-4"></span>**[SWS\_PER\_00007]** d The KvsType class shall provide a generic constructor method,

<span id="page-7-6"></span>**[SWS\_PER\_00078]** d The KvsType class shall be movable. c*[\(RS\\_PER\\_00003\)](#page-5-3)*

<span id="page-7-5"></span>**[SWS\_PER\_00010]** d The KvsType shall provide a method to get the type of the value

<span id="page-7-1"></span>**[SWS\_PER\_00011]** d The KvsType class shall provide methods to retrieve the Data of the value stored in the KVS-Pair. The return types shall match the types within the Type-Enumeration. The name is constructed of "Get<Type>". For integers there is a simplification. Only GetSInt, GetUInt, GetSInt64 and GetUInt64 shall be implemented.

**[SWS\_PER\_00062]** d The following functions shall throw the exception of type ara::per::exceptions::logic\_error for example if a wrong "Get<Type>"

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

possible datatype in the Type-Enumeration, taking one argument:

that creates a "not found"-state object, taking no argument.

KvsType(void\* data, std::size\_t len);

c*[\(RS\\_PER\\_00003\)](#page-5-3)*

For example:

c*[\(RS\\_PER\\_00003\)](#page-5-3)*

KvsType();

c*[\(RS\\_PER\\_00003\)](#page-5-3)*

c*[\(RS\\_PER\\_00003\)](#page-5-3)*

stored in the KVS-Pair.

c*[\(RS\\_PER\\_00003\)](#page-5-3)*

<span id="page-7-0"></span>c*[\(RS\\_PER\\_00002\)](#page-4-0)*

8 of 17

KvsType(bool value); KvsType(int8\_t value);

for any plain-old-datatype (POD)-type.

Type GetType() const noexcept;

int32\_t GetSInt() const noexcept(false); uint32\_t GetUInt() const noexcept(false); int64\_t GetSInt64() const noexcept(false); uint64\_t GetUInt64() const noexcept(false); float GetFloat() const noexcept(false); double GetDouble() const noexcept(false);

bool GetBool() const noexcept(false);

std::string GetString() const noexcept(false);

function is used to retrieve data from the persistent storage.

int32\_t GetSInt() const noexcept(false); uint32\_t GetUInt() const noexcept(false); int64\_t GetSInt64() const noexcept(false); uint64\_t GetUInt64() const noexcept(false); float GetFloat() const noexcept(false); double GetDouble() const noexcept(false);

bool GetBool() const noexcept(false);

• param len: Length the data

c*[\(RS\\_AP\\_00118\)](#page-4-1)*

Enumeration.

Usage example:

c*[\(RS\\_PER\\_00002\)](#page-4-0)*

c*[\(RS\\_AP\\_00118\)](#page-4-1)*

<span id="page-8-2"></span>c*[\(RS\\_PER\\_00003\)](#page-5-3)*

KVS-pair.

9 of 17

• Given memory is nullptr

• Number of bytes to read is 0

Status GetStatus() const noexcept;;

3

5

rors occur:

std::string GetString() const noexcept(false);

Restores the stored value to the given memory address.

<sup>1</sup> **struct** MyStructureWithPodData { .... }; <sup>2</sup> KeyValueStorage db("databasename.json");

<sup>6</sup> KvsType binary = db.getValue("my-binary-key"); <sup>7</sup> binary.GetBinary(&mystruct, **sizeof**(mystruct));

• Number of stored bytes does not match to the given memory

<sup>4</sup> MyStructureWithPodData mystruct;

<span id="page-8-1"></span>**[SWS\_PER\_00012]** d The KvsType class shall provide a method to retrieve the binary Data of the value stored in the KVS-Pair identified by the kBinary value of the Type-

<span id="page-8-0"></span>**[SWS\_PER\_00071]** d The function GetBinary can throw the exception of type ara::per::exceptions::logic\_error. This happens if one of the following er-

<span id="page-8-3"></span>**[SWS\_PER\_00013]** d The KvsType class shall provide a method to get the status of the KVS-Pair. The status shall be checked by the client before trying to use the stored

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

void GetBinary(void\* data, std::size\_t len) noexcept(false);

• param data: Pointer to the memory, where the data is to be restored

**[SWS\_PER\_00014]** d The KvsType class shall provide a method to get the key of the

<span id="page-9-3"></span>**[SWS\_PER\_00015]** d The KvsType class shall provide a method to set the key of the

<span id="page-9-4"></span>**[SWS\_PER\_00016]** d The KvsType class shall provide a method to check if the inter-

<span id="page-9-5"></span>**[SWS\_PER\_00017]** d The KvsType class shall provide a method to check if the inter-

<span id="page-9-6"></span>**[SWS\_PER\_00018]** d The KvsType class shall provide a template method to store an array of [integer, floating point, or KvsType]. The container must be iterable and the

<span id="page-9-0"></span>**[SWS\_PER\_00074]** d The function StoreArray can throw the exception of type ara::per::exceptions::logic\_error and

<span id="page-9-2"></span>**[SWS\_PER\_00019]** d The KvsType class shall provide a method to get an array. Returns a vector of requested type. Supported types are [integer, floating point and KVSType]. Restores the items in same order as they were saved with StoreArray.

<span id="page-9-1"></span>**[SWS\_PER\_00075]** d The function GetArray can throw the exception of type ara::per::exceptions::logic\_error and

<span id="page-9-7"></span>**[SWS\_PER\_00020]** d The KvsType class shall provide a method to add an element

— AUTOSAR CONFIDENTIAL —

ara::per::exceptions::physical\_storage\_error. c*[\(RS\\_AP\\_00118\)](#page-4-1)*

template <class T> std::vector<T> GetArray() noexcept(false);

ara::per::exceptions::physical\_storage\_error. c*[\(RS\\_AP\\_00118\)](#page-4-1)*

noexcept(false);

Document ID 858: AUTOSAR\_SWS\_Persistency

elements are stored in the iteration order to the KVS internal data structure.

template <class Array> void StoreArray(const Array& array)

KVS-Pair.

KVS-Pair.

c*[\(RS\\_PER\\_00002\)](#page-4-0)*

c*[\(RS\\_PER\\_00003\)](#page-5-3)*

c*[\(RS\\_PER\\_00003\)](#page-5-3)*

c*[\(RS\\_PER\\_00003\)](#page-5-3)*

c*[\(RS\\_PER\\_00003\)](#page-5-3)*

c*[\(RS\\_PER\\_00002\)](#page-4-0)*

10 of 17

to the internal array container.

std::string GetKey() const noexcept;

void SetKey(const std::string& name) noexcept;

nal type is any of the signed integer types (8,16,32,64bit)

nal type is any of the unsigned integer types (8,16,32,64bit)

bool IsSignedInteger() const noexcept;

bool IsUnsignedInteger() const noexcept;

void AddArrayItem(const KvsType& kvs) noexcept(false);

ara::per::exceptions::logic\_error. c*[\(RS\\_AP\\_00118\)](#page-4-1)*

<span id="page-10-2"></span>**[SWS\_PER\_00072]** d The function AddArrayItem can throw the exception of type

<span id="page-10-6"></span>**[SWS\_PER\_00040]** d The KeyValueStorageBase class defined in the keyvaluestorage.h header file shall define an interface to the common key-

<span id="page-10-7"></span>**[SWS\_PER\_00041]** d The KeyValueStorageBase class shall delete the following

KeyValueStorageBase& operator=(const KeyValueStorageBase&) = delete;

The class KeyValueStorageBase shall neither be copiable nor assignable. c

**[SWS\_PER\_00059]** d The KeyValueStorageBase class shall be movable. c

**[SWS\_PER\_00077]** d The constructor of KeyValueStorageBase class shall be pro-

<span id="page-10-3"></span>**[SWS\_PER\_00042]** d The KeyValueStorageBase class shall provide a method to get a list of all keys explicitly set in the dataset. It shall return the list of available keys.

**[SWS\_PER\_00070]** d The function GetAllKeys can throw the exception of type ara::per::exceptions::logic\_error and

<span id="page-10-4"></span>**[SWS\_PER\_00043]** d The KeyValueStorageBase class shall provide a method to determine whether the key exists in the dataset. It shall return true if the key exists in

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

ara::per::exceptions::physical\_storage\_error. c*[\(RS\\_AP\\_00118\)](#page-4-1)*

bool HasKey(const std::string& key) const noexcept;

std::vector<std::string> GetAllKeys() const noexcept(false);

KeyValueStorageBase(const KeyValueStorageBase&) = delete;

c*[\(RS\\_PER\\_00003\)](#page-5-3)*

value store functions.

c*[\(RS\\_PER\\_00003\)](#page-5-3)*

member functions:

<span id="page-10-8"></span>*[\(RS\\_PER\\_00003\)](#page-5-3)*

<span id="page-10-9"></span>*[\(RS\\_PER\\_00003\)](#page-5-3)*

<span id="page-10-1"></span>c*[\(RS\\_PER\\_00002\)](#page-4-0)*

<span id="page-10-5"></span>c*[\(RS\\_PER\\_00002\)](#page-4-0)*

11 of 17

tected. c*[\(RS\\_PER\\_00003\)](#page-5-3)*

the dataset otherwise false.

Default values are not considered here.

... };

<span id="page-10-0"></span>**5.1.2 KeyValueStorageBase class**

class KeyValueStorageBase {

**[SWS\_PER\_00044]** d The KeyValueStorageBase class shall provide a method to get the value assigned to the key. It shall return KvsType object with status as speci-

<span id="page-11-2"></span>**[SWS\_PER\_00045]** d The KeyValueStorageBase class shall provide a method to

**[SWS\_PER\_00046]** d The KeyValueStorageBase class shall provide a method to assign the value to the key. Even if the value is equal to the default value (see getDe-

<span id="page-11-0"></span>**[SWS\_PER\_00066]** d The function SetValue can throw the exception of type ara::per::exceptions::logic\_error and

<span id="page-11-4"></span>**[SWS\_PER\_00047]** d The KeyValueStorageBase class shall provide a method that

<span id="page-11-5"></span>**[SWS\_PER\_00048]** d The KeyValueStorageBase class shall provide a method that

<span id="page-11-6"></span>**[SWS\_PER\_00049]** d The KeyValueStorageBase class shall provide a method to

<span id="page-11-1"></span>**[SWS\_PER\_00069]** d The function SyncToStorage can throw the exception of type ara::per::exceptions::logic\_error and

<span id="page-11-7"></span>**[SWS\_PER\_00050]** d The KeyValueStorageBase class shall provide a destructor

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

ara::per::exceptions::physical\_storage\_error. c*[\(RS\\_AP\\_00118\)](#page-4-1)*

ara::per::exceptions::physical\_storage\_error. c*[\(RS\\_AP\\_00118\)](#page-4-1)*

KvsType GetDefaultValue(const std::string& key) const noexcept;

void SetValue(const std::string& key, const KvsType& value)

KvsType GetValue(const std::string& key) const noexcept;

fied.

c*[\(RS\\_PER\\_00002\)](#page-4-0)*

<span id="page-11-3"></span>c*[\(RS\\_PER\\_00002\)](#page-4-0)*

c*[\(RS\\_PER\\_00003\)](#page-5-3)*

c*[\(RS\\_PER\\_00003\)](#page-5-3)*

c*[\(RS\\_PER\\_00003\)](#page-5-3)*

c*[\(RS\\_PER\\_00003\)](#page-5-3)*

12 of 17

get the default value associated with the key.

faultValue), it will still be explicitly stored it in the dataset.

noexcept(false);

void RemoveKey(const std::string& key) noexcept;

trigger flushing of key-value pairs to the physical storage.

to trigger flushing of key-value pairs to the physical storage.

void SyncToStorage() const noexcept(false);

removes the key and associated value.

removes all keys and associated values.

void RemoveAllKeys() noexcept;

virtual ~KeyValueStorageBase() noexcept;

open a database identified by a unique name.

and shall be derived from std::fstream class.

<span id="page-12-4"></span>c*[\(RS\\_PER\\_00001,](#page-4-2) [RS\\_PER\\_00004\)](#page-5-4)*

class arafstream : public std::fstream

<span id="page-12-6"></span>**[SWS\_PER\_00051]** d The KeyValueStorage class defined in the keyvaluestorage.h header file shall define an interface to the common key-

<span id="page-12-5"></span>**[SWS\_PER\_00052]** d The KeyValueStorage class shall provide a constructor to

<span id="page-12-2"></span>**[SWS\_PER\_00073]** d The constructor KeyValueStorage shall throw the exception of type ara::per::exceptions::storage\_location\_not\_found if the given location for the persistent storage is not valid. The exception ara::per::exceptions::physical\_storage\_error shall be thrown if any er-

<span id="page-12-3"></span>**[SWS\_PER\_00021]** d The Persistency cluster shall provide a class for plain file access fulfilling the PSE51 requirements of not creating or deleting new files. This class shall be called arafstream and shall be defined in the arafstream.h header

**[SWS\_PER\_00053]** d The arafstream class shall provide a constructor to open a file identified by a unique name. The call of this constructor must not create a new file if the accessed file does not exist. If the file is not present, the failbit flag of the stream

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

ror during reading or parsing of the persistent storage occurs. c*[\(RS\\_AP\\_00118\)](#page-4-1)*

class KeyValueStorage final : public KeyValueStorageBase {

KeyValueStorage(const std::string& database) noexcept(false);

c*[\(RS\\_PER\\_00003\)](#page-5-3)*

value store functions.

c*[\(RS\\_PER\\_00003\)](#page-5-3)*

c*[\(RS\\_PER\\_00002\)](#page-4-0)*

<span id="page-12-1"></span>**5.1.4 arafstream class**

... };

{ ... };

is set.

13 of 17

<span id="page-12-0"></span>**5.1.3 KeyValueStorage class**

explicit arafstream (const char\* filename,

explicit arafstream (const std::string& filename,

ios\_base::openmode mode =

ios\_base::openmode mode =

c*[\(RS\\_PER\\_00001,](#page-4-2) [RS\\_PER\\_00004\)](#page-5-4)*

c*[\(RS\\_PER\\_00001,](#page-4-2) [RS\\_PER\\_00004\)](#page-5-4)*

library of the programming language.

c*[\(RS\\_PER\\_00001,](#page-4-2) [RS\\_PER\\_00004\)](#page-5-4)*

library of the programming language.

c*[\(RS\\_PER\\_00001,](#page-4-2) [RS\\_PER\\_00004\)](#page-5-4)*

shall be derived from std::ifstream class.

<span id="page-13-5"></span>c*[\(RS\\_PER\\_00001,](#page-4-2) [RS\\_PER\\_00004\)](#page-5-4)*

class araifstream : public std::ifstream {

<span id="page-13-0"></span>**5.1.5 araifstream class**

... };

14 of 17

void open (const std::string& filename,

void open (const char\* filename,

ios\_base::openmode mode =

<span id="page-13-4"></span>**[SWS\_PER\_00054]** d The arafstream class shall provide a constructor to open a file identified by a unique name. The call of this constructor must not create a new file if the accessed file does not exist. If the file is not present the exception handling shall

be the same as in the underlying standard library of the programming language.

ios\_base::openmode mode =

<span id="page-13-1"></span>**[SWS\_PER\_00022]** d The arafstream class shall provide a method open. The call of this method must not create a new file if the accessed file does not exist. If the file is not present the exception handling shall be the same as in the underlying standard

ios\_base::in | ios\_base::out) noexcept(false);

<span id="page-13-2"></span>**[SWS\_PER\_00023]** d The arafstream class shall provide a method open. The call of this method must not create a new file if the accessed file does not exist. If the file is not present the exception handling shall be the same as in the underlying standard

ios\_base::in | ios\_base::out) noexcept(false);

<span id="page-13-3"></span>**[SWS\_PER\_00024]** d The Persistency cluster shall provide a class for plain file access fulfilling the PSE51 requirements of not creating or deleting new files. This class shall be called araifstream and shall be defined in the araifstream.h header and

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

ios\_base::in | ios\_base::out) noexcept;

ios\_base::in | ios\_base::out) noexcept;

**[SWS\_PER\_00055]** d The araifstream class shall provide a constructor to open a file identified by a unique name. The call of this constructor must not create a new file if the accessed file does not exist. If the file is not present the exception handling shall

<span id="page-14-4"></span>**[SWS\_PER\_00056]** d The araifstream class shall provide a constructor to open a file identified by a unique name. The call of this constructor must not create a new file if the accessed file does not exist. If the file is not present the exception handling shall

<span id="page-14-1"></span>**[SWS\_PER\_00025]** d The araifstream class shall provide a method open. The call of this method must not create a new file if the accessed file does not exist. If the file is not present the exception handling shall be the same as in the underlying standard

<span id="page-14-2"></span>**[SWS\_PER\_00026]** d The araifstream class shall provide a method open. The call of this method must not create a new file if the accessed file does not exist. If the file is not present the exception handling shall be the same as in the underlying standard

<span id="page-14-3"></span>**[SWS\_PER\_00027]** d The Persistency cluster shall provide a class for plain file access fulfilling the PSE51 requirements of not creating or deleting new files. This class shall be called araofstream and shall be defined in the araofstream.h header and

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

be the same as in the underlying standard library of the programming language.

ios\_base::openmode mode = ios\_base::in)

ios\_base::openmode mode = ios\_base::in)

ios\_base::openmode mode = ios\_base::in) noexcept(false);

ios\_base::openmode mode = ios\_base::in) noexcept(false);

be the same as in the underlying standard library of the programming language.

explicit araifstream (const char\* filename,

c*[\(RS\\_PER\\_00001,](#page-4-2) [RS\\_PER\\_00004\)](#page-5-4)*

c*[\(RS\\_PER\\_00001,](#page-4-2) [RS\\_PER\\_00004\)](#page-5-4)*

library of the programming language.

c*[\(RS\\_PER\\_00001,](#page-4-2) [RS\\_PER\\_00004\)](#page-5-4)*

library of the programming language.

c*[\(RS\\_PER\\_00001,](#page-4-2) [RS\\_PER\\_00004\)](#page-5-4)*

shall be derived from std::ofstream class.

<span id="page-14-0"></span>**5.1.6 araofstream class**

15 of 17

void open (const std::string& filename,

void open (const char\* filename,

noexcept;

explicit araifstream (const std::string& filename,

noexcept;

class araofstream : public std::ofstream {

explicit araofstream (const char\* filename,

noexcept;

explicit araofstream (const std::string& filename,

noexcept;

<span id="page-15-4"></span>**[SWS\_PER\_00057]** d The araofstream class shall provide a constructor to open a file identified by a unique name. The call of this constructor must not create a new file if the accessed file does not exist. If the file is not present the exception handling shall

<span id="page-15-5"></span>**[SWS\_PER\_00058]** d The araofstream class shall provide a constructor to open a file identified by a unique name. The call of this constructor must not create a new file if the accessed file does not exist. If the file is not present the exception handling shall

<span id="page-15-2"></span>**[SWS\_PER\_00028]** d The araofstream class shall provide a method open. The call of this method must not create a new file if the accessed file does not exist. If the file is not present the exception handling shall be the same as in the underlying standard

<span id="page-15-3"></span>**[SWS\_PER\_00029]** d The araofstream class shall provide a method open. The call of this method must not create a new file if the accessed file does not exist. If the file is not present the exception handling shall be the same as in the underlying standard

<span id="page-15-1"></span>**[SWS\_PER\_00076]** d The ara::per::exceptions::logic\_error class shall provide an exception which can be thrown by functions defined within the ara::per

— AUTOSAR CONFIDENTIAL —

be the same as in the underlying standard library of the programming language.

ios\_base::openmode mode = ios\_base::out)

ios\_base::openmode mode = ios\_base::out)

ios\_base::openmode mode = ios\_base::out) noexcept(false);

ios\_base::openmode mode = ios\_base::out) noexcept(false);

Document ID 858: AUTOSAR\_SWS\_Persistency

be the same as in the underlying standard library of the programming language.

c*[\(RS\\_PER\\_00001,](#page-4-2) [RS\\_PER\\_00004\)](#page-5-4)*

c*[\(RS\\_PER\\_00001,](#page-4-2) [RS\\_PER\\_00004\)](#page-5-4)*

c*[\(RS\\_PER\\_00001,](#page-4-2) [RS\\_PER\\_00004\)](#page-5-4)*

library of the programming language.

c*[\(RS\\_PER\\_00001,](#page-4-2) [RS\\_PER\\_00004\)](#page-5-4)*

library of the programming language.

c*[\(RS\\_PER\\_00001,](#page-4-2) [RS\\_PER\\_00004\)](#page-5-4)*

<span id="page-15-0"></span>**5.1.7 logic error**

16 of 17

void open (const std::string& filename,

void open (const char\* filename,

... };

package. This exception is raised when logical errors occur during runtime. For example requesting an Integer if a String is stored in the persistent storage. The class

The ara::per::exceptions::logic\_error class shall provide a constructor

<span id="page-16-2"></span>**[SWS\_PER\_00060]** d The ara::per::exceptions::storage\_location\_not\_found

class shall provide an exception which will be thrown if the requested storage, typically a file, but depending on the implementation, could also be a service, is not found. The

The ara::per::exceptions::storage\_location\_not\_found class shall provide a constructor method with a String that gives more information for the exception

<span id="page-16-3"></span>**[SWS\_PER\_00061]** d The ara::per::exceptions::physical\_storage\_error class shall provide an exception which is thrown if a severe error which might happen during the operation, such as out of memory or writing/reading to the storage return

The ara::per::exceptions::physical\_storage\_error class shall provide a constructor method with a String that gives more information for the exception reason.

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

storage\_location\_not\_found(const std::string& message);

an error. The class shall be defined in file perexceptions.h.

physical\_storage\_error(const std::string& message);

method with a String that gives more information for the exception reason.

logic\_error(const std::string& message);

shall be defined in file perexceptions.h.

<span id="page-16-0"></span>**5.1.8 storage location not found**

class shall be defined in file perexceptions.h.

c*[\(RS\\_AP\\_00118\)](#page-4-1)*

reason.

c*[\(RS\\_AP\\_00118\)](#page-4-1)*

c*[\(RS\\_AP\\_00118\)](#page-4-1)*

17 of 17

<span id="page-16-1"></span>**5.1.9 physical storage error**