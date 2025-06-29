**Document Title** Specification of Secure Hardware Extensions

**Document Change History**

1 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

• No content changes

• No content changes

• No content changes

• No content changes

• Initial release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R23-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 948

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-5-0) 6

[2 Definition of terms and acronyms](#page-6-0) 7

[3 Related Documentation](#page-7-0) 8

[4 Functional specification](#page-8-0) 9

[2.1 Acronyms and abbreviations](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2 Definition of terms](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . . 8

[4.1 Introduction](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.4 Data storage](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.4.1 Security flags for memory slots](#page-15-0) . . . . . . . . . . . . . . . . . . 16 [4.4.1.1 Write-protection of memory slots](#page-16-0) . . . . . . . . . . . . 17 [4.4.1.2 Disabling keys on boot failure](#page-16-1) . . . . . . . . . . . . . . 17 [4.4.1.3 Disabling keys on debugger activation](#page-16-2) . . . . . . . . . 17 [4.4.1.4 Disable wildcard usage for key updates](#page-17-0) . . . . . . . . 18 [4.4.1.5 Key usage determination](#page-17-1) . . . . . . . . . . . . . . . . . 18 [4.4.1.6 Plain key flag](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . 18 [4.4.2 Non-volatile memory slots](#page-17-3) . . . . . . . . . . . . . . . . . . . . . 18 [4.4.2.1 MASTER\\_ECU\\_KEY](#page-18-0) . . . . . . . . . . . . . . . . . . . 19 [4.4.2.2 BOOT\\_MAC\\_KEY](#page-18-1) . . . . . . . . . . . . . . . . . . . . 19 [4.4.2.3 BOOT\\_MAC](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . 19 [4.4.2.4 KEY\\_<n>](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [4.4.2.5 PRNG\\_SEED](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . 20 [4.4.3 Volatile memory slots](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . 20 [4.4.3.1 RAM\\_KEY](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [4.4.3.2 PRNG\\_KEY](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . 21 [4.4.3.3 PRNG\\_STATE](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . 21 [4.4.4 Read-Only memory slots](#page-20-2) . . . . . . . . . . . . . . . . . . . . . 21 [4.4.4.1 SECRET\\_KEY](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . 21 [4.4.4.2 Unique identification item UID](#page-21-0) . . . . . . . . . . . . . . 22 [4.4.5 Identification of memory slots](#page-21-1) . . . . . . . . . . . . . . . . . . . 22 [4.5 Random number generation](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [4.5.1 Seed generation](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [4.5.1.1 Seed generation through a pseudo random number](#page-23-2)

[generator \(PRNG\)](#page-23-2) . . . . . . . . . . . . . . . . . . . . 24

3 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

[4.1.1 Conventions](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Basic Requirements](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.3 Algorithms](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.3.1 Encryption/decryption](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . 13 [4.3.2 MAC generation/verification](#page-12-2) . . . . . . . . . . . . . . . . . . . . 13 [4.3.3 Compression function](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . 13 [4.3.3.1 Key derivations](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . 14

**Contents**

[erator \(TRNG\)](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . 25

[4.5.1.2 Seed generation trough a true random number gen-](#page-24-0)

[4.5.2 Random generation](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . 25 [4.5.3 Extending the seed](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . 26 [4.6 Status Register](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [4.7 User-accessible Functions](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [4.7.1 Encryption: CMD\\_ENC\\_ECB](#page-28-1) . . . . . . . . . . . . . . . . . . . 29 [4.7.2 Encryption: CMD\\_ENC\\_CBC](#page-29-0) . . . . . . . . . . . . . . . . . . . 30 [4.7.3 Decryption: CMD\\_DEC\\_ECB](#page-29-1) . . . . . . . . . . . . . . . . . . . 30 [4.7.4 Decryption: CMD\\_DEC\\_CBC](#page-30-0) . . . . . . . . . . . . . . . . . . . 31 [4.7.5 MAC generation: CMD\\_GENERATE\\_MAC](#page-30-1) . . . . . . . . . . . 31 [4.7.6 MAC verification: CMD\\_VERIFY\\_MAC](#page-31-0) . . . . . . . . . . . . . 32 [4.7.7 Secure key update: CMD\\_LOAD\\_KEY](#page-32-0) . . . . . . . . . . . . . 33 [4.7.8 Plain key update: CMD\\_LOAD\\_PLAIN\\_KEY](#page-32-1) . . . . . . . . . . 33 [4.7.9 Export key: CMD\\_EXPORT\\_RAM\\_KEY](#page-33-0) . . . . . . . . . . . . . 34 [4.7.10 Initialize random number generator: CMD\\_INIT\\_RNG](#page-34-0) . . . . . 35 [4.7.11 Extend the PRNG seed: CMD\\_EXTEND\\_SEED](#page-34-1) . . . . . . . . 35 [4.7.12 Generate random number: CMD\\_RND](#page-35-0) . . . . . . . . . . . . . 36 [4.7.13 Bootloader verification \(secure booting\): CMD\\_SECURE\\_BOOT3](#page-35-1)6 [4.7.14 Impose sanctions during invalid boot: CMD\\_BOOT\\_FAILURE](#page-36-0) 37 [4.7.15 Finish boot verification: CMD\\_BOOT\\_OK](#page-36-1) . . . . . . . . . . . . 37 [4.7.16 Read status of SHE: CMD\\_GET\\_STATUS](#page-37-0) . . . . . . . . . . . . 38 [4.7.17 Get identity: CMD\\_GET\\_ID](#page-37-1) . . . . . . . . . . . . . . . . . . . . 38 [4.7.18 Cancel function: CMD\\_CANCEL](#page-38-0) . . . . . . . . . . . . . . . . . 39 [4.7.19 Debugger activation: CMD\\_DEBUG](#page-39-0) . . . . . . . . . . . . . . . 40 [4.8 Error Codes](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [4.8.1 ERC\\_NO\\_ERROR](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . 41 [4.8.2 ERC\\_SEQUENCE\\_ERROR](#page-40-2) . . . . . . . . . . . . . . . . . . . 41 [4.8.3 ERC\\_KEY\\_NOT\\_AVAILABLE](#page-40-3) . . . . . . . . . . . . . . . . . . 41 [4.8.4 ERC\\_KEY\\_INVALID](#page-40-4) . . . . . . . . . . . . . . . . . . . . . . . . 41 [4.8.5 ERC\\_KEY\\_EMPTY](#page-40-5) . . . . . . . . . . . . . . . . . . . . . . . . 41 [4.8.6 ERC\\_NO\\_SECURE\\_BOOT](#page-40-6) . . . . . . . . . . . . . . . . . . . . 41 [4.8.7 ERC\\_KEY\\_WRITE\\_PROTECTED](#page-41-0) . . . . . . . . . . . . . . . . 42 [4.8.8 ERC\\_KEY\\_UPDATE\\_ERROR](#page-41-1) . . . . . . . . . . . . . . . . . . 42 [4.8.9 ERC\\_RNG\\_SEED](#page-41-2) . . . . . . . . . . . . . . . . . . . . . . . . . 42 [4.8.10 ERC\\_NO\\_DEBUGGING](#page-41-3) . . . . . . . . . . . . . . . . . . . . . 42 [4.8.11 ERC\\_BUSY](#page-41-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [4.8.12 ERC\\_MEMORY\\_FAILURE](#page-41-5) . . . . . . . . . . . . . . . . . . . . 42 [4.8.13 ERC\\_GENERAL\\_ERROR](#page-41-6) . . . . . . . . . . . . . . . . . . . . 42 [4.9 Memory update protocol](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [4.9.1 Description of the memory update protocol](#page-42-1) . . . . . . . . . . . 43 [4.9.2 Description of the update verification message generation](#page-45-0) . . 46 [4.10 Secure booting](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [4.10.1 Measurement before application start-up](#page-48-0) . . . . . . . . . . . . 49 [4.10.1.1 Exemplary implementation: extension of the boot code](#page-48-1) 49 [4.10.2 Measurement during application start-up](#page-49-0) . . . . . . . . . . . . 50

4 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

[4.10.3 Autonomous bootstrap configuration of the secure boot pro-](#page-50-0)

[4.14 Overview Tables](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63

[A Appendix](#page-66-0) 67

5 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

[4.10.4 Sanctions on fail of boot measurement](#page-50-1) . . . . . . . . . . . . . 51 [4.10.5 Optional: Enforcing authenticated software](#page-50-2) . . . . . . . . . . . 51 [4.10.6 Optional: Flow charts](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . 53 [4.11 Failure analysis of SHE/Resetting SHE](#page-54-0) . . . . . . . . . . . . . . . . . . . 55 [4.12 Constants used within SHE](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . 57 [4.13 Examples and Test vectors](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [4.13.1 AES-128, ECB mode](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . . 58 [4.13.2 AES-128, CBC mode](#page-57-2) . . . . . . . . . . . . . . . . . . . . . . . 58 [4.13.2.1 encryption](#page-57-3) . . . . . . . . . . . . . . . . . . . . . . . . 58 [4.13.2.2 decryption](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . 59 [4.13.2.3 CMAC](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [4.13.2.4 Miyaguchi-Preneel compression function](#page-59-0) . . . . . . . 60 [4.13.2.5 Key derivation](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . 60 [4.13.2.6 Pseudo random generation/Seed generation](#page-59-2) . . . . . 60 [4.13.2.7 Calculate new seed](#page-60-0) . . . . . . . . . . . . . . . . . . . 61 [4.13.2.8 Calculate new random value](#page-60-1) . . . . . . . . . . . . . . 61 [4.13.2.9 Extend seed](#page-60-2) . . . . . . . . . . . . . . . . . . . . . . . . 61 [4.13.2.10 Memory update protocol](#page-60-3) . . . . . . . . . . . . . . . . . 61 [4.13.2.11 Failure analysis of SHE/Resetting SHE](#page-61-0) . . . . . . . . 62

[cess](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51

This technical report represents a republication under AUTOSAR development partnership of [HIS](#page-6-3) [SHE](#page-6-4) *- Functional Specification v1.1, rev 439* specification. Errata and amendments to this specification are published in AU-

6 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

TOSAR\_TR\_ListOfKnownIssuesSecureHardwareExtensions.pdf document.

<span id="page-5-0"></span>**1 Introduction**

<span id="page-6-0"></span>**2 Definition of terms and acronyms**

<span id="page-6-6"></span><span id="page-6-5"></span><span id="page-6-4"></span><span id="page-6-3"></span>HIS Hersteller Initiative Software SHE Security Hardware Extension AES Advanced Encryption Standard TPM Trusted Platform Module CBC Cipher Block Chaining ECB Electronic Code Book

<span id="page-6-12"></span><span id="page-6-9"></span><span id="page-6-7"></span>MAC Message Authentication Code

<span id="page-6-11"></span><span id="page-6-10"></span>TRNG True Random Number Generator PRNG Pseudo Random Number Generator

<span id="page-6-13"></span>IV Initialization Vector UID Unique IDentification item

**Terms: Description:**

<span id="page-6-2"></span>**2.2 Definition of terms**

Term

<span id="page-6-8"></span>CMAC Cipher-based Message Authentication Code

7 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

<span id="page-6-1"></span>**2.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

<span id="page-7-0"></span>**3 Related Documentation**

Operation:Methods and Techniques

<span id="page-7-5"></span>[4] NIST:Updated CMAC Examples

<span id="page-7-10"></span>[9] Trusted Computing Group

<span id="page-7-6"></span>[5] Handbook of Applied Cryptography

<http://www.cacr.math.uwaterloo.ca/hac/>

<https://www.trustedcomputinggroup.org/>

Operation:The CMAC Mode for Authentication

(physical)random number generators, Version 3.1

<http://www.bsi.bund.de/zertifiz/zert/interpr/trngk31e.pdf>

<span id="page-7-9"></span>[8] BSI:Application Notes and Interpretation of the Scheme (AIS) <http://www.bsi.bund.de/zertifiz/zert/interpr/ais20e.pdf>

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

<http://csrc.nist.gov/publications/nistpubs/800-38a/sp800-38a.pdf>

[http://csrc.nist.gov/publications/nistpubs/800-38B/SP\\_800-38B.pdf](http://csrc.nist.gov/publications/nistpubs/800-38B/SP_800-38B.pdf)

<span id="page-7-3"></span>[2] NIST Special Publication 800-38A:Recommendation for Block Cipher Modes of

<span id="page-7-4"></span>[3] NIST Special Publication 800-38B:Recommendation for Block Cipher Modes of

[http://csrc.nist.gov/publications/nistpubs/800-38B/Updated\\_CMAC\\_Examples.pdf](http://csrc.nist.gov/publications/nistpubs/800-38B/Updated_CMAC_Examples.pdf)

<span id="page-7-7"></span>[6] Recommendation for Key Derivation Using Pseudorandom Functions (Revised) <https://nvlpubs.nist.gov/nistpubs/Legacy/SP/nistspecialpublication800-108.pdf>

<span id="page-7-8"></span>[7] BSI:A proposal for:Functionality classes and evaluation methodology for true

8 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

<span id="page-7-2"></span>[1] NIST:Announcing the Advanced Encryption Standard (AES) <http://csrc.nist.gov/publications/fips/fips197/fips-197.pdf>

<span id="page-8-0"></span>**4 Functional specification**

The main goals for the design at hand are

confidentiality of the keys

• Allow for distributed key ownerships

• Keep the flexibility high and the costs low

e.g. a finite state machine or a small, dedicated CPU core.

The Secure Hardware Extension ([SHE](#page-6-4)) is an on-chip extension to any given microcontroller. It is intended to move the control over cryptographic keys from the software domain into the hardware domain and therefore protect those keys from software attacks. However, it is not meant to replace highly secure solutions like [TPM](#page-6-5) chips or

• Let the security only depend on the strength of the underlying algorithm and the

Basically [SHE](#page-6-4) consists of three building blocks, a storage area to keep the cryptographic keys and additional corresponding information, a implementation of a block cipher ([AES](#page-6-6)) and a control logic connecting the parts to the CPU of the microcontroller, see [Figure](#page-9-1) [4.1](#page-9-1) for a simplified block diagram. [SHE](#page-6-4) can be implemented in several ways,

9 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

smart cards, i.e. no tamper resistance is required by the specification.

• Protect cryptographic keys from software attacks

• Provide an authentic software environment

<span id="page-8-1"></span>**4.1 Introduction**

<span id="page-9-1"></span>**Figure 4.1: Simplified logical structure of SHE**

This document is intended to provide a detailed description of the technical realization of SHE which will be complemented by a reference implementation. This document does not contain the motivation for every single requirement and neither does it contain

Beware that [SHE](#page-6-4) will not solve all security flaws by simply adding it to a microcontroller.

In the following chapters several paragraphs are printed italic. These paragraphs are not meant as a hard requirement but to provide additional explanation of the underlying

Throughout the whole document the term "CPU" denotes the actual microprocessor while "microcontroller" is used to describe the hardware complete chip, i.e. a CPU and all included peripherals. The term "control logic" refers to the system (e.g. a finite state machine or a small microprocessor) controlling the algorithms and memories inside of

10 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

OUTPUT = OPERATIONMODE,KEY[,IV] (INPUT [, INPUT2, ...])

concepts how to use [SHE](#page-6-4) in certain applications.

Cryptographic operations are written as

<span id="page-9-0"></span>**4.1.1 Conventions**

mechanisms.

[SHE](#page-6-4).

It has to be supported by the application software and processes.

Additionally the following symbols are used to describe the operations:

shall mean a string of bits with the value '0' and length of 128.

Whenever interfaces to the CPU are described the internal memory slots of SHE, which are not exposed to the CPU, are identified by their address. An actual key is generally written as KEYKEY\_NAME while the identifier of the key is written as IDKEY\_NAME.

All values are given in the form MSB...LSB, i.e. the most significant bit/byte is on the

11 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

⊕ bitwise exclusive or

left.

"0...0"128

|concatenation of two values

Bit sequences given in the form

[SHE](#page-6-4) has to be realized as an on-chip peripheral of the microcontroller. [SHE](#page-6-4) must not have any other connections except those explicitly specified within this document. If additional resources have to be included to assure proper function during the fabrication of the chip, all ports have to be physically and permanently deactivated if accessible

[SHE](#page-6-4) can be connected to the CPU in several ways, e.g. through a dedicated interface or an internal peripheral bus. The interconnection must be implemented in a way that no other peripheral or an external entity can modify the data transferred between the

[SHE](#page-6-4) does not need to be fabricated in a special process to increase security nor need any actions to be taken to strengthen the system against physical attacks, e.g. etching

*Note: No sophisticated secure hardware mechanisms are required to meet the specification of SHE. However, a manufacturer may of course strengthen the design to*

[SHE](#page-6-4) needs to be notified by a status signal whenever internal or external debuggers for debugging software and hardware are attached and active. Examples for debuggers

This document does only describe the technical parts of [SHE](#page-6-4). Processes and environ-

12 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

mental conditions, e.g. for inserting keys, are not subject of this specification.

the chip casing open, differential power analysis, glitching attacks.

*provide a higher security level for higher security requirements*.

<span id="page-11-0"></span>**4.2 Basic Requirements**

on external pins.

CPU and [SHE](#page-6-4).

are JTAG, BDM etc.

All cryptographic operations of [SHE](#page-6-4) are processed by an [AES](#page-6-6)-128 [\[1\]](#page-7-2). The latency of the [AES](#page-6-6) must remain <2us per encryption/decryption of a single block, including the

Additionally, the performance of the [AES](#page-6-6) must be high enough to allow for a secure boot (see Chapter [4.10](#page-47-0) for details) of 5% of the flash memory, but 32kByte at minimum

In case the flash memory is slower than requested, the flash memory must be the

For encryption and decryption of data, [SHE](#page-6-4) has to support the electronic cipher book mode (ECB) for processing single blocks of data and the cipher block chaining mode

The latency for both modes may not exceed the value given in the beginning of [section](#page-12-0)

[SHE](#page-6-4) can only process multiples of the block length of the [AES](#page-6-6), i.e. all necessary

The input, output and key input as well as any intermediate results may not be directly accessible by the CPU but access must be granted depending on the policies by the

The [MAC](#page-6-7) generation and verification has to be implemented as a [CMAC](#page-6-8) using the [AES](#page-6-6)-

The Miyaguchi-Preneel construction (see [\[5\]](#page-7-6) Algorithm 9.43) with the [AES](#page-6-6) as block cipher is used as compression function within [SHE](#page-6-4). Messages have to be preprocessed before feeding them to the compression algorithm, i.e. they have to be padded and

Padding is done by appending one '1' bit to the message M of bit-length l, followed by k '0' bits, where k is the smallest, non-negative solution to the equation l + 1 + k ≡ 88 mod 128. Finally append a 40 bit block that is equal to the number l expressed using

13 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

limiting factor for the secure boot and the limit has to be stated in the datasheet.

and 128kByte at maximum, of the microcontroller in <10ms.

(CBC) for processing larger amounts of data, see [\[2\]](#page-7-3) for details.

<span id="page-12-0"></span>**4.3 Algorithms**

<span id="page-12-1"></span>**4.3.1 Encryption/decryption**

controller logic of [SHE](#page-6-4).

padding has to be done by an application.

<span id="page-12-2"></span>**4.3.2 MAC generation/verification**

<span id="page-12-3"></span>**4.3.3 Compression function**

parsed into 128 bit chunks.

an unsigned binary representation.

128 as specified by [\[3\]](#page-7-4). See [\[4\]](#page-7-5) for updated examples.

key schedule.

[4.3](#page-12-0)

(xi) ⊕ x<sup>i</sup> ⊕ OUTi−1; i > 0; OUT<sup>0</sup> = 0;

Before feeding the padded message to the compression function, it has to be parsed into n 128 bit chunks x1, x2, ..., xn. The value OUT<sup>0</sup> is called initialization vector (IV).

**Figure 4.2: Miyaguchi-Preneel one-way compression function**

Keys are derived using the Miyaguchi-Preneel compression algorithm based on [\[6\]](#page-7-7). Derived keys are calculated by compressing the correctly preprocessed concatenation

Note that the constants C given in [section](#page-56-0) [4.12](#page-56-0) have already been padded according

14 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

AES-MP(xi) : OUT<sup>i</sup> <sup>=</sup> ENCECB, OUTi−<sup>1</sup>

<span id="page-13-0"></span>**4.3.3.1 Key derivations**

to [subsection](#page-12-3) [4.3.3.](#page-12-3)

of a secret K and a constant C' with

KDF(K, C): AES-MP(K | C)

C' = 0x01 | counter | "SHE" | 0x00

<sup>28</sup> states.. The segments must be

[SHE](#page-6-4) needs memory to store keys and [MAC](#page-6-7)s. A non-volatile memory is required to store information that needs to be available after power cycles and resets of the microcontroller. A volatile memory is required to store temporary information. The volatile

The memory of [SHE](#page-6-4) should only be accessible by the SHE control logic. The CPU or any other peripherals, including debugging and testing facilities being available without

If data from and to the non-volatile memory of [SHE](#page-6-4) has to be transferred over a bus shared with other peripherals and it could not be guaranteed that these data will not be read or modified by any other instance, the following precautions have to be taken

• An additional, individual key has to be stored inside of [SHE](#page-6-4). The key has to meet

• All data has to be encrypted with the [AES](#page-6-6) in [ECB](#page-6-9) mode using the key described above before being put on the bus or decrypted respectively upon reading

• Write access to the memory must only be possible by [SHE](#page-6-4), write access to the connection between [SHE](#page-6-4) and its memory must be prevented for other peripherals

The memory must be readable and writeable independently by [SHE](#page-6-4) while the CPU operates on other public/non-public memory blocks of the microcontroller, i.e., time sharing of memory interfaces is allowed but blocking the CPU for a complete [SHE](#page-6-4)

The persistent memory of [SHE](#page-6-4) is separated into logical blocks called memory slots. Each has a width of 128 bits plus up to five security bits (see Chapter [4.4.1.1](#page-16-0) to Chapter

writable/erasable separately, i.e. when changing a memory slot the other memory slots may not be affected. See [Table](#page-62-1) [4.3](#page-62-1) in Chapter [4.14](#page-62-0) for an overview of which information has to be stored with every key. The information does not necessarily have

*Note: The slot is separated into the actual key, the protection bits and a counter being*

Precautions have to be taken to keep the current value of a non-volatile memory slot if a write operation fails due to interruption, e.g. power loss. A write operation must be treated as an atomic operation, in any case the memory must contain either the old

The initial value of all non-volatile memory slots has to be given in the data sheet and

15 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

*used to protect the memory slot against replay attacks during update.*

the same requirements as SECRET\_KEY described in Chapter [4.4.4.1](#page-20-3)

memory may loose its contents on reset or power cycles.

transparently to all functionality of [SHE](#page-6-4):

during read/write access by [SHE](#page-6-4)

[4.4.1.5](#page-17-1) and a saturating, unsigned counter with 2

value or the new value but no corrupted areas. The write operation may not be interrupted either.

it is referred to as "empty" in the following.

operation is not allowed.

to be physically stored in this order.

opening the chip package, should not be able to access the memory.

<span id="page-14-0"></span>**4.4 Data storage**

*Note: The functions of* [SHE](#page-6-4) *rely on a detection of empty memory cells. If the underlying technology does not distinguish between erased cells and cells written with the same logical value, the implementation has to introduce another status bit for every memory slot to allow for the detection. The additional status bit has to be handled transparently*

*Note: The initial value of the memory slots has to be used in conjunction with the*

The value of the counter for every non-volatile memory slot has to be 0 after production.

At least 100 successful write-cycles to the non-volatile memory must be guaranteed

Table4.4 gives a matrix to show which memory slot is used by which function while [Table](#page-63-0) [4.5](#page-63-0) shows which keys can serve as a secret to update another key. [Figure](#page-15-1) [4.3](#page-15-1)

<span id="page-15-1"></span>**Figure 4.3: Detailed logical structure of SHE**

When flags are transmitted in protocols the value "0" shall mean the flag is not set and "1" shall mean the flag is set. See [Table](#page-62-1) [4.3](#page-62-1) for details which key is protected by which

16 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

per memory slot by the implementation, more write cycles must be possible.

*memory update protocol described in Chapter* [4.9](#page-42-0) *to initialize* [SHE](#page-6-4)*.*

gives an overview of all keys implemented in [SHE](#page-6-4).

<span id="page-15-0"></span>**4.4.1 Security flags for memory slots**

security bits.

*to the user.*

<span id="page-16-0"></span>**4.4.1.1 Write-protection of memory slots**

The write-protection must be irreversible.

<span id="page-16-1"></span>**4.4.1.2 Disabling keys on boot failure**

except those explicitly stated.

except those explicitly stated.

write access.

Non-volatile keys, see Chapter [4.4.2,](#page-17-3) can be write-protected, i.e. it is not possible to

The write-protection is stored in a non-volatile memory only accessible by [SHE](#page-6-4) and

Whenever the flag is transmitted in a protocol and it is not applicable to that particular

Non-volatile keys, see Chapter [4.4.2,](#page-17-3) can be disabled separately when the secure boot mechanism (see Chapter [4.10\)](#page-47-0) detects a manipulation of the software or the secure boot process is bypassed by other boot mechanisms, e.g., by boot strapping over external interfaces. The memory slots may only be reactivated on next successful boot.

Disabling a key shall mean that [SHE](#page-6-4) refuses to use the memory slot in any operation

The status of this protection is stored in a non-volatile memory area only accessible by [SHE](#page-6-4) and evaluated by the state machine controlling [SHE](#page-6-4) upon read and write access.

Whenever the flag is transmitted in a protocol and it is not applicable to that particular

Non-volatile keys, see Chapter [4.4.2,](#page-17-3) can be disabled separately when a debugger is attached (e.g., JTAG, BDM) or any other mechanism is activated to boot without measuring the boot process by [SHE](#page-6-4) while secure booting is activated, e.g. bootstrap

Disabling a key shall mean that [SHE](#page-6-4) refuses to use the memory slot in any operation

The status of the debugging protection is stored in a non-volatile memory area only accessible by [SHE](#page-6-4) and evaluated by the state machine controlling [SHE](#page-6-4) upon read and

Whenever the flag is transmitted in a protocol and it is not applicable to that particular

17 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

over external interfaces. The memory slots may only be reactivated after a reset.

change the key anymore, even if the corresponding secret is known.

evaluated by the state machine controlling [SHE](#page-6-4) upon write access.

key, it has to be transmitted as "0" and ignored by [SHE](#page-6-4).

key, it has to be transmitted as "0" and ignored by [SHE](#page-6-4).

The flag must not be set for any key after production.

<span id="page-16-2"></span>**4.4.1.3 Disabling keys on debugger activation**

key, it has to be transmitted as "0" and ignored by [SHE](#page-6-4).

The flag must not be set for any key after production.

The flag must not be set for any key after production.

<span id="page-17-0"></span>**4.4.1.4 Disable wildcard usage for key updates**

The flag must not be set for any key after production.

If the flag is set, the key is used for [MAC](#page-6-7) generation/verification.

key, it has to be transmitted as "0" and ignored by [SHE](#page-6-4).

loaded by the secure protocol, see Chapter [4.9.](#page-42-0)

key via the key update protocol described in Chapter [4.9.](#page-42-0)

<span id="page-17-3"></span>**4.4.2 Non-volatile memory slots**

on the UID see Chapter [4.4.4.2.](#page-21-0)

<span id="page-17-1"></span>**4.4.1.5 Key usage determination**

tion/verification.

<span id="page-17-2"></span>**4.4.1.6 Plain key flag**

sections.

If the flag is set, wildcards are not allowed.

The flag determines if a key may be updated without supplying a valid UID, i.e. by supplying a special wildcard. For details on updating keys see Chapter [4.9](#page-42-0) for details

The flag determines if a key can be used for encryption/decryption or for [MAC](#page-6-7) genera-

Whenever the flag is transmitted in a protocol and it is not applicable to that particular

The flag has only to be implemented for RAM\_KEY, see Chapter [4.4.3.1.](#page-19-3) The flag has to be set by [SHE](#page-6-4) whenever a key is loaded into KEYRAM\_KEY in plaintext. The flag is evaluated before exporting a RAM\_KEY. The flag has to be reset whenever a key is

The keys and the corresponding policies are described in detail within the following

Non-volatile memory slots must implement a mechanism to detect empty memory slots, i.e. memory slots that have not been populated with a key after erasing or after production. Empty memory slots may not be used by any function but for inserting a

18 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

The flag has only to be implemented for the keys KEY\_<n>, see Chapter [4.4.2.4.](#page-19-0)

*Note: The MASTER\_ECU\_KEY is intended to be populated by the "owner" of the component using* [SHE](#page-6-4) *and it can be used to reset* [SHE](#page-6-4) *or change any of the other keys.*

The MASTER\_ECU\_KEY is only used for updating other memory slots inside of [SHE](#page-6-4),

A new MASTER\_ECU\_KEY can be written with the knowledge of the current MAS-TER\_ECU\_KEY and is protected by the common lock mechanisms described in Chap-

The BOOT\_MAC\_KEY is used by the secure booting mechanism to verify the authen-

The BOOT\_MAC\_KEY can be written with the knowledge of the MASTER\_ECU\_KEY or BOOT\_MAC\_KEY and is protected by the common lock mechanisms described in

*Note: When changing the BOOT\_MAC\_KEY the BOOT\_MAC usually should be changed, too, except when first activating secure booting for autonomous* [MAC](#page-6-7) *learning,*

*Note: The BOOT\_MAC is required for the secure boot mechanism and is therefore stored inside of* [SHE](#page-6-4)*. It is not considered to be a secret information, however, it is*

The BOOT\_MAC is used to store the [MAC](#page-6-7) of the Bootloader of the secure booting

The BOOT\_MAC can be written with the knowledge of the MASTER\_ECU\_KEY or BOOT\_MAC\_KEY and is protected by the common lock mechanisms described in

19 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

mechanism and may only be accessible to the booting mechanism of [SHE](#page-6-4).

Chapter [4.4.1.1,](#page-16-0) Chapter [4.4.1.2,](#page-16-1) Chapter [4.4.1.3](#page-16-2) and Chapter [4.4.1.4.](#page-17-0)

Chapter [4.4.1.1,](#page-16-0) Chapter [4.4.1.2,](#page-16-1) Chapter [4.4.1.3](#page-16-2) and Chapter [4.4.1.4.](#page-17-0)

<span id="page-18-0"></span>**4.4.2.1 MASTER\_ECU\_KEY**

<span id="page-18-1"></span>**4.4.2.2 BOOT\_MAC\_KEY**

ticity of the software.

*see Chapter* [4.10.3.](#page-50-0)

<span id="page-18-2"></span>**4.4.2.3 BOOT\_MAC**

see Chapter [4.9](#page-42-0) for details on updating memory slots.

ter [4.4.1.1,](#page-16-0) Chapter [4.4.1.2,](#page-16-1) Chapter [4.4.1.3](#page-16-2) and Chapter [4.4.1.4.](#page-17-0)

The MASTER\_ECU\_KEY must be empty after production.

The BOOT\_MAC\_KEY may also be used to verify a [MAC](#page-6-7).

The BOOT\_MAC\_KEY must be empty after production.

*treated like any other key inside of* [SHE](#page-6-4) *for the ease of use.*

See Chapter [4.10](#page-47-0) for details on the secure booting.

The BOOT\_MAC must be empty after production.

See Chapter [4.10](#page-47-0) for details on the secure booting.

*Note: The KEY\_<n> are actually intended to be used to process bulk data in any given*

KEY\_<n> can be used for arbitrary functions. n is a number 3..10, i.e. [SHE](#page-6-4) must at

The usage of the keys has to be selected between encryption/decryption or [MAC](#page-6-7) generation/verification on programming time by setting the key usage flag accordingly, see

KEY\_<n> can be written with the knowledge of the MASTER\_ECU\_KEY or the current KEY\_<n> and is protected by the common lock mechanisms described in Chapter

PRNG\_SEED is used to store the seed for pseudo random number generator as described in Chapter [4.5.1.1.](#page-23-2) If the random number generator is implemented as de-

PRNG\_SEED may only be accessed by CMD\_INIT\_RNG as described in Chapter

PRNG\_SEED must be initialized during fabrication of the chip. Its value must be generated by a certified physical random number generator, e.g. a High Security Module

*Note: PRNG\_SEED needs to be recalculated (see Chapter* [4.5.1.1](#page-23-2) *) before random numbers can be requested, i.e. in worst-case scenarios it is written on every power*

The volatile memory slots should be cleared to "0" on reset or power-on-cycles.

The volatile memory slots are not protected by the lock mechanisms specified in Chap-

The RAM\_KEY can be written with the knowledge of the KEY\_<n> or in plain text.

20 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

(HSM), and should meet at least the requirements of class P2 from [\[7\]](#page-7-8).

least implement three and at maximum ten keys for arbitrary use.

[4.4.1.1,](#page-16-0) Chapter [4.4.1.2,](#page-16-1) Chapter [4.4.1.3](#page-16-2) and Chapter [4.4.1.4.](#page-17-0)

scribed in Chapter [4.5.1.2](#page-24-0) the memory slot is not required.

The KEY\_<n> must be empty after production.

<span id="page-19-0"></span>**4.4.2.4 KEY\_<n>**

*application.*

Chapter [4.4.1.5.](#page-17-1)

<span id="page-19-1"></span>**4.4.2.5 PRNG\_SEED**

[4.5.1.1.](#page-23-2)

*cycle/reset.*

<span id="page-19-2"></span>**4.4.3 Volatile memory slots**

<span id="page-19-3"></span>**4.4.3.1 RAM\_KEY**

ter [4.4.1.1,](#page-16-0) Chapter [4.4.1.2](#page-16-1) and Chapter [4.4.1.3](#page-16-2)

The RAM\_KEY can be used for arbitrary operations.

The RAM\_KEY can be exported if it was loaded as plaintext, see CMD\_EXPORT\_RAM\_KEY in Chapter [4.7.9.](#page-33-0) A key loaded by the secure protocol may not be exported. The origin of the key has to be stored in a flag, see Chapter

*Note: Since the keys loaded into RAM\_KEY are stored externally they are not under full control of* **[SHE](#page-6-4)***, hence they are vulnerable to several attacks, e.g. replay attacks and denial of service attacks. It is strongly advised to consider this fact*

The PRNG\_KEY is not directly accessible by any user function but is used by the pseudo random number generator. See Chapter [4.5](#page-23-0) for details on usage and data

The PRNG\_KEY may also be implemented in non-volatile memory. In this case the key has to be generated, populated and protected by the same means as SECRET\_KEY

The PRNG\_STATE is not directly accessible by any user function but is used by the pseudo random number generator. See Chapter [4.5](#page-23-0) for details on usage and data

Two memory slots are defined read-only during the life-cycle of the controller. Readonly shall mean that they are at least protected by the controller logic, i.e. they may be

[SHE](#page-6-4) must contain a unique secret key SECRET\_KEY that shall not only be derived

The SECRET\_KEY has to be inserted during chip fabrication by the semiconductor

21 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

This memory slot holds the state of the pseudo random number generator.

writable during production but not after leaving the fabrication.

from the serial number or any other publicly available information.

manufacturer and should not be stored outside of [SHE](#page-6-4).

[4.4.1.6.](#page-17-2)

*when designing applications.*

<span id="page-20-0"></span>**4.4.3.2 PRNG\_KEY**

(see Chapter [4.4.4.1\)](#page-20-3).

<span id="page-20-1"></span>**4.4.3.3 PRNG\_STATE**

<span id="page-20-2"></span>**4.4.4 Read-Only memory slots**

<span id="page-20-3"></span>**4.4.4.1 SECRET\_KEY**

population.

population.

The SECRET\_KEY must at least meet the requirements of class P2 from [\[7\]](#page-7-8). It can be generated by a certified physical random number generator, e.g. a Hardware Security

[SHE](#page-6-4) or the microcontroller must contain a unique identification item, i.e. a serial number, of at most 120 bits. The identification item must be directly accessible by the

*Note: The UID is specified to 120 bit because it is always used in conjunction with two*

If the identification item is smaller than 120 bits it has to be padded with zero bits on

The UID has to be inserted during chip fabrication by the semiconductor manufacturer.

The UID may not be 0, i.e. at least one bit has to be set. The UID with the value 0 is

*Note: The UID does not have to follow a special format, i.e. already inserted serial numbers can be reused. It should at least be unique for all chips of a certain manufac-*

The UID may be exported through additional ports from SHE to be used with other components on the microcontroller. It must not be possible to affect the operation or

All memory slots being accessible by user-functions must be addressable by a four-bit value. The internal, physical addressing may differ. [Table](#page-22-0) [4.1](#page-22-0) shows the address of

22 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

The SECRET\_KEY may only be used to import/export keys.

<span id="page-21-0"></span>**4.4.4.2 Unique identification item UID**

the MSB side before feeding it into [SHE](#page-6-4).

status of [SHE](#page-6-4) through this port.

<span id="page-21-1"></span>**4.4.5 Identification of memory slots**

reserved as a wildcard UID for updating keys.

*key ids or the status register to form a 128 bit block.*

Module (HSM).

controller logic of [SHE](#page-6-4).

*turer.*

every key.

<span id="page-22-0"></span>**Key name Address**

MASTER\_ECU\_KEY 0x1 BOOT\_MAC\_KEY 0x2 BOOT\_MAC 0x3 KEY\_1 0x4 KEY\_2 0x5 KEY\_3 0x6 KEY\_4 0x7 KEY\_5 0x8 KEY\_6 0x9 KEY\_7 0xa KEY\_8 0xb KEY\_9 0xc KEY\_10 0xd

**(hexadecimal)**

SECRET\_KEY 0x0 ROM

RAM\_KEY 0xe volatile

**Table 4.1: Key addresses**

23 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

AUTOSAR FO R23-11

**Memory area**

non-volatile

<span id="page-23-0"></span>**4.5 Random number generation**

two ways as described in Chapter [4.5.1](#page-23-1)

ator.

erator.

[SHE](#page-6-4) must include pseudo random number generator. The seed can be generated in

The random numbers may not be generated directly by a true random number gener-

*Note: A "P1 medium" [\[7\]](#page-7-8) true random number generator (TRNG) may not be directly used for the purposes of* [SHE](#page-6-4) *due to cryptographic reasons. Even smart cards or other advanced security solutions which possess high-quality physical sources of random-*

*Note: The pseudo random number generator is designed to provide random numbers at constant quality for generating challenges for authentication at rates only limited by*

The seed for the pseudo random number generator can be generated in two different ways. Either by implementing another pseudo random number generator as described in Chapter [4.5.1.1](#page-23-2) or by compressing the output of a true random number generator as

<span id="page-23-2"></span>**4.5.1.1 Seed generation through a pseudo random number generator (PRNG)**

The seed is a non-volatile 128 bit value used as the input to the random number gen-

The seed is updated by invoking the command CMD\_INIT\_RNG, see Chapter [4.7.10](#page-34-0)

To update the seed, a key is derived with PRNG\_SEED\_KEY\_C from SECRET\_KEY (see Chapter [4.12](#page-56-0) for the values of the single constants). The derived key is used to encrypt PRNG\_SEED. The output has to be stored to PRNG\_SEED first and must only be transferred to PRNG\_STATE after completing the write transaction to PRNG\_SEED.

If PRNG\_KEY is implemented as a volatile memory slot, a key for running the PRNG has to be derived from SECRET\_KEY and PRNG\_KEY\_C (see Chapter [4.12](#page-56-0) for the

24 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

PRNG\_SEED\_KEY = KDF(SECRET\_KEY, PRNG\_SEED\_KEY\_C) PRNG\_SEEDi = ENCECB,PRNG\_SEED\_KEY(PRNG\_SEEDi-1)

PRNG\_KEY = KDF(SECRET\_KEY, PRNG\_KEY\_C)

*Note: Only one of the two described methods has to be implemented*

*ness usually rely at least on a compression of the* [TRNG](#page-6-10) *output.*

*the performance of the underlying algorithm (*[AES](#page-6-6)*)*.

<span id="page-23-1"></span>**4.5.1 Seed generation**

described in Chapter [4.5.1.2.](#page-24-0)

values of the single constants).

<span id="page-24-0"></span>**4.5.1.2 Seed generation trough a true random number generator (TRNG)**

operating conditions according to the rating of the chip.

generation it has to be stored as PRNG\_STATE.

function can be used as defined in Chapter [4.3.3](#page-12-3)

to the user, see [Figure](#page-25-1) [4.4](#page-25-1) for details on the workflow:

PRNG\_STATEi = ENCECB,PRNG\_KEY(PRNG\_STATEi-1)

upon request or in the data sheet.

<span id="page-24-1"></span>**4.5.2 Random generation**

updated as described above.

RND = PRNG\_STATEi

according to [\[8\]](#page-7-9).

The [TRNG](#page-6-10) must at least fulfill the requirement "P1 medium" as described in [\[7\]](#page-7-8) in all

The seed is a 128 bit value used as the input to the random number generator. After

The seed is generated by invoking the command CMD\_INIT\_RNG, see Chapter [4.7.10.](#page-34-0)

The entropy of the seed needs to be at least 80 bits, i.e. if the level of entropy delivered by the TRNG is lower, enough entropy has to be collected and compressed. The semiconductor manufacturer has to provide evidence of reaching this entropy level

To compress the output of the [TRNG](#page-6-10) into the seed the Miyaguchi-Preneel compression

If PRNG\_KEY (see Chapter [4.4.3.2\)](#page-20-0) is implemented as a volatile memory slot, a key

The random number generator must not output any random values before the seed is

To generate a new random value according to E.4 [\[8\]](#page-7-9), the content of PRNG\_STATE is encrypted with PRNG\_KEY. The output of the encryption is used as the input for the next random generation (encryption), i.e. it replaces PRNG\_STATE, and is also output

That is, the implementation of [PRNG](#page-6-11) must fulfill K3 with strength of mechanisms "high"

25 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

The compression function has to be called at least once to generate the seed.

for running the PRNG has to be derived according to Chapter [4.5.1.1.](#page-23-2)

<span id="page-25-1"></span>**Figure 4.4: Random number generation**

The seed and the current PRNG\_STATE can be extended by any user by calling the function CMD\_EXTEND\_SEED and supplying 128 bit of entropy. The seed and the state are extended by compressing the concatenation of the old seed/state and the entropy input with the Miyaguchi-Preneel compression function described above. The input to the compression function has to be preprocessed according to Chapter [4.3.3.](#page-12-3) Since the compression is a fixed length operation for 2x128 bit = 256 bit the padding becomes a constant operation. The padding is given as constant PRNG\_EXTENSION\_C

26 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

<span id="page-25-0"></span>**4.5.3 Extending the seed**

in Chapter [4.12.](#page-56-0)

PRNG\_STATE = AES-MP(PRNG\_STATE | ENTROPY) PRNG\_SEED = AES-MP(PRNG\_SEED | ENTROPY)

27 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

A status register can be read by the CPU to check the internal state of [SHE](#page-6-4). The status register has a total width of 8 bits. If a bit is set its value is '1', if it is cleared its value is

<sup>2</sup> BOOT\_INIT The bit is set if the secure booting has been personalized during

calling either CMD\_BOOT\_FAILURE or CMD\_BOOT\_OK or if

succeeded. If CMD\_BOOT\_FAILURE is called the bit is erased.

CMD\_SECURE\_BOOT failed in verifying BOOT\_MAC.

<sup>3</sup> BOOT\_FINISHED The bit is set when the secure booting has been finished by

<sup>4</sup> BOOT\_OK The bit is set if the secure booting (CMD\_SECURE\_BOOT)

<sup>6</sup> EXT\_DEBUGGER The bit is set if an external debugger is connected to the chip,

<sup>7</sup> INT\_DEBUGGER The bit is set if the internal debugging mechanisms of [SHE](#page-6-4) are

28 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

i.e. it reflects the input for debugger activation.

<sup>5</sup> RND\_INIT The bit is set if the random number generator has been

<sup>0</sup> BUSY The bit is set whenever [SHE](#page-6-4) is processing a command.

<sup>1</sup> SECURE\_BOOT The bit is set if the secure booting is activated.

the boot sequence.

initialized.

activated

<span id="page-27-0"></span>**4.6 Status Register**

**Bit Name Description**

'0'.

2

2

2

2

2

2

2

2

[SHE](#page-6-4) provides several functions to the CPU. In general, only a single function can be executed at a given time. Only the commands CMD\_GET\_STATUS (Chapter [4.7.16\)](#page-37-0) and CMD\_CANCEL (Chapter [4.7.18\)](#page-38-0) may be called while another function is processed.

In the following subchapters all available functions are listed together with the necessary parameters, the direction of the parameters and the width of the single parameters

The function interface has to be asynchronous, i.e. all functions have to be non-

Despite of returning data, every function must be able to return an error code to communicate the status of the processing to the calling application, see Chapter [4.8](#page-40-0) for

*Note: If output has been generated and transmitted, e.g., on* [CBC](#page-6-12) *operations or via DMA transfer, this output does not have to be deleted but the output of the round containing an error has to be '0'. Especially the* [CMAC](#page-6-8) *functions may not output anything on errors.*

If not stated differently, all functions can only process complete blocks of data, i.e. 128

*Note: The functions are described on a high level and should be segmented into several sub functions to comply with the requirements above. Handling of data can also be implemented in a more sophisticated way, e.g. DMA transfers for processing larger*

*Note: Implementation of a DMA interface is strongly suggested if supported by the CPU. This will allow for a larger set of supported use-cases and more efficient software*

An interrupt may optionally be implemented to provide information about the status of the commands, e.g. send an interrupt when the execution of a command is finished.

**Parameter Direction Width** KEY\_ID IN 4 PLAINTEXT IN 128 CIPHERTEXT OUT 128 The function encrypts a given PLAINTEXT with the key identified by KEY\_ID and returns the CIPHERTEXT. See [Table](#page-62-2) [4.4](#page-62-2) for an overview of the allowed keys for the operation. 5

29 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

<span id="page-28-0"></span>**4.7 User-accessible Functions**

bits of data, or multiples of the block size.

<span id="page-28-1"></span>**4.7.1 Encryption: CMD\_ENC\_ECB**

blocking for the CPU and therefore return immediately.

If a function returns an error code the output data has to be set to '0'.

in bits.

details on error codes.

*blocks of data.*

*design.*

4 **Parameter Direction Width**

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_KEY\_NOT\_AVAILABLE,

**Parameter Direction Width** KEY\_ID IN 4 IV IN 128 PLAINTEXT IN n \* 128 CIPHERTEXT OUT n \* 128 The function encrypts a given PLAINTEXT with the key identified by KEY\_ID and returns the CIPHERTEXT. See [Table](#page-62-2) [4.4](#page-62-2) for an overview of the allowed keys for the operation. The

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_KEY\_NOT\_AVAILABLE,

**Parameter Direction Width** KEY\_ID IN 4 CIPHERTEXT IN 128 PLAINTEXT OUT 128 The function decrypts a given CIPHERTEXT with the key identified by KEY\_ID and returns

the PLAINTEXT. See [Table](#page-62-2) [4.4](#page-62-2) for an overview of the allowed keys for the operation.

ERC\_KEY\_INVALID, ERC\_KEY\_EMPTY, ERC\_MEMORY\_FAILURE, ERC\_BUSY,

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_KEY\_NOT\_AVAILABLE,

5

30 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

ERC\_KEY\_INVALID, ERC\_KEY\_EMPTY, ERC\_MEMORY\_FAILURE, ERC\_BUSY,

plaintext can have a multiple length of the block width of 128 bit, n = 1, 2, 3, ...

CIPHERTEXT = ENCCBC,KEY\_KEY\_ID,IV (PLAINTEXT)

PLAINTEXT = DECECB,KEY\_KEY\_ID (CIPHERTEXT)

ERC\_KEY\_INVALID, ERC\_KEY\_EMPTY, ERC\_MEMORY\_FAILURE, ERC\_BUSY,

CIPHERTEXT = ENCECB,KEY\_KEY\_ID (PLAINTEXT)

ERC\_GENERAL\_ERROR

ERC\_GENERAL\_ERROR

ERC\_GENERAL\_ERROR

<span id="page-29-1"></span>**4.7.3 Decryption: CMD\_DEC\_ECB**

<span id="page-29-0"></span>**4.7.2 Encryption: CMD\_ENC\_CBC**

<span id="page-30-0"></span>**4.7.4 Decryption: CMD\_DEC\_CBC**

ERC\_GENERAL\_ERROR

n = CEIL[1](#page-30-2)

ERC\_GENERAL\_ERROR

**Parameter Direction Width** KEY\_ID IN 4 IV IN 128 CIPHERTEXT IN n \* 128 PLAINTEXT OUT n \* 128 The function decrypts a given CIPHERTEXT with the key identified by KEY\_ID and returns the PLAINTEXT. See [Table](#page-62-2) [4.4](#page-62-2) for an overview of the allowed keys for the operation. The

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_KEY\_NOT\_AVAILABLE,

**Parameter Direction Width** KEY\_ID IN 4 MESSAGE\_LENGTH IN 64 MESSAGE IN n \* 128 MAC OUT 128 The function generates a [MAC](#page-6-7) of a given MESSAGE with the help of a key identified by

The function has to discard the calculated [MAC](#page-6-7) and return an error if the provided message

KEY\_ID. See [Table](#page-62-2) [4.4](#page-62-2) for an overview of the allowed keys for the operation.

has another length than stated in MESSAGE\_LENGTH (bitlength of the message).

All padding is done by [SHE](#page-6-4) according to the length provided by MESSAGE\_LENGTH.

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_KEY\_NOT\_AVAILABLE,

ERC\_KEY\_INVALID, ERC\_KEY\_EMPTY, ERC\_MEMORY\_FAILURE, ERC\_BUSY,

<span id="page-30-2"></span><sup>1</sup>Let CEIL be the ceiling function such that *CEIL*(x) = min { n ∈ ℵ <sup>1</sup> |n ≥ x } ,ℵ <sup>1</sup> = {1,2,3,...}

31 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

ERC\_KEY\_INVALID, ERC\_KEY\_EMPTY, ERC\_MEMORY\_FAILURE, ERC\_BUSY,

plaintext can have a multiple length of the block width of 128 bit, n = 1, 2, 3, ...

PLAINTEXT = DECCBC,KEY\_KEY\_ID,IV (CIPHERTEXT)

<span id="page-30-1"></span>**4.7.5 MAC generation: CMD\_GENERATE\_MAC**

(MESSAGE\_LENGTH / 128)

MAC = CMACKEY\_KEY\_ID (MESSAGE, MESSAGE\_LENGTH)

<span id="page-31-0"></span>**4.7.6 MAC verification: CMD\_VERIFY\_MAC**

as to compare all bits of the [MAC](#page-6-7).

n = CEIL[2](#page-31-1)

MAC\_LENGTH)

ERC\_GENERAL\_ERROR

in MESSAGE\_LENGTH (bitlength of the message).

(MESSAGE\_LENGTH / 128)

MACref = TRUNCATE(MAC, MAC\_LENGTH)

**Parameter Direction Width** KEY\_ID IN 4 MESSAGE\_LENGTH IN 64 MESSAGE IN n \* 128 MAC IN 128 MAC\_LENGTH IN 7 VERIFICATION\_STATUS OUT 1 The function verifies the [MAC](#page-6-7) of a given MESSAGE with the help of a key identified by KEY\_ID against a provided [MAC](#page-6-7). See [Table](#page-62-2) [4.4](#page-62-2) for an overview of the allowed keys for the operation. The number of bits to compare, starting from the leftmost bit of the [MAC](#page-6-7), are given in the parameter MAC\_LENGTH, the value 0 is not allowed and is interpreted by [SHE](#page-6-4)

The function has to return an error if the provided message has another length than stated

All padding is done by [SHE](#page-6-4) according to the length provided by MESSAGE\_LENGTH.

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_KEY\_NOT\_AVAILABLE,

ERC\_KEY\_INVALID, ERC\_KEY\_EMPTY, ERC\_MEMORY\_FAILURE, ERC\_BUSY,

<span id="page-31-1"></span><sup>2</sup>Let CEIL be the ceiling function such that *CEIL*(x) = min { n ∈ ℵ <sup>1</sup> |n ≥ x } ,ℵ <sup>1</sup> = {1,2,3,...}

32 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

MACcalc = TRUNCATE(CMACKEY\_KEY\_ID(MESSAGE, MESSAGE\_LENGTH),

VERIFICATION\_STATUS = ( 0 != ( MACcalc - MACref ) )

<span id="page-32-0"></span>**4.7.7 Secure key update: CMD\_LOAD\_KEY**

*See Chapter 9 for operation details.*

<span id="page-32-1"></span>**4.7.8 Plain key update: CMD\_LOAD\_PLAIN\_KEY**

sets the plain key status bit for the RAM\_KEY.

KEYRAM\_KEY = KEY RAM\_KEY\_PLAIN = 1

ERC\_GENERAL\_ERROR

bit.

**Parameter Direction Width** M1 IN 128 M2 IN 256 M3 IN 128 M4 OUT 256 M5 OUT 128 The function updates an internal key of [SHE](#page-6-4) with the protocol described in Chapter [4.9](#page-42-0)

If a protected key is loaded into RAM\_KEY, the function has to disable the plain key status

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_KEY\_NOT\_AVAILABLE, ERC\_KEY\_INVALID, ERC\_KEY\_WRITE\_PROTECTED, ERC\_KEY\_UPDATE\_ERROR, ERC\_MEMORY\_FAILURE, ERC\_KEY\_EMPTY, ERC\_BUSY, ERC\_GENERAL\_ERROR

**Parameter Direction Width** KEY IN 128 A key KEY is loaded without encryption and verification of the key, i.e. the key is handed over in plaintext. A plain key can only be loaded into the RAM\_KEY slot. The command

33 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_BUSY,

<span id="page-33-0"></span>**4.7.9 Export key: CMD\_EXPORT\_RAM\_KEY**

be imported again by using CMD\_LOAD\_KEY.

CMD\_LOAD\_PLAIN\_KEY.

CID = 0 (28 bits) FID = 0 (5 bits)

M3 = CMACK2(M1|M2)

M5 = CMACK4(M4)

**Parameter Direction Width** M1 OUT 128 M2 OUT 256 M3 OUT 128 M4 OUT 256 M5 OUT 128 The function exports the RAM\_KEY into a format protected by SECRET\_KEY. The key can

A RAM\_KEY can only be exported if it was written into [SHE](#page-6-4) in plaintext, i.e. by

details and contents as well as for arithmetic and padding, see Chapter [4.9.](#page-42-0)

*the first block of the encrypted message M*2 *becomes a constant zero block.*

M2 = ENCCBC,K1,IV=0(CID|FID|"0...0"95|KEYRAM\_KEY) =

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_KEY\_INVALID, ERC\_MEMORY\_FAILURE, ERC\_BUSY, ERC\_KEY\_EMPTY, ERC\_GENERAL\_ERROR

5

34 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

M4 = UID|IDRAM\_KEY|IDSECRET\_KEY|ENCECB,K3(CID)

No other values than M1, M2, M3, M4, M5 may leave [SHE](#page-6-4).

K1 = KDF(KEYSECRET\_KEY, KEY\_UPDATE\_ENC\_C) K2 = KDF(KEYSECRET\_KEY, KEY\_UPDATE\_MAC\_C)

M1 = UID|IDRAM\_KEY|IDSECRET\_KEY

ENCCBC,K1,IV=0("0...0"128|KEYRAM\_KEY)

K3 = KDF(KEYRAM\_KEY, KEY\_UPDATE\_ENC\_C) K4 = KDF(KEYRAM\_KEY, KEY\_UPDATE\_MAC\_C)

For loading a RAM\_KEY and therefore for exporting a RAM\_KEY the reserved fields for the security flags and the counter have to be set to 0. For further explanation on message

*Note: due to setting counter and flags to zero by definition in case of RAM\_KEY updates,*

<span id="page-34-0"></span>**4.7.10 Initialize random number generator: CMD\_INIT\_RNG**

The function initializes the seed and derives a key for the [PRNG](#page-6-11).

*Note: The function may need several hundred milliseconds to return. See Chapter 5.1.1 or Chapter 5.1.2 respectively for operation details.*

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_MEMORY\_FAILURE,ERC\_BUSY, ERC\_GENERAL\_ERROR

<span id="page-34-1"></span>**4.7.11 Extend the PRNG seed: CMD\_EXTEND\_SEED**

The function must be called before CMD\_RND after every power cycle/reset.

none

random number generator.

SECRET\_KEY.

numbers.

can be extended.

*See Chapter 5.3 for operation details.*

**Parameter Direction Width**

See Chapter [4.5.1.1](#page-23-2) or Chapter [4.5.1.2](#page-24-0) respectively for details on the initialization of the

The command has to ignore active debugger protection or secure boot protection flags on

**Parameter Direction Width** ENTROPY IN 128 The function extends the seed of the [PRNG](#page-6-11) by compressing the former seed value and the supplied entropy into a new seed which will be used to generate the following random

The random number generator has to be initialized by CMD\_INIT\_RNG before the seed

35 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_RNG\_SEED,

ERC\_MEMORY\_FAILURE, ERC\_BUSY, ERC\_GENERAL\_ERROR

<span id="page-35-0"></span>**4.7.12 Generate random number: CMD\_RND**

The function returns a vector of 128 random bits.

PRNG\_STATEi = ENCECB,KEY\_PRNG\_KEY(PRNG\_STATEi-1)

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR,

supplied in DATA of the size SIZE in bytes.

*See Chapter 10 for operation details.*

numbers can be supplied. IF(SREGRND\_INIT == 1)

RND = PRNG\_STATEi

END IF

afterwards.

**Parameter Direction Width** RND OUT 128

The random number generator has to be initialized by CMD\_INIT\_RNG before random

ERC\_RNG\_SEED,ERC\_MEMORY\_FAILURE, ERC\_BUSY, ERC\_GENERAL\_ERROR

<span id="page-35-1"></span>**4.7.13 Bootloader verification (secure booting): CMD\_SECURE\_BOOT**

The function starts the secure boot process. [SHE](#page-6-4) verifies the [MAC](#page-6-7) of the Bootloader

The function must only be used once after every power cycle/reset and has to be locked

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_NO\_SECURE\_BOOT,

36 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

ERC\_MEMORY\_FAILURE, ERC\_BUSY, ERC\_GENERAL\_ERROR

**Parameter Direction Width** SIZE IN 32 DATA IN SIZE \*

AUTOSAR FO R23-11

8

<span id="page-36-0"></span>**4.7.14 Impose sanctions during invalid boot: CMD\_BOOT\_FAILURE**

only be called if CMD\_SECURE\_BOOT did not detect any errors before and if

none

== 0)

END IF

none

== 0)

END IF

CMD\_BOOT\_OK was not called.

*the boot status to* [SHE](#page-6-4)*.*

SREGBOOT\_OK = 0

CMD\_BOOT\_FAILURE.

*the boot status to* [SHE](#page-6-4)*.*

SREGBOOT\_FINISHED = 1

ERC\_BUSY, ERC\_GENERAL\_ERROR

CMD\_BOOT\_FAILURE was not called.

SREGBOOT\_FINISHED = 1

ERC\_BUSY, ERC\_GENERAL\_ERROR

<span id="page-36-1"></span>**4.7.15 Finish boot verification: CMD\_BOOT\_OK**

**Parameter Direction Width**

The command will impose the same sanctions as if CMD\_SECURE\_BOOT would detect a failure but can be used during later stages of the boot process, see Chapter 10.4 for details. CMD\_BOOT\_FAILURE may only be called once after every power cycle/reset and may

*Note: If the secure booting is segmented into several stages and* [SHE](#page-6-4) *does only provide the first, autonomous stage, this function can be used during the following stages, to provide*

IF(SREGSECURE\_BOOT == 1 AND SREGBOOT\_OK == 1 AND SREGBOOT\_FINISHED

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_NO\_SECURE\_BOOT,

**Parameter Direction Width**

CMD\_BOOT\_OK may only be called once after every power cycle/reset and may only be

*Note: If the secure booting is segmented into several stages and* [SHE](#page-6-4) *does only provide the first, autonomous stage, this function can be used during the following stages, to provide*

IF(SREGSECURE\_BOOT == 1 AND SREGBOOT\_OK == 1 AND SREGBOOT\_FINISHED

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_NO\_SECURE\_BOOT,

37 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

The command is used to mark successful boot verification for later stages than

CMD\_SECURE\_BOOT. In particular it is meant to lock the command

called if CMD\_SECURE\_BOOT did not detect any errors before and if

<span id="page-37-0"></span>**4.7.16 Read status of SHE: CMD\_GET\_STATUS**

The function returns the contents of the status register.

Error codes: ERC\_NO\_ERROR, ERC\_GENERAL\_ERROR

The function may be called in every state.

<span id="page-37-1"></span>**4.7.17 Get identity: CMD\_GET\_ID**

[MAC](#page-6-7) over a challenge and the data.

ID = UID

**Parameter Direction Width** SREG OUT 8

**Parameter Direction Width** CHALLENGE IN 128 ID OUT 120 SREG OUT 8 MAC OUT 128 The function returns the identity (UID) and the value of the status register protected by a

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_KEY\_NOT\_AVAILABLE,

38 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

If MASTER\_ECU\_KEY is empty, the returned [MAC](#page-6-7) has to be set to 0.

MAC = CMACKEY\_MASTER\_ECU\_KEY(CHALLENGE|ID |SREG)

ERC\_MEMORY\_FAILURE, ERC\_BUSY, ERC\_GENERAL\_ERROR

<span id="page-38-0"></span>**4.7.18 Cancel function: CMD\_CANCEL**

The command may be called in every state.

*to handle this situation.*

as on failed boot measurement, see Chapter [4.10.4.](#page-50-1)

persisted if called during or after the physical write operation.

Error codes: ERC\_NO\_ERROR, ERC\_GENERAL\_ERROR

none

**Parameter Direction Width**

The CMD\_CANCEL will interrupt any given function and discard all calculations and results. If CMD\_CANCEL is called during boot verification, the same actions have to be performed

If CMD\_CANCEL is called during update of a memory slot the former value of the memory slot has to be kept if called before the physical write operation or the new value has to be

39 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

The latency (min/average/max) of CMD\_CANCEL, i.e. the time between issuing CMD\_CANCEL and clearing SREGBUSY, should be denoted in the datasheets. *Note: After calling CMD\_CANCEL there may be some latency due to stopping data transfers and cleaning up internal data before the busy flag (SREG*BUSY*) is cleared and* [SHE](#page-6-4) *becomes available for processing further commands. The application needs to be able*

<span id="page-39-0"></span>**4.7.19 Debugger activation: CMD\_DEBUG**

K = KDF(KEYMASTER\_ECU\_KEY, DEBUG\_KEY\_C)

AUTHORIZATION = CMACK (CHALLENGE |UID)

well as empty keys.

CHALLENGE = CMD\_RND()

ERC\_GENERAL\_ERROR

reset to '0'.

SHE:

Backend:

*writeprotected.* SHE & Backend:

**Parameter Direction Width** CHALLENGE OUT 128 AUTHORIZATION IN 128 CMD\_DEBUG is used to activate any internal debugging facilities of SHE, see Chapter [4.11.](#page-54-0) Activating the internal debugger implies the deletion of all keys except SECRET\_KEY,

The command has to ignore active debugger protection and secure boot protection flags as

After successful authentication and deletion of all keys, the bit SREGRND\_INIT has to be

*Note: The command can also be used to reset SHE to the factory defaults if no key is*

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_WRITE\_PROTECTED, ERC\_RNG\_SEED, ERC\_NO\_DEBUGGING, ERC\_MEMORY\_FAILURE, ERC\_BUSY,

40 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

UID and PRNG\_SEED and will only work, if no key is write-protected.

The [SHE](#page-6-4) coprocessor will provide error codes after calling a command. The following error codes are defined and should be handled appropriately by the calling application.

This error code is returned by [SHE](#page-6-4) whenever the sequence of commands or subcommands is out of sequence, e.g. when a function is called while another function is still

This error code is returned if a key is locked due to failed boot measurement or an

This error code is returned by [SHE](#page-6-4) whenever a function is called to perform an operation

This error code is returned by [SHE](#page-6-4) if the application attempts to use a key that has not

This error is returned by the command CMD\_SECURE\_BOOT (see Chapter [4.7.13\)](#page-35-1) when the conditions for a secure boot process are not met and the secure boot process has to be canceled. It is also returned if a function changing the boot status is called

41 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

without secure booting or after finishing the secure boot process.

Table 6 shows which error codes may occur with the single functions of [SHE](#page-6-4).

No error has occurred and the command will be executed.

<span id="page-40-0"></span>**4.8 Error Codes**

<span id="page-40-1"></span>**4.8.1 ERC\_NO\_ERROR**

running.

active debugger.

<span id="page-40-4"></span>**4.8.4 ERC\_KEY\_INVALID**

<span id="page-40-5"></span>**4.8.5 ERC\_KEY\_EMPTY**

<span id="page-40-6"></span>**4.8.6 ERC\_NO\_SECURE\_BOOT**

been initialized yet.

<span id="page-40-2"></span>**4.8.2 ERC\_SEQUENCE\_ERROR**

<span id="page-40-3"></span>**4.8.3 ERC\_KEY\_NOT\_AVAILABLE**

with a key that is not allowed for the given operation.

<span id="page-41-0"></span>**4.8.7 ERC\_KEY\_WRITE\_PROTECTED**

<span id="page-41-1"></span>**4.8.8 ERC\_KEY\_UPDATE\_ERROR**

write-protected.

of the messages.

initialized before.

<span id="page-41-4"></span>**4.8.11 ERC\_BUSY**

as stated in Chapter [4.7.](#page-28-0)

the application.

inside [SHE](#page-6-4).

<span id="page-41-5"></span>**4.8.12 ERC\_MEMORY\_FAILURE**

<span id="page-41-6"></span>**4.8.13 ERC\_GENERAL\_ERROR**

<span id="page-41-2"></span>**4.8.9 ERC\_RNG\_SEED**

<span id="page-41-3"></span>**4.8.10 ERC\_NO\_DEBUGGING**

This error is returned when a key update is attempted on a memory slot that has been write protected or when an attempt to active the debugger is started when a key is

This error is returned when a key update did not succeed due to errors in verification

The error code is returned by CMD\_RND and CMD\_DEBUG if the seed has not been

The error code is returned if internal debugging is not possible because the authenti-

This error code is returned whenever a function of [SHE](#page-6-4) is called while another function is still processing, i.e., when SREGBUSY = 1. It should not matter if the order of commands is correct. If CMD\_CANCEL or CMD\_GET\_STATUS is called while another function is processing they should not return ERC\_BUSY but be processed in parallel,

This error code can be returned if the underlying memory technology is able to detect physical errors, e.g. flipped bits etc., during memory read or write operations to notify

This error code is returned if an error not covered by the error codes above is detected

42 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

cation with the challenge response protocol did not succeed.

[SHE](#page-6-4) *provides several memory slots to store keys and other required information with the possibility to change the contents whenever necessary. The memory slots are protected by different policies, depending on the use-case of the memory slot. However, when updating a memory slot a secret has to be known to authorize for changing the memory. There is a single protocol for updating all memory slots. Only a single memory slot can be updated by running the protocol at once. The protocol is described in*

*The protocol consists of two parts: the memory update itself as well as a verification message which can be passed back to the issuer of the update to prove the successful update. The protocol is secured against replay attacks by including a counter value stored within* [SHE](#page-6-4)*. Furthermore it provides confidentiality, integrity and authenticity. By transferring messages back to the external party, the successful update of a memory*

*The number of updates for a single memory slot is only limited by the width of the*

The protocol described in the following sections has to be implemented to update non-

The generation of the messages M1, M2, M3, M4, M5 has to be implemented for the

The memory update protocol is segmented into two parts, first the actual memory update to transfer a confidential and authentic key to [SHE](#page-6-4) and a second verification

To update a memory slot, e.g. a key, the external entity, e.g. the backend, must have knowledge of a valid authentication secret, i.e. another key, which is identified by AuthID. See [Table](#page-63-0) [4.5](#page-63-0) for details on which authentication secret must be known to

The backend has to derive two keys K1 and K2 (see Chapter [4.3.2\)](#page-12-2) from KEYAuthID with the constants KEY\_UPDATE\_ENC\_C or KEY\_UPDATE\_MAC\_C respectively. Then three messages M1..M3 are generated. M1 is a concatenation of the UID of the addressed [SHE](#page-6-4) module, the ID of the memory slot to be updated and the AuthID. M2 is the CBC-encrypted concatenation of the new counter value CID', the according flags FID', a pattern to fill the first block with '0' bits and the new key KID'. The initialization vector for the encryption is IV = 0, the key is K1 the message is padded by concatenating a single "1"-bit followed "0"-bits on the LSB side. The flags FID' are

43 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

volatile memory slots or the RAM\_KEY with the command CMD\_LOAD\_KEY.

part to provide evidence of a successful key update to the backend.

<span id="page-42-0"></span>**4.9 Memory update protocol**

*the following subchapters.*

*position can be proven.*

*counter and the physical memory write endurance.*

<span id="page-42-1"></span>**4.9.1 Description of the memory update protocol**

command CMD\_EXPORT\_RAM\_KEY.

update a certain memory slot.

given as

FID' = WRITE\_PROTECTION | BOOT\_PROTECTION | DEBUGGER\_PROTECTION

The last message M3 is a verification message and is calculated as a CMACK2 over

[SHE](#page-6-4) checks the write protection of the memory slot ID and only proceeds if the write

If the key AuthID is empty, the key update must only work if AuthID = ID, otherwise

The debugger protection and secure boot protection (see Chapter [4.4.1.3](#page-16-2) and Chapter [4.4.1.2\)](#page-16-1) have to be checked if ID = IDRAM\_KEY. If one of the protections is active, ERC\_KEY\_NOT\_AVAILABLE is returned. For other IDs and for all AuthIDs the check

In case of memory failures, at least AuthID, CID, FID and UID (if not in wildcard mode) have to be readable to perform an update, otherwise ERC\_MEMORY\_FAILURE

*Note: A key update of non-volatile keys can be performed even if the security bits for failed secure boot measurement or active debugger would prevent access since the*

In the following [SHE](#page-6-4) also derives K2 and verifies the message M3. If the verification is successful, [SHE](#page-6-4) first checks if the supplied [UID](#page-6-13)' matches the wildcard value 0. If the [UID](#page-6-13)' is a wildcard [SHE](#page-6-4) checks if wildcards are allowed for that particular key by checking the stored flag and proceeds to read the AuthID or interrupts the protocol. If the [UID](#page-6-13)' in M1 is no wildcard it is compared to the actual [UID](#page-6-13) of [SHE](#page-6-4) and the protocol

In the next step K1 is derived by [SHE](#page-6-4) to decrypt M2. If the new counter value CID' from M2 is bigger than the internal counter value CID, [SHE](#page-6-4) has to proceed to store the

*Note: A physical write operation should only be issued if the new value is different from*

All intermediate values, e.g. Kx and decrypted values, may not leave [SHE](#page-6-4). The update

See [Figure](#page-44-0) [4.5](#page-44-0) for a flow chart of the protocol. After successful storage of all data a verification message is generated, see next chapter for details. If the protocol is used to load a RAM\_KEY the flags and counter value have to be set to 0 and [SHE](#page-6-4) must

44 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

| KEY\_USAGE | WILDCARD

protection is not set.

is returned.

*the current value*

ignore their value.

the concatenation of M1 and M2.

ERC\_KEY\_EMPTY is returned.

only proceeds if the values match.

transmitted counter value, key and flags.

All three messages must be transferred to [SHE](#page-6-4).

of debugger and secure boot protection is omitted.

*update process is authentic and confidential by itself.*

of a certain memory slot may not affect any other key slot.

<span id="page-44-0"></span>**Figure 4.5: Memory update protocol**

45 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

<span id="page-45-0"></span>**4.9.2 Description of the update verification message generation**

chart of the generation.

followed "0"-bits on the LSB side.

side.

After updating a memory slot SHE has to generate a verification message which can be transferred to the backend to prove the successful update. See [Figure](#page-46-0) [4.6](#page-46-0) for a flow

[SHE](#page-6-4) first derives a key K3 (see Chapter [4.3.3\)](#page-12-3) from the updated memory slot ID and KEY\_UPDATE\_ENC\_C to encrypt the stored counter value CID in [ECB](#page-6-9) mode. The counter value has to be padded with a single "1"-bit followed by "0"-bits on the LSB

Next a message M4 is generated by concatenating the [UID](#page-6-13), the ID of the updated memory slot, the used authentication secret AuthID and the encrypted counter value M4\*. Before encryption, the counter value is padded by concatenating a single "1"-bit

Finally M5 is generated by calculating a [CMAC](#page-6-8) over the message M4 with a key K4

46 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

derived from the updated memory slot ID and KEY\_UPDATE\_MAC\_C.

The messages M4 and M5 are then transferred to the backend.

<span id="page-46-0"></span>**Figure 4.6: Verification message generation during memory update**

47 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

*The facilities of* [SHE](#page-6-4) *can be used to secure the boot process, i.e., to monitor the authenticity of the software on every boot cycle. To achieve this, a task has to be run upon reset of the CPU and before handing control over to the application. The task could be implemented as a small addition to the ROM code of the microcontroller, comparable to the "core root of trust for measurement" (CRTM) as defined by the Trusted Computing*

The secure boot process verifies an area of the memory against internal data of [SHE](#page-6-4) and will lock parts of [SHE](#page-6-4) if the verification fails. The verified part is identical to the first user instructions executed right after initialization of the microcontroller and is called

*Note: The* [SHE](#page-6-4) *Bootloader can be an additional Bootloader, an existing Bootloader or a for example a data section that should be protected. However, a data section would*

The [SHE](#page-6-4) Bootloader is located at the memory position SHE\_BL\_START and has the size SHE\_BL\_SIZE. Both values are not critical for security, hence they are not stored inside of [SHE](#page-6-4). The [SHE](#page-6-4) Bootloader is not part of the internal ROM but of the user

The size of the Bootloader SHE\_BL\_SIZE has to be configurable by the application engineer and should not be fixed by the chip manufacturer. The value SHE\_BL\_START has to be writeable by the application engineer if the microcontroller architecture allows

The actual storage position for these values is controlled by the manufacturer of the microcontroller and may be specific to every microcontroller. However, only the task starting the secure boot process has to deal with the values. The task has always to try to start the secure boot process and evaluate the error code by letting SHE determine

The secure boot process should not interfere with the regular functionality of the CPU,

To activate the secure boot feature a key has to be written into the BOOT\_MAC\_KEY key slot. Upon the next reset of the CPU [SHE](#page-6-4) will personalize itself, see Chapter [4.10.3.](#page-50-0)

*Note: Secure booting does not directly protect the application software but can prevent a malicious application from using certain keys. To protect the software as well, a dependency between the software and the keys has to be generated, e.g., by encrypting*

*Note: Secure booting provides a way to authorize the use of the stored keys by evalu-*

There have to be two ways to perform the secure boot which have to be configurable by the software application engineer in a non-volatile memory area provided by the

48 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

*ating the integrity and authenticity of the booted configuration.*

microcontroller, see Chapter [4.10.1](#page-48-0) and Chapter [4.10.2](#page-49-0) for details.

i.e. if not explicitly activated; the CPU should perform as if [SHE](#page-6-4) is not present.

*need a jump operation to the actual application in its first memory position..*

<span id="page-47-0"></span>**4.10 Secure booting**

"SHE Bootloader" in the following sections

*Group, see [\[9\]](#page-7-10).*

accessible memory.

for different positions to boot from.

if secure boot is configured.

*parts of the software.*

<span id="page-48-0"></span>**4.10.1 Measurement before application start-up**

microcontroller is handed over to the application.

secure boot has to be marked as failed.

start the verification of a [SHE](#page-6-4) Bootloader.

lowing variables are used within the example:

In this case, the complete secure boot process is performed before the control over the

The secure booting must always be finished before the CPU starts the application code. If direct memory access techniques are used to implement secure booting, the CPU must wait the end of the operation before starting the application code. If the DMA transfer is canceled or interrupted by any means, [SHE](#page-6-4) has to get notified and the

The "boot code" means the internal ROM code of the microcontroller, executed right after reset to initialize the CPU and the peripherals before starting the user application.

The internal boot code of the microcontroller has to be extended by a small program to

• Read the Bootloader data from the address SHE\_BL\_START to SHE\_BL\_START

The extension of the boot code must guarantee to start exactly the same code as

Figure [4.7](#page-49-1) should illustrate how the extension of the boot code should work. The fol-

SHE\_BL\_SIZE The length in bytes of the bootloader; stored in internal or

SHE\_BL\_START Address of the first byte of the bootloader. The address

BOOT\_POSITION Address of the first instruction after a regular reset. Can be the same as SHE\_BL\_START.

*Note: The command CMD\_SECURE\_BOOT has been separated into three sub commands called INIT, UPDATE and FINALIZE. The INIT-part is used to start the function and hand over the necessary parameters. This first sub function will also check the conditions to decide if a secure boot process is performed. The second sub command*

49 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

stored in internal or external memory.

external memory of the CPU as an unsigned value of 32 bit

might be fixed for certain CPU architectures or it might be

<span id="page-48-1"></span>**4.10.1.1 Exemplary implementation: extension of the boot code**

The boot code extension has to fulfill several tasks in the following order:

• Start the execution of the [SHE](#page-6-4) Bootloader at SHE\_BL\_STAR

+ SHE\_BL\_SIZE and use CMD\_SECURE\_BOOT to send it to [SHE](#page-6-4)

• Retrieve the size SHE\_BL\_SIZE of the [SHE](#page-6-4) Bootloader

verified before, i.e. it has to start execution at SHE\_BL\_START.

width

*is used to transfer the bulk data from the CPU to* [SHE](#page-6-4) *and the third command is used*

<span id="page-49-1"></span>**Figure 4.7: Pseudo code extending the ROM code of a non-DMA microcontroller**

This option only has to be implemented on microcontrollers supporting direct memory

In this case, the secure boot process is only initialized and started before the control over the microcontroller is handed over to the application, i.e., the direct memory access is parametrized and started. The actual measurement of the code is executed in

All keys protected with the secure boot flag must be deactivated upon reset and will

*Note: Since* [SHE](#page-6-4) *can only process a single operation at a given time,* [SHE](#page-6-4) *will not be accessible for the application until the secure boot process is finished. However, the application can boot without delay and can potentially interrupt the secure boot*

[SHE](#page-6-4) has to stop the secure boot process and treat it as failed if the data transfer oper-

No write operations to the memory area being measured are allowed during secure boot. If the memory is written during secure boot, [SHE](#page-6-4) has to stop the secure boot process and treat it as failed. Deactivating write capabilities during secure boot is an

50 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

only be activated after successful completion of CMD\_SECURE\_BOOT.

*to tell* [SHE](#page-6-4) *that the process is finished.*

<span id="page-49-0"></span>**4.10.2 Measurement during application start-up**

ation is canceled or manipulated by the application.

access techniques.

*process.*

equivalent measure.

parallel to the application start-up.

<span id="page-50-0"></span>**4.10.3 Autonomous bootstrap configuration of the secure boot process**

triggered on the first reset of [SHE](#page-6-4) after writing a key to BOOT\_MAC\_KEY.

*Note: The position and size of the Bootloader must be initialized accordingly.*

(ERC\_KEY\_NOT\_AVAILABLE), the following sanctions have to be imposed:

The commands CMD\_BOOT\_FAILURE and CMD\_BOOT\_OK must be locked.

application, i.e., SREGBOOT\_FINISHED = 1 and SREGBOOT\_OK = 0.

All keys being marked according to Chapter [4.4.1.2](#page-16-1) must be locked.

Note: This boot mode is not mandatory for [SHE](#page-6-4) 1.0 compliance.

<span id="page-50-2"></span>**4.10.5 Optional: Enforcing authenticated software**

reset the boot up will be secured by [SHE](#page-6-4).

<span id="page-50-1"></span>**4.10.4 Sanctions on fail of boot measurement**

slot.

authentic.

ROM code is chosen.

If required an automatic/autonomous learning of the individual [MAC](#page-6-7)required for the secure boot process can be achieved. The mechanism does not require to initialize [SHE](#page-6-4) with a pre-calculated [MAC](#page-6-7) but only with the according key. The bootstrap process is

The bootstrap configuration for the secure boot process is done autonomously by the following mechanism after the first reset after a key is written into the according key

When [SHE](#page-6-4) detects a boot key but no stored [MAC](#page-6-7), the CPU will perform the same task as during a secured boot, i.e. it will read the program flash and pipe it to [SHE](#page-6-4) but [SHE](#page-6-4) does not validate the calculated MAC but stores it to its internal memory. On the next

If [SHE](#page-6-4) detects a failure during the boot process, e.g., if the calculated MAC does not match the stored MAC, the boot process is disturbed or keys are inaccessible due to memory failures (ERC\_MEMORY\_FAILURE) or debugging protected keys

The appropriate bits in the status register are set to flag the failed boot process to the

Note: In this configuration mode the CPU refuses to start any application being not

The secure boot operation is performed before starting the application (cf. Chapter [4.10.1.1\)](#page-48-1) but if the secure boot operation is not successful, it has to be restarted. Compare pseudo code in Figure [4.8](#page-51-0) to code in Figure [4.7](#page-49-1) for an example how the boot mode to enforce authenticated software can be implemented if an implementation in

The configuration of boot modes has to be stored in an one-time-programmable area. If this optional boot mode is configured to be performed, the CPU must prevent any other boot option than configured for the secure boot, e.g., reconfiguring the boot memory

51 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

must not be possible and using boot-strap modes over communication interfaces must

<span id="page-51-0"></span>**Figure 4.8: Pseudo ROM boot code for enforcing an authentic application**

The keys protected with the secure boot flag have to be locked if the boot measurement

*Note: To make this boot option useful, the decision if the boot measurement has to be redone should be protected against certain hardware attacks, e.g., glitching attacks. However, since this boot mode is optional no requirements regarding tamper resistance*

52 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

fails, even though the process should be restarted immediately.

not be possible either.

*are made.*

**Figure 4.9: Flow chart of the secure boot process (without DMA)**

53 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

<span id="page-52-0"></span>**4.10.6 Optional: Flow charts**

**Figure 4.10: Boot flow of SHE enabled microcontrollers**

54 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

<span id="page-54-0"></span>**4.11 Failure analysis of SHE/Resetting SHE**

MASTER\_ECU\_KEY with DEBUG\_KEY\_C [3](#page-54-1)

4. SREGRND\_INIT has to be reset to '0'.

5. The debugging interface may be unlocked

1. [SHE](#page-6-4) generates a random number CHALLENGE

5. A calculates a [MAC](#page-6-7) over [UID](#page-6-13) and CHALLENGE

AUTHORIZATION <sup>=</sup> CMACKDEBUG

<span id="page-54-1"></span><sup>3</sup>See Chapter [4.12](#page-56-0) for the values of the constants

6. A sends AUTHORIZATION to [SHE](#page-6-4)

except for SECRET\_KEY, UID and PRNG\_SEED

ging of software applications.

challenge-response protocol.

4. A also derives KDEBUG

interfaces of [SHE](#page-6-4).

cuted:

*Note: The internal parts of* [SHE](#page-6-4) *may only be accessible to failure analysis systems if they have been explicitly activated by* [SHE](#page-6-4)*. Prior to* analyser *activation the analysis system has to be authenticated via the* MAST ER*\_*ECU*\_*KEY *and the internal memories*

In this chapter the term "failure analysis system" refers to low-level systems integrated by semiconductor manufacturers to analyse breakdowns. It does not include debug-

[SHE](#page-6-4) must be able to control the activation of internal failure analysis facilities. Regular debuggers that are available to developers (e.g. JTAG) may only cover the external

To activate the internal failure analysis facilities, the following steps have to be exe-

1. Check if a write-protection bit is set, only proceed if no key is write-protected

2. A challenge-response protocol is used to unlock the internal failure analysis systems of [SHE](#page-6-4). The secret used in the debugging protocol is a key derived from

3. After successful authentication all internal memories of [SHE](#page-6-4) have to be deleted,

The challenge-response protocol consists of the following steps. Prior to executing CMD\_DEBUG, the random number generator has to be initialized to allow for the

2. [SHE](#page-6-4) derives a key KDEBUG from MASTER\_ECU\_KEY and DEBUG\_KEY\_C

7. [SHE](#page-6-4) verifies AUTHORIZATION. In case of successful verification the internal

55 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

memories have to be deleted before the debugger access is activated.

(CHALLENGE | UID)

3. [SHE](#page-6-4) sends CHALLENGE to the entity A requesting debugger access

*of* [SHE](#page-6-4) *have to be deleted. See function* CMD*\_*DEBUG *in Chapter* [4.7.19.](#page-39-0)

The activation must only last until the next reset, i.e. the debugger has to be reactivated

The activation must also work if the debugging or secure boot protection flag is set for

**Figure 4.11: Activation of internal debugging facilities**

56 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

on every reset.

MASTER\_ECU\_KEY.

<span id="page-56-0"></span>**4.12 Constants used within SHE**

**Constant Value**

The constants are predefined to retain compatibility between different implementations

**Table 4.2: Constant values used within SHE**

57 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

of [SHE](#page-6-4). See Chapter [4.3.3.1](#page-13-0) for details on how the constants are constructed.

KEY\_UPDATE\_ENC\_C 0x01015348 45008000 00000000 000000B0 KEY\_UPDATE\_MAC\_C 0x01025348 45008000 00000000 000000B0 DEBUG\_KEY\_C 0x01035348 45008000 00000000 000000B0 PRNG\_KEY\_C 0x01045348 45008000 00000000 000000B0 PRNG\_SEED\_KEY\_C 0x01055348 45008000 00000000 000000B0 PRNG\_EXTENSION\_C 0x80000000 00000000 00000000 00000100

<span id="page-57-0"></span>**4.13 Examples and Test vectors**

ments and placed here for convenience.

<span id="page-57-1"></span>**4.13.1 AES-128, ECB mode**

<span id="page-57-2"></span>**4.13.2 AES-128, CBC mode**

<span id="page-57-3"></span>**4.13.2.1 encryption**

**Block #1**

**Block #2**

**Block #3**

**Block #4**

To check the correct implementation of [SHE](#page-6-4), the following sub chapters contain examples for every cryptographic function and protocol of [SHE](#page-6-4). The test vectors of the referenced algorithms, i.e. [AES](#page-6-6) and [CMAC](#page-6-8), are taken from the cited specification docu-

PLAINTEXT 00112233445566778899aabbccddeeff KEY 000102030405060708090a0b0c0d0e0f CIPHERTEXT 69c4e0d86a7b0430d8cdb78070b4c55a

KEY 2b7e151628aed2a6abf7158809cf4f3c IV 000102030405060708090a0b0c0d0e0f

PLAINTEXT 6bc1bee22e409f96e93d7e117393172a AES INPUT 6bc0bce12a459991e134741a7f9e1925 AES OUTPUT 7649abac8119b246cee98e9b12e9197d CIPHERTEXT 7649abac8119b246cee98e9b12e9197d

PLAINTEXT ae2d8a571e03ac9c9eb76fac45af8e51 AES INPUT d86421fb9f1a1eda505ee1375746972c AES OUTPUT 5086cb9b507219ee95db113a917678b2 CIPHERTEXT 5086cb9b507219ee95db113a917678b2

PLAINTEXT 30c81c46a35ce411e5fbc1191a0a52ef AES INPUT 604ed7ddf32efdff7020d0238b7c2a5d AES OUTPUT 73bed6b8e3c1743b7116e69e22229516 CIPHERTEXT 73bed6b8e3c1743b7116e69e22229516

PLAINTEXT f69f2445df4f9b17ad2b417be66c3710

5

58 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

4

AES INPUT 8521f2fd3c8eef2cdc3da7e5c44ea206 AES OUTPUT 3ff1caa1681fac09120eca307586e1a7 CIPHERTEXT 3ff1caa1681fac09120eca307586e1a7

KEY 2b7e151628aed2a6abf7158809cf4f3c IV 000102030405060708090a0b0c0d0e0f

CIPHERTEXT 7649abac8119b246cee98e9b12e9197d AES INPUT 7649abac8119b246cee98e9b12e9197d AES OUTPUT 6bc0bce12a459991e134741a7f9e1925 PLAINTEXT 6bc1bee22e409f96e93d7e117393172a

CIPHERTEXT 5086cb9b507219ee95db113a917678b2 AES INPUT 5086cb9b507219ee95db113a917678b2 AES OUTPUT d86421fb9f1a1eda505ee1375746972c PLAINTEXT ae2d8a571e03ac9c9eb76fac45af8e51

CIPHERTEXT 73bed6b8e3c1743b7116e69e22229516 AES INPUT 73bed6b8e3c1743b7116e69e22229516 AES OUTPUT 604ed7ddf32efdff7020d0238b7c2a5d PLAINTEXT 30c81c46a35ce411e5fbc1191a0a52ef

CIPHERTEXT 3ff1caa1681fac09120eca307586e1a7 AES INPUT 3ff1caa1681fac09120eca307586e1a7 AES OUTPUT 8521f2fd3c8eef2cdc3da7e5c44ea206 PLAINTEXT f69f2445df4f9b17ad2b417be66c3710

KEY 2b7e151628aed2a6abf7158809cf4f3c

CIPHK(0128) 7df76b0c1ab899b33e42f047b91b546f

5

59 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

<span id="page-58-0"></span>**4.13.2.2 decryption**

**Block #1**

**Block #2**

**Block #3**

**Block #4**

<span id="page-58-1"></span>**4.13.2.3 CMAC**

**Subkey generation**

4

ae2d8a571e03ac9c9eb76fac45af8e51

ae2d8a571e03ac9c9eb76fac45af8e51

K1 fbeed618357133667c85e08f7236a8de K2 f7ddac306ae266ccf90bc11ee46d513b

MESSAGE 6bc1bee22e409f96e93d7e117393172a OUTPUT 070a16b46b4d4144f79bdd9dd04a287c

MESSAGE 6bc1bee22e409f96e93d7e117393172a

OUTPUT dfa66747de9ae63030ca32611497c827

M 6bc1bee22e409f96e93d7e117393172a

PADDING 80000000000000000000000000000100 OUTPUT c7277a0dc1fb853b5f4d9cbd26be40c6

K 000102030405060708090a0b0c0d0e0f C 010153484500800000000000000000b0 KDerived 118a46447a770d87828a69c222e2d17e

SECRET\_KEY 2b7e151628aed2a6abf7158809cf4f3c PRNG\_SEED 6bc1bee22e409f96e93d7e117393172a

60 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

<span id="page-59-2"></span>**4.13.2.6 Pseudo random generation/Seed generation**

<span id="page-59-0"></span>**4.13.2.4 Miyaguchi-Preneel compression function**

30c81c46a35ce411

**Example 1 (message**

**Example 2 (message**

<span id="page-59-1"></span>**4.13.2.5 Key derivation**

**length 128 bit)**

**length 320 bit)**

<span id="page-60-0"></span>**4.13.2.7 Calculate new seed**

<span id="page-60-2"></span>**4.13.2.9 Extend seed**

<span id="page-60-1"></span>**4.13.2.8 Calculate new random value**

<span id="page-60-3"></span>**4.13.2.10 Memory update protocol**

ID 4 (KEY\_1)

CID' 0000001

FID' 0

AuthID 1 (MASTER\_ECU\_KEY)

PRNG\_SEED\_KEY 8abc8f6e2a8264fd38088be622ca0416 PRNG\_SEED (new) 41f21213bca0434b3eb3bafcb0a19d74

PRNG\_STATE 41f21213bca0434b3eb3bafcb0a19d74 PRNG\_KEY a1be019264992b2b725a4dd4c7767002 PRNG\_STATE (new) 614aae8a7bb8fff31ac3230e6240506b

ENTROPY ae2d8a571e03ac9c9eb76fac45af8e51 PRNG\_SEED (ext) 7c92bea252d03015e4f5c2bca69a6f8a PRNG\_STATE (ext) cf475ceb98f8ba6be1f55f97fdda9634

KEYNEW 0f0e0d0c0b0a09080706050403020100 KEYAuthID 000102030405060708090a0b0c0d0e0f KEY\_UPDATE\_ENC\_C 010153484500800000000000000000b0 KEY\_UPDATE\_MAC\_C 010253484500800000000000000000b0 UID' 000000000000000000000000000001

K1 118a46447a770d87828a69c222e2d17e K2 2ebb2a3da62dbd64b18ba6493e9fbe22

M1 00000000000000000000000000000141 M2 2b111e2d93f486566bcbba1d7f7a9797

M3 b9d745e5ace7d41860bc63c2b9f5bb46

5

61 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

c94643b050fc5d4d7de14cff682203c3

4

b472e8d8727d70d57295e74849a27917

K3 ed2de7864a47f6bac319a9dc496a788f K4 ec9386fefaa1c598246144343de5f26a

M4 00000000000000000000000000000141

M5 820d8d95dc11b4668878160cb2a4e23e

MASTER\_ECU\_KEY 000102030405060708090a0b0c0d0e0f UID' 000000000000000000000000000001 DEBUG\_KEY\_C 010353484500800000000000000000b0

CHALLENGE 40abdeab16de77b9599964b3d2dd7261 KDEBUG 1b5f959633c8c39ec42e965132bcec9b AUTHORIZATION 953cb601d8ffa1954795fab3cad72c53

62 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

<span id="page-61-0"></span>**4.13.2.11 Failure analysis of SHE/Resetting SHE**

<span id="page-62-1"></span><span id="page-62-0"></span>**4.14 Overview Tables**

Write-protection

SECRET\_KEY X [\(](#page-62-3)

CMD\_ENC\_ECB

BOOT\_MAC\_KEY X

BOOT\_MAC o

X X X X X X

([DEP](#page-63-1))

([DEP](#page-63-1))

([DEP](#page-63-1))

([DEP](#page-63-1))

([DEP](#page-63-1))

([DEP](#page-63-1))

MAS-

KEY\_<n>

TER\_ECU\_KEY

CMD\_ENC\_CBC

CMD\_DEC\_ECB

CMD\_DEC\_CBC

 CMD\_GENERATE\_MAC

The following legend applies to the cells in Table [4.3:](#page-62-1)

Secure

[INH](#page-62-3))

<span id="page-62-3"></span><span id="page-62-2"></span>**INH** SECRET\_KEY inherits its protection flags from MASTER\_ECU\_KEY

CMD\_VERIFY\_MAC

CMD\_LOAD\_KEY

X/o

X/o

X/o

5

63 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

 CMD\_LOAD\_PLAIN\_KEY

 boot failure

Debugger

MASTER\_ECU\_KEY X X X X X 160 BOOT\_MAC\_KEY X X X X 159 BOOT\_MAC X X X X 159 KEY\_<n> X X X X X X 161 PRNG\_SEED 128 RAM\_KEY X 129 PRNG\_KEY 128 PRNG\_STATE 128

> X [\(](#page-62-3) [INH](#page-62-3))

**Table 4.3: Information to be stored with keys**

UID 120

CMD\_EXPORT\_RAM\_KEY

CMD\_INIT\_RNG

CMD\_EXTEND\_SEED

CMD\_BOOT\_FAILURE

CMD\_BOOT\_OK

CMD\_GET\_STATUS

X o

CMD\_GET\_ID

X

CMD\_CANCEL

CMD\_DEBUG

X/o

o

o

CMD\_RND CMD\_SECURE\_BOOT

X/o

Wildcard

Key usage

Plain key

 UID

activation

AUTOSAR FO R23-11

Counter

Overall

128

 data [Bit]

4

CMD\_ENC\_ECB

PRNG\_SEED

**the function)**

**Slot to update**

PRNG\_SEED

PRNG\_KEY PRNG\_STATE SECRET\_KEY

UID

MASTER\_ECU\_KEY X

BOOT\_MAC\_KEY X X BOOT\_MAC X X

KEY\_<n> X X

CMD\_ENC\_CBC

CMD\_DEC\_ECB

PRNG\_STATE o

SECRET\_KEY X X X

The following legend applies to the cells in Table [4.4:](#page-62-2)

<span id="page-63-1"></span><span id="page-63-0"></span>**DEP** Depending on the key usage flag, see Chapter [4.4.1.5](#page-17-1)

MASTER\_ECU\_KEY

BOOT\_MAC\_KEY

BOOT\_MAC

RAM\_KEY X X X

**Table 4.5: Memory update policy**

64 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

KEY\_<n>

PRNG\_SEED

CMD\_DEC\_CBC

CMD\_GENERATE\_MAC

CMD\_VERIFY\_MAC

CMD\_LOAD\_KEY

RAM\_KEY X X X X X X o o X o PRNG\_KEY o X X

**Table 4.4: Memory usage by functions (X: used by the function, o: can be modified by**

UID X X

CMD\_LOAD\_PLAIN\_KEY

CMD\_EXPORT\_RAM\_KEY

CMD\_INIT\_RNG

X/o

CMD\_EXTEND\_SEED

X/o

X/o

non-volatile volatile ROM

RAM\_KEY

PRNG\_KEY

PRNG\_STATE

SECRET\_KEY

UID

(plaintext)

CMD\_RND

CMD\_SECURE\_BOOT

CMD\_BOOT\_FAILURE

CMD\_BOOT\_OK

o o

CMD\_GET\_STATUS

CMD\_GET\_ID

CMD\_CANCEL

CMD\_DEBUG

o

ERC\_NO\_ERROR

ERC\_SEQUENCE\_ERROR

ERC\_KEY\_NOT\_AVAILABLE

ERC\_KEY\_INVALID

CMD\_ENC\_ECB X X X X X X X (X) CMD\_ENC\_CBC X X X X X X X (X) CMD\_DEC\_ECB X X X X X X X (X) CMD\_DEC\_CBC X X X X X X X (X) CMD\_GENERATE\_MAC X X X X X X X (X) CMD\_VERIFY\_MAC X X X X X X X (X) CMD\_LOAD\_KEY X X X X X X X X X (X) CMD\_LOAD\_PLAIN\_KEY X X X (X) CMD\_EXPORT\_RAM\_KEY X X X X (X) CMD\_INIT\_RNG X X X X (X) CMD\_EXTEND\_SEED X X X X X (X) CMD\_RND X X X X X (X) CMD\_SECURE\_BOOT X X X X X (X) CMD\_BOOT\_FAILURE X X X X (X) CMD\_BOOT\_OK X X X X (X) CMD\_GET\_STATUS X (X) CMD\_GET\_ID X X X X X (X) CMD\_CANCEL X (X) CMD\_DEBUG X X X X X X X (X) **Table 4.6: Error codes returned by the single functions**

65 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

ERC\_KEY\_EMPTY

ERC\_NO\_SECURE\_BOOT

ERC\_KEY\_WRITE\_PROTECTED

ERC\_KEY\_UPDATE\_ERROR

ERC\_RNG\_SEED

ERC\_NO\_DEBUUGGING

ERC\_BUSY

ERC\_MEMORY\_FAILURE

ERC\_GENERAL\_ERROR

Key usage

Write-protection

CMD\_LOAD\_KEY X X [\(](#page-65-0)

CMD\_LOAD\_PLAIN\_KEY

CMD\_BOOT\_FAILURE

CMD\_DEBUG X

The following legend applies to the cells in Table [4.7:](#page-65-2)

<span id="page-65-1"></span>**AUTH** Empty state is checked for AuthID, see Chapter [4.9.1](#page-42-1)

<span id="page-65-0"></span>**RAM** Only if ID = IDRAM\_KEY, see Chapter [4.9.1](#page-42-1)

CMD\_INIT\_RNG CMD\_EXTEND\_SEED

CMD\_BOOT\_OK CMD\_GET\_STATUS

CMD\_CANCEL

CMD\_RND

Secure

<span id="page-65-2"></span>CMD\_ENC\_ECB X X X X CMD\_ENC\_CBC X X X X CMD\_DEC\_ECB X X X X CMD\_DEC\_CBC X X X X CMD\_GENERATE\_MAC X X X X CMD\_VERIFY\_MAC X X X X

[RAM](#page-65-0))

CMD\_SECURE\_BOOT X X

CMD\_GET\_ID X

**Table 4.7: Functions affected by security bits**

66 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

CMD\_EXPORT\_RAM\_KEY X X X

 boot

Debugger

X [\(](#page-65-0) [RAM](#page-65-0)) Wildcard

 UID

activation

failure

AUTOSAR FO R23-11

Plain

X X [\(](#page-65-1)

Empty

[AUTH](#page-65-1))

 state

 key

67 of 67 Document ID 948: AUTOSAR\_FO\_TR\_SecureHardwareExtensions

<span id="page-66-0"></span>**A Appendix**