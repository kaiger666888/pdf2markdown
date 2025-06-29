**Document Title** List of known Issues of Secure

**Document Change History**

1 of 5 Document ID 971: AUTOSAR\_FO\_TR\_ListOfKnownIssuesSecureHardwareExtensions

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 971

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

Hardware Extensions

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• This is a republication of "Errata and amendments to SHE v1.1, rev439" from

TOSAR\_TR\_SecureHardwareExtensions

2009-10-16 applicable to AU-

• Initial release.

Extensions

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 5 Document ID 971: AUTOSAR\_FO\_TR\_ListOfKnownIssuesSecureHardwareExtensions

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Extensions

**List of known Issues of Secure Hardware Extensions**

1 2009-07-31 erratum CMD\_EXPORT\_RAM\_KEY can also

**No. Date Severity Problem Description Location**

ERC\_KEY\_NOT\_AVAILABLE.

*Note: The description of the command and the overview table were missing the*

ERC\_KEY\_NOT\_AVAILABLE since key

*Note: The description of the command and the overview table indicate an error code that cannot be emitted by the*

protection flags are not evaluated

*Note: The command also needs to access the UID to calculate the messages. The referenced table is*

*missing the corresponding information (X*

not to be set if the secure boot failed, see

non-local clock gating etc.: whenever the CPU, a memory or SHE enters a power saving mode, the status register bit SREG.BOOT\_OK has to be cleared (Figure 4.10: non-standard boot flow)

Figure [1](#page-4-0) of this errata sheet for a

saving modes, e.g., power gating,

*Note: The specification defines a non-standard boot flow as every boot*

*mechanism is not started due to special configurations. This includes boot strap over external interfaces, special reset vectors etc. This issue specifically classifies power down modes as*

*non-standard boot flows, and names the* 5

*method where the secure boot*

5

3 of 5 Document ID 971: AUTOSAR\_FO\_TR\_ListOfKnownIssuesSecureHardwareExtensions

issue error code

*information.*

*command.*

*= used by function).*

corrected flow chart.

3 2009-07-31 erratum CMD\_EXPORT\_RAM\_KEY reads UID

4 2009-07-31 erratum The flag SREG.EXT\_DEBUGGER has

5 2009-08-28 detailing Behavior of secure boot status in power

2 2009-07-31 erratum CMD\_GET\_ID may not issue error code

Extensions

AUTOSAR FO R24-11

Section 4.7.9 Table 4.6

Section 4.7.17 Table 4.6

Table 4.4

Figure 4.10

Section 4.10

4

*secure boot mechanism.*

6 2009-08-28 amend-

ment

4 *critical parts of the system to provide detailed understanding which parts of the system need to be protected by the*

*Note: To allow a flexible usage of SHE this flag may optionally be introduced to allow for secure booting after power saving modes. However, implementing this flag means to always execute the CPU's ROM code after wake-up and perform a regular secure boot as described in Section 4.10. If the microcontroller implements the enforcement of authentic software (cf. Section 4.10.5) and it is intended to be used in scenarios with periodically executed software checking for wake-up*

*of the complete system, the*

*the security of the secure boot*

5

4 of 5 Document ID 971: AUTOSAR\_FO\_TR\_ListOfKnownIssuesSecureHardwareExtensions

*intended scope.*

*mechanism.*

*microcontroller should provide a memory protection unit capable to limit the system access of executed wake-up monitor to its*

*Using the power-down modes in systems that enforce the execution of authentic software (cf. Section 4.10.5) requires a careful system design to not undermine*

The system may provide an optional configuration bit to enable/disable another secure boot process when waking up from power saving modes. Default behavior is to not do a secure boot upon wakeup. The flag has to be stored outside of SHE, similar to the flag to configure sequential/parallel boot measurement (cf. Section 4.10.2). If the enforcement of authentic software is implemented and configured (cf. Section 4.10.5) the flag has to be one-time-programmable.

Extensions

Section 4.10

4

software and processes."

**List of known Issues of Secure Hardware Extensions**

<span id="page-4-0"></span>**Figure 1: Correction of boot flow chart**

5 of 5 Document ID 971: AUTOSAR\_FO\_TR\_ListOfKnownIssuesSecureHardwareExtensions

solve all security flaws by simply adding it

supported by the application software and processes." has to be "Beware that SHE will not solve all security flaws by simply adding it to a microcontroller but it can help to increase the security level. For this it has to be supported by the application

to a microcontroller. It has to be

7 2009-10-13 erratum The statement "Beware that SHE will not

Extensions

Section 4.1