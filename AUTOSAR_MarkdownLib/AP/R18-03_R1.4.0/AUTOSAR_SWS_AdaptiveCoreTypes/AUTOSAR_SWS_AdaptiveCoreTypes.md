<span id="page-0-0"></span>**Document Title** Specification of Core Types for

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_AdaptiveCoreTypes

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 903

**Document Status** Final

**Part of Standard Release** 18-03

2018-03-29 18-03

1 of 12

Adaptive Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_AdaptiveCoreTypes

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 12

writing from the publisher.

[1 Introduction](#page-3-0) 4

[2 Related documentation](#page-3-1) 4

[3 Requirements Tracing](#page-3-3) 4

[4 Type specification](#page-4-0) 5

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_AdaptiveCoreTypes

4.1 Future and [Promise](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 4.2 [Optional](#page-9-0) data type . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[2.1 Input documents & related standards and norms](#page-3-2) . . . . . . . . . . . . 4

**Table of Contents**

3 of 12

Core types defines common classes and functionality used by multiple functional clus-

<span id="page-3-4"></span>[1] ISO/IEC 14882:2011, Information technology – Programming languages – C++

<span id="page-3-5"></span>[2] ISO/IEC TS 19571:2016, Programming Languages – Technical specification for

The following tables reference the requirements specified in <CITA-TIONS\_OF\_CONTRIBUTED\_DOCUMENTS> and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_AdaptiveCoreTypes

<span id="page-3-2"></span>**2.1 Input documents & related standards and norms**

<span id="page-3-6"></span>[3] N4659: Working Draft, Standard for ProgrammingLanguage C++

<http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2017/n4659.pdf>

<span id="page-3-0"></span>**1 Introduction**

<http://www.iso.org>

<http://www.iso.org>

4 of 12

ters as part of their public interfaces.

<span id="page-3-1"></span>**2 Related documentation**

C++ extensions for concurrency

<span id="page-3-3"></span>**3 Requirements Tracing**

that this requirement is not fulfilled by this document.

[\[SWS\\_Core\\_00320\]](#page-5-0) [\[SWS\\_Core\\_00321\]](#page-5-1) [\[SWS\\_Core\\_00322\]](#page-6-0) [\[SWS\\_Core\\_00323\]](#page-6-1) [\[SWS\\_Core\\_00324\]](#page-6-2) [\[SWS\\_Core\\_00325\]](#page-6-3) [\[SWS\\_Core\\_00326\]](#page-6-4) [\[SWS\\_Core\\_00327\]](#page-6-5) [\[SWS\\_Core\\_00328\]](#page-6-6) [\[SWS\\_Core\\_00329\]](#page-7-0) [\[SWS\\_Core\\_00330\]](#page-7-1) [\[SWS\\_Core\\_00331\]](#page-7-2) [\[SWS\\_Core\\_00332\]](#page-7-3) [\[SWS\\_Core\\_00340\]](#page-7-4) [\[SWS\\_Core\\_00341\]](#page-8-0) [\[SWS\\_Core\\_00342\]](#page-8-1) [\[SWS\\_Core\\_00343\]](#page-8-2) [\[SWS\\_Core\\_00344\]](#page-8-3) [\[SWS\\_Core\\_00345\]](#page-8-4) [\[SWS\\_Core\\_00346\]](#page-8-5) [\[SWS\\_Core\\_00347\]](#page-8-6) [\[SWS\\_Core\\_00348\]](#page-9-1) [\[SWS\\_Core\\_01033\]](#page-9-2) [\[SWS\\_Core\\_01034\]](#page-10-0) [\[SWS\\_Core\\_01035\]](#page-10-1) [\[SWS\\_Core\\_01036\]](#page-10-2) [\[SWS\\_Core\\_01037\]](#page-10-3) [\[SWS\\_Core\\_01038\]](#page-10-4) [\[SWS\\_Core\\_01039\]](#page-10-5) [\[SWS\\_Core\\_01040\]](#page-10-6) [\[SWS\\_Core\\_01041\]](#page-11-0) [\[SWS\\_Core\\_01042\]](#page-11-1) [\[SWS\\_Core\\_01043\]](#page-11-2)

**Requirement Description Satisfied by**

**[Req\_Id\_1]** No description [\[SWS\\_XYZ\\_00001\]](#page-0-0) **[Req\_Id\_2]** No description [\[SWS\\_XYZ\\_00001\]](#page-0-0)

The following section describes the Future and Promise class templates used in ara::core to provide and retrieve the results of method calls. Whenever there is a mention of a standard C++11 item (class, class template, enum or function) such as std::future or std::promise, the implied source material is [\[1\]](#page-3-4). Whenever there is a mention of an experimental C++ item such as std::experimental::future::IsReady, the implied source material is [\[2\]](#page-3-5).

Futures are technically referred to as "asynchronous return objects", and promises are referred to as "asynchronous providers". Their interaction is made possible by a "shared state". The "shared state" concept is described in [\[1\]](#page-3-4), section 30.6.4. The

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_AdaptiveCoreTypes

<span id="page-4-0"></span>**4 Type specification**

<span id="page-4-1"></span>**4.1 Future and Promise**

5 of 12

<span id="page-4-2"></span>**[RS\_AP\_00114]** C++ binding shall be compatible with C++11.

description also applies to the shared state behind ara::core Future and Promise,

• ", as used by async when policy is launch::deferred" is removed from paragraph 2.

• Paragraph 10, referring to "promise::set\_value\_at\_thread\_exit", is re-

<span id="page-5-0"></span>**[SWS\_Core\_00320] FutureStatus** d This class shall provide an enumeration FutureStatus which contains an operation status for timed Wait functions of

**Note:** The meaning of the values is the same as that of the corresponding ones in std::future\_status. **Note:** The value std::future\_status::deferred has

**[SWS\_Core\_00321] Future class template** d This class shall provide a Future class template which provides a way to check and retrieve results of method calls.

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_AdaptiveCoreTypes

with the following amendments:

moved.

kReady, kTimeout

c*[\(RS\\_AP\\_00114\)](#page-4-2)*

<span id="page-5-1"></span>no correspondent.

class Future {

~Future();

T Get();

6 of 12

template<typename T>

// Default constructor Future() noexcept; // Move constructor

Future(Future&&) noexcept;

// Move assignment operator

bool Valid() const noexcept;

// Returns the result

void Wait() const;

// Default copy constructor deleted Future(const Future&) = delete;

// Specialized unwrapping constructor Future(Future<Future<T>>&&) noexcept;

Future& operator=(Future&&) noexcept;

// Default copy assignment operator deleted Future& operator=(const Future&) = delete;

// Check if the Future has any shared state

// Block until the shared state is ready.

};

ara::core::Future.

enum class FutureStatus : uint8\_t {

const std::chrono::duration<Rep,Period>& timeout\_duration) const;

const std::chrono::time\_point<Clock,Duration>& abs\_time) const;

auto Then(F&& func) -> Future<decltype(func(std::move(\*this)))>;

// Set a continuation for when the shared state is ready.

<span id="page-6-0"></span>**[SWS\_Core\_00322] Future default constructor** d The Future constructor

shall behave as the corresponding std::future constructor. c*[\(RS\\_AP\\_00114\)](#page-4-2)*

shall behave as the corresponding std::future constructor. c*[\(RS\\_AP\\_00114\)](#page-4-2)*

shall behave as the corresponding std::future constructor. c*[\(RS\\_AP\\_00114\)](#page-4-2)*

<span id="page-6-3"></span>**[SWS\_Core\_00325] Move assignment operator** d The Future operator

shall behave as the corresponding std::future operator. c*[\(RS\\_AP\\_00114\)](#page-4-2)*

shall behave as the corresponding std::future function. c*[\(RS\\_AP\\_00114\)](#page-4-2)*

<span id="page-6-6"></span>shall behave as the corresponding std::future function. c*[\(RS\\_AP\\_00114\)](#page-4-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_AdaptiveCoreTypes

<span id="page-6-2"></span>**[SWS\_Core\_00324] Future unwrapping constructor** d The Future constructor

<span id="page-6-1"></span>**[SWS\_Core\_00323] Future move constructor** d The Future constructor

// Return true only when the shared state is ready.

// Wait for a specified relative time. template< class Rep, class Period >

// Wait until a specified absolute time. template <class Clock, class Duration>

FutureStatus WaitFor(

FutureStatus WaitUntil(

template <typename F>

bool IsReady() const;

<sup>1</sup> Future() noexcept;

<sup>1</sup> Future(Future&&) noexcept;

<sup>1</sup> Future(Future<Future<T>>&&) noexcept;

<sup>1</sup> Future& operator=(Future&&) noexcept;

<sup>1</sup> bool Valid() **const** noexcept;

<span id="page-6-4"></span>**[SWS\_Core\_00326] Future::get** d The Future function

<span id="page-6-5"></span>**[SWS\_Core\_00327] Future::Valid** d The Future function

c*[\(RS\\_AP\\_00114\)](#page-4-2)*

<sup>1</sup> T Get();

7 of 12

};

**[SWS\_Core\_00328] Future::Wait** d The Future function

<span id="page-7-0"></span>**[SWS\_Core\_00329] Future::WaitFor** d The Future function

<span id="page-7-1"></span>**[SWS\_Core\_00330] Future::WaitUntil** d The Future function

<span id="page-7-2"></span>**[SWS\_Core\_00331] Future::Then** d The Future function

without performing *implicit unwrapping*. c*[\(RS\\_AP\\_00114\)](#page-4-2)*

<span id="page-7-3"></span>**[SWS\_Core\_00332] Future::IsReady** d The Future function

<sup>1</sup> template< class Rep, class Period >

<sup>1</sup> template <class Clock, class Duration>

shall behave as the corresponding std::future function. c*[\(RS\\_AP\\_00114\)](#page-4-2)*

shall behave as the corresponding std::future function. c*[\(RS\\_AP\\_00114\)](#page-4-2)*

<sup>3</sup> **const** std::chrono::time\_point<Clock,Duration>& abs\_time) **const**;

shall behave as the corresponding std::future function. c*[\(RS\\_AP\\_00114\)](#page-4-2)*

<sup>2</sup> **auto** Then(F&& func) -> Future<decltype(func(std::move(\*this)))>;

shall behave as the corresponding std::experimental::future function, but

shall behave as the corresponding std::experimental::future function. c

**[SWS\_Core\_00340] Promise class template** d This class shall provide a Promise class template which provides a way to set a value or exception into the shared state.

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_AdaptiveCoreTypes

<sup>3</sup> **const** std::chrono::duration<Rep,Period>& timeout\_duration) **const**;

<sup>1</sup> **void** Wait() **const**;

<sup>2</sup> FutureStatus WaitFor(

<sup>2</sup> FutureStatus WaitUntil(

<sup>1</sup> template <typename F>

<sup>1</sup> bool IsReady() **const**;

// Default constructor

// Move constructor

// Default copy constructor deleted Promise(const Promise&) = delete;

// Default copy assignment operator deleted Promise& operator=(const Promise&) = delete;

Promise(Promise&&) noexcept;

// Move assignment operator

<span id="page-7-4"></span>*[\(RS\\_AP\\_00114\)](#page-4-2)*

public:

8 of 12

template <class T> class Promise {

Promise();

~Promise();

Promise& operator=(Promise&&) noexcept;

Future<T> GetFuture();

// Return a Future with the same shared state.

// Set a handler to be called, upon future destruction. void SetFutureDtorHandler(std::function<void> handler);

<span id="page-8-0"></span>**[SWS\_Core\_00341] Promise default constructor** d The Promise constructor

shall behave as the corresponding std::promise constructor. c*[\(RS\\_AP\\_00114\)](#page-4-2)*

shall behave as the corresponding std::promise constructor. c*[\(RS\\_AP\\_00114\)](#page-4-2)*

<span id="page-8-2"></span>**[SWS\_Core\_00343] Promise move assignment operator** d The Promise operator

shall behave as the corresponding std::promise operator. Note: there is no

<span id="page-8-3"></span>**[SWS\_Core\_00344] Promise::GetFuture** d The Promise function

<span id="page-8-4"></span>**[SWS\_Core\_00345] Promise::SetValue** d The Promise function

shall behave as the corresponding std::promise function. c*[\(RS\\_AP\\_00114\)](#page-4-2)*

shall behave as the corresponding std::promise function. c*[\(RS\\_AP\\_00114\)](#page-4-2)*

shall behave as the corresponding std::promise function. c*[\(RS\\_AP\\_00114\)](#page-4-2)*

<span id="page-8-6"></span>**[SWS\_Core\_00347] Promise::SetException** d The Promise function

<span id="page-8-5"></span>**[SWS\_Core\_00346] Promise::SetValue, forwarding reference version** d The

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_AdaptiveCoreTypes

<span id="page-8-1"></span>**[SWS\_Core\_00342] Promise move constructor** d The Promise constructor

// Store an exception in the shared state. void SetException(std::exception\_ptr p);

// Store a value in the shared state.

void SetValue(const T& value);

<sup>1</sup> Promise(Promise&&) noexcept;

<sup>1</sup> Promise& operator=(Promise&&) noexcept;

promise::Swap function. c*[\(RS\\_AP\\_00114\)](#page-4-2)*

<sup>1</sup> **void** SetValue(**const** T& value);

<sup>1</sup> **void** SetValue(T&& value);

<sup>1</sup> Future<T> GetFuture();

Promise function

9 of 12

void SetValue(T&& value);

};

c*[\(RS\\_AP\\_00114\)](#page-4-2)*

<sup>1</sup> Promise();

<sup>1</sup> **void** SetException(std::exception\_ptr p);

Promise's shared state.

template< class T > class Optional {

> // Default constructor Optional() noexcept; // Move constructor

// Copy constructor

// Returns the value

~Optional();

T& Value();

10 of 12

[\[3\]](#page-3-6).

<span id="page-9-0"></span>**4.2 Optional data type**

shall behave as the corresponding std::promise function. c*[\(RS\\_AP\\_00114\)](#page-4-2)*

<sup>1</sup> **void** SetFutureDtorHandler(std::function<**void**> handler);

the Promise cannot be received from that point on. c*[\(RS\\_AP\\_00114\)](#page-4-2)*

<span id="page-9-1"></span>**[SWS\_Core\_00348] Promise::SetFutureDtorHandler** d The Promise function

sets a handler to be called upon destruction of the Future associated with the

Note: the destruction of the associated Future implies the value or exception set by

The following section describes the Optional class template ara::core::Optional used in ara::core to provide access to optional record elements of a Structure Implementation data type. Whenever there is a mention of the standard C++17 Item std::optional, the implied source material is

The class template std::optional manages optional record elements, i.e. values that may or may not be present. Every instance of an optional record element either con-

**Note:** Mandatory record elements are declared directly with the corresponding Im-

<span id="page-9-2"></span>**[SWS\_Core\_01033] Optional class template** d This class provides a way to check

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_AdaptiveCoreTypes

tains a value or does not. The existence can be evaluated during runtime.

plementationDataType without using std::optional.

and set the availability of optional record elements.

Optional( Optional&& ) noexcept;

Optional( const Optional<T>& );

Optional& operator=(Optional&&) noexcept;

// Default copy assignment operator Optional& operator=(const Optional&);

// Move assignment operator

// Check if the value is available

<sup>1</sup> Optional( Optional&& ) noexcept;

<sup>1</sup> Optional( **const** Optional& );

// Destroy value and mark as unavailable

<span id="page-10-0"></span>**[SWS\_Core\_01034] Optional default constructor** d The Optional constructor

<span id="page-10-1"></span>**[SWS\_Core\_01035] Optional move constructor** d The Optional move construc-

<span id="page-10-2"></span>**[SWS\_Core\_01036] Optional copy constructor** d The Optional copy constructor

<span id="page-10-4"></span>**[SWS\_Core\_01038] Optional move assignment operator** d The Optional move

shall behave as the std::optional move assignment operator. c*[\(RS\\_AP\\_00114\)](#page-4-2)*

<span id="page-10-5"></span>**[SWS\_Core\_01039] Optional default copy assignment operator** d The Optional

shall behave as the std::optional default copy assignment operator. c

**[SWS\_Core\_01040] Optional function to get contained value** d The Optional

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_AdaptiveCoreTypes

shall behave as the std::optional constructor. c*[\(RS\\_AP\\_00114\)](#page-4-2)*

shall behave as the std::optional move constructor. c*[\(RS\\_AP\\_00114\)](#page-4-2)*

shall behave as the std::optional copy constructor. c*[\(RS\\_AP\\_00114\)](#page-4-2)*

<span id="page-10-3"></span>**[SWS\_Core\_01037] Optional destructor** d The Optional destructor

shall behave as the std::optional destructor. c*[\(RS\\_AP\\_00114\)](#page-4-2)*

<sup>1</sup> Optional& operator=(Optional&&) noexcept;

<sup>1</sup> Optional& operator=(**const** Optional&);

bool HasValue();

operator bool();

void Reset();

c*[\(RS\\_AP\\_00114\)](#page-4-2)*

<sup>1</sup> Optional();

<sup>1</sup> ~Optional();

assignment operator

<span id="page-10-6"></span>*[\(RS\\_AP\\_00114\)](#page-4-2)*

11 of 12

default copy assignment operator

function to get contained value

};

tor

// Overload bool operator

<sup>1</sup> T& Value();

<sup>1</sup> bool HasValue();

<sup>1</sup> operator bool();

*[\(RS\\_AP\\_00114\)](#page-4-2)*

<span id="page-11-2"></span>*[\(RS\\_AP\\_00114\)](#page-4-2)*

<sup>1</sup> **void** Reset();

there are no effects.

12 of 12

If \*this contains a value, returns a reference to the contained value.

Otherwise, throws a std::bad\_optional\_access exception. c*[\(RS\\_AP\\_00114\)](#page-4-2)*

The Optional checker function to check the availability of the contained value

<span id="page-11-1"></span>**[SWS\_Core\_01042] Optional bool operator** d The Optional bool operator

<span id="page-11-0"></span>**[SWS\_Core\_01041] Optional function to check availability of contained value** d

true if \*this contains a value, false if \*this does not contain a value. c

true if \*this contains a value, false if \*this does not contain a value. c

If \*this contains a value, destroy that value as if by Value().T::~T(). Otherwise,

— AUTOSAR CONFIDENTIAL —

Document ID 903: AUTOSAR\_SWS\_AdaptiveCoreTypes

**[SWS\_Core\_01043] Optional Reset function** d The Optional Reset function

\*this does not contain a value after this call. c*[\(RS\\_AP\\_00114\)](#page-4-2)*