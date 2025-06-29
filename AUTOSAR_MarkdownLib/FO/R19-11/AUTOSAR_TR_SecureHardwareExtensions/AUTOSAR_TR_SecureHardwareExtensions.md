**Document Title** Specification of Secure Hardware Extensions

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

**Part of Standard Release** R19-11

2019-11-28 R19-11

1 of 65

**Document Identification No** 948

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 65

writing from the publisher.

[1 Introduction](#page-5-0) 6

[2 Definition of terms and acronyms](#page-6-0) 7

[3 Related Documentation](#page-7-0) 8

[4 Functional specification](#page-8-0) 9

[2.1 Acronyms and abbreviations](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2 Definition of terms](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . 8

[4.1 Introduction](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.1.1 Conventions](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Basic Requirements](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.3 Algorithms](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.3.1 Encryption/decryption](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . 13 [4.3.2 MAC generation/verification](#page-12-2) . . . . . . . . . . . . . . . . . . . 13 [4.3.3 Compression function](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . 13 [4.3.3.1 Key derivations](#page-13-0) . . . . . . . . . . . . . . . . . . . . . 14

[4.4 Data storage](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.4.1 Security flags for memory slots](#page-15-0) . . . . . . . . . . . . . . . . . 16 [4.4.1.1 Write-protection of memory slots](#page-15-1) . . . . . . . . . . . 16 [4.4.1.2 Disabling keys on boot failure](#page-16-0) . . . . . . . . . . . . . 17 [4.4.1.3 Disabling keys on debugger activation](#page-16-1) . . . . . . . . 17 [4.4.1.4 Disable wildcard usage for key updates](#page-16-2) . . . . . . . 17 [4.4.1.5 Key usage determination](#page-17-0) . . . . . . . . . . . . . . . . 18 [4.4.1.6 Plain key flag](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . 18 [4.4.2 Non-volatile memory slots](#page-17-2) . . . . . . . . . . . . . . . . . . . . 18 [4.4.2.1 MASTER\\_ECU\\_KEY](#page-17-3) . . . . . . . . . . . . . . . . . . 18 [4.4.2.2 BOOT\\_MAC\\_KEY](#page-17-4) . . . . . . . . . . . . . . . . . . . 18 [4.4.2.3 BOOT\\_MAC](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . 19 [4.4.2.4 KEY\\_<n>](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . 19 [4.4.2.5 PRNG\\_SEED](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . 20 [4.4.3 Volatile memory slots](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . 20 [4.4.3.1 RAM\\_KEY](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . 20 [4.4.3.2 PRNG\\_KEY](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . 20 [4.4.3.3 PRNG\\_STATE](#page-20-0) . . . . . . . . . . . . . . . . . . . . . 21 [4.4.4 Read-Only memory slots](#page-20-1) . . . . . . . . . . . . . . . . . . . . 21 [4.4.4.1 SECRET\\_KEY](#page-20-2) . . . . . . . . . . . . . . . . . . . . . 21 [4.4.4.2 Unique identification item UID](#page-20-3) . . . . . . . . . . . . . 21 [4.4.5 Identification of memory slots](#page-21-0) . . . . . . . . . . . . . . . . . . 22 [4.5 Random number generation](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . 23 [4.5.1 Seed generation](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [4.5.1.1 Seed generation through a pseudo random number](#page-22-2)

[generator \(PRNG\)](#page-22-2) . . . . . . . . . . . . . . . . . . . 23

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

— AUTOSAR CONFIDENTIAL —

**Table of Contents**

3 of 65

[erator \(TRNG\)](#page-23-0) . . . . . . . . . . . . . . . . . . . . . 24

[4.5.1.2 Seed generation trough a true random number gen-](#page-23-0)

[4.5.2 Random generation](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . 24 [4.5.3 Extending the seed](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . 25 [4.6 Status Register](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [4.7 User-accessible Functions](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [4.7.1 Encryption: CMD\\_ENC\\_ECB](#page-26-1) . . . . . . . . . . . . . . . . . . 27 [4.7.2 Encryption: CMD\\_ENC\\_CBC](#page-27-0) . . . . . . . . . . . . . . . . . . 28 [4.7.3 Decryption: CMD\\_DEC\\_ECB](#page-27-1) . . . . . . . . . . . . . . . . . . 28 [4.7.4 Decryption: CMD\\_DEC\\_CBC](#page-27-2) . . . . . . . . . . . . . . . . . . 28 [4.7.5 MAC generation: CMD\\_GENERATE\\_MAC](#page-28-0) . . . . . . . . . . 29 [4.7.6 MAC verification: CMD\\_VERIFY\\_MAC](#page-29-0) . . . . . . . . . . . . 30 [4.7.7 Secure key update: CMD\\_LOAD\\_KEY](#page-30-0) . . . . . . . . . . . . 31 [4.7.8 Plain key update: CMD\\_LOAD\\_PLAIN\\_KEY](#page-30-1) . . . . . . . . . 31 [4.7.9 Export key: CMD\\_EXPORT\\_RAM\\_KEY](#page-31-0) . . . . . . . . . . . . 32 [4.7.10 Initialize random number generator: CMD\\_INIT\\_RNG](#page-32-0) . . . . 33 [4.7.11 Extend the PRNG seed: CMD\\_EXTEND\\_SEED](#page-32-1) . . . . . . . 33 [4.7.12 Generate random number: CMD\\_RND](#page-33-0) . . . . . . . . . . . . 34

[4.7.13 Bootloader verification \(secure booting\):](#page-33-1)

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

4 of 65

[4.7.14 Impose sanctions during invalid boot: CMD\\_BOOT\\_FAILURE](#page-34-0) 35 [4.7.15 Finish boot verification: CMD\\_BOOT\\_OK](#page-34-1) . . . . . . . . . . . 35 [4.7.16 Read status of SHE: CMD\\_GET\\_STATUS](#page-35-0) . . . . . . . . . . . 36 [4.7.17 Get identity: CMD\\_GET\\_ID](#page-35-1) . . . . . . . . . . . . . . . . . . . 36 [4.7.18 Cancel function: CMD\\_CANCEL](#page-36-0) . . . . . . . . . . . . . . . . 37 [4.7.19 Debugger activation: CMD\\_DEBUG](#page-37-0) . . . . . . . . . . . . . . 38 [4.8 Error Codes](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [4.8.1 ERC\\_NO\\_ERROR](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . 39 [4.8.2 ERC\\_SEQUENCE\\_ERROR](#page-38-2) . . . . . . . . . . . . . . . . . . 39 [4.8.3 ERC\\_KEY\\_NOT\\_AVAILABLE](#page-38-3) . . . . . . . . . . . . . . . . . 39 [4.8.4 ERC\\_KEY\\_INVALID](#page-38-4) . . . . . . . . . . . . . . . . . . . . . . . 39 [4.8.5 ERC\\_KEY\\_EMPTY](#page-38-5) . . . . . . . . . . . . . . . . . . . . . . . 39 [4.8.6 ERC\\_NO\\_SECURE\\_BOOT](#page-38-6) . . . . . . . . . . . . . . . . . . . 39 [4.8.7 ERC\\_KEY\\_WRITE\\_PROTECTED](#page-39-0) . . . . . . . . . . . . . . . 40 [4.8.8 ERC\\_KEY\\_UPDATE\\_ERROR](#page-39-1) . . . . . . . . . . . . . . . . . 40 [4.8.9 ERC\\_RNG\\_SEED](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . . 40 [4.8.10 ERC\\_NO\\_DEBUGGING](#page-39-3) . . . . . . . . . . . . . . . . . . . . 40 [4.8.11 ERC\\_BUSY](#page-39-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [4.8.12 ERC\\_MEMORY\\_FAILURE](#page-39-5) . . . . . . . . . . . . . . . . . . . 40 [4.8.13 ERC\\_GENERAL\\_ERROR](#page-39-6) . . . . . . . . . . . . . . . . . . . 40 [4.9 Memory update protocol](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [4.9.1 Description of the memory update protocol](#page-40-1) . . . . . . . . . . 41 [4.9.2 Description of the update verification message generation](#page-43-0) . 44 [4.10 Secure booting](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [4.10.1 Measurement before application start-up](#page-45-0) . . . . . . . . . . . 46 [4.10.1.1 Exemplary implementation: extension of the boot code](#page-45-1) 46

[CMD\\_SECURE\\_BOOT](#page-33-1) . . . . . . . . . . . . . . . . . . . . . 34

[4.10.2 Measurement during application start-up](#page-46-0) . . . . . . . . . . . 47

[4.10.4 Sanctions on fail of boot measurement](#page-47-1) . . . . . . . . . . . . 48 [4.10.5 Optional: Enforcing authenticated software](#page-47-2) . . . . . . . . . . 48 [4.10.6 Optional: Flow charts](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . 50 [4.11 Failure analysis of SHE/Resetting SHE](#page-51-0) . . . . . . . . . . . . . . . . . . 52 [4.12 Constants used within SHE](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . 54 [4.13 Examples and Test vectors](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . 55 [4.13.1 AES-128, ECB mode](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . 55 [4.13.2 AES-128, CBC mode](#page-54-2) . . . . . . . . . . . . . . . . . . . . . . 55 [4.13.2.1 encryption](#page-54-3) . . . . . . . . . . . . . . . . . . . . . . . 55 [4.13.2.2 decryption](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . 56 [4.13.2.3 CMAC](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [4.13.2.4 Miyaguchi-Preneel compression function](#page-56-1) . . . . . . 57 [4.13.2.5 Key derivation](#page-57-0) . . . . . . . . . . . . . . . . . . . . . 58 [4.13.2.6 Pseudo random generation/Seed generation](#page-57-1) . . . . 58 [4.13.2.7 Calculate new seed](#page-57-2) . . . . . . . . . . . . . . . . . . 58 [4.13.2.8 Calculate new random value](#page-57-3) . . . . . . . . . . . . . 58 [4.13.2.9 Extend seed](#page-57-4) . . . . . . . . . . . . . . . . . . . . . . . 58 [4.13.2.10 Memory update protocol](#page-58-0) . . . . . . . . . . . . . . . . 59 [4.13.2.11 Failure analysis of SHE/Resetting SHE](#page-58-1) . . . . . . . 59

[cess](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48

[4.10.3 Autonomous bootstrap configuration of the secure boot pro-](#page-47-0)

[4.14 Overview Tables](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60

[A Appendix](#page-64-0) 65

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

5 of 65

This technical report represents a republication under AUTOSAR development partnership of [HIS](#page-6-3) [SHE](#page-6-4) *- Functional Specification v1.1, rev 439* specification. Errata and amendments to this specification are published in AU-

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

TOSAR\_TR\_ListOfKnownIssuesSecureHardwareExtensions.pdf document.

<span id="page-5-0"></span>**1 Introduction**

6 of 65

<span id="page-6-0"></span>**2 Definition of terms and acronyms**

<span id="page-6-6"></span><span id="page-6-5"></span><span id="page-6-4"></span><span id="page-6-3"></span>HIS Hersteller Initiative Software SHE Security Hardware Extension AES Advanced Encryption Standard TPM Trusted Platform Module CBC Cipher Block Chaining ECB Electronic Code Book

<span id="page-6-12"></span><span id="page-6-9"></span><span id="page-6-7"></span>MAC Message Authentication Code

<span id="page-6-11"></span><span id="page-6-10"></span>TRNG True Random Number Generator PRNG Pseudo Random Number Generator

<span id="page-6-13"></span>IV Initialization Vector UID Unique IDentification item

**Terms: Description:**

<span id="page-6-2"></span>**2.2 Definition of terms**

Term

7 of 65

<span id="page-6-8"></span>CMAC Cipher-based Message Authentication Code

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

<span id="page-6-1"></span>**2.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

<span id="page-7-0"></span>**3 Related Documentation**

Operation: Methods and Techniques

<span id="page-7-5"></span>[4] NIST: Updated CMAC Examples

<span id="page-7-6"></span>[5] Handbook of Applied Cryptography

Pseudorandom Functions

<span id="page-7-10"></span>[9] Trusted Computing Group

8 of 65

<http://www.cacr.math.uwaterloo.ca/hac/>

<https://www.trustedcomputinggroup.org/>

Operation: The CMAC Mode for Authentication

(physical)random number generators, Version 3.1

<http://www.bsi.bund.de/zertifiz/zert/interpr/trngk31e.pdf>

<http://www.bsi.bund.de/zertifiz/zert/interpr/ais20e.pdf>

<span id="page-7-9"></span>[8] BSI: Application Notes and Interpretation of the Scheme (AIS)

**References**

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-7-2"></span>[1] NIST: Announcing the Advanced Encryption Standard (AES) <http://csrc.nist.gov/publications/fips/fips197/fips-197.pdf>

<http://csrc.nist.gov/publications/nistpubs/800-38a/sp800-38a.pdf>

[http://csrc.nist.gov/publications/nistpubs/800-38B/SP\\_800-38B.pdf](http://csrc.nist.gov/publications/nistpubs/800-38B/SP_800-38B.pdf)

<span id="page-7-3"></span>[2] NIST Special Publication 800-38A: Recommendation for Block Cipher Modes of

<span id="page-7-4"></span>[3] NIST Special Publication 800-38B: Recommendation for Block Cipher Modes of

[http://csrc.nist.gov/publications/nistpubs/800-38B/Updated\\_CMAC\\_Examples.pdf](http://csrc.nist.gov/publications/nistpubs/800-38B/Updated_CMAC_Examples.pdf)

<span id="page-7-7"></span>[6] NIST Special Publication 800-108: Recommendation for Key Derivation Using

<span id="page-7-8"></span>[7] BSI: A proposal for: Functionality classes and evaluation methodology for true

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

[http://csrc.nist.gov/publications/drafts/800-108/Draft\\_SP-800-108\\_April-2008.pdf](http://csrc.nist.gov/publications/drafts/800-108/Draft_SP-800-108_April-2008.pdf)

<span id="page-8-0"></span>**4 Functional specification**

The main goals for the design at hand are

confidentiality of the keys

9 of 65

• Allow for distributed key ownerships

• Keep the flexibility high and the costs low

e.g. a finite state machine or a small, dedicated CPU core.

The Secure Hardware Extension ([SHE](#page-6-4)) is an on-chip extension to any given microcontroller. It is intended to move the control over cryptographic keys from the software domain into the hardware domain and therefore protect those keys from software attacks. However, it is not meant to replace highly secure solutions like [TPM](#page-6-5) chips or

• Let the security only depend on the strength of the underlying algorithm and the

Basically [SHE](#page-6-4) consists of three building blocks, a storage area to keep the cryptographic keys and additional corresponding information, a implementation of a block cipher ([AES](#page-6-6)) and a control logic connecting the parts to the CPU of the microcontroller, see [Figure](#page-9-1) [4.1](#page-9-1) for a simplified block diagram. [SHE](#page-6-4) can be implemented in several ways,

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

smart cards, i.e. no tamper resistance is required by the specification.

• Protect cryptographic keys from software attacks

• Provide an authentic software environment

<span id="page-8-1"></span>**4.1 Introduction**

<span id="page-9-1"></span>**Figure 4.1: Simplified logical structure of SHE**

This document is intended to provide a detailed description of the technical realization of SHE which will be complemented by a reference implementation. This document does not contain the motivation for every single requirement and neither does it contain

Beware that [SHE](#page-6-4) will not solve all security flaws by simply adding it to a microcontroller.

In the following chapters several paragraphs are printed italic. These paragraphs are not meant as a hard requirement but to provide additional explanation of the underlying

Throughout the whole document the term "CPU" denotes the actual microprocessor while "microcontroller" is used to describe the hardware complete chip, i.e. a CPU and all included peripherals. The term "control logic" refers to the system (e.g. a finite state machine or a small microprocessor) controlling the algorithms and memories inside of

OUTPUT = OPERATIONMODE,KEY[,IV] (INPUT [, INPUT2, ...])

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

— AUTOSAR CONFIDENTIAL —

concepts how to use [SHE](#page-6-4) in certain applications.

Cryptographic operations are written as

<span id="page-9-0"></span>**4.1.1 Conventions**

mechanisms.

[SHE](#page-6-4).

10 of 65

It has to be supported by the application software and processes.

Additionally the following symbols are used to describe the operations:

shall mean a string of bits with the value '0' and length of 128.

Whenever interfaces to the CPU are described the internal memory slots of SHE, which are not exposed to the CPU, are identified by their address. An actual key is generally written as KEYKEY\_NAME while the identifier of the key is written as IDKEY\_NAME.

All values are given in the form MSB...LSB, i.e. the most significant bit/byte is on the

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

⊕ bitwise exclusive or

Bit sequences given in the form

"0...0"128

left.

11 of 65

| concatenation of two values

[SHE](#page-6-4) has to be realized as an on-chip peripheral of the microcontroller. [SHE](#page-6-4) must not have any other connections except those explicitly specified within this document. If additional resources have to be included to assure proper function during the fabrication of the chip, all ports have to be physically and permanently deactivated if accessible

[SHE](#page-6-4) can be connected to the CPU in several ways, e.g. through a dedicated interface or an internal peripheral bus. The interconnection must be implemented in a way that no other peripheral or an external entity can modify the data transferred between the

[SHE](#page-6-4) does not need to be fabricated in a special process to increase security nor need any actions to be taken to strengthen the system against physical attacks, e.g. etching

*Note: No sophisticated secure hardware mechanisms are required to meet the specification of SHE. However, a manufacturer may of course strengthen the design to*

[SHE](#page-6-4) needs to be notified by a status signal whenever internal or external debuggers for debugging software and hardware are attached and active. Examples for debuggers

This document does only describe the technical parts of [SHE](#page-6-4). Processes and environ-

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

mental conditions, e.g. for inserting keys, are not subject of this specification.

the chip casing open, differential power analysis, glitching attacks.

*provide a higher security level for higher security requirements*.

<span id="page-11-0"></span>**4.2 Basic Requirements**

on external pins.

CPU and [SHE](#page-6-4).

are JTAG, BDM etc.

12 of 65

All cryptographic operations of [SHE](#page-6-4) are processed by an [AES](#page-6-6)-128 [\[1\]](#page-7-2). The latency of the [AES](#page-6-6) must remain <2us per encryption/decryption of a single block, including the

Additionally, the performance of the [AES](#page-6-6) must be high enough to allow for a secure boot (see Chapter [4.10](#page-44-0) for details) of 5% of the flash memory, but 32kByte at minimum

In case the flash memory is slower than requested, the flash memory must be the

For encryption and decryption of data, [SHE](#page-6-4) has to support the electronic cipher book mode (ECB) for processing single blocks of data and the cipher block chaining mode

The latency for both modes may not exceed the value given in the beginning of [section](#page-12-0)

[SHE](#page-6-4) can only process multiples of the block length of the [AES](#page-6-6), i.e. all necessary

The input, output and key input as well as any intermediate results may not be directly accessible by the CPU but access must be granted depending on the policies by the

The [MAC](#page-6-7) generation and verification has to be implemented as a [CMAC](#page-6-8) using the [AES](#page-6-6)-

The Miyaguchi-Preneel construction (see [\[5\]](#page-7-6) Algorithm 9.43) with the [AES](#page-6-6) as block cipher is used as compression function within [SHE](#page-6-4). Messages have to be preprocessed before feeding them to the compression algorithm, i.e. they have to be padded and

Padding is done by appending one '1' bit to the message M of bit-length l, followed by k '0' bits, where k is the smallest, non-negative solution to the equation l + 1 + k ≡ 88 mod 128. Finally append a 40 bit block that is equal to the number l expressed

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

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

13 of 65

using an unsigned binary representation.

128 as specified by [\[3\]](#page-7-4). See [\[4\]](#page-7-5) for updated examples.

key schedule.

[4.3](#page-12-0)

Before feeding the padded message to the compression function, it has to be parsed into n 128 bit chunks x1, x2, ..., xn. The value OUT0 is called initialization

AES-MP(xi): OUTi = ENCECB,OUTi-1(xi) <sup>⊕</sup> xi <sup>⊕</sup> OUTi-1; i>0; OUT0= 0;

**Figure 4.2: Miyaguchi-Preneel one-way compression function**

Keys are derived using the Miyaguchi-Preneel compression algorithm based on [\[6\]](#page-7-7). Derived keys are calculated by compressing the correctly preprocessed concatenation of a secret K and

Note that the constants C given in [section](#page-53-0) [4.12](#page-53-0) have already been padded according to [sub-](#page-12-3)

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

vector (IV).

<span id="page-13-0"></span>**4.3.3.1 Key derivations**

C' = 0x01 | counter | "SHE" | 0x00

KDF(K, C): AES-MP(K | C)

a constant C' with

[section](#page-12-3) [4.3.3.](#page-12-3)

14 of 65

<sup>28</sup> states.. The segments must be writable/erasable

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

[SHE](#page-6-4) needs memory to store keys and [MAC](#page-6-7)s. A non-volatile memory is required to store information that needs to be available after power cycles and resets of the microcontroller. A volatile memory is required to store temporary information. The volatile memory may loose its contents

The memory of [SHE](#page-6-4) should only be accessible by the SHE control logic. The CPU or any other peripherals, including debugging and testing facilities being available without opening the chip

If data from and to the non-volatile memory of [SHE](#page-6-4) has to be transferred over a bus shared with other peripherals and it could not be guaranteed that these data will not be read or modified by any other instance, the following precautions have to be taken transparently to all functionality

• An additional, individual key has to be stored inside of [SHE](#page-6-4). The key has to meet the

• All data has to be encrypted with the [AES](#page-6-6) in [ECB](#page-6-9) mode using the key described above

• Write access to the memory must only be possible by [SHE](#page-6-4), write access to the connection between [SHE](#page-6-4) and its memory must be prevented for other peripherals during read/write

The memory must be readable and writeable independently by [SHE](#page-6-4) while the CPU operates on other public/non-public memory blocks of the microcontroller, i.e., time sharing of memory

The persistent memory of [SHE](#page-6-4) is separated into logical blocks called memory slots. Each has a width of 128 bits plus up to five security bits (see Chapter [4.4.1.1](#page-15-1) to Chapter [4.4.1.5](#page-17-0)

separately, i.e. when changing a memory slot the other memory slots may not be affected. See [Table](#page-59-1) [4.3](#page-59-1) in Chapter [4.14](#page-59-0) for an overview of which information has to be stored with every key.

*Note: The slot is separated into the actual key, the protection bits and a counter being used to*

Precautions have to be taken to keep the current value of a non-volatile memory slot if a write operation fails due to interruption, e.g. power loss. A write operation must be treated as an atomic operation, in any case the memory must contain either the old value or the new value

The initial value of all non-volatile memory slots has to be given in the data sheet and it is

*Note: The functions of* [SHE](#page-6-4) *rely on a detection of empty memory cells. If the underlying technology does not distinguish between erased cells and cells written with the same logical value, the implementation has to introduce another status bit for every memory slot to allow for the*

— AUTOSAR CONFIDENTIAL —

interfaces is allowed but blocking the CPU for a complete [SHE](#page-6-4) operation is not allowed.

The information does not necessarily have to be physically stored in this order.

*detection. The additional status bit has to be handled transparently to the user.*

*protect the memory slot against replay attacks during update.*

The write operation may not be interrupted either.

referred to as "empty" in the following.

same requirements as SECRET\_KEY described in Chapter [4.4.4.1](#page-20-2)

before being put on the bus or decrypted respectively upon reading

<span id="page-14-0"></span>**4.4 Data storage**

on reset or power cycles.

access by [SHE](#page-6-4)

but no corrupted areas.

15 of 65

and a saturating, unsigned counter with 2

of [SHE](#page-6-4):

package, should not be able to access the memory.

*Note: The initial value of the memory slots has to be used in conjunction with the memory*

At least 100 successful write-cycles to the non-volatile memory must be guaranteed per mem-

Table4.4 gives a matrix to show which memory slot is used by which function while [Table](#page-61-0) [4.5](#page-61-0) shows which keys can serve as a secret to update another key. [Figure](#page-15-2) [4.3](#page-15-2) gives an overview

<span id="page-15-2"></span>**Figure 4.3: Detailed logical structure of SHE**

When flags are transmitted in protocols the value "0" shall mean the flag is not set and "1" shall mean the flag is set. See [Table](#page-59-1) [4.3](#page-59-1) for details which key is protected by which security bits.

Non-volatile keys, see Chapter [4.4.2,](#page-17-2) can be write-protected, i.e. it is not possible to change

The write-protection is stored in a non-volatile memory only accessible by [SHE](#page-6-4) and evaluated

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

The value of the counter for every non-volatile memory slot has to be 0 after production.

*update protocol described in Chapter [4.9](#page-40-0) to initialize* [SHE](#page-6-4)*.*

of all keys implemented in [SHE](#page-6-4).

<span id="page-15-0"></span>**4.4.1 Security flags for memory slots**

<span id="page-15-1"></span>**4.4.1.1 Write-protection of memory slots**

The write-protection must be irreversible.

16 of 65

the key anymore, even if the corresponding secret is known.

by the state machine controlling [SHE](#page-6-4) upon write access.

ory slot by the implementation, more write cycles must be possible.

Whenever the flag is transmitted in a protocol and it is not applicable to that particular key, it

Non-volatile keys, see Chapter [4.4.2,](#page-17-2) can be disabled separately when the secure boot mechanism (see Chapter [4.10\)](#page-44-0) detects a manipulation of the software or the secure boot process is bypassed by other boot mechanisms, e.g., by boot strapping over external interfaces. The

Disabling a key shall mean that [SHE](#page-6-4) refuses to use the memory slot in any operation except

The status of this protection is stored in a non-volatile memory area only accessible by [SHE](#page-6-4)

Whenever the flag is transmitted in a protocol and it is not applicable to that particular key, it

Non-volatile keys, see Chapter [4.4.2,](#page-17-2) can be disabled separately when a debugger is attached (e.g., JTAG, BDM) or any other mechanism is activated to boot without measuring the boot process by [SHE](#page-6-4) while secure booting is activated, e.g. bootstrap over external interfaces. The

Disabling a key shall mean that [SHE](#page-6-4) refuses to use the memory slot in any operation except

The status of the debugging protection is stored in a non-volatile memory area only accessible

Whenever the flag is transmitted in a protocol and it is not applicable to that particular key, it

The flag determines if a key may be updated without supplying a valid UID, i.e. by supplying a special wildcard. For details on updating keys see Chapter [4.9](#page-40-0) for details on the UID see

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

by [SHE](#page-6-4) and evaluated by the state machine controlling [SHE](#page-6-4) upon read and write access.

and evaluated by the state machine controlling [SHE](#page-6-4) upon read and write access.

has to be transmitted as "0" and ignored by [SHE](#page-6-4).

has to be transmitted as "0" and ignored by [SHE](#page-6-4).

The flag must not be set for any key after production.

<span id="page-16-1"></span>**4.4.1.3 Disabling keys on debugger activation**

memory slots may only be reactivated after a reset.

has to be transmitted as "0" and ignored by [SHE](#page-6-4).

The flag must not be set for any key after production.

<span id="page-16-2"></span>**4.4.1.4 Disable wildcard usage for key updates**

The flag must not be set for any key after production.

If the flag is set, wildcards are not allowed.

<span id="page-16-0"></span>**4.4.1.2 Disabling keys on boot failure**

those explicitly stated.

those explicitly stated.

Chapter [4.4.4.2.](#page-20-3)

17 of 65

The flag must not be set for any key after production.

memory slots may only be reactivated on next successful boot.

The flag determines if a key can be used for encryption/decryption or for [MAC](#page-6-7) generation/verifi-

Whenever the flag is transmitted in a protocol and it is not applicable to that particular key, it

The flag has only to be implemented for RAM\_KEY, see Chapter [4.4.3.1.](#page-19-2) The flag has to be set by [SHE](#page-6-4) whenever a key is loaded into KEYRAM\_KEY in plaintext. The flag is evaluated before exporting a RAM\_KEY. The flag has to be reset whenever a key is loaded by the secure

The keys and the corresponding policies are described in detail within the following sections.

Non-volatile memory slots must implement a mechanism to detect empty memory slots, i.e. memory slots that have not been populated with a key after erasing or after production. Empty memory slots may not be used by any function but for inserting a key via the key update protocol

*Note: The MASTER\_ECU\_KEY is intended to be populated by the "owner" of the component*

The MASTER\_ECU\_KEY is only used for updating other memory slots inside of [SHE](#page-6-4), see

A new MASTER\_ECU\_KEY can be written with the knowledge of the current MAS-TER\_ECU\_KEY and is protected by the common lock mechanisms described in Chapter

The BOOT\_MAC\_KEY is used by the secure booting mechanism to verify the authenticity of

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

*using* [SHE](#page-6-4) *and it can be used to reset* [SHE](#page-6-4) *or change any of the other keys.*

The flag has only to be implemented for the keys KEY\_<n>, see Chapter [4.4.2.4.](#page-18-1)

<span id="page-17-0"></span>**4.4.1.5 Key usage determination**

<span id="page-17-1"></span>**4.4.1.6 Plain key flag**

protocol, see Chapter [4.9.](#page-40-0)

described in Chapter [4.9.](#page-40-0)

<span id="page-17-3"></span>**4.4.2.1 MASTER\_ECU\_KEY**

<span id="page-17-4"></span>**4.4.2.2 BOOT\_MAC\_KEY**

the software.

18 of 65

Chapter [4.9](#page-40-0) for details on updating memory slots.

[4.4.1.1,](#page-15-1) Chapter [4.4.1.2,](#page-16-0) Chapter [4.4.1.3](#page-16-1) and Chapter [4.4.1.4.](#page-16-2)

The MASTER\_ECU\_KEY must be empty after production.

<span id="page-17-2"></span>**4.4.2 Non-volatile memory slots**

If the flag is set, the key is used for [MAC](#page-6-7) generation/verification.

has to be transmitted as "0" and ignored by [SHE](#page-6-4).

cation.

The BOOT\_MAC\_KEY may also be used to verify a [MAC](#page-6-7).

[4.4.1.1,](#page-15-1) Chapter [4.4.1.2,](#page-16-0) Chapter [4.4.1.3](#page-16-1) and Chapter [4.4.1.4.](#page-16-2)

and may only be accessible to the booting mechanism of [SHE](#page-6-4).

[4.4.1.1,](#page-15-1) Chapter [4.4.1.2,](#page-16-0) Chapter [4.4.1.3](#page-16-1) and Chapter [4.4.1.4.](#page-16-2)

implement three and at maximum ten keys for arbitrary use.

Chapter [4.4.1.2,](#page-16-0) Chapter [4.4.1.3](#page-16-1) and Chapter [4.4.1.4.](#page-16-2)

The KEY\_<n> must be empty after production.

See Chapter [4.10](#page-44-0) for details on the secure booting.

The BOOT\_MAC must be empty after production.

The BOOT\_MAC\_KEY must be empty after production.

*other key inside of* [SHE](#page-6-4) *for the ease of use.*

<span id="page-18-0"></span>**4.4.2.3 BOOT\_MAC**

<span id="page-18-1"></span>**4.4.2.4 KEY\_<n>**

*cation.*

19 of 65

The BOOT\_MAC\_KEY can be written with the knowledge of the MASTER\_ECU\_KEY or BOOT\_MAC\_KEY and is protected by the common lock mechanisms described in Chapter

*Note: When changing the BOOT\_MAC\_KEY the BOOT\_MAC usually should be changed, too, except when first activating secure booting for autonomous* [MAC](#page-6-7) *learning, see Chapter [4.10.3](#page-47-0)*.

*Note: The BOOT\_MAC is required for the secure boot mechanism and is therefore stored inside of* [SHE](#page-6-4)*. It is not considered to be a secret information, however, it is treated like any*

The BOOT\_MAC is used to store the [MAC](#page-6-7) of the Bootloader of the secure booting mechanism

The BOOT\_MAC can be written with the knowledge of the MASTER\_ECU\_KEY or BOOT\_MAC\_KEY and is protected by the common lock mechanisms described in Chapter

*Note: The KEY\_<n> are actually intended to be used to process bulk data in any given appli-*

KEY\_<n> can be used for arbitrary functions. n is a number 3..10, i.e. [SHE](#page-6-4) must at least

The usage of the keys has to be selected between encryption/decryption or [MAC](#page-6-7) generation/verification on programming time by setting the key usage flag accordingly, see Chapter [4.4.1.5.](#page-17-0)

KEY\_<n> can be written with the knowledge of the MASTER\_ECU\_KEY or the current KEY\_<n> and is protected by the common lock mechanisms described in Chapter [4.4.1.1,](#page-15-1)

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

See Chapter [4.10](#page-44-0) for details on the secure booting.

PRNG\_SEED is used to store the seed for pseudo random number generator as described in Chapter [4.5.1.1.](#page-22-2) If the random number generator is implemented as described in Chapter

PRNG\_SEED may only be accessed by CMD\_INIT\_RNG as described in Chapter [4.5.1.1.](#page-22-2)

PRNG\_SEED must be initialized during fabrication of the chip. Its value must be generated by a certified physical random number generator, e.g. a High Security Module (HSM), and should

*Note: PRNG\_SEED needs to be recalculated (see Chapter [4.5.1.1\)](#page-22-2) before random numbers*

The volatile memory slots are not protected by the lock mechanisms specified in Chapter

The RAM\_KEY can be exported if it was loaded as plaintext, see CMD\_EXPORT\_RAM\_KEY in Chapter [4.7.9.](#page-31-0) A key loaded by the secure protocol may not be exported. The origin of the

*Note: Since the keys loaded into RAM\_KEY are stored externally they are not under full control of* **[SHE](#page-6-4)***, hence they are vulnerable to several attacks, e.g. replay attacks and denial of service attacks. It is strongly advised to consider this fact when designing*

The PRNG\_KEY is not directly accessible by any user function but is used by the pseudo

The PRNG\_KEY may also be implemented in non-volatile memory. In this case the key has to be generated, populated and protected by the same means as SECRET\_KEY (see Chapter

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

random number generator. See Chapter [4.5](#page-22-0) for details on usage and data population.

*can be requested, i.e. in worst-case scenarios it is written on every power cycle/reset.*

The volatile memory slots should be cleared to "0" on reset or power-on-cycles.

The RAM\_KEY can be written with the knowledge of the KEY\_<n> or in plain text.

<span id="page-19-0"></span>**4.4.2.5 PRNG\_SEED**

[4.5.1.2](#page-23-0) the memory slot is not required.

<span id="page-19-1"></span>**4.4.3 Volatile memory slots**

<span id="page-19-2"></span>**4.4.3.1 RAM\_KEY**

*applications.*

[4.4.4.1\)](#page-20-2).

20 of 65

<span id="page-19-3"></span>**4.4.3.2 PRNG\_KEY**

meet at least the requirements of class P2 from [\[7\]](#page-7-8).

[4.4.1.1,](#page-15-1) Chapter [4.4.1.2](#page-16-0) and Chapter [4.4.1.3](#page-16-1)

The RAM\_KEY can be used for arbitrary operations.

key has to be stored in a flag, see Chapter [4.4.1.6.](#page-17-1)

<span id="page-20-0"></span>**4.4.3.3 PRNG\_STATE**

<span id="page-20-2"></span>**4.4.4.1 SECRET\_KEY**

(HSM).

this port.

21 of 65

<span id="page-20-1"></span>**4.4.4 Read-Only memory slots**

production but not after leaving the fabrication.

turer and should not be stored outside of [SHE](#page-6-4).

<span id="page-20-3"></span>**4.4.4.2 Unique identification item UID**

*or the status register to form a 128 bit block.*

side before feeding it into [SHE](#page-6-4).

as a wildcard UID for updating keys.

serial number or any other publicly available information.

The SECRET\_KEY may only be used to import/export keys.

This memory slot holds the state of the pseudo random number generator.

The PRNG\_STATE is not directly accessible by any user function but is used by the pseudo

Two memory slots are defined read-only during the life-cycle of the controller. Read-only shall mean that they are at least protected by the controller logic, i.e. they may be writable during

[SHE](#page-6-4) must contain a unique secret key SECRET\_KEY that shall not only be derived from the

The SECRET\_KEY has to be inserted during chip fabrication by the semiconductor manufac-

The SECRET\_KEY must at least meet the requirements of class P2 from [\[7\]](#page-7-8). It can be generated by a certified physical random number generator, e.g. a Hardware Security Module

[SHE](#page-6-4) or the microcontroller must contain a unique identification item, i.e. a serial number, of at most 120 bits. The identification item must be directly accessible by the controller logic of [SHE](#page-6-4).

*Note: The UID is specified to 120 bit because it is always used in conjunction with two key ids*

If the identification item is smaller than 120 bits it has to be padded with zero bits on the MSB

The UID may not be 0, i.e. at least one bit has to be set. The UID with the value 0 is reserved

*Note: The UID does not have to follow a special format, i.e. already inserted serial numbers*

The UID may be exported through additional ports from SHE to be used with other components on the microcontroller. It must not be possible to affect the operation or status of [SHE](#page-6-4) through

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

The UID has to be inserted during chip fabrication by the semiconductor manufacturer.

*can be reused. It should at least be unique for all chips of a certain manufacturer.*

random number generator. See Chapter [4.5](#page-22-0) for details on usage and data population.

All memory slots being accessible by user-functions must be addressable by a four-bit value.

**(hexadecimal)**

The internal, physical addressing may differ. [Table](#page-21-1) [4.1](#page-21-1) shows the address of every key.

SECRET\_KEY 0x0 ROM

RAM\_KEY 0xe volatile

**Table 4.1: Key addresses**

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

<span id="page-21-0"></span>**4.4.5 Identification of memory slots**

22 of 65

<span id="page-21-1"></span>**Key name Address**

MASTER\_ECU\_KEY 0x1 BOOT\_MAC\_KEY 0x2 BOOT\_MAC 0x3 KEY\_1 0x4 KEY\_2 0x5 KEY\_3 0x6 KEY\_4 0x7 KEY\_5 0x8 KEY\_6 0x9 KEY\_7 0xa KEY\_8 0xb KEY\_9 0xc KEY\_10 0xd AUTOSAR FO R19-11

**Memory area**

non-volatile

<span id="page-22-0"></span>**4.5 Random number generation**

*least on a compression of the* [TRNG](#page-6-10) *output.*

*mance of the underlying algorithm (*[AES](#page-6-6)*)*.

<span id="page-22-1"></span>**4.5.1 Seed generation**

ter [4.5.1.2.](#page-23-0)

PRNG\_SEED.

23 of 65

*Note: Only one of the two described methods has to be implemented*

as described in Chapter [4.5.1](#page-22-1)

[SHE](#page-6-4) must include pseudo random number generator. The seed can be generated in two ways

*Note: A "P1 medium" [\[7\]](#page-7-8) true random number generator (TRNG) may not be directly used for the purposes of* [SHE](#page-6-4) *due to cryptographic reasons. Even smart cards or other advanced security solutions which possess high-quality physical sources of randomness usually rely at*

*Note: The pseudo random number generator is designed to provide random numbers at constant quality for generating challenges for authentication at rates only limited by the perfor-*

The seed for the pseudo random number generator can be generated in two different ways. Either by implementing another pseudo random number generator as described in Chapter [4.5.1.1](#page-22-2) or by compressing the output of a true random number generator as described in Chap-

<span id="page-22-2"></span>**4.5.1.1 Seed generation through a pseudo random number generator (PRNG)**

The seed is updated by invoking the command CMD\_INIT\_RNG, see Chapter [4.7.10](#page-32-0)

PRNG\_SEED\_KEY = KDF(SECRET\_KEY, PRNG\_SEED\_KEY\_C) PRNG\_SEEDi = ENCECB,PRNG\_SEED\_KEY(PRNG\_SEEDi-1)

To update the seed, a key is derived with PRNG\_SEED\_KEY\_C[1](#page-22-3)

PRNG\_KEY = KDF(SECRET\_KEY, PRNG\_KEY\_C)

derived from SECRET\_KEY and PRNG\_KEY\_C[1](#page-22-3)

<span id="page-22-3"></span><sup>1</sup>See Chapter [4.12](#page-53-0) for the values of the single constants.

The seed is a non-volatile 128 bit value used as the input to the random number generator.

derived key is used to encrypt PRNG\_SEED. The output has to be stored to PRNG\_SEED first and must only be transferred to PRNG\_STATE after completing the write transaction to

If PRNG\_KEY is implemented as a volatile memory slot, a key for running the PRNG has to be

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

.

The random numbers may not be generated directly by a true random number generator.

AUTOSAR FO R19-11

from SECRET\_KEY. The

<span id="page-23-0"></span>**4.5.1.2 Seed generation trough a true random number generator (TRNG)**

The compression function has to be called at least once to generate the seed.

conditions according to the rating of the chip.

it has to be stored as PRNG\_STATE.

can be used as defined in Chapter [4.3.3](#page-12-3)

<span id="page-23-1"></span>**4.5.2 Random generation**

for details on the workflow:

RND = PRNG\_STATEi

as described above.

to [\[8\]](#page-7-9).

24 of 65

the PRNG has to be derived according to Chapter [4.5.1.1.](#page-22-2)

sheet.

The [TRNG](#page-6-10) must at least fulfill the requirement "P1 medium" as described in [\[7\]](#page-7-8) in all operating

The seed is a 128 bit value used as the input to the random number generator. After generation

The entropy of the seed needs to be at least 80 bits, i.e. if the level of entropy delivered by the TRNG is lower, enough entropy has to be collected and compressed. The semiconductor manufacturer has to provide evidence of reaching this entropy level upon request or in the data

To compress the output of the [TRNG](#page-6-10) into the seed the Miyaguchi-Preneel compression function

If PRNG\_KEY (see Chapter [4.4.3.2\)](#page-19-3) is implemented as a volatile memory slot, a key for running

The random number generator must not output any random values before the seed is updated

To generate a new random value according to E.4 [\[8\]](#page-7-9), the content of PRNG\_STATE is encrypted with PRNG\_KEY. The output of the encryption is used as the input for the next random generation (encryption), i.e. it replaces PRNG\_STATE, and is also output to the user, see [Figure](#page-24-1) [4.4](#page-24-1)

That is, the implementation of [PRNG](#page-6-11) must fulfill K3 with strength of mechanisms "high" according

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

PRNG\_STATEi = ENCECB,PRNG\_KEY(PRNG\_STATEi-1)

The seed is generated by invoking the command CMD\_INIT\_RNG, see Chapter [4.7.10.](#page-32-0)

<span id="page-24-1"></span>**Figure 4.4: Random number generation**

The seed and the current PRNG\_STATE can be extended by any user by calling the function CMD\_EXTEND\_SEED and supplying 128 bit of entropy. The seed and the state are extended by compressing the concatenation of the old seed/state and the entropy input with the Miyaguchi-Preneel compression function described above. The input to the compression function has to be preprocessed according to Chapter [4.3.3.](#page-12-3) Since the compression is a fixed length operation for 2x128 bit = 256 bit the padding becomes a constant operation. The padding is

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

<span id="page-24-0"></span>**4.5.3 Extending the seed**

25 of 65

given as constant PRNG\_EXTENSION\_C in Chapter [4.12.](#page-53-0)

PRNG\_STATE = AES-MP(PRNG\_STATE | ENTROPY) PRNG\_SEED = AES-MP(PRNG\_SEED | ENTROPY)

A status register can be read by the CPU to check the internal state of [SHE](#page-6-4). The status register

<sup>2</sup> BOOT\_INIT The bit is set if the secure booting has been personalized during

calling either CMD\_BOOT\_FAILURE or CMD\_BOOT\_OK or if

succeeded. If CMD\_BOOT\_FAILURE is called the bit is erased.

CMD\_SECURE\_BOOT failed in verifying BOOT\_MAC.

<sup>3</sup> BOOT\_FINISHED The bit is set when the secure booting has been finished by

<sup>4</sup> BOOT\_OK The bit is set if the secure booting (CMD\_SECURE\_BOOT)

<sup>6</sup> EXT\_DEBUGGER The bit is set if an external debugger is connected to the chip,

<sup>7</sup> INT\_DEBUGGER The bit is set if the internal debugging mechanisms of [SHE](#page-6-4) are

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

i.e. it reflects the input for debugger activation.

<sup>5</sup> RND\_INIT The bit is set if the random number generator has been

has a total width of 8 bits. If a bit is set its value is '1', if it is cleared its value is '0'.

<sup>1</sup> SECURE\_BOOT The bit is set if the secure booting is activated.

the boot sequence.

initialized.

activated

<sup>0</sup> BUSY The bit is set whenever [SHE](#page-6-4) is processing a command.

<span id="page-25-0"></span>**4.6 Status Register**

2

2

2

2

2

2

2

2

26 of 65

**Bit Name Description**

[SHE](#page-6-4) provides several functions to the CPU. In general, only a single function can be executed at a given time. Only the commands CMD\_GET\_STATUS (Chapter [4.7.16\)](#page-35-0) and CMD\_CANCEL

In the following subchapters all available functions are listed together with the necessary pa-

The function interface has to be asynchronous, i.e. all functions have to be non-blocking for the

Despite of returning data, every function must be able to return an error code to communicate the status of the processing to the calling application, see Chapter [4.8](#page-38-0) for details on error codes.

*Note: If output has been generated and transmitted, e.g., on* [CBC](#page-6-12) *operations or via DMA transfer, this output does not have to be deleted but the output of the round containing an error has*

If not stated differently, all functions can only process complete blocks of data, i.e. 128 bits of

*Note: The functions are described on a high level and should be segmented into several sub functions to comply with the requirements above. Handling of data can also be implemented in*

*Note: Implementation of a DMA interface is strongly suggested if supported by the CPU. This*

An interrupt may optionally be implemented to provide information about the status of the com-

**Parameter Direction Width** KEY\_ID IN 4 PLAINTEXT IN 128 CIPHERTEXT OUT 128 The function encrypts a given PLAINTEXT with the key identified by KEY\_ID and returns the CIPHERTEXT. See [Table](#page-60-0) [4.4](#page-60-0) for an overview of the allowed keys for the operation.

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_KEY\_NOT\_AVAILABLE,

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

ERC\_KEY\_INVALID, ERC\_KEY\_EMPTY, ERC\_MEMORY\_FAILURE, ERC\_BUSY,

*a more sophisticated way, e.g. DMA transfers for processing larger blocks of data.*

*will allow for a larger set of supported use-cases and more efficient software design.*

mands, e.g. send an interrupt when the execution of a command is finished.

CIPHERTEXT = ENCECB,KEY\_KEY\_ID (PLAINTEXT)

rameters, the direction of the parameters and the width of the single parameters in bits.

<span id="page-26-0"></span>**4.7 User-accessible Functions**

CPU and therefore return immediately.

data, or multiples of the block size.

<span id="page-26-1"></span>**4.7.1 Encryption: CMD\_ENC\_ECB**

ERC\_GENERAL\_ERROR

27 of 65

(Chapter [4.7.18\)](#page-36-0) may be called while another function is processed.

If a function returns an error code the output data has to be set to '0'.

*to be '0'. Especially the* [CMAC](#page-6-8) *functions may not output anything on errors.*

**Parameter Direction Width** KEY\_ID IN 4 IV IN 128 PLAINTEXT IN n \* 128 CIPHERTEXT OUT n \* 128 The function encrypts a given PLAINTEXT with the key identified by KEY\_ID and returns the CIPHERTEXT. See [Table](#page-60-0) [4.4](#page-60-0) for an overview of the allowed keys for the operation. The

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_KEY\_NOT\_AVAILABLE,

**Parameter Direction Width** KEY\_ID IN 4 CIPHERTEXT IN 128 PLAINTEXT OUT 128 The function decrypts a given CIPHERTEXT with the key identified by KEY\_ID and returns

the PLAINTEXT. See [Table](#page-60-0) [4.4](#page-60-0) for an overview of the allowed keys for the operation.

ERC\_KEY\_INVALID, ERC\_KEY\_EMPTY, ERC\_MEMORY\_FAILURE, ERC\_BUSY,

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_KEY\_NOT\_AVAILABLE,

**Parameter Direction Width** KEY\_ID IN 4 IV IN 128 CIPHERTEXT IN n \* 128 PLAINTEXT OUT n \* 128 The function decrypts a given CIPHERTEXT with the key identified by KEY\_ID and returns the PLAINTEXT. See [Table](#page-60-0) [4.4](#page-60-0) for an overview of the allowed keys for the operation. The

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_KEY\_NOT\_AVAILABLE,

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

ERC\_KEY\_INVALID, ERC\_KEY\_EMPTY, ERC\_MEMORY\_FAILURE, ERC\_BUSY,

plaintext can have a multiple length of the block width of 128 bit, n = 1, 2, 3, ...

PLAINTEXT = DECCBC,KEY\_KEY\_ID,IV (CIPHERTEXT)

ERC\_KEY\_INVALID, ERC\_KEY\_EMPTY, ERC\_MEMORY\_FAILURE, ERC\_BUSY,

plaintext can have a multiple length of the block width of 128 bit, n = 1, 2, 3, ...

CIPHERTEXT = ENCCBC,KEY\_KEY\_ID,IV (PLAINTEXT)

PLAINTEXT = DECECB,KEY\_KEY\_ID (CIPHERTEXT)

<span id="page-27-0"></span>**4.7.2 Encryption: CMD\_ENC\_CBC**

ERC\_GENERAL\_ERROR

ERC\_GENERAL\_ERROR

ERC\_GENERAL\_ERROR

28 of 65

<span id="page-27-2"></span>**4.7.4 Decryption: CMD\_DEC\_CBC**

<span id="page-27-1"></span>**4.7.3 Decryption: CMD\_DEC\_ECB**

<span id="page-28-0"></span>**4.7.5 MAC generation: CMD\_GENERATE\_MAC**

(MESSAGE\_LENGTH / 128)

MAC = CMACKEY\_KEY\_ID (MESSAGE, MESSAGE\_LENGTH)

n = CEIL[2](#page-28-0)

29 of 65

ERC\_GENERAL\_ERROR

**Parameter Direction Width** KEY\_ID IN 4 MESSAGE\_LENGTH IN 64 MESSAGE IN n \* 128 MAC OUT 128 The function generates a [MAC](#page-6-7) of a given MESSAGE with the help of a key identified by

The function has to discard the calculated [MAC](#page-6-7) and return an error if the provided message

KEY\_ID. See [Table](#page-60-0) [4.4](#page-60-0) for an overview of the allowed keys for the operation.

has another length than stated in MESSAGE\_LENGTH (bitlength of the message).

All padding is done by [SHE](#page-6-4) according to the length provided by MESSAGE\_LENGTH.

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_KEY\_NOT\_AVAILABLE,

ERC\_KEY\_INVALID, ERC\_KEY\_EMPTY, ERC\_MEMORY\_FAILURE, ERC\_BUSY,

<sup>2</sup>Let CEIL be the ceiling function such that *CEIL*(x) = min { n ∈ ℵ <sup>1</sup> |n ≥ x } ,ℵ <sup>1</sup> = {1,2,3,...}

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

<span id="page-29-0"></span>**4.7.6 MAC verification: CMD\_VERIFY\_MAC**

as to compare all bits of the [MAC](#page-6-7).

n = CEIL[3](#page-29-0)

30 of 65

MAC\_LENGTH)

ERC\_GENERAL\_ERROR

in MESSAGE\_LENGTH (bitlength of the message).

(MESSAGE\_LENGTH / 128)

MACref = TRUNCATE(MAC, MAC\_LENGTH)

**Parameter Direction Width** KEY\_ID IN 4 MESSAGE\_LENGTH IN 64 MESSAGE IN n \* 128 MAC IN 128 MAC\_LENGTH IN 7 VERIFICATION\_STATUS OUT 1 The function verifies the [MAC](#page-6-7) of a given MESSAGE with the help of a key identified by KEY\_ID against a provided [MAC](#page-6-7). See [Table](#page-60-0) [4.4](#page-60-0) for an overview of the allowed keys for the operation. The number of bits to compare, starting from the leftmost bit of the [MAC](#page-6-7), are given in the parameter MAC\_LENGTH, the value 0 is not allowed and is interpreted by [SHE](#page-6-4)

The function has to return an error if the provided message has another length than stated

All padding is done by [SHE](#page-6-4) according to the length provided by MESSAGE\_LENGTH.

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_KEY\_NOT\_AVAILABLE,

ERC\_KEY\_INVALID, ERC\_KEY\_EMPTY, ERC\_MEMORY\_FAILURE, ERC\_BUSY,

<sup>3</sup>Let CEIL be the ceiling function such that *CEIL*(x) = min { n ∈ ℵ <sup>1</sup> |n ≥ x } ,ℵ <sup>1</sup> = {1,2,3,...}

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

MACcalc = TRUNCATE(CMACKEY\_KEY\_ID(MESSAGE, MESSAGE\_LENGTH),

VERIFICATION\_STATUS = ( 0 != ( MACcalc - MACref ) )

<span id="page-30-0"></span>**4.7.7 Secure key update: CMD\_LOAD\_KEY**

*See Chapter 9 for operation details.*

<span id="page-30-1"></span>**4.7.8 Plain key update: CMD\_LOAD\_PLAIN\_KEY**

sets the plain key status bit for the RAM\_KEY.

KEYRAM\_KEY = KEY RAM\_KEY\_PLAIN = 1

ERC\_GENERAL\_ERROR

31 of 65

bit.

**Parameter Direction Width** M1 IN 128 M2 IN 256 M3 IN 128 M4 OUT 256 M5 OUT 128 The function updates an internal key of [SHE](#page-6-4) with the protocol described in Chapter [4.9](#page-40-0)

If a protected key is loaded into RAM\_KEY, the function has to disable the plain key status

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_KEY\_NOT\_AVAILABLE, ERC\_KEY\_INVALID, ERC\_KEY\_WRITE\_PROTECTED, ERC\_KEY\_UPDATE\_ERROR, ERC\_MEMORY\_FAILURE, ERC\_KEY\_EMPTY, ERC\_BUSY, ERC\_GENERAL\_ERROR

**Parameter Direction Width** KEY IN 128 A key KEY is loaded without encryption and verification of the key, i.e. the key is handed over in plaintext. A plain key can only be loaded into the RAM\_KEY slot. The command

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_BUSY,

<span id="page-31-0"></span>**4.7.9 Export key: CMD\_EXPORT\_RAM\_KEY**

be imported again by using CMD\_LOAD\_KEY.

CMD\_LOAD\_PLAIN\_KEY.

CID = 0 (28 bits)

FID = 0 (5 bits)

M3 = CMACK2(M1|M2)

M5 = CMACK4(M4)

32 of 65

**Parameter Direction Width** M1 OUT 128 M2 OUT 256 M3 OUT 128 M4 OUT 256 M5 OUT 128 The function exports the RAM\_KEY into a format protected by SECRET\_KEY. The key can

A RAM\_KEY can only be exported if it was written into [SHE](#page-6-4) in plaintext, i.e. by

details and contents as well as for arithmetic and padding, see Chapter [4.9.](#page-40-0)

*the first block of the encrypted message M*2 *becomes a constant zero block.*

M2 = ENCCBC,K1,IV=0(CID|FID|"0...0"95|KEYRAM\_KEY) =

No other values than M1, M2, M3, M4, M5 may leave [SHE](#page-6-4).

K1 = KDF(KEYSECRET\_KEY, KEY\_UPDATE\_ENC\_C)

K2 = KDF(KEYSECRET\_KEY, KEY\_UPDATE\_MAC\_C)

M1 = UID|IDRAM\_KEY|IDSECRET\_KEY

ENCCBC,K1,IV=0("0...0"128|KEYRAM\_KEY)

K3 = KDF(KEYRAM\_KEY, KEY\_UPDATE\_ENC\_C)

K4 = KDF(KEYRAM\_KEY, KEY\_UPDATE\_MAC\_C)

M4 = UID|IDRAM\_KEY|IDSECRET\_KEY|ENCECB,K3(CID)

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_KEY\_INVALID, ERC\_MEMORY\_FAILURE, ERC\_BUSY, ERC\_KEY\_EMPTY, ERC\_GENERAL\_ERROR

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

For loading a RAM\_KEY and therefore for exporting a RAM\_KEY the reserved fields for the security flags and the counter have to be set to 0. For further explanation on message

*Note: due to setting counter and flags to zero by definition in case of RAM\_KEY updates,*

<span id="page-32-0"></span>**4.7.10 Initialize random number generator: CMD\_INIT\_RNG**

The function initializes the seed and derives a key for the [PRNG](#page-6-11).

*Note: The function may need several hundred milliseconds to return. See Chapter 5.1.1 or Chapter 5.1.2 respectively for operation details.*

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_MEMORY\_FAILURE,ERC\_BUSY, ERC\_GENERAL\_ERROR

<span id="page-32-1"></span>**4.7.11 Extend the PRNG seed: CMD\_EXTEND\_SEED**

The function must be called before CMD\_RND after every power cycle/reset.

none

random number generator.

SECRET\_KEY.

numbers.

33 of 65

can be extended.

*See Chapter 5.3 for operation details.*

**Parameter Direction Width**

See Chapter [4.5.1.1](#page-22-2) or Chapter [4.5.1.2](#page-23-0) respectively for details on the initialization of the

The command has to ignore active debugger protection or secure boot protection flags on

**Parameter Direction Width** ENTROPY IN 128 The function extends the seed of the [PRNG](#page-6-11) by compressing the former seed value and the supplied entropy into a new seed which will be used to generate the following random

The random number generator has to be initialized by CMD\_INIT\_RNG before the seed

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_RNG\_SEED,

ERC\_MEMORY\_FAILURE, ERC\_BUSY, ERC\_GENERAL\_ERROR

<span id="page-33-0"></span>**4.7.12 Generate random number: CMD\_RND**

The function returns a vector of 128 random bits.

numbers can be supplied. IF(SREGRND\_INIT == 1)

RND = PRNG\_STATEi

END IF

afterwards.

34 of 65

**Parameter Direction Width** RND OUT 128

The random number generator has to be initialized by CMD\_INIT\_RNG before random

ERC\_RNG\_SEED,ERC\_MEMORY\_FAILURE, ERC\_BUSY, ERC\_GENERAL\_ERROR

**Parameter Direction Width** SIZE IN 32 DATA IN SIZE \*

The function starts the secure boot process. [SHE](#page-6-4) verifies the [MAC](#page-6-7) of the Bootloader

The function must only be used once after every power cycle/reset and has to be locked

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_NO\_SECURE\_BOOT,

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

ERC\_MEMORY\_FAILURE, ERC\_BUSY, ERC\_GENERAL\_ERROR

<span id="page-33-1"></span>**4.7.13 Bootloader verification (secure booting): CMD\_SECURE\_BOOT**

PRNG\_STATEi = ENCECB,KEY\_PRNG\_KEY(PRNG\_STATEi-1)

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR,

supplied in DATA of the size SIZE in bytes.

*See Chapter 10 for operation details.*

AUTOSAR FO R19-11

8

<span id="page-34-0"></span>**4.7.14 Impose sanctions during invalid boot: CMD\_BOOT\_FAILURE**

none

== 0)

END IF

none

== 0)

END IF

35 of 65

CMD\_BOOT\_OK was not called.

SREGBOOT\_FINISHED = 1

ERC\_BUSY, ERC\_GENERAL\_ERROR

CMD\_BOOT\_FAILURE was not called.

SREGBOOT\_FINISHED = 1

ERC\_BUSY, ERC\_GENERAL\_ERROR

<span id="page-34-1"></span>**4.7.15 Finish boot verification: CMD\_BOOT\_OK**

SREGBOOT\_OK = 0

CMD\_BOOT\_FAILURE.

*the boot status to* [SHE](#page-6-4)*.*

*the boot status to* [SHE](#page-6-4)*.*

**Parameter Direction Width**

The command will impose the same sanctions as if CMD\_SECURE\_BOOT would detect a failure but can be used during later stages of the boot process, see Chapter 10.4 for details.

*Note: If the secure booting is segmented into several stages and* [SHE](#page-6-4) *does only provide the first, autonomous stage, this function can be used during the following stages, to provide*

IF(SREGSECURE\_BOOT == 1 AND SREGBOOT\_OK == 1 AND SREGBOOT\_FINISHED

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_NO\_SECURE\_BOOT,

**Parameter Direction Width**

CMD\_BOOT\_OK may only be called once after every power cycle/reset and may only be

*Note: If the secure booting is segmented into several stages and* [SHE](#page-6-4) *does only provide the first, autonomous stage, this function can be used during the following stages, to provide*

IF(SREGSECURE\_BOOT == 1 AND SREGBOOT\_OK == 1 AND SREGBOOT\_FINISHED

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_NO\_SECURE\_BOOT,

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

The command is used to mark successful boot verification for later stages than

CMD\_SECURE\_BOOT. In particular it is meant to lock the command

called if CMD\_SECURE\_BOOT did not detect any errors before and if

CMD\_BOOT\_FAILURE may only be called once after every power cycle/reset and may

only be called if CMD\_SECURE\_BOOT did not detect any errors before and if

<span id="page-35-0"></span>**4.7.16 Read status of SHE: CMD\_GET\_STATUS**

The function may be called in every state.

<span id="page-35-1"></span>**4.7.17 Get identity: CMD\_GET\_ID**

[MAC](#page-6-7) over a challenge and the data.

ID = UID

36 of 65

The function returns the contents of the status register.

Error codes: ERC\_NO\_ERROR, ERC\_GENERAL\_ERROR

If MASTER\_ECU\_KEY is empty, the returned [MAC](#page-6-7) has to be set to 0.

MAC = CMACKEY\_MASTER\_ECU\_KEY(CHALLENGE|ID |SREG)

ERC\_MEMORY\_FAILURE, ERC\_BUSY, ERC\_GENERAL\_ERROR

**Parameter Direction Width** SREG OUT 8

**Parameter Direction Width** CHALLENGE IN 128 ID OUT 120 SREG OUT 8 MAC OUT 128 The function returns the identity (UID) and the value of the status register protected by a

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_KEY\_NOT\_AVAILABLE,

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

<span id="page-36-0"></span>**4.7.18 Cancel function: CMD\_CANCEL**

as on failed boot measurement, see Chapter [4.10.4.](#page-47-1)

The command may be called in every state.

*to handle this situation.*

persisted if called during or after the physical write operation.

Error codes: ERC\_NO\_ERROR, ERC\_GENERAL\_ERROR

none

37 of 65

**Parameter Direction Width**

The CMD\_CANCEL will interrupt any given function and discard all calculations and results.

If CMD\_CANCEL is called during boot verification, the same actions have to be performed

If CMD\_CANCEL is called during update of a memory slot the former value of the memory slot has to be kept if called before the physical write operation or the new value has to be

The latency (min/average/max) of CMD\_CANCEL, i.e. the time between issuing CMD\_CANCEL and clearing SREGBUSY, should be denoted in the datasheets.

*Note: After calling CMD\_CANCEL there may be some latency due to stopping data transfers and cleaning up internal data before the busy flag (SREG*BUSY*) is cleared and* [SHE](#page-6-4) *becomes available for processing further commands. The application needs to be able*

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

<span id="page-37-0"></span>**4.7.19 Debugger activation: CMD\_DEBUG**

well as empty keys.

reset to '0'.

SHE:

38 of 65

Backend:

ERC\_GENERAL\_ERROR

*writeprotected.* SHE & Backend:

CHALLENGE = CMD\_RND()

**Parameter Direction Width** CHALLENGE OUT 128 AUTHORIZATION IN 128 CMD\_DEBUG is used to activate any internal debugging facilities of SHE, see Chapter [4.11.](#page-51-0) Activating the internal debugger implies the deletion of all keys except SECRET\_KEY,

The command has to ignore active debugger protection and secure boot protection flags as

After successful authentication and deletion of all keys, the bit SREGRND\_INIT has to be

5 4

Error codes: ERC\_NO\_ERROR, ERC\_SEQUENCE\_ERROR, ERC\_WRITE\_PROTECTED, ERC\_RNG\_SEED, ERC\_NO\_DEBUGGING, ERC\_MEMORY\_FAILURE, ERC\_BUSY,

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

*Note: The command can also be used to reset SHE to the factory defaults if no key is*

UID and PRNG\_SEED and will only work, if no key is write-protected.

K = KDF(KEYMASTER\_ECU\_KEY, DEBUG\_KEY\_C)

AUTHORIZATION = CMACK (CHALLENGE |UID)

The [SHE](#page-6-4) coprocessor will provide error codes after calling a command. The following error

This error code is returned by [SHE](#page-6-4) whenever the sequence of commands or subcommands is

This error code is returned if a key is locked due to failed boot measurement or an active

This error code is returned by [SHE](#page-6-4) whenever a function is called to perform an operation with a

This error code is returned by [SHE](#page-6-4) if the application attempts to use a key that has not been

This error is returned by the command CMD\_SECURE\_BOOT (see Chapter [4.7.13\)](#page-33-1) when the conditions for a secure boot process are not met and the secure boot process has to be canceled. It is also returned if a function changing the boot status is called without secure booting

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

out of sequence, e.g. when a function is called while another function is still running.

codes are defined and should be handled appropriately by the calling application. Table 6 shows which error codes may occur with the single functions of [SHE](#page-6-4).

No error has occurred and the command will be executed.

<span id="page-38-0"></span>**4.8 Error Codes**

<span id="page-38-1"></span>**4.8.1 ERC\_NO\_ERROR**

<span id="page-38-2"></span>**4.8.2 ERC\_SEQUENCE\_ERROR**

<span id="page-38-3"></span>**4.8.3 ERC\_KEY\_NOT\_AVAILABLE**

key that is not allowed for the given operation.

<span id="page-38-4"></span>**4.8.4 ERC\_KEY\_INVALID**

<span id="page-38-5"></span>**4.8.5 ERC\_KEY\_EMPTY**

<span id="page-38-6"></span>**4.8.6 ERC\_NO\_SECURE\_BOOT**

or after finishing the secure boot process.

initialized yet.

39 of 65

debugger.

This error is returned when a key update is attempted on a memory slot that has been write protected or when an attempt to active the debugger is started when a key is write-protected.

This error is returned when a key update did not succeed due to errors in verification of the

The error code is returned by CMD\_RND and CMD\_DEBUG if the seed has not been initialized

The error code is returned if internal debugging is not possible because the authentication with

This error code is returned whenever a function of [SHE](#page-6-4) is called while another function is still processing, i.e., when SREGBUSY = 1. It should not matter if the order of commands is correct. If CMD\_CANCEL or CMD\_GET\_STATUS is called while another function is processing they

This error code can be returned if the underlying memory technology is able to detect physical errors, e.g. flipped bits etc., during memory read or write operations to notify the application.

This error code is returned if an error not covered by the error codes above is detected inside

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

should not return ERC\_BUSY but be processed in parallel, as stated in Chapter [4.7.](#page-26-0)

<span id="page-39-0"></span>**4.8.7 ERC\_KEY\_WRITE\_PROTECTED**

<span id="page-39-1"></span>**4.8.8 ERC\_KEY\_UPDATE\_ERROR**

messages.

before.

[SHE](#page-6-4).

40 of 65

<span id="page-39-2"></span>**4.8.9 ERC\_RNG\_SEED**

<span id="page-39-4"></span>**4.8.11 ERC\_BUSY**

<span id="page-39-3"></span>**4.8.10 ERC\_NO\_DEBUGGING**

<span id="page-39-5"></span>**4.8.12 ERC\_MEMORY\_FAILURE**

<span id="page-39-6"></span>**4.8.13 ERC\_GENERAL\_ERROR**

the challenge response protocol did not succeed.

[SHE](#page-6-4) *provides several memory slots to store keys and other required information with the possibility to change the contents whenever necessary. The memory slots are protected by different policies, depending on the use-case of the memory slot. However, when updating a memory slot a secret has to be known to authorize for changing the memory. There is a single protocol for updating all memory slots. Only a single memory slot can be updated by running the*

*The protocol consists of two parts: the memory update itself as well as a verification message which can be passed back to the issuer of the update to prove the successful update. The protocol is secured against replay attacks by including a counter value stored within* [SHE](#page-6-4)*. Furthermore it provides confidentiality, integrity and authenticity. By transferring messages back to*

*The number of updates for a single memory slot is only limited by the width of the counter and*

The protocol described in the following sections has to be implemented to update non-volatile

The generation of the messages M1, M2, M3, M4, M5 has to be implemented for the command

The memory update protocol is segmented into two parts, first the actual memory update to transfer a confidential and authentic key to [SHE](#page-6-4) and a second verification part to provide evi-

To update a memory slot, e.g. a key, the external entity, e.g. the backend, must have knowledge of a valid authentication secret, i.e. another key, which is identified by AuthID. See [Table](#page-61-0) [4.5](#page-61-0) for

The backend has to derive two keys K1 and K2 (see Chapter [4.3.2\)](#page-12-2) from KEYAuthID with the constants KEY\_UPDATE\_ENC\_C or KEY\_UPDATE\_MAC\_C respectively. Then three messages M1..M3 are generated. M1 is a concatenation of the UID of the addressed [SHE](#page-6-4) module, the ID of the memory slot to be updated and the AuthID. M2 is the CBC-encrypted concatenation of the new counter value CID', the according flags FID', a pattern to fill the first block with '0' bits and the new key KID'. The initialization vector for the encryption is IV = 0, the key is K1 the message is padded by concatenating a single "1"-bit followed "0"-bits on the

The last message M3 is a verification message and is calculated as a CMACK2 over the con-

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

details on which authentication secret must be known to update a certain memory slot.

FID' = WRITE\_PROTECTION |BOOT\_PROTECTION |DEBUGGER\_PROTECTION

*protocol at once. The protocol is described in the following subchapters.*

*the external party, the successful update of a memory position can be proven.*

memory slots or the RAM\_KEY with the command CMD\_LOAD\_KEY.

<span id="page-40-0"></span>**4.9 Memory update protocol**

*the physical memory write endurance.*

LSB side. The flags FID' are given as

|KEY\_USAGE |WILDCARD

catenation of M1 and M2.

41 of 65

dence of a successful key update to the backend.

<span id="page-40-1"></span>**4.9.1 Description of the memory update protocol**

CMD\_EXPORT\_RAM\_KEY.

All three messages must be transferred to [SHE](#page-6-4).

bugger and secure boot protection is omitted.

certain memory slot may not affect any other key slot.

*is authentic and confidential by itself.*

value, key and flags.

*current value*

42 of 65

ERC\_KEY\_EMPTY is returned.

is not set.

[SHE](#page-6-4) checks the write protection of the memory slot ID and only proceeds if the write protection

If the key AuthID is empty, the key update must only work if AuthID = ID, otherwise

The debugger protection and secure boot protection (see Chapter [4.4.1.3](#page-16-1) and Chapter [4.4.1.2\)](#page-16-0) have to be checked if ID = IDRAM\_KEY. If one of the protections is active, ERC\_KEY\_NOT\_AVAILABLE is returned. For other IDs and for all AuthIDs the check of de-

In case of memory failures, at least AuthID, CID, FID and UID (if not in wildcard mode) have

*Note: A key update of non-volatile keys can be performed even if the security bits for failed secure boot measurement or active debugger would prevent access since the update process*

In the following [SHE](#page-6-4) also derives K2 and verifies the message M3. If the verification is successful, [SHE](#page-6-4) first checks if the supplied [UID](#page-6-13)' matches the wildcard value 0. If the [UID](#page-6-13)' is a wildcard [SHE](#page-6-4) checks if wildcards are allowed for that particular key by checking the stored flag and proceeds to read the AuthID or interrupts the protocol. If the [UID](#page-6-13)' in M1 is no wildcard it is

In the next step K1 is derived by [SHE](#page-6-4) to decrypt M2. If the new counter value CID' from M2 is bigger than the internal counter value CID, [SHE](#page-6-4) has to proceed to store the transmitted counter

*Note: A physical write operation should only be issued if the new value is different from the*

All intermediate values, e.g. Kx and decrypted values, may not leave [SHE](#page-6-4). The update of a

See [Figure](#page-42-0) [4.5](#page-42-0) for a flow chart of the protocol. After successful storage of all data a verification message is generated, see next chapter for details. If the protocol is used to load a RAM\_KEY

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

the flags and counter value have to be set to 0 and [SHE](#page-6-4) must ignore their value.

to be readable to perform an update, otherwise ERC\_MEMORY\_FAILURE is returned.

compared to the actual [UID](#page-6-13) of [SHE](#page-6-4) and the protocol only proceeds if the values match.

<span id="page-42-0"></span>**Figure 4.5: Memory update protocol**

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

43 of 65

<span id="page-43-0"></span>**4.9.2 Description of the update verification message generation**

from the updated memory slot ID and KEY\_UPDATE\_MAC\_C.

The messages M4 and M5 are then transferred to the backend.

generation.

44 of 65

After updating a memory slot SHE has to generate a verification message which can be transferred to the backend to prove the successful update. See [Figure](#page-43-1) [4.6](#page-43-1) for a flow chart of the

[SHE](#page-6-4) first derives a key K3 (see Chapter [4.3.3\)](#page-12-3) from the updated memory slot ID and KEY\_UPDATE\_ENC\_C to encrypt the stored counter value CID in [ECB](#page-6-9) mode. The counter

Next a message M4 is generated by concatenating the [UID](#page-6-13), the ID of the updated memory slot, the used authentication secret AuthID and the encrypted counter value M4\*. Before encryption, the counter value is padded by concatenating a single "1"-bit followed "0"-bits on the LSB side.

Finally M5 is generated by calculating a [CMAC](#page-6-8) over the message M4 with a key K4 derived

<span id="page-43-1"></span>**Figure 4.6: Verification message generation during memory update**

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

value has to be padded with a single "1"-bit followed by "0"-bits on the LSB side.

*The facilities of* [SHE](#page-6-4) *can be used to secure the boot process, i.e., to monitor the authenticity of the software on every boot cycle. To achieve this, a task has to be run upon reset of the CPU and before handing control over to the application. The task could be implemented as a small addition to the ROM code of the microcontroller, comparable to the "core root of trust for*

The secure boot process verifies an area of the memory against internal data of [SHE](#page-6-4) and will lock parts of [SHE](#page-6-4) if the verification fails. The verified part is identical to the first user instructions executed right after initialization of the microcontroller and is called "SHE Bootloader" in the

*Note: The* [SHE](#page-6-4) *Bootloader can be an additional Bootloader, an existing Bootloader or a for example a data section that should be protected. However, a data section would need a jump*

The [SHE](#page-6-4) Bootloader is located at the memory position SHE\_BL\_START and has the size SHE\_BL\_SIZE. Both values are not critical for security, hence they are not stored inside of [SHE](#page-6-4). The [SHE](#page-6-4) Bootloader is not part of the internal ROM but of the user accessible memory.

The size of the Bootloader SHE\_BL\_SIZE has to be configurable by the application engineer and should not be fixed by the chip manufacturer. The value SHE\_BL\_START has to be writeable by the application engineer if the microcontroller architecture allows for different positions

The actual storage position for these values is controlled by the manufacturer of the microcontroller and may be specific to every microcontroller. However, only the task starting the secure boot process has to deal with the values. The task has always to try to start the secure boot process and evaluate the error code by letting SHE determine if secure boot is configured.

The secure boot process should not interfere with the regular functionality of the CPU, i.e. if

To activate the secure boot feature a key has to be written into the BOOT\_MAC\_KEY key slot.

*Note: Secure booting does not directly protect the application software but can prevent a malicious application from using certain keys. To protect the software as well, a dependency between the software and the keys has to be generated, e.g., by encrypting parts of the soft-*

*Note: Secure booting provides a way to authorize the use of the stored keys by evaluating the*

There have to be two ways to perform the secure boot which have to be configurable by the software application engineer in a non-volatile memory area provided by the microcontroller,

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

not explicitly activated; the CPU should perform as if [SHE](#page-6-4) is not present.

*integrity and authenticity of the booted configuration.*

see Chapter [4.10.1](#page-45-0) and Chapter [4.10.2](#page-46-0) for details.

Upon the next reset of the CPU [SHE](#page-6-4) will personalize itself, see Chapter [4.10.3.](#page-47-0)

*measurement" (CRTM) as defined by the Trusted Computing Group, see [\[9\]](#page-7-10).*

*operation to the actual application in its first memory position..*

<span id="page-44-0"></span>**4.10 Secure booting**

following sections

to boot from.

*ware.*

45 of 65

<span id="page-45-0"></span>**4.10.1 Measurement before application start-up**

<span id="page-45-1"></span>**4.10.1.1 Exemplary implementation: extension of the boot code**

to initialize the CPU and the peripherals before starting the user application.

The boot code extension has to fulfill several tasks in the following order:

SHE\_BL\_SIZE and use CMD\_SECURE\_BOOT to send it to [SHE](#page-6-4)

• Start the execution of the [SHE](#page-6-4) Bootloader at SHE\_BL\_STAR

width

before, i.e. it has to start execution at SHE\_BL\_START.

• Retrieve the size SHE\_BL\_SIZE of the [SHE](#page-6-4) Bootloader

controller is handed over to the application.

the verification of a [SHE](#page-6-4) Bootloader.

variables are used within the example:

failed.

46 of 65

In this case, the complete secure boot process is performed before the control over the micro-

The secure booting must always be finished before the CPU starts the application code. If direct memory access techniques are used to implement secure booting, the CPU must wait the end of the operation before starting the application code. If the DMA transfer is canceled or interrupted by any means, [SHE](#page-6-4) has to get notified and the secure boot has to be marked as

The "boot code" means the internal ROM code of the microcontroller, executed right after reset

The internal boot code of the microcontroller has to be extended by a small program to start

• Read the Bootloader data from the address SHE\_BL\_START to SHE\_BL\_START +

The extension of the boot code must guarantee to start exactly the same code as verified

Figure [4.7](#page-46-1) should illustrate how the extension of the boot code should work. The following

SHE\_BL\_SIZE The length in bytes of the bootloader; stored in internal or

SHE\_BL\_START Address of the first byte of the bootloader. The address

*Note: The command CMD\_SECURE\_BOOT has been separated into three sub commands called INIT, UPDATE and FINALIZE. The INIT-part is used to start the function and hand over the necessary parameters. This first sub function will also check the conditions to decide if a secure boot process is performed. The second sub command is used to transfer the bulk data from the CPU to* [SHE](#page-6-4) *and the third command is used to tell* [SHE](#page-6-4) *that the process is finished.*

— AUTOSAR CONFIDENTIAL —

stored in internal or external memory. BOOT\_POSITION Address of the first instruction after a regular reset. Can be the same as SHE\_BL\_START.

external memory of the CPU as an unsigned value of 32 bit

might be fixed for certain CPU architectures or it might be

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

<span id="page-46-1"></span>**Figure 4.7: Pseudo code extending the ROM code of a non-DMA microcontroller**

This option only has to be implemented on microcontrollers supporting direct memory access

In this case, the secure boot process is only initialized and started before the control over the microcontroller is handed over to the application, i.e., the direct memory access is parametrized and started. The actual measurement of the code is executed in parallel to the application start-

All keys protected with the secure boot flag must be deactivated upon reset and will only be

*Note: Since* [SHE](#page-6-4) *can only process a single operation at a given time,* [SHE](#page-6-4) *will not be accessible for the application until the secure boot process is finished. However, the application can boot*

[SHE](#page-6-4) has to stop the secure boot process and treat it as failed if the data transfer operation is

No write operations to the memory area being measured are allowed during secure boot. If the memory is written during secure boot, [SHE](#page-6-4) has to stop the secure boot process and treat it as

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

failed. Deactivating write capabilities during secure boot is an equivalent measure.

<span id="page-46-0"></span>**4.10.2 Measurement during application start-up**

activated after successful completion of CMD\_SECURE\_BOOT.

*without delay and can potentially interrupt the secure boot process.*

canceled or manipulated by the application.

techniques.

up.

47 of 65

<span id="page-47-0"></span>**4.10.3 Autonomous bootstrap configuration of the secure boot process**

mechanism after the first reset after a key is written into the according key slot.

*Note: The position and size of the Bootloader must be initialized accordingly.*

The commands CMD\_BOOT\_FAILURE and CMD\_BOOT\_OK must be locked.

software can be implemented if an implementation in ROM code is chosen.

reset of [SHE](#page-6-4) after writing a key to BOOT\_MAC\_KEY.

<span id="page-47-1"></span>**4.10.4 Sanctions on fail of boot measurement**

tion, i.e., SREGBOOT\_FINISHED = 1 and SREGBOOT\_OK = 0.

<span id="page-47-2"></span>**4.10.5 Optional: Enforcing authenticated software**

All keys being marked according to Chapter [4.4.1.2](#page-16-0) must be locked.

Note: This boot mode is not mandatory for [SHE](#page-6-4) 1.0 compliance.

following sanctions have to be imposed:

secured by [SHE](#page-6-4).

48 of 65

If required an automatic/autonomous learning of the individual [MAC](#page-6-7)required for the secure boot process can be achieved. The mechanism does not require to initialize [SHE](#page-6-4) with a precalculated [MAC](#page-6-7) but only with the according key. The bootstrap process is triggered on the first

The bootstrap configuration for the secure boot process is done autonomously by the following

When [SHE](#page-6-4) detects a boot key but no stored [MAC](#page-6-7), the CPU will perform the same task as during a secured boot, i.e. it will read the program flash and pipe it to [SHE](#page-6-4) but [SHE](#page-6-4) does not validate the calculated MAC but stores it to its internal memory. On the next reset the boot up will be

If [SHE](#page-6-4) detects a failure during the boot process, e.g., if the calculated MAC does not match the stored MAC, the boot process is disturbed or keys are inaccessible due to memory failures (ERC\_MEMORY\_FAILURE) or debugging protected keys (ERC\_KEY\_NOT\_AVAILABLE), the

The appropriate bits in the status register are set to flag the failed boot process to the applica-

Note: In this configuration mode the CPU refuses to start any application being not authentic.

The secure boot operation is performed before starting the application (cf. Chapter [4.10.1.1\)](#page-45-1) but if the secure boot operation is not successful, it has to be restarted. Compare pseudo code in Figure [4.8](#page-48-0) to code in Figure [4.7](#page-46-1) for an example how the boot mode to enforce authenticated

The configuration of boot modes has to be stored in an one-time-programmable area. If this optional boot mode is configured to be performed, the CPU must prevent any other boot option than configured for the secure boot, e.g., reconfiguring the boot memory must not be possible

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

and using boot-strap modes over communication interfaces must not be possible either.

<span id="page-48-0"></span>**Figure 4.8: Pseudo ROM boot code for enforcing an authentic application**

The keys protected with the secure boot flag have to be locked if the boot measurement fails,

*Note: To make this boot option useful, the decision if the boot measurement has to be redone should be protected against certain hardware attacks, e.g., glitching attacks. However, since*

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

*this boot mode is optional no requirements regarding tamper resistance are made.*

even though the process should be restarted immediately.

49 of 65

**Figure 4.9: Flow chart of the secure boot process (without DMA)**

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

<span id="page-49-0"></span>**4.10.6 Optional: Flow charts**

50 of 65

**Figure 4.10: Boot flow of SHE enabled microcontrollers**

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

51 of 65

<span id="page-51-0"></span>**4.11 Failure analysis of SHE/Resetting SHE**

*deleted. See function* CMD*\_*DEBUG *in Chapter [4.7.19.](#page-37-0)*

TER\_ECU\_KEY with DEBUG\_KEY\_C [4](#page-51-1)

for SECRET\_KEY, UID and PRNG\_SEED

4. SREGRND\_INIT has to be reset to '0'.

5. The debugging interface may be unlocked

1. [SHE](#page-6-4) generates a random number CHALLENGE

5. A calculates a [MAC](#page-6-7) over [UID](#page-6-13) and CHALLENGE

applications.

response protocol.

52 of 65

4. A also derives KDEBUG

6. A sends AUTHORIZATION to [SHE](#page-6-4)

<span id="page-51-1"></span><sup>4</sup>See Chapter [4.12](#page-53-0) for the values of the constants

[SHE](#page-6-4).

*Note: The internal parts of* [SHE](#page-6-4) *may only be accessible to failure analysis systems if they have been explicitly activated by* [SHE](#page-6-4)*. Prior to* analyser *activation the analysis system has to be authenticated via the* MAST ER*\_*ECU*\_*KEY *and the internal memories of* [SHE](#page-6-4) *have to be*

In this chapter the term "failure analysis system" refers to low-level systems integrated by semiconductor manufacturers to analyse breakdowns. It does not include debugging of software

[SHE](#page-6-4) must be able to control the activation of internal failure analysis facilities. Regular debuggers that are available to developers (e.g. JTAG) may only cover the external interfaces of

2. A challenge-response protocol is used to unlock the internal failure analysis systems of [SHE](#page-6-4). The secret used in the debugging protocol is a key derived from MAS-

3. After successful authentication all internal memories of [SHE](#page-6-4) have to be deleted, except

The challenge-response protocol consists of the following steps. Prior to executing CMD\_DEBUG, the random number generator has to be initialized to allow for the challenge-

7. [SHE](#page-6-4) verifies AUTHORIZATION. In case of successful verification the internal memories

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

2. [SHE](#page-6-4) derives a key KDEBUG from MASTER\_ECU\_KEY and DEBUG\_KEY\_C

3. [SHE](#page-6-4) sends CHALLENGE to the entity A requesting debugger access

AUTHORIZATION = CMACKDEBUG(CHALLENGE |UID)

have to be deleted before the debugger access is activated.

To activate the internal failure analysis facilities, the following steps have to be executed:

1. Check if a write-protection bit is set, only proceed if no key is write-protected

The activation must only last until the next reset, i.e. the debugger has to be reactivated on

The activation must also work if the debugging or secure boot protection flag is set for MAS-

**Figure 4.11: Activation of internal debugging facilities**

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

every reset.

53 of 65

TER\_ECU\_KEY.

<span id="page-53-0"></span>**4.12 Constants used within SHE**

**Constant Value**

54 of 65

See Chapter [4.3.3.1](#page-13-0) for details on how the constants are constructed.

The constants are predefined to retain compatibility between different implementations of [SHE](#page-6-4).

**Table 4.2: Constant values used within SHE**

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

KEY\_UPDATE\_ENC\_C 0x01015348 45008000 00000000 000000B0 KEY\_UPDATE\_MAC\_C 0x01025348 45008000 00000000 000000B0 DEBUG\_KEY\_C 0x01035348 45008000 00000000 000000B0 PRNG\_KEY\_C 0x01045348 45008000 00000000 000000B0 PRNG\_SEED\_KEY\_C 0x01055348 45008000 00000000 000000B0 PRNG\_EXTENSION\_C 0x80000000 00000000 00000000 00000100

<span id="page-54-0"></span>**4.13 Examples and Test vectors**

convenience.

PLAINTEXT

CIPHERTEXT

KEY

KEY IV

**Block #1**

**Block #2**

**Block #3**

55 of 65

PLAINTEXT AES INPUT AES OUTPUT CIPHERTEXT

5

PLAINTEXT AES INPUT AES OUTPUT CIPHERTEXT

PLAINTEXT AES INPUT AES OUTPUT CIPHERTEXT

<span id="page-54-1"></span>**4.13.1 AES-128, ECB mode**

<span id="page-54-2"></span>**4.13.2 AES-128, CBC mode**

<span id="page-54-3"></span>**4.13.2.1 encryption**

To check the correct implementation of [SHE](#page-6-4), the following sub chapters contain examples for every cryptographic function and protocol of [SHE](#page-6-4). The test vectors of the referenced algorithms, i.e. [AES](#page-6-6) and [CMAC](#page-6-8), are taken from the cited specification documents and placed here for

> 00112233445566778899aabbccddeeff 000102030405060708090a0b0c0d0e0f 69c4e0d86a7b0430d8cdb78070b4c55a

> 2b7e151628aed2a6abf7158809cf4f3c 000102030405060708090a0b0c0d0e0f

> 6bc1bee22e409f96e93d7e117393172a 6bc0bce12a459991e134741a7f9e1925 7649abac8119b246cee98e9b12e9197d 7649abac8119b246cee98e9b12e9197d

> ae2d8a571e03ac9c9eb76fac45af8e51 d86421fb9f1a1eda505ee1375746972c 5086cb9b507219ee95db113a917678b2 5086cb9b507219ee95db113a917678b2

> 30c81c46a35ce411e5fbc1191a0a52ef 604ed7ddf32efdff7020d0238b7c2a5d 73bed6b8e3c1743b7116e69e22229516 73bed6b8e3c1743b7116e69e22229516

> > 5

— AUTOSAR CONFIDENTIAL —

5

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

4

f69f2445df4f9b17ad2b417be66c3710 8521f2fd3c8eef2cdc3da7e5c44ea206 3ff1caa1681fac09120eca307586e1a7 3ff1caa1681fac09120eca307586e1a7

2b7e151628aed2a6abf7158809cf4f3c 000102030405060708090a0b0c0d0e0f

7649abac8119b246cee98e9b12e9197d 7649abac8119b246cee98e9b12e9197d 6bc0bce12a459991e134741a7f9e1925 6bc1bee22e409f96e93d7e117393172a

5086cb9b507219ee95db113a917678b2 5086cb9b507219ee95db113a917678b2 d86421fb9f1a1eda505ee1375746972c ae2d8a571e03ac9c9eb76fac45af8e51

73bed6b8e3c1743b7116e69e22229516 73bed6b8e3c1743b7116e69e22229516 604ed7ddf32efdff7020d0238b7c2a5d 30c81c46a35ce411e5fbc1191a0a52ef

3ff1caa1681fac09120eca307586e1a7 3ff1caa1681fac09120eca307586e1a7 8521f2fd3c8eef2cdc3da7e5c44ea206 f69f2445df4f9b17ad2b417be66c3710

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

— AUTOSAR CONFIDENTIAL —

4

4

**Block #4**

KEY IV

**Block #1**

**Block #2**

**Block #3**

**Block #4**

56 of 65

CIPHERTEXT AES INPUT AES OUTPUT PLAINTEXT

CIPHERTEXT AES INPUT AES OUTPUT PLAINTEXT

CIPHERTEXT AES INPUT AES OUTPUT PLAINTEXT

CIPHERTEXT AES INPUT AES OUTPUT PLAINTEXT

PLAINTEXT AES INPUT AES OUTPUT CIPHERTEXT

<span id="page-55-0"></span>**4.13.2.2 decryption**

2b7e151628aed2a6abf7158809cf4f3c

7df76b0c1ab899b33e42f047b91b546f fbeed618357133667c85e08f7236a8de f7ddac306ae266ccf90bc11ee46d513b

6bc1bee22e409f96e93d7e117393172a 070a16b46b4d4144f79bdd9dd04a287c

6bc1bee22e409f96e93d7e117393172a ae2d8a571e03ac9c9eb76fac45af8e51

dfa66747de9ae63030ca32611497c827

6bc1bee22e409f96e93d7e117393172a ae2d8a571e03ac9c9eb76fac45af8e51

80000000000000000000000000000100 c7277a0dc1fb853b5f4d9cbd26be40c6

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

30c81c46a35ce411

<span id="page-56-1"></span>**4.13.2.4 Miyaguchi-Preneel compression function**

<span id="page-56-0"></span>**4.13.2.3 CMAC**

**Subkey generation**

**Example 1 (message**

**Example 2 (message**

CIPHK(0128)

**length 128 bit)**

**length 320 bit)**

PADDING STRING

MESSAGE OUTPUT

MESSAGE

OUTPUT

OUTPUT

57 of 65

M

KEY

K1 K2

000102030405060708090a0b0c0d0e0f 010153484500800000000000000000b0 118a46447a770d87828a69c222e2d17e

2b7e151628aed2a6abf7158809cf4f3c 6bc1bee22e409f96e93d7e117393172a

8abc8f6e2a8264fd38088be622ca0416 41f21213bca0434b3eb3bafcb0a19d74

41f21213bca0434b3eb3bafcb0a19d74 a1be019264992b2b725a4dd4c7767002 614aae8a7bb8fff31ac3230e6240506b

ae2d8a571e03ac9c9eb76fac45af8e51 7c92bea252d03015e4f5c2bca69a6f8a cf475ceb98f8ba6be1f55f97fdda9634

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

<span id="page-57-0"></span>**4.13.2.5 Key derivation**

<span id="page-57-1"></span>**4.13.2.6 Pseudo random generation/Seed generation**

K C

KDerived

SECRET\_KEY PRNG\_SEED

PRNG\_SEED\_KEY PRNG\_SEED (new)

PRNG\_STATE PRNG\_KEY

ENTROPY

58 of 65

PRNG\_STATE (new)

<span id="page-57-4"></span>**4.13.2.9 Extend seed**

PRNG\_SEED (ext) PRNG\_STATE (ext)

<span id="page-57-2"></span>**4.13.2.7 Calculate new seed**

<span id="page-57-3"></span>**4.13.2.8 Calculate new random value**

0f0e0d0c0b0a09080706050403020100 000102030405060708090a0b0c0d0e0f 010153484500800000000000000000b0 010253484500800000000000000000b0 000000000000000000000000000001

118a46447a770d87828a69c222e2d17e 2ebb2a3da62dbd64b18ba6493e9fbe22

00000000000000000000000000000141 2b111e2d93f486566bcbba1d7f7a9797 c94643b050fc5d4d7de14cff682203c3 b9d745e5ace7d41860bc63c2b9f5bb46

ed2de7864a47f6bac319a9dc496a788f ec9386fefaa1c598246144343de5f26a

00000000000000000000000000000141 b472e8d8727d70d57295e74849a27917 820d8d95dc11b4668878160cb2a4e23e

000102030405060708090a0b0c0d0e0f 000000000000000000000000000001 010353484500800000000000000000b0

40abdeab16de77b9599964b3d2dd7261 1b5f959633c8c39ec42e965132bcec9b 953cb601d8ffa1954795fab3cad72c53

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

4 (KEY\_1)

0000001

0

<span id="page-58-1"></span>**4.13.2.11 Failure analysis of SHE/Resetting SHE**

1 (MASTER\_ECU\_KEY)

<span id="page-58-0"></span>**4.13.2.10 Memory update protocol**

KEYNEW KEYAuthID

UID' ID AuthID CID' FID'

K1 K2

M1 M2

M3

K3 K4

M4

M5

UID'

59 of 65

MASTER\_ECU\_KEY

DEBUG\_KEY\_C

AUTHORIZATION

CHALLENGE KDEBUG

KEY\_UPDATE\_ENC\_C KEY\_UPDATE\_MAC\_C

<span id="page-59-1"></span><span id="page-59-0"></span>**4.14 Overview Tables**

Write-protection

SECRET\_KEY X

Secure

 boot failure

Debugger

MASTER\_ECU\_KEY X X X X X 160 BOOT\_MAC\_KEY X X X X 159 BOOT\_MAC X X X X 159 KEY\_<n> X X X X X X 161 PRNG\_SEED 128 RAM\_KEY X 129 PRNG\_KEY 128 PRNG\_STATE 128

[5](#page-59-2) X

<span id="page-59-2"></span><sup>5</sup>SECRET\_KEY inherits its protection flags from MASTER\_ECU\_KEY

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

60 of 65

**Table 4.3: Information to be stored with keys**

UID 120

Wildcard

Key usage

Plain key

[5](#page-59-2) 128

 UID

activation

AUTOSAR FO R19-11

Counter

Overall

 data [Bit]

<span id="page-60-0"></span>CMD\_ENC\_ECB

BOOT\_MAC\_KEY X

BOOT\_MAC o

[6](#page-60-1) X [6](#page-60-1) X [6](#page-60-1) X [6](#page-60-1) X [6](#page-60-1) X [6](#page-60-1) X/o

PRNG\_STATE o

SECRET\_KEY X X X

<span id="page-60-1"></span><sup>6</sup>Depending on the key usage flag, see Chapter [4.4.1.5](#page-17-0)

MAS-

TER\_ECU\_KEY

PRNG\_SEED

**the function)**

61 of 65

KEY\_<n> X

CMD\_ENC\_CBC

CMD\_DEC\_ECB

CMD\_DEC\_CBC

CMD\_GENERATE\_MAC

CMD\_VERIFY\_MAC

CMD\_LOAD\_KEY

X/o

X/o

RAM\_KEY X X X X X X o o X o PRNG\_KEY o X X

**Table 4.4: Memory usage by functions (X: used by the function, o: can be modified by**

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

UID X X

CMD\_LOAD\_PLAIN\_KEY

CMD\_EXPORT\_RAM\_KEY

CMD\_INIT\_RNG

X/o

X/o

X/o

CMD\_EXTEND\_SEED

CMD\_RND

CMD\_SECURE\_BOOT

X/o

CMD\_BOOT\_FAILURE

CMD\_BOOT\_OK

CMD\_GET\_STATUS

X o

o o

CMD\_GET\_ID

X

CMD\_CANCEL

CMD\_DEBUG

X/o

o

o

o

non-volatile volatile ROM

RAM\_KEY

PRNG\_KEY

PRNG\_STATE

SECRET\_KEY

UID

(plaintext)

<span id="page-61-0"></span>**Slot to update**

PRNG\_SEED

PRNG\_KEY PRNG\_STATE SECRET\_KEY

UID

62 of 65

MASTER\_ECU\_KEY X

BOOT\_MAC\_KEY X X BOOT\_MAC X X

KEY\_<n> X X

MASTER\_ECU\_KEY

BOOT\_MAC\_KEY

BOOT\_MAC

RAM\_KEY X X X

**Table 4.5: Memory update policy**

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

KEY\_<n>

PRNG\_SEED

ERC\_NO\_ERROR

63 of 65

ERC\_SEQUENCE\_ERROR

ERC\_KEY\_NOT\_AVAILABLE

ERC\_KEY\_INVALID

CMD\_ENC\_ECB X X X X X X X (X) CMD\_ENC\_CBC X X X X X X X (X) CMD\_DEC\_ECB X X X X X X X (X) CMD\_DEC\_CBC X X X X X X X (X) CMD\_GENERATE\_MAC X X X X X X X (X) CMD\_VERIFY\_MAC X X X X X X X (X) CMD\_LOAD\_KEY X X X X X X X X X (X) CMD\_LOAD\_PLAIN\_KEY X X X (X) CMD\_EXPORT\_RAM\_KEY X X X X (X) CMD\_INIT\_RNG X X X X (X) CMD\_EXTEND\_SEED X X X X X (X) CMD\_RND X X X X X (X) CMD\_SECURE\_BOOT X X X X X (X) CMD\_BOOT\_FAILURE X X X X (X) CMD\_BOOT\_OK X X X X (X) CMD\_GET\_STATUS X (X) CMD\_GET\_ID X X X X X (X) CMD\_CANCEL X (X) CMD\_DEBUG X X X X X X X (X) **Table 4.6: Error codes returned by the single functions**

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

ERC\_KEY\_EMPTY

ERC\_NO\_SECURE\_BOOT

ERC\_KEY\_WRITE\_PROTECTED

ERC\_KEY\_UPDATE\_ERROR

ERC\_RNG\_SEED

ERC\_NO\_DEBUUGGING

ERC\_BUSY

ERC\_MEMORY\_FAILURE

ERC\_GENERAL\_ERROR

Write-protection

CMD\_ENC\_ECB X X X X CMD\_ENC\_CBC X X X X CMD\_DEC\_ECB X X X X CMD\_DEC\_CBC X X X X CMD\_GENERATE\_MAC X X X X CMD\_VERIFY\_MAC X X X X

CMD\_EXPORT\_RAM\_KEY X X X

CMD\_SECURE\_BOOT X X

CMD\_GET\_ID X

**Table 4.7: Functions affected by security bits**

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions

CMD\_LOAD\_KEY X X

CMD\_LOAD\_PLAIN\_KEY

CMD\_BOOT\_FAILURE

CMD\_DEBUG X

CMD\_INIT\_RNG CMD\_EXTEND\_SEED

CMD\_BOOT\_OK CMD\_GET\_STATUS

CMD\_CANCEL

<span id="page-63-0"></span><sup>7</sup>Only if ID = IDRAM\_KEY, see Chapter [4.9.1](#page-40-1)

64 of 65

<span id="page-63-1"></span><sup>8</sup>Empty state is checked for AuthID, see Chapter [4.9.1](#page-40-1)

CMD\_RND

Secure

[7](#page-63-0) X

 boot

Debugger

Wildcard

Key usage

[7](#page-63-0) X X

Plain

Empty

[8](#page-63-1)

 state

 key

 UID

activation

failure

<span id="page-64-0"></span>**A Appendix**

65 of 65

— AUTOSAR CONFIDENTIAL —

Document ID 948: AUTOSAR\_TR\_SecureHardwareExtensions