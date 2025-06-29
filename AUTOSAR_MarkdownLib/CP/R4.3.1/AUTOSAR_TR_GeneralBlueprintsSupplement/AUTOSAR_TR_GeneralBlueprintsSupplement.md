general blueprints for AUTOSAR

• Extend description of FIX\_AXIS • Include Mentioned Class Tables

• Composition of Blueprint artifacts • Include Test Case Blueprint artifacts

• Extended Blueprint artifacts

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

• Initial Release

**Document Title** Supplementary material of

**Document Change History**

— AUTOSAR CONFIDENTIAL —

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 682

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

1 of 65

2 of 65

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

3 of 65

writing from the publisher.

[1 Introduction](#page-5-0) 6

[2 Overview General Blueprints](#page-6-0) 7

[3 Visualization of SwRecordLayouts](#page-10-0) 11

[4 Additional SwRecordLayouts](#page-47-0) 48

[A Mentioned Class Tables](#page-48-0) 49

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

[3.1 Record Layout: Distr](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [3.2 Curves](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [3.2.1 Record Layout: Cur](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . 13 [3.2.2 Record Layout: IntCur](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . 15 [3.2.3 Record Layout: FixIntCur](#page-16-0) . . . . . . . . . . . . . . . . . . . . 17 [3.3 Maps](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.3.1 Definition of Indexing](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . 18 [3.3.2 Transform Logical View in Memory Representation](#page-19-0) . . . . . . 20 [3.3.3 Record Layout: Map](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . 22 [3.3.4 Record Layout: IntMap](#page-23-0) . . . . . . . . . . . . . . . . . . . . . 24 [3.3.5 Record Layout: IntMap 3 x 4](#page-28-0) . . . . . . . . . . . . . . . . . . 29 [3.3.6 Record Layout: FixIntMap](#page-30-0) . . . . . . . . . . . . . . . . . . . . 31 [3.4 Record Layout: Value and ValueBlock](#page-33-0) . . . . . . . . . . . . . . . . . . 34 [3.5 Multidimensional Arrays](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [3.5.1 Definition of Indexing](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . 36 [3.5.2 Record Layout: Cuboid](#page-36-0) . . . . . . . . . . . . . . . . . . . . . 37 [3.5.3 Record Layout: Cube\\_4 and Cube\\_5](#page-40-0) . . . . . . . . . . . . . 41

[2.1 AUTOSAR\\_MOD\\_BSWServiceInterfaces\\_Blueprint](#page-6-1) . . . . . . . . . . . 7 [2.2 AUTOSAR\\_MOD\\_BswModuleEntrys\\_Blueprint](#page-6-2) . . . . . . . . . . . . . 7 [2.3 AUTOSAR\\_MOD\\_BswServiceInterfacesMapping\\_Blueprint](#page-6-3) . . . . . . 7 [2.4 AUTOSAR\\_MOD\\_IFL\\_RecordLayout\\_Blueprint](#page-7-0) . . . . . . . . . . . . . 8 [2.5 AUTOSAR\\_MOD\\_IFX\\_RecordLayout\\_Blueprint](#page-7-1) . . . . . . . . . . . . . 8 [2.6 AUTOSAR\\_MOD\\_Cube\\_RecordLayout\\_Blueprint](#page-7-2) . . . . . . . . . . . . 8 [2.7 AUTOSAR\\_MOD\\_MemoryMapping\\_SwAddrMethods\\_Blueprint](#page-7-3) . . . . 8 [2.8 AUTOSAR\\_MOD\\_SWCServiceRelatedInterfaces\\_Blueprint](#page-7-4) . . . . . . 8 [2.9 AUTOSAR\\_TR\\_PredefinedNames\\_Blueprint](#page-7-5) . . . . . . . . . . . . . . . 8 [2.10 AUTOSAR\\_TP\\_FormulaLanguage\\_TestCase\\_Blueprint](#page-7-6) . . . . . . . . 8 [2.11 Composition of Blueprints](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Table of Contents**

4 of 65

**Bibliography**

<span id="page-4-0"></span>[1] Standardization Template

AUTOSAR\_SWS\_IFLLibrary

AUTOSAR\_SWS\_IFXLibrary

<span id="page-4-4"></span>[5] Specification of Memory Mapping

<span id="page-4-5"></span>[6] Specification of NVRAM Manager

<span id="page-4-6"></span>[7] Software Component Template

<span id="page-4-7"></span>[8] Predefined Names in AUTOSAR

5 of 65

AUTOSAR\_TR\_PredefinedNames

AUTOSAR\_SWS\_MemoryMapping

AUTOSAR\_SWS\_NVRAMManager

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-4-1"></span>[2] Basic Software Module Description Template

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-4-2"></span>[3] Specification of Floating Point Interpolation Routines

<span id="page-4-3"></span>[4] Specification of Fixed Point Interpolation Routines

AUTOSAR\_TPS\_SoftwareComponentTemplate

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

This technical report provides additional information to existing blueprints.

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

<span id="page-5-0"></span>**1 Introduction**

6 of 65

The General Blueprints are provided in auxiliary package

<span id="page-6-0"></span>**2 Overview General Blueprints**

AUTOSAR\_MOD\_GeneralBlueprints. Currently it contains

• AUTOSAR\_MOD\_BswModuleEntrys\_Blueprint

• AUTOSAR\_MOD\_IFL\_RecordLayout\_Blueprint

• AUTOSAR\_MOD\_IFX\_RecordLayout\_Blueprint

• AUTOSAR\_TR\_PredefinedNames\_Blueprint

based on the BSW UML Model.

7 of 65

• AUTOSAR\_MOD\_Cube\_RecordLayout\_Blueprint

• AUTOSAR\_MOD\_BSWServiceInterfaces\_Blueprint

• AUTOSAR\_MOD\_BswServiceInterfacesMapping\_Blueprint

• AUTOSAR\_MOD\_MemoryMapping\_SwAddrMethods\_Blueprint

<span id="page-6-1"></span>**2.1 AUTOSAR\_MOD\_BSWServiceInterfaces\_Blueprint**

The AUTOSAR\_MOD\_BSWServiceInterfaces\_Blueprint provides for a variety of BSW modules blueprinted specification of their Standardized AUTOSAR Interfaces which consists of [ClientServerInterface](#page-53-0)s, [ModeDeclarationGroup](#page-57-0)s, [ModeSwitchInterface](#page-58-0)s, [SenderReceiverInterface](#page-58-1)s and [ServiceSwCompo](#page-59-0)[nentType](#page-59-0)s. Inside these blueprints also the [BlueprintPolicy](#page-48-1) is used. A detailed description of the [BlueprintPolicy](#page-48-1) is given in [\[1\]](#page-4-0). The ARXML file is generated

The AUTOSAR\_MOD\_BswModuleEntrys\_Blueprint provides blueprints of the

<span id="page-6-3"></span>**2.3 AUTOSAR\_MOD\_BswServiceInterfacesMapping\_Blueprint**

The AUTOSAR\_MOD\_BswServiceInterfacesMapping\_Blueprint provides blueprints of the mapping per client-server-interface [ClientServerInterfaceToBswMod-](#page-54-0)

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

• AUTOSAR\_MOD\_SWCServiceRelatedInterfaces\_Blueprint

• AUTOSAR\_TP\_FormulaLanguage\_TestCase\_Blueprint.

<span id="page-6-2"></span>**2.2 AUTOSAR\_MOD\_BswModuleEntrys\_Blueprint**

[BswModuleDescription](#page-48-2)s and [BswModuleEntry](#page-51-0)s based on [\[2\]](#page-4-1).

[uleEntryBlueprintMapping](#page-54-0)s based on [\[1\]](#page-4-0).

<span id="page-7-0"></span>**2.4 AUTOSAR\_MOD\_IFL\_RecordLayout\_Blueprint**

<span id="page-7-1"></span>**2.5 AUTOSAR\_MOD\_IFX\_RecordLayout\_Blueprint**

[polationRoutineMappingSet](#page-56-0)s and [SwRecordLayout](#page-60-0)s based on [\[3\]](#page-4-2).

[polationRoutineMappingSet](#page-56-0)s and [SwRecordLayout](#page-60-0)s based on [\[4\]](#page-4-3).

<span id="page-7-2"></span>**2.6 AUTOSAR\_MOD\_Cube\_RecordLayout\_Blueprint**

[SwRecordLayout](#page-60-0)s for cuboids.

[Keyword](#page-56-1)s according to [\[1\]](#page-4-0).

8 of 65

blueprints of the [SwAddrMethod](#page-59-1)s based on [\[5\]](#page-4-4).

[NvBlockSwComponentType](#page-58-2)s as described in [\[7\]](#page-4-6).

<span id="page-7-5"></span>**2.9 AUTOSAR\_TR\_PredefinedNames\_Blueprint**

fined test cases to validate the formula language expressions.

The AUTOSAR\_MOD\_IFL\_RecordLayout\_Blueprint provides blueprints of the [Inter-](#page-56-0)

The AUTOSAR\_MOD\_IFX\_RecordLayout\_Blueprint provides blueprints of the [Inter-](#page-56-0)

The AUTOSAR\_MOD\_Cube\_RecordLayout\_Blueprint provides blueprints of

<span id="page-7-3"></span>**2.7 AUTOSAR\_MOD\_MemoryMapping\_SwAddrMethods\_Blueprint**

The AUTOSAR\_MOD\_MemoryMapping\_SwAddrMethods\_Blueprint provides

<span id="page-7-4"></span>**2.8 AUTOSAR\_MOD\_SWCServiceRelatedInterfaces\_Blueprint**

The AUTOSAR\_MOD\_SWCServiceRelatedInterfaces\_Blueprint provides blueprints of the [ClientServerInterface](#page-53-0)s derived from the Standardized AUTOSAR Interfaces of the NVRAM Manager [\[6\]](#page-4-5). Those [ClientServerInterface](#page-53-0)s are used for

The AUTOSAR\_TR\_PredefinedNames\_Blueprint provides various predefined names used in AUTOSAR models and documents [\[8\]](#page-4-7). They are available as blueprints based on AUTOSAR XML model. In this model, the predefined names are represented as

The AUTOSAR\_TP\_FormulaLanguage\_TestCase\_Blueprint provides various prede-

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

<span id="page-7-6"></span>**2.10 AUTOSAR\_TP\_FormulaLanguage\_TestCase\_Blueprint**

The blueprints are composed by different elements which can be applied use case

[BswModuleDescription](#page-48-2)

AUTOSAR\_MOD\_BswServiceInterfaces\_Blueprint x x x x x

AUTOSAR\_MOD\_BswModuleEntrys\_Blueprint x x AUTOSAR\_MOD\_BswServiceInterfacesMapping\_Blueprint x AUTOSAR\_MOD\_SWCServiceRelatedInterfaces\_Blueprint x

They are listed due to completeness.

9 of 65

AUTOSAR\_MOD\_BswServiceDataTypes\_Blueprint x x x AUTOSAR\_MOD\_CommonDataTypes\_Blueprint x x x AUTOSAR\_MOD\_BswDataTypes\_Blueprint x x x

**Table 2.1: Overview Blueprint Elements**

Note: The AUTOSAR\_MOD\_SWCServiceRelatedInterfaces\_Blueprint, AUTOSAR\_MOD\_BswServiceDataTypes\_Blueprint, AUTOSAR\_MOD\_CommonData Types\_Blueprint and AUTOSAR\_MOD\_BswDataTypes\_Blueprint are still not available.

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

[BswModuleEntry](#page-51-0)

 [ClientServerInterface](#page-53-0)

[ClientServerInterfaceToBswModuleEntryBlueprintMapping](#page-54-0)

[CompuMethod](#page-54-1)

[DataConstr](#page-55-0)

 [ImplementationDataType](#page-55-1)

[ModeDeclarationGroup](#page-57-0)

[ModeSwitchInterface](#page-58-0)

[SenderReceiverInterface](#page-58-1)

[ServiceSwComponentType](#page-59-0)

<span id="page-8-1"></span>specific. Table [2.1](#page-8-1) provides an overview of the elements decribed by blueprints.

<span id="page-8-0"></span>**2.11 Composition of Blueprints**

AUTOSAR\_MOD\_BswServiceInterface\_Blueprint

1

1

«input»

«input»

«input»

«input»

«input»

«input»

«input»

**Figure 2.1: Composition of different tables based on blueprints**

— AUTOSAR CONFIDENTIAL —

«input»

AUTOSAR\_MOD\_GeneralBlueprints

AUTOSAR\_MOD\_BswServiceDataTypes\_Blueprint

1

1

1

1

1

1

Common Blueprint AUTOSAR\_MOD\_BswModuleEntrys\_Blueprint

AUTOSAR\_MOD\_CommonDataTypes\_Blueprint

AUTOSAR\_MOD\_BswDataTypes\_Blueprint

AUTOSAR\_MOD\_BswServiceInterfaces

Mapping\_Blueprint

10 of 65

Compose Complete Service Interface Table

Compose Complete Module Entrys Table

Compose Complete Service Interface Mapping Table

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

AUTOSAR CP Release 4.3.1

Complete Module Entrys Table (Model Representation)

1

Complete Service Interface Mapping Table (Model Representation)

1

«input»

Complete Service Interface Table (Model Representation)

 «output» 1

 «output» 1

«input»

 «output» 1

<span id="page-10-0"></span>**3 Visualization of SwRecordLayouts**

graphical elements are illustrated in figure [3.1.](#page-10-2)

The visualization of the [SwRecordLayout](#page-60-0)s follows a unique representation. The used

<span id="page-10-2"></span>**Figure 3.1: Legend of used graphical elements**

The logical view represents the definitive elements as number of sampling points, axis elements and data values. The data values are arranged according to the applicable dimension. Curves are visualized one dimensional (e.g. one column, see figure [3.7\)](#page-14-1).

The memory representation illustrates the storage of values in linear memory. In case the [SwRecordLayout](#page-60-0) defines also the elements as number of sampling points and axis elements (blue rectangle) the memory representation starts with these. Subsequently the storage of data values follows (orange rectangle). In case the [SwRecord-](#page-60-0)[Layout](#page-60-0) does not define the elements as number of sampling points and axis elements

The ARXML representation lists the significant part of the ARXML file describing the

This chapter describes the record layout for distributed data point search. This means that this [SwRecordLayout](#page-60-0) describes only the number of sampling points and the axis values. It does not describe any values. In this case several curves can used the same

The figure [3.2](#page-11-0) illustrates the logical view of the [SwRecordLayout](#page-60-0) Distr. Nx represents the standardized value of [SwRecordLayoutV](#page-63-0).[swRecordLayoutVProp](#page-64-0) and is documented in [TPS\_SWCT\_01489]. In the scope of this example the value COUNT is

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

Maps are visualized in a two dimensional matrix, see figure [3.19\)](#page-24-0).

the memory representation starts with the storage of data values.

[SwRecordLayout](#page-60-0).

Logical view:

used.

11 of 65

<span id="page-10-1"></span>**3.1 Record Layout: Distr**

axis (distributed data points), see figure [3.3.](#page-12-2)

<span id="page-11-0"></span>**Figure 3.2: Distr Logical View**

Due to the fact that the number of sampling points and the axis values (content of this record layout definition) are not stored in memory without any curve definition no

**Listing 3.1: Record Layout: Distr\_s16 in ARXML representation**

**<SHORT-NAME NAME-PATTERN=**"{blueprintName}"**>**Distr\_s16**</SHORT-NAME>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**N**</SHORT-LABEL>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**X**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ SwBaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**1**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ SwBaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**1**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**COUNT**</SW-RECORD-LAYOUT-V-PROP>**

Extract of the record layout Distr\_s16 from AUTOSAR\_MOD\_IFX\_RecordLayout\_Blueprint.arxml.

Memory representation:

ARXML representation:

**<SW-RECORD-LAYOUT>**

memory representation is defined.

**<!-- SW-RECORD-LAYOUT: Distr\_s16 -->**

**<SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP>**

**</SW-RECORD-LAYOUT>**

12 of 65

**<CATEGORY>**INDEX\_INCR**</CATEGORY>**

Different curves can be assigned to one distribution.

<span id="page-12-2"></span>**Figure 3.3: Curves assigned to Distribution Logical View**

Both curves use the same distribution (AXIS 1), e.g. illustrated by the purple-dotted lines (x value 25) with different values (AXIS 0), curve values (y values 65 and 15).

**Figure 3.4: Curves assigned to same Distribution**

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

<span id="page-12-0"></span>**3.2 Curves**

Logical view:

13 of 65

<span id="page-12-1"></span>**3.2.1 Record Layout: Cur**

This chapter describes the record layout for a curve.

The figure [3.5](#page-13-0) illustrates the logical view of the [SwRecordLayout](#page-60-0) Cur. The number of sampling points (Nx) and the elements of [AXIS 1] are not defined inside this [SwRecordLayout](#page-60-0). The [SwRecordLayoutGroup](#page-60-1) with the [shortLabel](#page-61-0) Val is shown

<span id="page-13-0"></span>**Figure 3.5: Cur Logical View**

**Figure 3.6: Cur Memory Representation**

**Listing 3.2: Record Layout: Cur\_s16 in ARXML representation**

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

Extract of the record layout Cur\_s16 from AUTOSAR\_MOD\_IFX\_RecordLayout\_Blueprint.arxml.

The [SwRecordLayout](#page-60-0) Cur illustrated in figure [3.5](#page-13-0) is stored as follows:

This means that the data is stored in direction of columns ([1],[2],[3], ...).

**<SHORT-NAME NAME-PATTERN=**"{blueprintName}"**>**Cur\_s16**</SHORT-NAME>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Val**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**X**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

in the lower part.

Memory representation:

ARXML representation:

**<SW-RECORD-LAYOUT>**

14 of 65

**<!-- SW-RECORD-LAYOUT: Cur\_s16 -->**

**<CATEGORY>**COLUMN\_DIR**</CATEGORY>**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ SwBaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**0**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP> <SW-RECORD-LAYOUT-V-INDEX>**X**</SW-RECORD-LAYOUT-V-INDEX>**

This chapter describes the record layout for a curve with integrated data point search. This means that this [SwRecordLayout](#page-60-0) represents a complete curve with number of sampling points, number of axis and values. It describes all elements of the curve.

The figure [3.7](#page-14-1) illustrates the logical view of the [SwRecordLayout](#page-60-0) IntCur. Nx represents the number of sampling points and is given by the standardized value of [SwRecordLayoutV](#page-63-0).[swRecordLayoutVProp](#page-64-0). In the scope of this example the value COUNT is used. The [SwRecordLayoutGroup](#page-60-1) with the [shortLabel](#page-61-0) Val is shown in the lower part. Its elements are indexed by [AXIS 1] from value (AXIS 1: = 1) to value

<span id="page-14-1"></span>**Figure 3.7: IntCur Logical View**

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

The [SwRecordLayout](#page-60-0) IntCur illustrated in figure [3.7](#page-14-1) is stored as follows:

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP>**

<span id="page-14-0"></span>**3.2.2 Record Layout: IntCur**

(AXIS 1: = -1) there -1 gives the last value.

**</SW-RECORD-LAYOUT>**

Logical view:

Memory representation:

15 of 65

**Figure 3.8: IntCur Memory Representation**

Extract of the record layout IntCur\_s16\_s8 from

**Listing 3.3: Record Layout: IntCur\_s16\_s8 in ARXML representation**

**<SHORT-NAME NAME-PATTERN=**"{blueprintName}"**>**IntCur\_s16\_s8**</SHORT-NAME>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**N**</SHORT-LABEL>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**X**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**X**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ SwBaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**1**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Val**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**0**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ SwBaseTypes\_Blueprint/sint8**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**0**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP> <SW-RECORD-LAYOUT-V-INDEX>**X**</SW-RECORD-LAYOUT-V-INDEX>**

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ SwBaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**1**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**COUNT**</SW-RECORD-LAYOUT-V-PROP>**

This means that the data is stored in direction of columns ([1],[2],[3], ...).

AUTOSAR\_MOD\_IFX\_RecordLayout\_Blueprint.arxml.

**<!-- SW-RECORD-LAYOUT: IntCur\_s16\_s8 -->**

**<CATEGORY>**INDEX\_INCR**</CATEGORY>**

**<CATEGORY>**COLUMN\_DIR**</CATEGORY>**

ARXML representation:

**<SW-RECORD-LAYOUT>**

**<SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP>**

16 of 65

This chapter describes the record layout for a curve with fixed axis points. Fixed axis exist in three categories: FIX\_AXIS\_PAR, FIX\_AXIS\_PAR\_DIST and

The number of sampling points (Nx), the Offset, the shift and the distance values are

**Figure 3.9: FIX\_AXIS\_PAR (left), FIX\_AXIS\_PAR\_DIST (middle), FIX\_AXIS\_PAR\_LIST**

The figure [3.10](#page-16-1) illustrates the logical view of the [SwRecordLayout](#page-60-0) FixIntCur. The [SwRecordLayoutGroup](#page-60-1) with the [shortLabel](#page-61-0) Val is shown in the lower part. Its elements are indexed by virtual [AXIS 1] which is fixed and of category FIX\_AXIS\_PAR

**Figure 3.10: FixIntCur Logical View**

— AUTOSAR CONFIDENTIAL —

<span id="page-16-1"></span>Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

These values are not defined inside [SwRecordLayout](#page-60-0)s with fixed axis points.

**</SW-RECORD-LAYOUT>**

**(right)**

17 of 65

Logical view:

<span id="page-16-0"></span>**3.2.3 Record Layout: FixIntCur**

FIX\_AXIS\_PAR\_LIST, see [TPS\_SWCT\_01748] in [\[7\]](#page-4-6).

and not defined inside this [SwRecordLayout](#page-60-0).

represented in the following chapters by these logical views:

The [SwRecordLayout](#page-60-0) FixIntCur illustrated in figure [3.10](#page-16-1) is stored as follows:

This means that the data is stored in direction of columns ([1],[2],[3], ...).

AUTOSAR\_MOD\_IFX\_RecordLayout\_Blueprint.arxml.

**<!-- SW-RECORD-LAYOUT: FixIntCur\_s16\_s16 -->**

**<CATEGORY>**COLUMN\_DIR**</CATEGORY>**

**Figure 3.11: FixIntCur Memory Representation**

Extract of the record layout FixIntCur\_s16\_s16 from

**Listing 3.4: Record Layout: FixIntCur\_s16\_s16 in ARXML representation**

**<SHORT-NAME NAME-PATTERN=**"{blueprintName}"**>**FixIntCur\_s16\_s16**</SHORT-NAME>**

To understand the visualization of [SwRecordLayout](#page-60-0)s it is important to set-up a common understanding of the used indexing. There is the indexing used by matrix definition in linear algebra and by cartesian coordinate systems. In linear algebra a matrix A(m,n)

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Val**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**X**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ SwBaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**0**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP> <SW-RECORD-LAYOUT-V-INDEX>**X**</SW-RECORD-LAYOUT-V-INDEX>**

Memory representation:

ARXML representation:

**<SW-RECORD-LAYOUT>**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP>**

<span id="page-17-1"></span>**3.3.1 Definition of Indexing**

is defined by the row index (m) and the column index (n).

**</SW-RECORD-LAYOUT>**

<span id="page-17-0"></span>**3.3 Maps**

18 of 65

<span id="page-18-0"></span>**Figure 3.12: Linear Algebra Matrix**

The cartesian coordinate system which is used by AUTOSAR and ASAM assigns AXIS 2 (AXIS\_PTS\_Y) to the row index (m) and AXIS 1 (AXIS\_PTS\_X) to the column index (n). This is the essential point in the transformation from indexing in matrix definition to the representation in cartesian coordinate system. The matrix element a(2,3) in figure [3.12](#page-18-0) is represented in the cartesian coordinate system in figure [3.13](#page-18-1) by (AXIS 1)

<span id="page-18-1"></span>**Figure 3.13: Cartesian Coordinate System**

Based on this transformation definition the following visualization of [SwRecordLay](#page-60-0)[out](#page-60-0)s shall improve a better common understanding of the provided [SwRecordLay-](#page-60-0)

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

x = 3 and (AXIS 2) y = 2.

[out](#page-60-0)s.

19 of 65

<span id="page-19-0"></span>**3.3.2 Transform Logical View in Memory Representation**

in [3.3.1.](#page-17-1)

The logical view is represented by m-by-n matrix (two dimensional matrix) as described

**Figure 3.14: Matrix Representation**

Each element of a matrix is denoted by an index with two subscripts [AXIS 2, AXIS 1]. For instance, [2,3] represents the element at the second row (AXIS 2) and third column (AXIS 1) of a matrix. The index of the matrix can be transformed to the memory

• storage of array values in column-major order in linear memory -> COLUMN\_DIR

, a multidimensional array in linear memory is organized such

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

• storage of array values in row-major order in linear memory -> ROW\_DIR

<span id="page-19-1"></span><sup>1</sup>The scientific programming language Fortran uses column-major ordering.

that columns are stored one after the other. The first element of the first column [1,1] is selected and then inside this column all elements will iterate up to the last element [-1,1] (indicated by the red arrow in figure [3.15\)](#page-20-0). The last element is defined in [SwRecord-](#page-60-0)[Layout](#page-60-0) by '-1'. Afterwards the first element of the second column [1,2] is selected and

— AUTOSAR CONFIDENTIAL —

representation in two different ways:

the iteration starts again as in the first column.

In column-major order[1](#page-19-1)

20 of 65

<span id="page-20-0"></span>**Figure 3.15: Transformation Matrix in column-major order**

This listing illustrates two nested FOR-loops in case of column-major order whereas

the outer loop iterates over AXIS 1 and the inner loop iterates over AXIS 2.

iteration along column (AXIS 2 iterates, AXIS 1 is fixed !)

rows are stored one after the other. The first element of the first row [1,1] is selected and then inside this row all elements will iterate up to the last element [1,-1] (indicated by the blue arrow in figure [3.16\)](#page-21-1). Afterwards the first element of the second row [2,1] is

— AUTOSAR CONFIDENTIAL —

, a multidimensional array in linear memory is organized such that

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

iteration along row (AXIS 1 iterates, AXIS 2 is fixed !)

(select row element; outer loop)

start with first element (AXIS 1: = 1)

(select column element; inner loop)

start with first element (AXIS 2: = 1)

end with last element (AXIS 2: = -1)

selected and the iteration starts again as in the first row.

<span id="page-20-1"></span><sup>2</sup>The C programming language uses row-major ordering.

end with last element (AXIS 1: = -1)

[

[

]

21 of 65

]

...

In row-major order[2](#page-20-1)

<span id="page-21-1"></span>**Figure 3.16: Transformation Matrix in row-major order**

This listing illustrates two nested FOR-loops in case of row-major order whereas the

outer loop iterates over AXIS 2 and the inner loop iterates over AXIS 1.

iteration along column (AXIS 2 iterates, AXIS 1 is fixed !)

iteration along row (AXIS 1 iterates, AXIS 2 is fixed !)

The figure [3.17](#page-22-0) illustrates the logical view of the [SwRecordLayout](#page-60-0) Map. The number of sampling points (Nx, Ny) and the elements of [AXIS 2, AXIS 1] are not defined inside this [SwRecordLayout](#page-60-0). The [SwRecordLayoutGroup](#page-60-1) with the [shortLabel](#page-61-0)

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

(select column element; outer loop)

start with first element (AXIS 2: = 1)

(select row element; inner loop)

end with last element (AXIS 2: = -1)

This chapter describes the record layout for a map.

start with first element (AXIS 1: = 1)

end with last element (AXIS 1: = -1)

[

[

]

Logical view:

22 of 65

]

...

<span id="page-21-0"></span>**3.3.3 Record Layout: Map**

Val is shown in the lower part.

<span id="page-22-0"></span>**Figure 3.17: Map Logical View**

The matrix element a(2,3) in figure [3.17](#page-22-0) is represented by (AXIS 1) x = 3 and (AXIS 2)

The [SwRecordLayout](#page-60-0) Map illustrated in figure [3.17](#page-22-0) is stored in case of category

**Figure 3.18: Map Memory Representation**

This means that the data is stored first in direction of columns and then in direction of

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

y = 2.

Memory representation (COLUMN\_DIR):

COLUMN\_DIR as follows:

rows ([1,1],[2,1],[3,1], ...).

ARXML representation:

23 of 65

Extract of the record layout Map\_s16 from AUTOSAR\_MOD\_IFX\_RecordLayout\_Blueprint.arxml.

**Listing 3.5: Record Layout: Map\_s16 in ARXML representation**

**<SHORT-NAME NAME-PATTERN=**"{blueprintName}"**>**Map\_s16**</SHORT-NAME>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Val**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**X**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**2**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Y**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ SwBaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**0**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP> <SW-RECORD-LAYOUT-V-INDEX>**X Y**</SW-RECORD-LAYOUT-V-INDEX>**

This chapter describes the record layout for a map with integrated data point search.

The figure [3.19](#page-24-0) illustrates the logical view of the [SwRecordLayout](#page-60-0) IntMap. Nx and Ny represent the number of sampling points given by the standardized values of [SwRecordLayoutV](#page-63-0).[swRecordLayoutVProp](#page-64-0). In the following example the dimensions of Nx and Ny are not fixed defined but given by a range indicated by index values. In the scope of this example the value COUNT is used. The [SwRecordLayoutGroup](#page-60-1) with the [shortLabel](#page-61-0) Val is shown in the lower part. Its elements are indexed by [AXIS 2, AXIS 1] from value (AXIS 2: = 1, AXIS

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

**<!-- SW-RECORD-LAYOUT: Map\_s16 -->**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP>**

**<CATEGORY>**COLUMN\_DIR**</CATEGORY>**

**<SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT>**

**</SW-RECORD-LAYOUT>**

Logical view:

24 of 65

<span id="page-23-0"></span>**3.3.4 Record Layout: IntMap**

1: = 1) to value (AXIS 2: = -1, AXIS 1: = -1) there -1 gives the last value.

<span id="page-24-0"></span>**Figure 3.19: IntMap Logical View**

The matrix element a(2,3) in figure [3.19](#page-24-0) is represented by (AXIS 1) x = 3 and (AXIS 2)

The [SwRecordLayout](#page-60-0) IntMap illustrated in figure [3.19](#page-24-0) is stored in case of category

**Figure 3.20: IntMap Memory Representation (COLUMN\_DIR)**

This means that the data is stored first in direction of columns and then in direction of

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

y = 2.

Memory representation (COLUMN\_DIR):

COLUMN\_DIR as follows:

rows ([1,1],[2,1],[3,1], ...).

ARXML representation:

25 of 65

Extract of the record layout IntMap\_s16s16\_s16 from

**Listing 3.6: Record Layout: IntMap\_s16s16\_s16 in ARXML representation**

**<SHORT-NAME NAME-PATTERN=**"{blueprintName}"**>**IntMap\_s16s16\_s16**</SHORT-NAME>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Nx**</SHORT-LABEL>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Ny**</SHORT-LABEL>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**X**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**X**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Y**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**2**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Y**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Val**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**X**</SW-RECORD-LAYOUT-GROUP-INDEX>**

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ SwBaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**2**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ SwBaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**1**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**COUNT**</SW-RECORD-LAYOUT-V-PROP>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ SwBaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**2**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**COUNT**</SW-RECORD-LAYOUT-V-PROP>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ SwBaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**1**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

AUTOSAR\_MOD\_IFX\_RecordLayout\_Blueprint.arxml.

**<!-- SW-RECORD-LAYOUT: IntMap\_s16s16\_s16 -->**

**<SW-RECORD-LAYOUT>**

**<SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> <SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

26 of 65

**<CATEGORY>**INDEX\_INCR**</CATEGORY>**

**<CATEGORY>**INDEX\_INCR**</CATEGORY>**

**<CATEGORY>**COLUMN\_DIR**</CATEGORY>**

**<SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**2**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Y**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ SwBaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**0**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP> <SW-RECORD-LAYOUT-V-INDEX>**X Y**</SW-RECORD-LAYOUT-V-INDEX>**

The [SwRecordLayout](#page-60-0) IntMap illustrated in figure [3.19](#page-24-0) is stored in case of category

**Figure 3.21: IntMap Memory Representation (ROW\_DIR)**

This means that the data are stored first in direction of rows and then in direction of

Extract of the record layout IntMap\_s8s16\_s16 from

**Listing 3.7: Record Layout: IntMap\_s8s16\_s16 in ARXML representation**

**<SHORT-NAME NAME-PATTERN=**"{blueprintName}"**>**IntMap\_s8s16\_s16**</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Nx**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP>**

Memory representation (ROW\_DIR):

**</SW-RECORD-LAYOUT>**

ROW\_DIR as follows:

columns ([1,1],[1,2],[1,3], ...).

**<SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-V>**

AUTOSAR\_MOD\_IFX\_RecordLayout\_Blueprint.arxml.

**<!-- SW-RECORD-LAYOUT: IntMap\_s8s16\_s16 -->**

ARXML representation:

**<SW-RECORD-LAYOUT>**

27 of 65

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ SwBaseTypes\_Blueprint/sint8**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**1**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**COUNT**</SW-RECORD-LAYOUT-V-PROP>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ SwBaseTypes\_Blueprint/sint8**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**2**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**COUNT**</SW-RECORD-LAYOUT-V-PROP>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ SwBaseTypes\_Blueprint/sint8**</BASE-TYPE-REF>**

**<SW-RECORD-LAYOUT-V-AXIS>**1**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Y**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**2**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Y**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Val**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**X**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**2**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Y**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ SwBaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**0**</SW-RECORD-LAYOUT-V-AXIS>**

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ SwBaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**2**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Ny**</SHORT-LABEL>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**X**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**X**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**</SW-RECORD-LAYOUT-V> <SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

**<CATEGORY>**ROW\_DIR**</CATEGORY>**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

28 of 65

**<CATEGORY>**INDEX\_INCR**</CATEGORY>**

**<CATEGORY>**INDEX\_INCR**</CATEGORY>**

**<SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP> <SW-RECORD-LAYOUT-V-INDEX>**X Y**</SW-RECORD-LAYOUT-V-INDEX>**

Non-symmetrical matrices are commonly used and therefore a detailed description of

The logical view is represented by 3-by-4 matrix (two dimensional matrix). Each element of a matrix is denoted by an index with two subscripts [AXIS 2, AXIS 1]. For instance, [3,2] represents the element at the third row (AXIS 2) and second column

**Figure 3.22: 3 x 4 Matrix Representation**

**Figure 3.23: Transform 3 x 4 Matrix in column-major order**

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

In case of column-major order transformation the 3 x 4 matrix results in

and in case of row-major order transformation the 3 x 4 matrix results in.

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP>**

<span id="page-28-0"></span>**3.3.5 Record Layout: IntMap 3 x 4**

their handling is given here.

(AXIS 1) of a matrix.

29 of 65

**</SW-RECORD-LAYOUT>**

**Figure 3.24: Transform 3 x 4 Matrix in row-major order**

The figure [3.25](#page-29-0) illustrates the logical view of the SwRecordLayout IntMap for the 3 x 4 matrix. Nx and Ny represent the number of sampling points given by the standardized values of [SwRecordLayoutV](#page-63-0).[swRecordLayoutVProp](#page-64-0). In the following example the dimensions are of Nx = 4 and Ny = 3. In the scope of this example the value COUNT is used. The [SwRecordLayoutGroup](#page-60-1) with the [shortLabel](#page-61-0) Val is shown in the lower part. Its elements are indexed by [AXIS 2, AXIS 1] from value (AXIS 2: = 1, AXIS 1: = 1) to value (AXIS 2: = 3, AXIS 1: = 4). AXIS 1 is assigned to Valx and shown above

the values. AXIS 2 is assigned to Valy and shown on the left side of the values.

<span id="page-29-0"></span>**Figure 3.25: IntMap Logical View 3 x 4 Matrix**

The SwRecordLayout IntMap of 3 x 4 matrix illustrated in figure [3.26](#page-30-1) is stored in case

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

Logical view:

Memory representation:

30 of 65

of category COLUMN\_DIR as follows:

<span id="page-30-1"></span>**Figure 3.26: IntMap Memory Representation (COLUMN\_DIR) 3 x 4 Matrix**

This means that the data is stored first in direction of columns and then in direction of rows. This means for Valx(1) ([1,1],[2,1],[3,1]), for Valx(2) ([1,2],[2,2],[3,2]), for Valx(3)

The SwRecordLayout IntMap of 3 x 4 matrix illustrated in figure [3.27](#page-30-2) is stored in case

<span id="page-30-2"></span>**Figure 3.27: IntMap Memory Representation (ROW\_DIR) 3 x 4 Matrix**

This means that the data is stored first in direction of rows and then in direction of columns. This means for Valy(1) ([1,1],[1,2],[1,3],[1,4]), for Valy(2)

This chapter describes the record layout for a map with fixed axis points. Fixed axis exist in three categories: FIX\_AXIS\_PAR, FIX\_AXIS\_PAR\_DIST and

The number of sampling points (Nx, Ny), the Offset, the shift and the distance values

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

([1,3],[2,3],[3,3]) and for Valx(4) ([1,4],[2,4],[3,4]).

([2,1],[2,2],[2,3],[2,4]), for Valy(3) ([3,1],[3,2],[3,3],[3,4]).

FIX\_AXIS\_PAR\_LIST, see [TPS\_SWCT\_01748] in [\[7\]](#page-4-6).

are represented in the following chapters by these logical views:

of category ROW\_DIR as follows:

<span id="page-30-0"></span>**3.3.6 Record Layout: FixIntMap**

31 of 65

**Figure 3.28: FIX\_AXIS\_PAR (left), FIX\_AXIS\_PAR\_DIST (middle), FIX\_AXIS\_PAR\_LIST**

The figure [3.29](#page-31-0) illustrates the logical view of the [SwRecordLayout](#page-60-0) FixIntMap. The [SwRecordLayoutGroup](#page-60-1) with the [shortLabel](#page-61-0) Val is shown in the lower part. Its elements are indexed by [AXIS 2, AXIS 1] from value (AXIS 2: = 1, AXIS 1: = 1) to

<span id="page-31-0"></span>**Figure 3.29: FixIntMap Logical View**

The matrix element a(2,3) in figure [3.29](#page-31-0) is represented by (AXIS 1) x = 3 and (AXIS 2)

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

These values are not defined inside [SwRecordLayout](#page-60-0)s with fixed axis points.

value (AXIS 2: = -1, AXIS 1: = -1) there -1 gives the last value.

**(right)**

y = 2.

32 of 65

Memory representation (COLUMN\_DIR):

Logical view:

The [SwRecordLayout](#page-60-0) FixIntMap illustrated in figure [3.29](#page-31-0) is stored in case of category

**Figure 3.30: FixIntMap Memory Representation**

This means that the data is stored in direction of columns and then in direction of rows

Extract of the record layout FixIntMap\_s16\_s16 from

**Listing 3.8: Record Layout: FixIntMap\_s16\_s16 in ARXML representation**

**<SHORT-NAME NAME-PATTERN=**"{blueprintName}"**>**FixIntMap\_s16\_s16**</SHORT-NAME>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Val**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**X**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**2**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Y**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ SwBaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**0**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP> <SW-RECORD-LAYOUT-V-INDEX>**X Y**</SW-RECORD-LAYOUT-V-INDEX>**

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

AUTOSAR\_MOD\_IFX\_RecordLayout\_Blueprint.arxml.

**<!-- SW-RECORD-LAYOUT: FixIntMap\_s16\_s16 -->**

**<CATEGORY>**COLUMN\_DIR**</CATEGORY>**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP>**

COLUMN\_DIR as follows:

([1,1],[2,1],[3,1], ...).

**<SW-RECORD-LAYOUT>**

**</SW-RECORD-LAYOUT>**

33 of 65

**<SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

ARXML representation:

The following [SwRecordLayout](#page-60-0)s are not part of

The figure [3.31](#page-33-1) illustrates the logical view of the [SwRecordLayout](#page-60-0) Value. This

<span id="page-33-1"></span>**Figure 3.31: Value Logical View**

**Figure 3.32: Value Memory Representation**

**Listing 3.9: Record Layout of Value**

**<SHORT-NAME NAME-PATTERN=**"{blueprintName}"**>**Val\_s16**</SHORT-NAME>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**0**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Val**</SHORT-LABEL>**

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

The [SwRecordLayout](#page-60-0) Val illustrated in figure [3.31](#page-33-1) is stored as follows:

AUTOSAR\_MOD\_IFX\_RecordLayout\_Blueprint.arxml.

<span id="page-33-0"></span>**3.4 Record Layout: Value and ValueBlock**

[SwRecordLayout](#page-60-0) contains only one value.

Logical view:

Memory representation:

ARXML representation:

**<SW-RECORD-LAYOUT>**

**</SW-RECORD-LAYOUT>**

Logical view:

34 of 65

**<!-- SW-RECORD-LAYOUT: Val\_s16 -->**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP>**

The figure [3.33](#page-34-1) illustrates the logical view of the [SwRecordLayout](#page-60-0) ValueBlock. This [SwRecordLayout](#page-60-0) is an array of values (similar to an axis but without the number of

<span id="page-34-1"></span>**Figure 3.33: ValueBlock Logical View**

<span id="page-34-2"></span>**Figure 3.34: Value Memory Representation**

**Listing 3.10: Record Layout of ValueBlock**

**<SHORT-NAME NAME-PATTERN=**"{blueprintName}"**>**ValBlk\_s16**</SHORT-NAME>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Val**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

This chapter describes record layouts for multidimensional arrays as cuboids, cube\_4

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**0**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

The [SwRecordLayout](#page-60-0) ValueBlock illustrated in figure [3.34](#page-34-2) is stored as follows:

axis points).

Memory representation:

ARXML representation:

**<SW-RECORD-LAYOUT>**

**<!-- SW-RECORD-LAYOUT: ValBlk\_s16 -->**

**<CATEGORY>**COLUMN\_DIR**</CATEGORY>**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP>**

<span id="page-34-0"></span>**3.5 Multidimensional Arrays**

**</SW-RECORD-LAYOUT>**

and cube\_5.

35 of 65

To define record layouts for arrays with more than two dimensions the same approach

In linear algebra, a 3-dimensional matrix is defined by A(l,m,n). Even though the specifics of symbolic matrix notation varies widely, the subscripts are intentionally defined as follows (see figure [3.35\)](#page-35-1): slice or plane index (l), the row index (m) and the column index (n). The row index (m) and the column index (n) span maps as known from figure [3.12.](#page-18-0) The slice or plane index (l) builds an array of maps defined by the

<span id="page-35-1"></span>**Figure 3.35: Linear Algebra Matrix with more than two dimensions**

The transformation from indexing in matrix definition to the representation in Cartesian

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

<span id="page-35-0"></span>**3.5.1 Definition of Indexing**

indexes (m,n).

36 of 65

is used as for maps described in [3.3.1.](#page-17-1)

coordinate system is shown in figure [3.36.](#page-36-1)

<span id="page-36-1"></span>**Figure 3.36: Cartesian Coordiate System with an array of maps**

The (AXIS 1) and (AXIS 2) span a map. The (AXIS 3) builds an array of these maps called slices. Each of these slices will define a three-dimensional Euclidean space which determines every point by three "'coordinates"': (AXIS 1), (AXIS 2) and the

It is essential to understand that the (AXIS 3) is not providing the value of the data point. The (AXIS 3) gives the number of the three-dimensional Euclidean spaces in the

The figure [3.37](#page-37-0) illustrates the logical view of the [SwRecordLayout](#page-60-0) Cuboid. The number of sampling points (Nx, Ny, Nz) are defined by separate [SwRecordLayoutV](#page-63-0)s inside the [SwRecordLayout](#page-60-0). In the following example the dimensions are of Nx = 5, Ny = 4 and Nz = 2. The elements of [AXIS 1, AXIS 2, AXIS 3] are defined by separate [SwRecordLayoutGroup](#page-60-1)s inside the enclosing [SwRecordLayoutGroup](#page-60-1). The [SwRecordLayoutGroup](#page-60-1) with the [shortLabel](#page-61-0) Val defines the values of the data

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

value.

cuboid.

Logical view:

37 of 65

<span id="page-36-0"></span>**3.5.2 Record Layout: Cuboid**

points and is shown in the lower part.

This chapter describes the record layout for a cuboid.

<span id="page-37-0"></span>**Figure 3.37: Cuboid Logical View**

The first slice (AXIS 3: = 1) is illustrated by the dotted rectangular area named Valz(1),

The [SwRecordLayout](#page-60-0) Cuboid illustrated in figure [3.37](#page-37-0) is stored in case of category

**Figure 3.38: Cuboid Memory Representation (COLUMN\_DIR)**

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

the second slice (AXIS 3: = 2) correspondently named by Valz(2).

Memory representation:

COLUMN\_DIR as follows:

38 of 65

This means that the data is stored in direction of columns and then in direction of rows starting with the first slice ([1,1,1],[1,2,1],[1,3,1], ... ,[1,4,5]). The second slice starts

The ARXML representation of the record layout Cuboid\_s16s16s16\_s16 is given in two parts for illustrative reason. The first part defines the number of sampling points and

**Listing 3.11: Record Layout of Cuboid - part one**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**1**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**COUNT**</SW-RECORD-LAYOUT-V-PROP>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**2**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**COUNT**</SW-RECORD-LAYOUT-V-PROP>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**3**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**COUNT**</SW-RECORD-LAYOUT-V-PROP>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF>**

**<SW-RECORD-LAYOUT-V-AXIS>**1**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Y**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**2**</SW-RECORD-LAYOUT-GROUP-AXIS>**

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

— AUTOSAR CONFIDENTIAL —

**<SHORT-NAME NAME-PATTERN=**"{blueprintName}"**>**Cuboid\_s16s16s16\_s16**</**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Nx**</SHORT-LABEL>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Ny**</SHORT-LABEL>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Nz**</SHORT-LABEL>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**X**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**X**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<!-- SW-RECORD-LAYOUT: Cuboid\_s16s16s16\_s16 COLUMN\_DIR -->**

with ([2,1,1],[2,2,1],[2,3,1], ... ,[2,4,5]) and follows the same pattern.

ARXML representation:

the elements of axis.

**<SW-RECORD-LAYOUT>**

**SHORT-NAME>**

**<SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> <SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> <SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

39 of 65

**<CATEGORY>**INDEX\_INCR**</CATEGORY>**

**<CATEGORY>**INDEX\_INCR**</CATEGORY>**

**<SW-RECORD-LAYOUT-GROUP-INDEX>**Y**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF>**

**<SW-RECORD-LAYOUT-V-AXIS>**2**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Z**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**3**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Z**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF>**

The second part defines the values of the data points. Inside the [SwRecordLay](#page-60-1)[outGroup](#page-60-1) with the [shortLabel](#page-61-0) Val the definition of memory representation (COL-UMN\_DIR or ROW\_DIR) has to be unique. This means that memory representation of the map (AXIS 1 and AXIS 2) and those of the slice (AXIS 3) have to be equal. In case

**Listing 3.12: Record Layout of Cuboid - part two**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Val**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**3**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Z**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**X**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**2**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Y**</SW-RECORD-LAYOUT-GROUP-**

**<SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**0**</SW-RECORD-LAYOUT-V-AXIS>**

— AUTOSAR CONFIDENTIAL —

<span id="page-39-0"></span>of listing [3.12](#page-39-0) the memory representation COLUMN\_DIR is defined.

**<CATEGORY>**COLUMN\_DIR**</CATEGORY>**

**<CATEGORY>**COLUMN\_DIR**</CATEGORY>**

**<SW-RECORD-LAYOUT-V-AXIS>**3**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**INDEX>**

40 of 65

**<CATEGORY>**INDEX\_INCR**</CATEGORY>**

**<SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP> <SW-RECORD-LAYOUT-V-INDEX>**Z X Y**</SW-RECORD-LAYOUT-V-INDEX>**

The combination of different base types e.g. a Cuboid\_u8s16u16\_u32 are technically

This chapter describes the record layouts for Cube\_4 and Cube\_5. The Cube\_4 stores an array of Cuboids with incremented or decremented (AXIS 4). The Cube\_5 correspondingly stores an array of Cube\_4s with incremented or decremented (AXIS 5). In

The figure [3.39](#page-41-0) illustrates the logical view of the [SwRecordLayout](#page-60-0) Cube\_4. The number of sampling points (Nx, Ny, Nz1, Nz2) are defined by separate [SwRecord-](#page-63-0)[LayoutV](#page-63-0)s inside the [SwRecordLayout](#page-60-0). In the following example the dimensions are of Nx = 5, Ny = 4, Nz1 = 2 and Nz2 = 3. The elements of [AXIS 1, AXIS 2, AXIS 3, AXIS 4] are defined by separate [SwRecordLayoutGroup](#page-60-1)s inside the [SwRecordLayout](#page-60-0). The [SwRecordLayoutGroup](#page-60-1) with the [shortLabel](#page-61-0) Val defines the values of the data

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP>**

possible but not further described in this document.

this version of the document only Cube\_4 is described.

<span id="page-40-0"></span>**3.5.3 Record Layout: Cube\_4 and Cube\_5**

points and is shown at the right side.

Logical view:

41 of 65

<span id="page-41-0"></span>**Figure 3.39: Cube\_4 Logical View**

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

42 of 65

The first array of cuboids (AXIS 4: = 1) is illustrated by the blue rectangular area named Valz2(1) at the top in figure [3.39.](#page-41-0) It contains the cuboid with the slices Valz1(1) and Valz1(2). The second array of cuboids (AXIS 4: = 2) and the third one (AXIS 4: = 3) are illustrated in the middle and at the bottom in figure [3.39.](#page-41-0) Both contain cuboids with the slices Valz1(1) and Valz1(2). Each element of a matrix is denoted by an index with

The [SwRecordLayout](#page-60-0) Cube\_4 illustrated in figure [3.39](#page-41-0) is stored in case of category

<span id="page-42-0"></span>**Figure 3.40: Cube\_4 Memory Representation (COLUMN\_DIR)**

The data values are stored in the following order: starting with the iteration along cuboids Valz2(1), Valz2(2) and Valz2(3). Inside each of these iterations the iteration along slices Valz1(1) and Valz1(2) run. Inside each of these iterations the iteration along the maps is executed as known from [3.3.2.](#page-19-0) The data values of cuboids Valz2(2)

and Valz2(3) are intentionally not completely illustrated in figure [3.40.](#page-42-0)

(AXIS 4 iterates, AXIS 3, AXIS 2 and AXIS 1 are fixed !)

(AXIS 3 iterates, AXIS 4, AXIS 2 and AXIS 1 are fixed !)

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

(select cuboid; loop level 4)

iteration along slices

start with first cuboid (AXIS 4: = 1)

(select slice; loop level 3)

iteration along cubuids

four subscripts [AXIS 4, AXIS 3, AXIS 2, AXIS 1].

Memory representation:

COLUMN\_DIR as follows:

[

[

43 of 65

start with first slice (AXIS 3: = 1)

iteration along row

(select row element; loop level 2)

start with first row (AXIS 1: = 1)

iteration along column

end with last row (AXIS 1: = 4)

end with last slice (AXIS 3: = 2)

end with last cuboid (AXIS 4: = 3)

(select column element; loop level 1)

start with column element (AXIS 2: = 1)

end with last column (AXIS 2: = 5)

(AXIS 1 iterates, AXIS 4, AXIS 3 and AXIS 2 are fixed !)

(AXIS 2 iterates, AXIS 4, AXIS 3 and AXIS 1 are fixed !)

The ARXML representation of the record layout Cube\_4\_s16s16s16s16\_s16 is given in three parts for illustrative reason. The first part defines the number of sampling

**Listing 3.13: Record Layout of Cube\_4 - part one <!-- SW-RECORD-LAYOUT: Cube\_4\_s16s16s16s16\_s16 COLUMN\_DIR -->**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**1**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**COUNT**</SW-RECORD-LAYOUT-V-PROP>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**2**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**COUNT**</SW-RECORD-LAYOUT-V-PROP>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**3**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**COUNT**</SW-RECORD-LAYOUT-V-PROP>**

— AUTOSAR CONFIDENTIAL —

**<SHORT-NAME NAME-PATTERN=**"{blueprintName}"**>**Cube\_4\_s16s16s16s16\_s16**</**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Nx**</SHORT-LABEL>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Ny**</SHORT-LABEL>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Nz1**</SHORT-LABEL>**

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

[

[

]

ARXML representation:

points (Nx, Ny, Nz1, Nz2).

**<SW-RECORD-LAYOUT>**

**SHORT-NAME>**

**<SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> <SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> <SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> <SW-RECORD-LAYOUT-V>**

]

]

44 of 65

]

...

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Nz2**</SHORT-LABEL>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**4**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**COUNT**</SW-RECORD-LAYOUT-V-PROP>**

**Listing 3.14: Record Layout of Cube\_4 - part two**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF>**

**<SW-RECORD-LAYOUT-V-AXIS>**1**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Y**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**2**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Y**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF>**

**<SW-RECORD-LAYOUT-V-AXIS>**2**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Z1**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**3**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Z1**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF>**

— AUTOSAR CONFIDENTIAL —

**<SW-RECORD-LAYOUT-V-AXIS>**3**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Z2**</SHORT-LABEL>**

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**X**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**X**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

The second part defines the elements of axis [AXIS 1, AXIS 2, AXIS 3, AXIS 4].

**</SW-RECORD-LAYOUT-V>**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

45 of 65

**<CATEGORY>**INDEX\_INCR**</CATEGORY>**

**<CATEGORY>**INDEX\_INCR**</CATEGORY>**

**<CATEGORY>**INDEX\_INCR**</CATEGORY>**

**<CATEGORY>**INDEX\_INCR**</CATEGORY>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**4**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Z2**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF>**

The third part defines the values of the data points. Inside the [SwRecordLayout-](#page-60-1)[Group](#page-60-1) with the [shortLabel](#page-61-0) Val the nesting of the axis definies the memory representation. In case of listing [3.15](#page-45-0) the memory representation COLUMN\_DIR is defined.

**Listing 3.15: Record Layout of Cube\_4 - part three**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Val**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**4**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Z2**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**3**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Z1**</SW-RECORD-LAYOUT-GROUP-INDEX**

**<SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**X**</SW-RECORD-LAYOUT-GROUP-**

**<SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**2**</SW-RECORD-LAYOUT-GROUP-**

**<SW-RECORD-LAYOUT-GROUP-INDEX>**Y**</SW-RECORD-LAYOUT-GROUP-**

**<SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-**

**<SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**0**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP> <SW-RECORD-LAYOUT-V-INDEX>**Z2 Z1 X Y**</SW-RECORD-LAYOUT-V-**

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

— AUTOSAR CONFIDENTIAL —

**<SW-RECORD-LAYOUT-V-AXIS>**4**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP>**

<span id="page-45-0"></span>The (AXIS 2) iterates along the column.

**>**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**INDEX> </SW-RECORD-LAYOUT-V>**

46 of 65

**INDEX>**

**AXIS>**

**INDEX>**

**FROM>**

**<CATEGORY>**COLUMN\_DIR**</CATEGORY>**

**<CATEGORY>**COLUMN\_DIR**</CATEGORY>**

**<CATEGORY>**COLUMN\_DIR**</CATEGORY>**

**</SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP>**

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

47 of 65

In this chapter further [SwRecordLayout](#page-60-0) will be described which are not covered by

— AUTOSAR CONFIDENTIAL —

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

<span id="page-47-0"></span>**4 Additional SwRecordLayouts**

dedicated SWS documents.

Contents will be updated.

48 of 65

BlueprintPolicy. For navigation over the model a

subset of xpath expressions is used.

\* aggr Describes the dependency to another BSW

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=bswModuleDocumentation,

vh.latestBindingTime=preCompileTime

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

0..1 aggr This adds a documentation to the BSW module.

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Package* M2::AUTOSARTemplates::StandardizationTemplate::AbstractBlueprintStructure *Note* This meta-class represents the ability to indicate whether blueprintable elements will

String 1 attr This identifies the related attribute of a

<span id="page-48-2"></span>**Table A.1: BlueprintPolicy**

*Note* Root element for the description of a single BSW module or BSW cluster. In case it

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpFeature, Atp StructureElement, CollectableElement, Identifiable, MultilanguageReferrable,

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.recommendedPackage=BswModuleDescriptions

describes a BSW module, the short name of this element equals the name of the

module.

Point.shortLabel

xml.sequenceOffset=20

variationPoint.shortLabel

xml.sequenceOffset=6

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswOverview

<span id="page-48-0"></span>**A Mentioned Class Tables**

*Class* **BlueprintPolicy (abstract)**

*Class* **BswModuleDescription**

BSW module.

BswModuleDep

SwComponentD ocumentation

endency

*Base* ARObject

attributeNa

bswModul eDepende ncy

bswModul eDocumen tation

49 of 65

me

<span id="page-48-1"></span>be modifiable or not modifiable.

PackageableElement, Referrable

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

\* ref Indicates an entry which is required by this

requiredEntry.

Point.shortLabel

expectedCallback.

Point.shortLabel

«atpSplitable».

moduleId PositiveInteger 0..1 attr Refers to the BSW Module Identifier defined by

chosen.

Scheduler.

— AUTOSAR CONFIDENTIAL —

Point.shortLabel

xml.sequenceOffset=45

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName xml.sequenceOffset=65

**Tags:** xml.sequenceOffset=5

and will be connected to the

\* aggr Specifies that this module provides a client server

module via the configuration of the BSW

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

module. Replacement of outgoingCallback /

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=expectedEntry, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr The various BswInternalBehaviors associated with

can be called by other modules. This includes "main" functions, interrupt routines, and callbacks.

**Tags:** atp.Splitkey=implementedEntry, variation

a BswModuleDescription can be distributed over several physical files. Therefore the aggregation is

the AUTOSAR standard. For non-standardized modules, a proprietary identifier can be optionally

entry which can be called from another parition or core.This entry is declared locally to this context

requiredClientServerEntry of another or the same

\* ref Specifies an entry provided by this module which

Replacement of providedEntry /

*Attribute Type Mul. Kind Note*

[BswModuleEntr](#page-51-0)

[BswModuleEntr](#page-51-0)

BswInternalBeh

BswModuleClie ntServerEntry

avior

[y](#page-51-0)

[y](#page-51-0)

expectedE ntry

implement edEntry

internalBe havior

providedCli entServerE

ntry

50 of 65

\* aggr Specifies a data prototype provided by this module in order to be read from another partition or core.The providedData is declared locally to this context and will be connected to the requiredData

> of another or the same module via the configuration of the BSW Scheduler.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

this module or cluster. It can be connected to the requiredModeGroups of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with modes provided via

\* aggr A set of modes which is owned and provided by

EcuAbstractionSwComponentType or ComplexDeviceDriverSwComponentType.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

EcuAbstractionSwComponentType or ComplexDeviceDriverSwComponentType.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

entry which can be implemented on another parition or core.This entry is declared locally to this context and will be connected to the

module via the configuration of the BSW

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

providedClientServerEntry of another or the same

\* aggr Specifies that this module requires a client server

be connected to the requiredTriggers of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with Triggers provided via ports by an associated

Point.shortLabel

xml.sequenceOffset=55

ports by an associated ServiceSwComponentType,

Point.shortLabel

Trigger \* aggr A Trigger released by this module or cluster. It can

Point.shortLabel

Scheduler.

— AUTOSAR CONFIDENTIAL —

Point.shortLabel

xml.sequenceOffset=50

xml.sequenceOffset=35

xml.sequenceOffset=25

ServiceSwComponentType,

*Attribute Type Mul. Kind Note*

VariableDataPr

ModeDeclaratio nGroupPrototyp

BswModuleClie ntServerEntry

e

ototype

providedD ata

providedM odeGroup

releasedTri gger

requiredCli entServerE

ntry

51 of 65

\* aggr Specifies a data prototype required by this module

of another or the same module via the configuration of the BswScheduler.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

certain mode group. The requiredModeGroup is local to this context and will be connected to the providedModeGroup of another module or cluster

an external trigger.This requiredTrigger is declared locally to this context and will be connected to the providedTrigger of another module or cluster via

via the configuration of the BswScheduler.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

the configuration of the BswScheduler.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

\* aggr Specifies that this module or cluster depends on a

Point.shortLabel

Point.shortLabel

Trigger \* aggr Specifies that this module or cluster reacts upon

Point.shortLabel

<span id="page-51-0"></span>**Table A.2: BswModuleDescription**

*Note* This class represents a single API entry (C-function prototype) into the BSW module

Identifiable, MultilanguageReferrable, PackageableElement, Referrable

— AUTOSAR CONFIDENTIAL —

for "infixes" apply, see description of class BswImplementation.

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, CollectableElement,

**Tags:** atp.recommendedPackage=BswModuleEntrys

The name of the C-function is equal to the short name of this element with one exception: In case of multiple instances of a module on the same CPU, special rules

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

xml.sequenceOffset=40

xml.sequenceOffset=30

xml.sequenceOffset=60

in oder to be provided from another partition or core.The requiredData is declared locally to this context and will be connected to the providedData

*Attribute Type Mul. Kind Note*

VariableDataPr

ModeDeclaratio nGroupPrototyp

e

*Class* **BswModuleEntry**

or cluster.

*Attribute Type Mul. Kind Note*

ototype

requiredDa

requiredM odeGroup

requiredTri gger

52 of 65

ta

**Stereotypes:** atpVariation

xml.sequenceOffset=45

considered as concrete.

0..1 attr This describes whether the entry is concrete or

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=25

**Tags:** xml.sequenceOffset=30

1 attr Specifies the execution context which is required

**Tags:** vh.latestBindingTime=blueprintDerivation

abstract. If the attribute is missing the entry is

(in case of entries into this module) or guaranteed (in case of entries called from this module) for this

function prototypes. If set to "RTE", the RTE generates the function prototypes in the Module

again before is has finished.

**Tags:** xml.sequenceOffset=15

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=40

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

returns.

• True: Enables the service to be invoked again, before the service has finished. • False: It is prohibited to invoke the service

• True: This calls a synchronous service, i.e. the service is completed when the call

• False: The service (on semantical level) may not be complete when the call returns.

SwServiceArg \* aggr An argument belonging to this BswModuleEntry.

Time

service.

NameToken 0..1 attr This attribute is used to control the generation of

Boolean 1 attr Reentrancy from the viewpoint of function callers:

Boolean 1 attr Synchronicity from the viewpoint of function callers:

returnType SwServiceArg 0..1 aggr The return type belonging to this bswModuleEntry.

— AUTOSAR CONFIDENTIAL —

Interlink Header File.

callType BswCallType 1 attr The type of call associated with this service.

*Attribute Type Mul. Kind Note*

BswEntryKindE

BswExecutionC

ontext

num

argument (ordered)

bswEntryKi

executionC ontext

functionPr ototypeEmi

isReentran

isSynchron

ous

53 of 65

tter

t

nd

**Tags:** xml.sequenceOffset=10

used for proprietary identification.

1 attr Denotes the implementation policy as a standard

be specified on interface level because it determines the signature of the call.

**Tags:** xml.sequenceOffset=5

**Tags:** xml.sequenceOffset=35

Interfaces of AUTOSAR basic software. For non-standardized interfaces, it can optionally be

function call, inline function or macro. This has to

It shall be equal to the standardized name of the service call, especially in cases where no ServiceIdentifier is specified, e.g. for callbacks. Note that the ShortName is not always sufficient because it maybe vendor specific (e.g. for callbacks which can have more than one

role Identifier 0..1 attr Specifies the role of the entry in the given context.

serviceId PositiveInteger 0..1 attr Refers to the service identifier of the Standardized

<span id="page-53-0"></span>**Table A.3: BswModuleEntry**

*Note* A client/server interface declares a number of operations that can be invoked on a

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

CollectableElement, Identifiable, MultilanguageReferrable, PackageableElement, Port

1..\* aggr ClientServerOperation(s) of this ClientServerInterface.

Time

**Table A.4: ClientServerInterface**

— AUTOSAR CONFIDENTIAL —

ApplicationError \* aggr Application errors that are defined as part of this interface.

**Stereotypes:** atpVariation

**Tags:** vh.latestBindingTime=blueprintDerivation

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:** atp.recommendedPackage=PortInterfaces

instance).

*Attribute Type Mul. Kind Note*

SwServiceImplP olicyEnum

*Class* **ClientServerInterface**

operation ClientServerOp eration

possibleErr

or

54 of 65

server by a client.

Interface, Referrable *Attribute Type Mul. Kind Note*

swServiceI mplPolicy

1 ref The referenced ClientServerInterface represents the client server interface the mapping is

1..\* aggr This specifies the operations used in the mapping

\* aggr This specifies the PortDefinedArguments used in

between the ClientServerInterface and the

**Tags:** vh.latestBindingTime=preCompileTime

the mapping between the ClientServerInterface

**Tags:** vh.latestBindingTime=preCompileTime

*Class* **ClientServerInterfaceToBswModuleEntryBlueprintMapping**

ModuleEntryMapping

*Attribute Type Mul. Kind Note*

[ClientServerInte](#page-53-0)

ClientServerOp erationBlueprint Mapping

PortDefinedArg umentBlueprint

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mul. Kind Note*

<span id="page-54-1"></span>value and the mathematical representation.

**Tags:** atp.recommendedPackage=CompuMethods

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, CollectableElement,

[rface](#page-53-0)

*Class* **CompuMethod**

clientServe rInterface

operationM apping

portDefine dArgumen tBlueprint (ordered)

compuInter nalToPhys

compuPhy sToInternal

55 of 65

*Package* M2::AUTOSARTemplates::StandardizationTemplate::ClientServerInterfaceToBsw

PortDefinedArguments matches the signature of the BswModuleEntry.

*Base* ARElement, ARObject, AtpBlueprint, CollectableElement, Identifiable, Multilanguage

**Table A.5: ClientServerInterfaceToBswModuleEntryBlueprintMapping**

*Note* This meta-class represents the ability to express the relationship between a physical

Identifiable, MultilanguageReferrable, PackageableElement, Referrable

— AUTOSAR CONFIDENTIAL —

Compu 0..1 aggr This specifies the computation from internal

Compu 0..1 aggr This represents the computation from physical

values to physical values.

**Tags:** xml.sequenceOffset=80

values to the internal values.

**Tags:** xml.sequenceOffset=90

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

Note that this is still independent of the technical implementation in data types. It only specifies the formula how the internal value corresponds to its physical pendant.

<span id="page-54-0"></span>dedicated to.

BswModuleEntry.

**Stereotypes:** atpVariation

and the BswModuleEntry.

**Stereotypes:** atpVariation

BswModuleEntry blueprint in order to express the intended implementation of ClientServerOperations by specific BswModuleEntries under consideration of PortDefinedArguments. Such a mapping enables the formal check whether the number of arguments and the data types of arguments of the operation + additional

*Note* This represents a mapping between one ClientServerInterface blueprint and

**Tags:** atp.recommendedPackage=BlueprintMappingSets

Referrable, PackageableElement, Referrable

0..1 attr This property specifies, how the physical value

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

which the CompuMethod applies.

unit Unit 0..1 ref This is the physical unit of the Physical values for

<span id="page-55-0"></span>**Table A.6: CompuMethod**

shall be displayed e.g. in documents or measurement and calibration tools.

**Tags:** xml.roleElement=true; xml.roleWrapper Element=true; xml.sequenceOffset=30; xml.type Element=false; xml.typeWrapperElement=false

case this data type is a variable size array.

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

*Attribute Type Mul. Kind Note*

*Package* M2::MSR::AsamHdo::Constraints::GlobalConstraints

*Attribute Type Mul. Kind Note*

correspond to a typedef in C-code.

PackageableElement, Referrable

*Attribute Type Mul. Kind Note*

*Class* **ImplementationDataType**

*Note* This meta-class represents the ability to specify constraints on data.

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, CollectableElement,

Identifiable, MultilanguageReferrable, PackageableElement, Referrable

<span id="page-55-1"></span>**Table A.7: DataConstr**

AutosarDataType, CollectableElement, Identifiable, MultilanguageReferrable,

— AUTOSAR CONFIDENTIAL —

String 0..1 attr Specifies the profile which the array will follow in

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes *Note* Describes a reusable data type on the implementation level. This will typically

**Tags:** atp.recommendedPackage=ImplementationDataTypes *Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

DataConstrRule \* aggr This is one particular rule within the data constraints.

**Tags:** atp.recommendedPackage=DataConstrs

DisplayFormatS

tring

*Class* **DataConstr**

displayFor mat

dataConstr Rule

dynamicAr raySizePro

file

56 of 65

\* aggr Specifies an element of an array, struct, or union

ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a

ImplementationDataType representing a structure.

**Tags:** vh.latestBindingTime=preCompileTime

AUTOSAR toolchain is supposed to trigger data

data type.

SymbolProps 0..1 aggr This represents the SymbolProps for the

**Table A.8: ImplementationDataType**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::MeasurementAndCalibration::

**Tags:** atp.recommendedPackage=InterpolationRoutineMappingSets *Base* ARElement, ARObject, CollectableElement, Identifiable, MultilanguageReferrable,

<span id="page-56-1"></span>**Table A.9: InterpolationRoutineMappingSet**

*Note* This meta-class represents the ability to predefine keywords which may subsequently

— AUTOSAR CONFIDENTIAL —

be used to construct names following a given naming convention, e.g. the AUTOSAR

Note that such names is not only shortName. It could be symbol, or even longName.

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

NameToken 0..1 attr This attribute is used to control which part of the

<span id="page-56-0"></span>type definitions.

The aggregation of

**Stereotypes:** atpVariation

ImplementationDataType.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

\* aggr This specifies one particular mapping of recordlayout and its matching

interpolationRoutines.

*Attribute Type Mul. Kind Note*

Implementation DataTypeEleme

*Class* **InterpolationRoutineMappingSet**

InterpolationRoutineMappingSet

PackageableElement, Referrable

*Attribute Type Mul. Kind Note*

InterpolationRo utineMapping

naming conventions.

*Attribute Type Mul. Kind Note*

*Note* This meta-class specifies a set of interpolation routine mappings.

*Package* M2::AUTOSARTemplates::StandardizationTemplate::Keyword

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable

Application of keywords is not limited to particular names.

nt

subElemen t (ordered)

symbolPro

typeEmitte

interpolatio nRoutineM apping

57 of 65

*Class* **Keyword**

ps

r

AUTOSAR naming conventions.

E.g. it may consist of digits only.

1 ref The initial mode of the ModeDeclarationGroup.

1..\* aggr The ModeDeclarations collected in this ModeDeclarationGroup.

**Stereotypes:** atpVariation

0..1 aggr This represents the ability to define the error

the ModeDeclarationGroup

0..1 aggr This represents the definition of the error behavior

account by the RTE generator for

the transition between two statuses.

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

This mode is active before any mode switches

**Tags:** vh.latestBindingTime=blueprintDerivation

behavior expected by the mode manager in case of errors on the mode user side (e.g. terminated

expected by the mode user in case of errors on the mode manager side (e.g. terminated mode

programmatically representing a value used for

INDEX, PREPOSITION

NameToken \* attr This attribute allows to attach classification to the

CollectableElement, Identifiable, MultilanguageReferrable, PackageableElement,

occurred.

Time

mode user).

ModeTransition \* aggr This represents the avaliable ModeTransitions of

manager).

PositiveInteger 0..1 attr The value of this attribute shall be taken into

**Table A.11: ModeDeclarationGroup**

— AUTOSAR CONFIDENTIAL —

keyword. This abbreviation may e.g. be used for constructing valid shortNames according to the

Unlike shortName, it may contain any name token.

Keyword such as MEAN, ACTION, CONDITION,

abbrName NameToken 1 attr This attribute specifies an abbreviated name of a

<span id="page-57-0"></span>**Table A.10: Keyword**

*Note* A collection of Mode Declarations. Also, the initial mode is explicitly identified.

**Tags:** atp.recommendedPackage=ModeDeclarationGroups *Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Attribute Type Mul. Kind Note*

*Class* **ModeDeclarationGroup**

Referrable

ModeDeclaratio

ModeErrorBeha

ModeErrorBeha

initialMode ModeDeclaratio n

n

vior

vior

*Attribute Type Mul. Kind Note*

classificati

modeDecl aration

modeMana gerErrorBe havior

modeTran sition

modeUser ErrorBeha vior

onTransitio nValue

58 of 65

on

1 aggr The ModeDeclarationGroupPrototype of this mode

*Class* **ModeSwitchInterface**

<span id="page-58-0"></span>received.

modeGrou

nvBlockDe scriptor

dataEleme

nt

59 of 65

p

Interface, Referrable *Attribute Type Mul. Kind Note*

> ModeDeclaratio nGroupPrototyp

*Class* **NvBlockSwComponentType**

*Attribute Type Mul. Kind Note*

NvBlockDescrip

*Class* **SenderReceiverInterface**

received.

tor

e

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:** atp.recommendedPackage=PortInterfaces

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:** atp.recommendedPackage=SwComponentTypes

PackageableElement, Referrable, SwComponentType

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:** atp.recommendedPackage=PortInterfaces

PackageableElement, PortInterface, Referrable

*Attribute Type Mul. Kind Note*

VariableDataPr

ototype

*Note* A mode switch interface declares a ModeDeclarationGroupPrototype to be sent and

CollectableElement, Identifiable, MultilanguageReferrable, PackageableElement, Port

interface.

<span id="page-58-2"></span>**Table A.12: ModeSwitchInterface**

*Note* The NvBlockSwComponentType defines non volatile data which data can be shared between SwComponentPrototypes. The non volatile data of the

*Base* ARElement, ARObject, AtomicSwComponentType, AtpBlueprint, AtpBlueprintable,

**Table A.13: NvBlockSwComponentType**

*Note* A sender/receiver interface declares a number of data elements to be sent and

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

CollectableElement, DataInterface, Identifiable, MultilanguageReferrable,

— AUTOSAR CONFIDENTIAL —

1..\* aggr The data elements of this

SenderReceiverInterface.

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

NvBlockSwComponentType are accessible via provided and required ports.

AtpClassifier, AtpType, CollectableElement, Identifiable, MultilanguageReferrable,

NVRAM Block.

Point.shortLabel

\* aggr Specification of the properties of exactly one

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

<span id="page-58-1"></span>vh.latestBindingTime=preCompileTime

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

\* aggr InvalidationPolicy for a particular dataElement

<span id="page-59-0"></span>**Table A.14: SenderReceiverInterface**

Instances of this class are only to be created in ECU Configuration phase for the

AtpClassifier, AtpType, CollectableElement, Identifiable, MultilanguageReferrable,

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:** atp.recommendedPackage=SwComponentTypes

PackageableElement, Referrable, SwComponentType

**Tags:** atp.recommendedPackage=SwAddrMethods

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, CollectableElement,

specific purpose of the service configuration.

*Note* ServiceSwComponentType is used for configuring services for a given ECU.

*Base* ARElement, ARObject, AtomicSwComponentType, AtpBlueprint, AtpBlueprintable,

<span id="page-59-1"></span>**Table A.15: ServiceSwComponentType**

*Note* Used to assign a common addressing method, e.g. common memory section, to data

Identifiable, MultilanguageReferrable, PackageableElement, Referrable

option Identifier \* attr This attribute introduces the ability to specify

— AUTOSAR CONFIDENTIAL —

or code objects. These objects could actually live in different modules or components.

0..1 attr Enumeration to specify the name pattern of the Memory Allocation Keyword.

further intended properties of the MemorySection

These properties are handled as to be selected. The intended options are mentioned in the list.

In the Memory Mapping configuration, this option

in with the related objects shall be placed.

list is used to determine an appropriate

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

MemMapAddressingModeSet.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note* – – – – –

*Package* M2::MSR::DataDictionary::AuxillaryObjects

*Attribute Type Mul. Kind Note*

MemoryAllocati onKeywordPolic

yType

InvalidationPolic

*Class* **ServiceSwComponentType**

y

*Class* **SwAddrMethod**

memoryAll ocationKey wordPolicy

60 of 65

invalidation Policy

variables (inclusive those which are implementing VariableDataPrototypes). Therefore this is an implementation constraint for initialization code of BSW modules (especially RTE) as well as the start-up code which initializes the memory segment to which the AutosarDataPrototypes referring to the SwAddrMethod's are later on

If the attribute is not defined it has the identical

semantic as the attribute value "INIT"

0..1 attr Defines the type of memory sections which can be associated with this addresssing method.

0..1 attr Specifies the expected initialization of the

mapped.

<span id="page-60-0"></span>**Table A.16: SwAddrMethod**

*Note* Defines how the data objects (variables, calibration parameters etc.) are to be stored

*Base* ARElement, ARObject, CollectableElement, Identifiable, MultilanguageReferrable,

<span id="page-60-1"></span>**Table A.17: SwRecordLayout**

*Note* Specifies how a record layout is set up. Using SwRecordLayoutGroup it recursively

swRecordLayoutGroupContentType may reference other SwRecordLayouts, SwRecordLayoutVs and SwRecordLayoutGroups for the modeled record layout.

— AUTOSAR CONFIDENTIAL —

models iterations through axis values. The subelement

in the ECU memory. As an example, this definition specifies the sequence of axis points in the ECU memory. Iterations through axis values are stored within the

1 aggr This is the top level record layout group.

**Tags:** xml.roleElement=true; xml.roleWrapper Element=false; xml.sequenceOffset=20; xml.type Element=false; xml.typeWrapperElement=false

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

*Attribute Type Mul. Kind Note*

SectionInitializat ionPolicyType

MemorySection

*Package* M2::MSR::DataDictionary::RecordLayout

sub-elements swRecordLayoutGroup.

PackageableElement, Referrable

*Attribute Type Mul. Kind Note*

*Package* M2::MSR::DataDictionary::RecordLayout

*Attribute Type Mul. Kind Note*

[SwRecordLayo](#page-60-1) [utGroup](#page-60-1)

*Class* **SwRecordLayoutGroup**

*Base* ARObject

**Tags:** atp.recommendedPackage=SwRecordLayouts

Type

*Class* **SwRecordLayout**

sectionIniti alizationPo

sectionTyp

swRecordL ayoutGrou

p

61 of 65

e

licy

0..1 aggr This aggregation allows a brief description about

surrounding record layout.

A2l keywords.

attribute.

layout group.

aggregated.

Identifier 0..1 attr This attribute is used to denote the component to

name.

— AUTOSAR CONFIDENTIAL —

AxisIndexType 0..1 attr This attribute specifies the iteration axis number

<span id="page-61-0"></span>shortLabel Identifier 1 attr This attribute specifies a name which can be used

**Tags:** xml.sequenceOffset=20

A2l recordlayout keywords in

**Tags:** xml.sequenceOffset=5

**Tags:** xml.sequenceOffset=3

0..1 ref This association allows to specify record layout

Obviously, the axis referred to by

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=30

0..1 attr This attribute denotes the semantics in particular

the particular record layout group which can help to identify the entry. In-depth documentation should be added to the introduction of the

in terms of the corresponding A2L-Keyword. This is to support the mapping of the more general record layouts in AUTOSAR/MSR to the specific

It is possible to express the specific semantics of

swRecordlayoutGroup but not always vice versa. Therefore the mapping is provided in this optional

e.g. when ECU code is generated from the record

groups to iterate over generic axis parameters. For example, if the generic axis parameter is an array, the record layout group will iterate over this array.

swRecordLayoutGroupAxis shall be a generic axis in which the referenced SwGenericAxisType is

which the group in question applies. Thus, the record layout supports structured objects.

This secures independence from the sequence of components, because they can be referred to via

for a SwRecordLayoutGroup. The current record layout group then refers exactly to the axis with this number. This means that the values are taken

by iterating along the thus referenced axis.

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

*Attribute Type Mul. Kind Note*

OverviewParagr

youtSemantics

SwGenericAxis ParamType

desc MultiLanguage

aph

category AsamRecordLa

swGeneric AxisParam Type

swRecordL ayoutCom ponent

swRecordL ayoutGrou pAxis

62 of 65

0..1 aggr This is the contents of the recordLayout which is produced for every step of iteration.

0..1 attr This attribute specifies the iterator index for the

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=80

at "-1" which is the last element.

specified in swMaxTextSize.

**Tags:** xml.sequenceOffset=70

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

0..1 attr This attribute specifies the end point for the

is commenced.

NameToken 0..1 attr This attribute attributes a symbolic name to the

Integer 0..1 attr This attribute specifies the step width for the

is "1".

**Table A.18: SwRecordLayoutGroup**

— AUTOSAR CONFIDENTIAL —

layout group.

**Tags:** xml.roleElement=false; xml.roleWrapper Element=false; xml.sequenceOffset=100; xml.type Element=false; xml.typeWrapperElement=false

point in the axis from which a record layout group

Negative values are also possible, i.e. the value -4 counts from the fourth value from the end. If this property is missing, the iteration starts with '1'.

iterator of the superimposed record layout group.

iterator index that is used for the current record

Note that negative values are also possible, in case of the starting point is higher than the endpoint. If the property is missing, the step width

iteration. Negative values are also possible, i.e. the value -4 counts up to the fourth value from the end. If this property is not there, the iteration ends

Note that depending on the arraySizeSemantics of SwTextProps the iteration ends at the value

This can be referenced as a loop index in contained SwRecordLayoutV elements.

*Attribute Type Mul. Kind Note*

SwRecordLayo utGroupContent

RecordLayoutIt eratorPoint

RecordLayoutIt eratorPoint

swRecordL ayoutGrou pContentT ype

swRecordL ayoutGrou pFrom

swRecordL ayoutGrou pIndex

swRecordL ayoutGrou pStep

swRecordL ayoutGrou pTo

63 of 65

0..1 aggr This aggregation allows for a brief description

surrounding record layout.

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=5

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=3

0..1 ref This association supports the case that a value

**Tags:** xml.sequenceOffset=70

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

0..1 attr This attribute denotes the semantics in particular

about the particular record layout value which can help to identify the entry. In-depth documentation

in terms of the corresponding A2L-Keyword. This is to support the mapping of the more general record layouts in AUTOSAR/MSR to the specific A2l keywords. It is possible to express the specific semantics of A2l RecordLayout keywords in swRecordlayoutGroup but not always vice versa. Therefore the mapping is provided in this optional

case a specific encoding is intended. If no base type is referred, the base type referenced initially in the corresponding DataPrototype is to be used.

e.g. when ECU code is generated from the record

from a generic axis definition shall be stored. This value is denoted by a particular generic axis

should be added to the introduction of the

<span id="page-63-0"></span>SwRecordLayoutGroup. If no baseType is present, the SwBaseType referenced initially in the parent SwRecordLayoutGroup is valid. The specification of swRecordLayoutVAxis gives the axis of the values which shall be stored in accordance with the current record layout SwRecordLayoutGroup. In

swRecordLayoutVProp one can specify the information which shall be stored.

attribute.

baseType SwBaseType 0..1 ref This association allows to refer to a base type in

shortLabel Identifier 1 attr This attribute specifies a name which can be used

— AUTOSAR CONFIDENTIAL —

layout value.

parameter type.

*Class* **SwRecordLayoutV**

*Base* ARObject

desc MultiLanguage

aph

category AsamRecordLa

swGeneric AxisParam Type

64 of 65

*Package* M2::MSR::DataDictionary::RecordLayout

*Attribute Type Mul. Kind Note*

OverviewParagr

youtSemantics

SwGenericAxis ParamType

*Note* This element specifies which values are stored for the current

values that are stored in the record.

In case of nested iterators (mainly for

These symbolic names relate to

swRecordVIndex refers to the symbolic names of the iterators for which the axis value shall be

multidimensional objects) the iterator names are specified as whitespace-separated names.

swRecordLayoutGroupIndex. The iterators are processed from left to right in such a manner that they symbolize the loop index from the outside to

It is considered an error if more components are

current record layout, in the form of hex digits. It is

specified than axes exist in the related

also used to specify the fix value for e.g.

values separated by whitespaces, refer to the

The iterators are processed from left to right, in such a manner that they symbolize the loop index

It is considered an error if the record layout is referenced by an entity which has less number of

stored. More details see below. The standardized values foreseen for this attribute are defined in

axes than index names referenced here.

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=80

from the outside to the inside.

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=50

Document ID 682: AUTOSAR\_TR\_GeneralBlueprintsSupplement

symbolic values given in swRecordLayoutGroupIndex .

AxisIndexType 0..1 attr This attribute gives the index of the axis of which

the inside.

Integer 0..1 attr This attribute specifies the filler character for the

FIXRIGHTDIFF.

NameTokens 0..1 attr The symbolic value for iteration, or the symbolic

NameToken 0..1 attr This attribute describes the kind of values to be

**Table A.19: SwRecordLayoutV**

— AUTOSAR CONFIDENTIAL —

[TPS\_SWCT\_01489].

ApplicationDataType.

stored in the record.

*Attribute Type Mul. Kind Note*

swRecordL ayoutVAxis

swRecordL ayoutVFix Value

swRecordL ayoutVInd

<span id="page-64-0"></span>swRecordL ayoutVPro

p

65 of 65

ex