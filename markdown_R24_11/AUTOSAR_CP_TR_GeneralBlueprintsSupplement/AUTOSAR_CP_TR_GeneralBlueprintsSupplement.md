general blueprints for AUTOSAR

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

published

5

1 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

• Update Multi dimensional ValueBlock

• Multi dimensional ValueBlock

• Extend description of FIX\_AXIS

• Include Mentioned Class Tables

• Changed Document Status from Final to

• Include Physical Dimensions and Units

**Document Title** Supplementary material of

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 682

AUTOSAR

• Extended Blueprint artifacts

• Initial Release

• Composition of Blueprint artifacts

• Include Test Case Blueprint artifacts

4

2 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

AUTOSAR Release Management

AUTOSAR Release Management

2016-11-30 4.3.0

2015-07-31 4.2.2

AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

AUTOSAR

[1 Introduction](#page-6-0) 7

[2 Overview General Blueprints](#page-7-0) 8

[3 Visualization of SwRecordLayouts](#page-12-0) 13

[3.1 Distributed Data Points](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [3.1.1 Record Layout: Distr](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . 14 [3.1.1.1 Logical view](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . 14 [3.1.1.2 Memory representation](#page-13-2) . . . . . . . . . . . . . . . . . 14 [3.1.1.3 ARXML representation](#page-14-0) . . . . . . . . . . . . . . . . . . 15

[3.2 Curves](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [3.2.1 Record Layout: Cur](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . 17 [3.2.1.1 Logical view](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . 17 [3.2.1.2 Memory representation](#page-16-3) . . . . . . . . . . . . . . . . . 17 [3.2.1.3 ARXML representation](#page-17-0) . . . . . . . . . . . . . . . . . . 18 [3.2.2 Record Layout: IntCur](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . 18 [3.2.2.1 Logical view](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.2.2.2 Memory representation](#page-18-0) . . . . . . . . . . . . . . . . . 19 [3.2.2.3 ARXML representation](#page-19-0) . . . . . . . . . . . . . . . . . . 20 [3.2.3 Record Layout: FixIntCur](#page-20-0) . . . . . . . . . . . . . . . . . . . . . 21 [3.2.3.1 Logical view](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . 21 [3.2.3.2 Memory representation](#page-21-0) . . . . . . . . . . . . . . . . . 22 [3.2.3.3 ARXML representation](#page-21-1) . . . . . . . . . . . . . . . . . . 22

[3.3 Maps](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [3.3.1 Definition of Indexing](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . 22 [3.3.2 Transform Logical View in Memory Representation](#page-23-0) . . . . . . . 24 [3.3.3 Record Layout: Map](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . 26

4 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

[2.1 AUTOSAR\\_MOD\\_BSWServiceInterfaces\\_Blueprint](#page-7-1) . . . . . . . . . . . . 8 [2.2 AUTOSAR\\_MOD\\_BswModuleEntrys\\_Blueprint](#page-8-0) . . . . . . . . . . . . . . 9 [2.3 AUTOSAR\\_MOD\\_BswServiceInterfaceMappings\\_Blueprint](#page-8-1) . . . . . . . 9 [2.4 AUTOSAR\\_MOD\\_BswServiceDataTypes\\_Blueprint](#page-8-2) . . . . . . . . . . . . 9 [2.5 AUTOSAR\\_MOD\\_CommonDataTypes\\_Blueprint](#page-8-3) . . . . . . . . . . . . . 9 [2.6 AUTOSAR\\_MOD\\_BswDataTypes\\_Blueprint](#page-8-4) . . . . . . . . . . . . . . . . 9 [2.7 AUTOSAR\\_MOD\\_IFL\\_RecordLayouts\\_Blueprint](#page-8-5) . . . . . . . . . . . . . 9 [2.8 AUTOSAR\\_MOD\\_IFX\\_RecordLayouts\\_Blueprint](#page-8-6) . . . . . . . . . . . . . 9 [2.9 AUTOSAR\\_MOD\\_Cube\\_RecordLayouts\\_Blueprint](#page-9-0) . . . . . . . . . . . . 10 [2.10 AUTOSAR\\_MOD\\_ValBlk\\_SwRecordLayouts\\_Blueprint](#page-9-1) . . . . . . . . . . 10 [2.11 AUTOSAR\\_MOD\\_MemoryMapping\\_SwAddrMethods\\_Blueprint](#page-9-2) . . . . . 10 [2.12 AUTOSAR\\_MOD\\_SWCServiceRelatedInterfaces\\_Blueprint](#page-9-3) . . . . . . . 10 [2.13 AUTOSAR\\_MOD\\_PhyiscalDimensions\\_Blueprint](#page-9-4) . . . . . . . . . . . . . 10 [2.14 AUTOSAR\\_MOD\\_Units\\_Blueprint](#page-9-5) . . . . . . . . . . . . . . . . . . . . . . 10 [2.15 AUTOSAR\\_TR\\_PredefinedNames\\_Blueprint](#page-9-6) . . . . . . . . . . . . . . . . 10 [2.16 AUTOSAR\\_TP\\_FormulaLanguage\\_TestCases\\_Blueprint](#page-10-0) . . . . . . . . . 11 [2.17 Composition of Blueprints](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

AUTOSAR

[3.3.3.1 Logical view](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . 27 [3.3.3.2 Memory representation \(COLUMN\\_DIR\)](#page-26-1) . . . . . . . . 27 [3.3.3.3 ARXML representation](#page-27-0) . . . . . . . . . . . . . . . . . . 28 [3.3.4 Record Layout: IntMap](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . 29 [3.3.4.1 Logical view](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . 29 [3.3.4.2 Memory representation \(COLUMN\\_DIR\)](#page-28-2) . . . . . . . . 29 [3.3.4.3 ARXML representation](#page-29-0) . . . . . . . . . . . . . . . . . . 30 [3.3.4.4 Memory representation \(ROW\\_DIR\)](#page-30-0) . . . . . . . . . . 31 [3.3.4.5 ARXML representation](#page-31-0) . . . . . . . . . . . . . . . . . . 32 [3.3.5 Record Layout: IntMap 3 x 4](#page-32-0) . . . . . . . . . . . . . . . . . . . 33 [3.3.5.1 Logical view](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . 34 [3.3.5.2 Memory representation](#page-34-0) . . . . . . . . . . . . . . . . . 35 [3.3.6 Record Layout: FixIntMap](#page-35-0) . . . . . . . . . . . . . . . . . . . . . 36 [3.3.6.1 Logical view](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . 37 [3.3.6.2 Memory representation \(COLUMN\\_DIR\)](#page-36-1) . . . . . . . . 37 [3.3.6.3 ARXML representation](#page-37-0) . . . . . . . . . . . . . . . . . . 38

[3.4 Multidimensional Arrays](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [3.4.1 Definition of Indexing](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . 39 [3.4.2 Record Layout: Cuboid](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . 40 [3.4.2.1 Logical view](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . 40 [3.4.2.2 Memory representation](#page-40-0) . . . . . . . . . . . . . . . . . 41 [3.4.2.3 ARXML representation](#page-41-0) . . . . . . . . . . . . . . . . . . 42 [3.4.3 Record Layout: Cube\\_4 and Cube\\_5](#page-43-0) . . . . . . . . . . . . . . 44 [3.4.3.1 Logical view](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . 44 [3.4.3.2 Memory representation](#page-46-0) . . . . . . . . . . . . . . . . . 47 [3.4.3.3 ARXML representation](#page-48-0) . . . . . . . . . . . . . . . . . . 49

[3.5 Value and ValueBlock](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [3.5.1 Record Layout: Value](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . 52 [3.5.1.1 Logical view](#page-51-2) . . . . . . . . . . . . . . . . . . . . . . . . 52 [3.5.1.2 Memory representation](#page-51-3) . . . . . . . . . . . . . . . . . 52 [3.5.1.3 ARXML representation](#page-51-4) . . . . . . . . . . . . . . . . . . 52 [3.5.2 Record Layout: One dimensional ValueBlock](#page-52-0) . . . . . . . . . . 53 [3.5.2.1 Logical view](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . 53 [3.5.2.2 Memory representation](#page-52-2) . . . . . . . . . . . . . . . . . 53 [3.5.2.3 ARXML representation](#page-52-3) . . . . . . . . . . . . . . . . . . 53 [3.5.3 Record Layout: Multi dimensional ValueBlock](#page-53-0) . . . . . . . . . . 54 [3.5.3.1 Logical view](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . 54 [3.5.3.2 Memory representation](#page-53-2) . . . . . . . . . . . . . . . . . 54 [3.5.3.3 ARXML representation](#page-54-0) . . . . . . . . . . . . . . . . . . 55

[4 Additional SwRecordLayouts](#page-55-0) 56

[5 Units and Physical Dimensions](#page-56-0) 57

[A Mentioned Class Tables](#page-57-0) 58

5 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

AUTOSAR

**References**

<span id="page-5-0"></span>[1] Standardization Template

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-5-2"></span>[3] Specification of Floating Point Interpolation Routines

<span id="page-5-3"></span>[4] Specification of Fixed Point Interpolation Routines

AUTOSAR\_CP\_TPS\_BSWModuleDescriptionTemplate

<span id="page-5-1"></span>[2] Basic Software Module Description Template

AUTOSAR\_CP\_SWS\_IFLLibrary

AUTOSAR\_CP\_SWS\_IFXLibrary

AUTOSAR\_CP\_SWS\_MemoryMapping

AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-5-7"></span>[8] XML Specification of Application Interfaces AUTOSAR\_CP\_MOD\_AISpecification

AUTOSAR\_FO\_TR\_PredefinedNames

AUTOSAR\_CP\_TR\_SWCModelingGuide

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

6 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

<span id="page-5-4"></span>[5] Specification of Memory Mapping

<span id="page-5-5"></span>[6] Specification of NVRAM Manager

<span id="page-5-6"></span>[7] Software Component Template

<span id="page-5-8"></span>[9] Predefined Names in AUTOSAR

<span id="page-5-9"></span>[10] SW-C and System Modeling Guide

AUTOSAR

<span id="page-6-0"></span>**1 Introduction**

This technical report provides additional information to existing blueprints.

7 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

AUTOSAR

<span id="page-7-0"></span>**2 Overview General Blueprints**

AUTOSAR\_MOD\_GeneralBlueprints. Currently it contains

• AUTOSAR\_MOD\_BswModuleEntrys\_Blueprint

• AUTOSAR\_MOD\_BSWServiceInterfaces\_Blueprint

• AUTOSAR\_MOD\_BswServiceDataTypes\_Blueprint

• AUTOSAR\_MOD\_CommonDataTypes\_Blueprint

• AUTOSAR\_MOD\_IFL\_RecordLayouts\_Blueprint

• AUTOSAR\_MOD\_IFX\_RecordLayouts\_Blueprint

• AUTOSAR\_MOD\_PhyiscalDimensions\_Blueprint

• AUTOSAR\_TR\_PredefinedNames\_Blueprint

• AUTOSAR\_MOD\_Units\_Blueprint

based on the BSW UML Model.

• AUTOSAR\_MOD\_Cube\_SwRecordLayouts\_Blueprint

• AUTOSAR\_MOD\_ValBlk\_SwRecordLayouts\_Blueprint

• AUTOSAR\_MOD\_MemoryMapping\_SwAddrMethods\_Blueprint

• AUTOSAR\_MOD\_SWCServiceRelatedInterfaces\_Blueprint

• AUTOSAR\_TP\_FormulaLanguage\_TestCases\_Blueprint.

<span id="page-7-1"></span>**2.1 AUTOSAR\_MOD\_BSWServiceInterfaces\_Blueprint**

The AUTOSAR\_MOD\_BSWServiceInterfaces\_Blueprint provides for a variety of BSW modules blueprinted specification of their Standardized AUTOSAR Interfaces which consists of [ClientServerInterface](#page-62-0)s, [ModeDeclarationGroup](#page-65-0)s, [ModeSwitchInterface](#page-66-0)s, [SenderReceiverInterface](#page-66-1)s and [ServiceSwCompo](#page-67-0)[nentType](#page-67-0)s. Inside these blueprints also the [BlueprintPolicy](#page-57-1) is used. A detailed description of the [BlueprintPolicy](#page-57-1) is given in [\[1\]](#page-5-0). The ARXML file is generated

8 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

• AUTOSAR\_MOD\_BswDataTypes\_Blueprint

• AUTOSAR\_MOD\_BswServiceInterfaceMappings\_Blueprint

The General Blueprints are provided in auxiliary package

AUTOSAR

<span id="page-8-0"></span>**2.2 AUTOSAR\_MOD\_BswModuleEntrys\_Blueprint**

[BswModuleDescription](#page-57-2)s and [BswModuleEntry](#page-60-0)s based on [\[2\]](#page-5-1).

<span id="page-8-2"></span>**2.4 AUTOSAR\_MOD\_BswServiceDataTypes\_Blueprint**

<span id="page-8-3"></span>**2.5 AUTOSAR\_MOD\_CommonDataTypes\_Blueprint**

<span id="page-8-4"></span>**2.6 AUTOSAR\_MOD\_BswDataTypes\_Blueprint**

<span id="page-8-5"></span>**2.7 AUTOSAR\_MOD\_IFL\_RecordLayouts\_Blueprint**

<span id="page-8-6"></span>**2.8 AUTOSAR\_MOD\_IFX\_RecordLayouts\_Blueprint**

[uleEntryBlueprintMapping](#page-62-1)s based on [\[1\]](#page-5-0).

and General Definitions based on [\[1\]](#page-5-0).

based on [\[1\]](#page-5-0).

The AUTOSAR\_MOD\_BswModuleEntrys\_Blueprint provides blueprints of the

<span id="page-8-1"></span>**2.3 AUTOSAR\_MOD\_BswServiceInterfaceMappings\_Blueprint**

The AUTOSAR\_MOD\_BswServiceInterfaceMappings\_Blueprint provides blueprints of the mapping per client-server-interface [ClientServerInterfaceToBswMod-](#page-62-1)

The AUTOSAR\_MOD\_BswServiceDataTypes\_Blueprint provides blueprints of the [DataConstr](#page-63-0)s, [CompuMethod](#page-63-1)s and [ImplementationDataType](#page-64-0)s for Services

The AUTOSAR\_MOD\_CommonDataTypes\_Blueprint provides blueprints of the [Base-](#page-57-3)[Type](#page-57-3)s, [CompuMethod](#page-63-1)s and [ImplementationDataType](#page-64-0)s for Platform, Standard

The AUTOSAR\_MOD\_BswDataTypes\_Blueprint provides blueprints of the [DataCon](#page-63-0)[str](#page-63-0)s, [CompuMethod](#page-63-1)s and [ImplementationDataType](#page-64-0)s for BSW based on [\[1\]](#page-5-0).

The AUTOSAR\_MOD\_IFL\_RecordLayouts\_Blueprint provides blueprints of the [In-](#page-64-1)

The AUTOSAR\_MOD\_IFX\_RecordLayouts\_Blueprint provides blueprints of the [In-](#page-64-1)

9 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

[terpolationRoutineMappingSet](#page-64-1)s and [SwRecordLayout](#page-68-0)s based on [\[3\]](#page-5-2).

[terpolationRoutineMappingSet](#page-64-1)s and [SwRecordLayout](#page-68-0)s based on [\[4\]](#page-5-3).

AUTOSAR

<span id="page-9-0"></span>**2.9 AUTOSAR\_MOD\_Cube\_RecordLayouts\_Blueprint**

[SwRecordLayout](#page-68-0)s for cuboids.

[SwRecordLayout](#page-68-0)s for Value and Valueblocks.

blueprints of the [SwAddrMethod](#page-67-1)s based on [\[5\]](#page-5-4).

[NvBlockSwComponentType](#page-66-2)s as described in [\[7\]](#page-5-6).

<span id="page-9-5"></span>**2.14 AUTOSAR\_MOD\_Units\_Blueprint**

scribed in [\[8\]](#page-5-7).

The AUTOSAR\_MOD\_Cube\_RecordLayouts\_Blueprint provides blueprints of

The AUTOSAR\_MOD\_ValBlk\_SwRecordLayouts\_Blueprint provides blueprints of

<span id="page-9-2"></span>**2.11 AUTOSAR\_MOD\_MemoryMapping\_SwAddrMethods\_Blueprint**

The AUTOSAR\_MOD\_MemoryMapping\_SwAddrMethods\_Blueprint provides

<span id="page-9-3"></span>**2.12 AUTOSAR\_MOD\_SWCServiceRelatedInterfaces\_Blueprint**

<span id="page-9-4"></span>**2.13 AUTOSAR\_MOD\_PhyiscalDimensions\_Blueprint**

used for Unit definitions as, e.g. in AUTOSAR\_MOD\_Units\_Blueprint.

<span id="page-9-6"></span>**2.15 AUTOSAR\_TR\_PredefinedNames\_Blueprint**

The AUTOSAR\_MOD\_SWCServiceRelatedInterfaces\_Blueprint provides blueprints of the [ClientServerInterface](#page-62-0)s derived from the Standardized AUTOSAR Interfaces of the NVRAM Manager [\[6\]](#page-5-5). Those [ClientServerInterface](#page-62-0)s are used for

The AUTOSAR\_MOD\_PhyiscalDimensions\_Blueprint provides a collection of blueprints of Standardized AUTOSAR Physical Dimensions definitions which are

The AUTOSAR\_MOD\_Units\_Blueprint provides a collection of blueprints of Standardized AUTOSAR Units definitions which are used, e.g. for interface definitions as de-

The AUTOSAR\_TR\_PredefinedNames\_Blueprint provides various predefined names used in AUTOSAR models and documents [\[9\]](#page-5-8). They are available as blueprints based

10 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

<span id="page-9-1"></span>**2.10 AUTOSAR\_MOD\_ValBlk\_SwRecordLayouts\_Blueprint**

AUTOSAR

on AUTOSAR XML model. In this model, the predefined names are represented as

The AUTOSAR\_TP\_FormulaLanguage\_TestCases\_Blueprint provides various prede-

The blueprints are composed by different elements which can be applied use case

[BswModuleDescription](#page-57-2)

AUTOSAR\_MOD\_BswServiceInterfaces\_Blueprint x x x x x

AUTOSAR\_MOD\_BswModuleEntrys\_Blueprint x x AUTOSAR\_MOD\_BswServiceInterfaceMappings\_Blueprint x AUTOSAR\_MOD\_SWCServiceRelatedInterfaces\_Blueprint x

> AUTOSAR\_MOD\_BswServiceDataTypes\_Blueprint x x x AUTOSAR\_MOD\_CommonDataTypes\_Blueprint x x x AUTOSAR\_MOD\_BswDataTypes\_Blueprint x x x

> > **Table 2.1: Overview Blueprint Elements**

11 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

[BswModuleEntry](#page-60-0)

 [ClientServerInterface](#page-62-0)

[ClientServerInterfaceToBswModuleEntryBlueprintMapping](#page-62-1)

[CompuMethod](#page-63-1)

[DataConstr](#page-63-0)

 [ImplementationDataType](#page-64-0)

[ModeDeclarationGroup](#page-65-0)

[ModeSwitchInterface](#page-66-0)

[SenderReceiverInterface](#page-66-1)

[ServiceSwComponentType](#page-67-0)

<span id="page-10-2"></span>specific. Table [2.1](#page-10-2) provides an overview of the elements decribed by blueprints.

<span id="page-10-0"></span>**2.16 AUTOSAR\_TP\_FormulaLanguage\_TestCases\_Blueprint**

fined test cases to validate the formula language expressions.

<span id="page-10-1"></span>**2.17 Composition of Blueprints**

[Keyword](#page-65-1)s according to [\[1\]](#page-5-0).

AUTOSAR

Compose Complete Service Interface Table

Compose Complete Module Entrys Table

«input»

Compose Complete Service Interface Mapping Table

AUTOSAR\_MOD\_BswServiceInterface\_Blueprint

AUTOSAR\_MOD\_GeneralBlueprints

«input»

AUTOSAR\_MOD\_BswServiceDataTypes\_Blueprint

«input»

1 «input»

«input»

**Figure 2.1: Composition of different tables based on blueprints**

12 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

«input»

«input»

1

1

1

1

1

1

Common Blueprint AUTOSAR\_MOD\_BswModuleEntrys\_Blueprint

«input»

AUTOSAR\_MOD\_CommonDataTypes\_Blueprint

AUTOSAR\_MOD\_BswServiceInterfaces Mapping\_Blueprint

AUTOSAR\_MOD\_BswDataTypes\_Blueprint

1

AUTOSAR

AUTOSAR CP R24-11

Complete Module Entrys Table (Model Representation)

«input»

«input»

«output» 1

«output» 1

«output» 1

Complete Service Interface Mapping Table (Model Representation)

Complete Service Interface Table (Model Representation)

1

1

<span id="page-12-0"></span>**3 Visualization of SwRecordLayouts**

graphical elements are illustrated in figure [3.1.](#page-12-2)

The visualization of the [SwRecordLayout](#page-68-0)s follows a unique representation. The used

<span id="page-12-2"></span>**Figure 3.1: Legend of used graphical elements**

The logical view represents the definitive elements as number of sampling points, axis elements and data values. The data values are arranged according to the applicable dimension. Curves are visualized one dimensional (e.g. one column, see figure [3.7\)](#page-18-1).

The memory representation illustrates the storage of values in linear memory. In case the [SwRecordLayout](#page-68-0) defines also the elements as number of sampling points and axis elements (blue rectangle) the memory representation starts with these. Subsequently the storage of data values follows (orange rectangle). In case the [SwRecord-](#page-68-0)[Layout](#page-68-0) does not define the elements as number of sampling points and axis elements

The ARXML representation lists the significant part of the ARXML file describing the

This chapter describes the record layout for distributed data point search. This means that this [SwRecordLayout](#page-68-0) describes only the number of sampling points and the axis values. It does not describe any values. In this case several curves can used the same

13 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

Maps are visualized in a two dimensional matrix, see figure [3.19\)](#page-28-3).

the memory representation starts with the storage of data values.

[SwRecordLayout](#page-68-0).

<span id="page-12-1"></span>**3.1 Distributed Data Points**

axis (distributed data points), see figure [3.3.](#page-15-0)

AUTOSAR

The figure [3.2](#page-13-3) illustrates the logical view of the [SwRecordLayout](#page-68-0) Distr. Nx represents the standardized value of [SwRecordLayoutV](#page-70-0).[swRecordLayoutVProp](#page-71-0) and is documented in [TPS\_SWCT\_01489]. In the scope of this example the value COUNT is

<span id="page-13-3"></span>**Figure 3.2: Distr Logical View**

Due to the fact that the number of sampling points and the axis values (content of this record layout definition) are not stored in memory without any curve definition no

14 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

<span id="page-13-0"></span>**3.1.1 Record Layout: Distr**

<span id="page-13-2"></span>**3.1.1.2 Memory representation**

memory representation is defined.

<span id="page-13-1"></span>**3.1.1.1 Logical view**

used.

AUTOSAR

Extract of the record layout Distr\_s16 from AUTOSAR\_MOD\_IFX\_RecordLayouts\_Blueprint.arxml.

**<SHORT-NAME NAME-PATTERN=**"{blueprintName}"**>**Distr\_s16**</SHORT-NAME>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**N**</SHORT-LABEL>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**X**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**1**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

**Listing 3.1: Record Layout: Distr\_s16 in ARXML representation**

15 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**1**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**COUNT**</SW-RECORD-LAYOUT-V-PROP>**

<span id="page-14-0"></span>**3.1.1.3 ARXML representation**

**<SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP>**

**<!-- SW-RECORD-LAYOUT: Distr\_s8 -->**

Different curves can be assigned to one distribution.

**</SW-RECORD-LAYOUT>**

**<CATEGORY>**INDEX\_INCR**</CATEGORY>**

**<SW-RECORD-LAYOUT>**

AUTOSAR

<span id="page-15-0"></span>**Figure 3.3: Curves assigned to Distribution Logical View**

Both curves use the same distribution (AXIS 1), e.g. illustrated by the purple-dotted lines (x value 25) with different values (AXIS 0), curve values (y values 65 and 15).

**Figure 3.4: Curves assigned to same Distribution**

16 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

AUTOSAR

<span id="page-16-0"></span>**3.2 Curves**

<span id="page-16-1"></span>**3.2.1 Record Layout: Cur**

<span id="page-16-3"></span>**3.2.1.2 Memory representation**

<span id="page-16-2"></span>**3.2.1.1 Logical view**

in the lower part.

This chapter describes the record layout for a curve.

The figure [3.5](#page-16-4) illustrates the logical view of the [SwRecordLayout](#page-68-0) Cur. The number of sampling points (Nx) and the elements of [AXIS 1] are not defined inside this [SwRecordLayout](#page-68-0). The [SwRecordLayoutGroup](#page-68-1) with the [shortLabel](#page-69-0) Val is shown

<span id="page-16-4"></span>**Figure 3.5: Cur Logical View**

**Figure 3.6: Cur Memory Representation**

17 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

The [SwRecordLayout](#page-68-0) Cur illustrated in figure [3.5](#page-16-4) is stored as follows:

This means that the data is stored in direction of columns ([1],[2],[3], ...).

AUTOSAR

Extract of the record layout Cur\_s16 from AUTOSAR\_MOD\_IFX\_RecordLayouts\_Blueprint.arxml.

**<SHORT-NAME NAME-PATTERN=**"{blueprintName}"**>**Cur\_s16**</SHORT-NAME>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Val**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**X**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**0**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP> <SW-RECORD-LAYOUT-V-INDEX>**X**</SW-RECORD-LAYOUT-V-INDEX>**

**Listing 3.2: Record Layout: Cur\_s16 in ARXML representation**

This chapter describes the record layout for a curve with integrated data point search. This means that this [SwRecordLayout](#page-68-0) represents a complete curve with number of sampling points, number of axis and values. It describes all elements of the curve.

The figure [3.7](#page-18-1) illustrates the logical view of the [SwRecordLayout](#page-68-0) IntCur. Nx represents the number of sampling points and is given by the standardized value of [SwRecordLayoutV](#page-70-0).[swRecordLayoutVProp](#page-71-0). In the scope of this example the value COUNT is used. The [SwRecordLayoutGroup](#page-68-1) with the [shortLabel](#page-69-0) Val is shown in the lower part. Its elements are indexed by [AXIS 1] from value (AXIS 1: = 1) to value

18 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

<span id="page-17-0"></span>**3.2.1.3 ARXML representation**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP>**

<span id="page-17-1"></span>**3.2.2 Record Layout: IntCur**

(AXIS 1: = -1) there -1 gives the last value.

<span id="page-17-2"></span>**3.2.2.1 Logical view**

**<!-- SW-RECORD-LAYOUT: Cur\_s8 -->**

**</SW-RECORD-LAYOUT>**

**<CATEGORY>**COLUMN\_DIR**</CATEGORY>**

**<SW-RECORD-LAYOUT>**

AUTOSAR

<span id="page-18-1"></span>**Figure 3.7: IntCur Logical View**

**Figure 3.8: IntCur Memory Representation**

19 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

The [SwRecordLayout](#page-68-0) IntCur illustrated in figure [3.7](#page-18-1) is stored as follows:

This means that the data is stored in direction of columns ([1],[2],[3], ...).

<span id="page-18-0"></span>**3.2.2.2 Memory representation**

AUTOSAR

Extract of the record layout IntCur\_s16\_s8 from

**<SHORT-NAME NAME-PATTERN=**"{blueprintName}"**>**IntCur\_s16\_s8**</SHORT-NAME>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**N**</SHORT-LABEL>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**X**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**X**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**1**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Val**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**0**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint8**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**0**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP> <SW-RECORD-LAYOUT-V-INDEX>**X**</SW-RECORD-LAYOUT-V-INDEX>**

**Listing 3.3: Record Layout: IntCur\_s16\_s8 in ARXML representation**

20 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**1**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**COUNT**</SW-RECORD-LAYOUT-V-PROP>**

<span id="page-19-0"></span>**3.2.2.3 ARXML representation**

**<SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP>**

**<!-- SW-RECORD-LAYOUT: IntCur\_s16\_u16 -->**

**</SW-RECORD-LAYOUT>**

**<CATEGORY>**INDEX\_INCR**</CATEGORY>**

**<CATEGORY>**COLUMN\_DIR**</CATEGORY>**

**<SW-RECORD-LAYOUT>**

AUTOSAR\_MOD\_IFX\_RecordLayouts\_Blueprint.arxml.

AUTOSAR

This chapter describes the record layout for a curve with fixed axis points. Fixed axis exist in three categories: FIX\_AXIS\_PAR, FIX\_AXIS\_PAR\_DIST and

The number of sampling points (Nx), the Offset, the shift and the distance values are

**Figure 3.9: FIX\_AXIS\_PAR (left), FIX\_AXIS\_PAR\_DIST (middle), FIX\_AXIS\_PAR\_LIST**

The figure [3.10](#page-20-2) illustrates the logical view of the [SwRecordLayout](#page-68-0) FixIntCur. The [SwRecordLayoutGroup](#page-68-1) with the [shortLabel](#page-69-0) Val is shown in the lower part. Its elements are indexed by virtual [AXIS 1] which is fixed and of category FIX\_AXIS\_PAR

<span id="page-20-2"></span>**Figure 3.10: FixIntCur Logical View**

21 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

These values are not defined inside [SwRecordLayout](#page-68-0)s with fixed axis points.

<span id="page-20-0"></span>**3.2.3 Record Layout: FixIntCur**

**(right)**

<span id="page-20-1"></span>**3.2.3.1 Logical view**

and not defined inside this [SwRecordLayout](#page-68-0).

FIX\_AXIS\_PAR\_LIST, see [TPS\_SWCT\_01748] in [\[7\]](#page-5-6).

represented in the following chapters by these logical views:

AUTOSAR

<span id="page-21-0"></span>**3.2.3.2 Memory representation**

<span id="page-21-1"></span>**3.2.3.3 ARXML representation**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP>**

<span id="page-21-3"></span>**3.3.1 Definition of Indexing**

**</SW-RECORD-LAYOUT>**

<span id="page-21-2"></span>**3.3 Maps**

**<CATEGORY>**COLUMN\_DIR**</CATEGORY>**

**<!-- SW-RECORD-LAYOUT: FixIntCur\_s8\_s8 -->**

is defined by the row index (m) and the column index (n).

**<SW-RECORD-LAYOUT>**

The [SwRecordLayout](#page-68-0) FixIntCur illustrated in figure [3.10](#page-20-2) is stored as follows:

This means that the data is stored in direction of columns ([1],[2],[3], ...).

AUTOSAR\_MOD\_IFX\_RecordLayouts\_Blueprint.arxml.

**Figure 3.11: FixIntCur Memory Representation**

Extract of the record layout FixIntCur\_s16\_s16 from

**<SHORT-NAME NAME-PATTERN=**"{blueprintName}"**>**FixIntCur\_s16\_s16**</SHORT-NAME>**

**Listing 3.4: Record Layout: FixIntCur\_s16\_s16 in ARXML representation**

To understand the visualization of [SwRecordLayout](#page-68-0)s it is important to set-up a common understanding of the used indexing. There is the indexing used by matrix definition in linear algebra and by cartesian coordinate systems. In linear algebra a matrix A(m,n)

22 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Val**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**X**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**0**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP> <SW-RECORD-LAYOUT-V-INDEX>**X**</SW-RECORD-LAYOUT-V-INDEX>**

AUTOSAR

<span id="page-22-0"></span>**Figure 3.12: Linear Algebra Matrix**

The cartesian coordinate system which is used by AUTOSAR and ASAM assigns AXIS 2 (AXIS\_PTS\_Y) to the row index (m) and AXIS 1 (AXIS\_PTS\_X) to the column index (n). This is the essential point in the transformation from indexing in matrix definition to the representation in cartesian coordinate system. The matrix element a(2,3) in figure [3.12](#page-22-0) is represented in the cartesian coordinate system in figure [3.13](#page-22-1) by (AXIS 1) x = 3

<span id="page-22-1"></span>**Figure 3.13: Cartesian Coordinate System**

Based on this transformation definition the following visualization of [SwRecordLay](#page-68-0)[out](#page-68-0)s shall improve a better common understanding of the provided [SwRecordLay-](#page-68-0)

23 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

and (AXIS 2) y = 2.

[out](#page-68-0)s.

AUTOSAR

<span id="page-23-0"></span>**3.3.2 Transform Logical View in Memory Representation**

in [3.3.1.](#page-21-3)

The logical view is represented by m-by-n matrix (two dimensional matrix) as described

**Figure 3.14: Matrix Representation**

Each element of a matrix is denoted by an index with two subscripts [AXIS 2, AXIS 1]. For instance, [2,3] represents the element at the second row (AXIS 2) and third column (AXIS 1) of a matrix. The index of the matrix can be transformed to the memory

• storage of array values in column-major order in linear memory -> COLUMN\_DIR

, a multidimensional array in linear memory is organized such

• storage of array values in row-major order in linear memory -> ROW\_DIR

<span id="page-23-1"></span><sup>1</sup>The scientific programming language Fortran uses column-major ordering.

that columns are stored one after the other. The first element of the first column [1,1] is selected and then inside this column all elements will iterate up to the last element [-1,1] (indicated by the red arrow in figure [3.15\)](#page-24-0). The last element is defined in [SwRecord-](#page-68-0)[Layout](#page-68-0) by '-1'. Afterwards the first element of the second column [1,2] is selected and

24 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

representation in two different ways:

the iteration starts again as in the first column.

In column-major order[1](#page-23-1)

AUTOSAR

<span id="page-24-0"></span>**Figure 3.15: Transformation Matrix in column-major order**

This listing illustrates two nested FOR-loops in case of column-major order whereas

the outer loop iterates over AXIS 1 and the inner loop iterates over AXIS 2.

iteration along column (AXIS 2 iterates, AXIS 1 is fixed !)

rows are stored one after the other. The first element of the first row [1,1] is selected and then inside this row all elements will iterate up to the last element [1,-1] (indicated by the blue arrow in figure [3.16\)](#page-25-1). Afterwards the first element of the second row [2,1] is

25 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

, a multidimensional array in linear memory is organized such that

iteration along row (AXIS 1 iterates, AXIS 2 is fixed !)

(select row element; outer loop)

start with first element (AXIS 1: = 1)

(select column element; inner loop)

start with first element (AXIS 2: = 1)

end with last element (AXIS 2: = -1)

selected and the iteration starts again as in the first row.

<span id="page-24-1"></span><sup>2</sup>The C programming language uses row-major ordering.

end with last element (AXIS 1: = -1)

[

[

]

]

...

In row-major order[2](#page-24-1)

AUTOSAR

<span id="page-25-1"></span>**Figure 3.16: Transformation Matrix in row-major order**

This listing illustrates two nested FOR-loops in case of row-major order whereas the

outer loop iterates over AXIS 2 and the inner loop iterates over AXIS 1.

iteration along column (AXIS 2 iterates, AXIS 1 is fixed !)

iteration along row (AXIS 1 iterates, AXIS 2 is fixed !)

26 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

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

]

...

<span id="page-25-0"></span>**3.3.3 Record Layout: Map**

AUTOSAR

The figure [3.17](#page-26-2) illustrates the logical view of the [SwRecordLayout](#page-68-0) Map. The number of sampling points (Nx, Ny) and the elements of [AXIS 2, AXIS 1] are not defined inside this [SwRecordLayout](#page-68-0). The [SwRecordLayoutGroup](#page-68-1) with the [shortLabel](#page-69-0)

<span id="page-26-2"></span>**Figure 3.17: Map Logical View**

The matrix element a(2,3) in figure [3.17](#page-26-2) is represented by (AXIS 1) x = 3 and (AXIS 2)

The [SwRecordLayout](#page-68-0) Map illustrated in figure [3.17](#page-26-2) is stored in case of category

27 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

<span id="page-26-1"></span>**3.3.3.2 Memory representation (COLUMN\_DIR)**

<span id="page-26-0"></span>**3.3.3.1 Logical view**

y = 2.

COLUMN\_DIR as follows:

Val is shown in the lower part.

AUTOSAR

**Figure 3.18: Map Memory Representation**

This means that the data is stored first in direction of columns and then in direction of

**<SHORT-NAME NAME-PATTERN=**"{blueprintName}"**>**Map\_s16**</SHORT-NAME>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Val**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**X**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**2**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Y**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**0**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP> <SW-RECORD-LAYOUT-V-INDEX>**X Y**</SW-RECORD-LAYOUT-V-INDEX>**

**Listing 3.5: Record Layout: Map\_s16 in ARXML representation**

28 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

Extract of the record layout Map\_s16 from AUTOSAR\_MOD\_IFX\_RecordLayouts\_Blueprint.arxml.

rows ([1,1],[2,1],[3,1], ...).

**<SW-RECORD-LAYOUT>**

**</SW-RECORD-LAYOUT>**

<span id="page-27-0"></span>**3.3.3.3 ARXML representation**

**<SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

**<CATEGORY>**COLUMN\_DIR**</CATEGORY>**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP>**

**<!-- SW-RECORD-LAYOUT: Map\_s8 -->**

AUTOSAR

This chapter describes the record layout for a map with integrated data point search.

The figure [3.19](#page-28-3) illustrates the logical view of the [SwRecordLayout](#page-68-0) IntMap. Nx and Ny represent the number of sampling points given by the standardized values of [SwRecordLayoutV](#page-70-0).[swRecordLayoutVProp](#page-71-0). In the following example the dimensions of Nx and Ny are not fixed defined but given by a range indicated by index values. In the scope of this example the value COUNT is used. The [SwRecordLayoutGroup](#page-68-1) with the [shortLabel](#page-69-0) Val is shown in the lower part. Its elements are indexed by [AXIS 2, AXIS 1] from value (AXIS 2: = 1, AXIS 1: = 1) to value (AXIS 2: = -1, AXIS 1: = -1) there -1 gives the last value.

<span id="page-28-3"></span>**Figure 3.19: IntMap Logical View**

The matrix element a(2,3) in figure [3.19](#page-28-3) is represented by (AXIS 1) x = 3 and (AXIS 2)

The [SwRecordLayout](#page-68-0) IntMap illustrated in figure [3.19](#page-28-3) is stored in case of category

29 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

<span id="page-28-2"></span>**3.3.4.2 Memory representation (COLUMN\_DIR)**

<span id="page-28-0"></span>**3.3.4 Record Layout: IntMap**

<span id="page-28-1"></span>**3.3.4.1 Logical view**

y = 2.

COLUMN\_DIR as follows:

AUTOSAR

**Figure 3.20: IntMap Memory Representation (COLUMN\_DIR)**

This means that the data is stored first in direction of columns and then in direction of

Extract of the record layout IntMap\_s16s16\_s16 from

**<SHORT-NAME NAME-PATTERN=**"{blueprintName}"**>**IntMap\_s16s16\_s16**</SHORT-NAME>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Nx**</SHORT-LABEL>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Ny**</SHORT-LABEL>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**X**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**X**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**1**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

30 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**1**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**COUNT**</SW-RECORD-LAYOUT-V-PROP>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**2**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**COUNT**</SW-RECORD-LAYOUT-V-PROP>**

rows ([1,1],[2,1],[3,1], ...).

**<SW-RECORD-LAYOUT>**

<span id="page-29-0"></span>**3.3.4.3 ARXML representation**

**<SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> <SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**<CATEGORY>**INDEX\_INCR**</CATEGORY>**

AUTOSAR\_MOD\_IFX\_RecordLayouts\_Blueprint.arxml.

AUTOSAR

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP>**

**<!-- SW-RECORD-LAYOUT: IntMap\_s16s16\_s8 -->**

<span id="page-30-0"></span>**3.3.4.4 Memory representation (ROW\_DIR)**

**</SW-RECORD-LAYOUT>**

ROW\_DIR as follows:

**<CATEGORY>**INDEX\_INCR**</CATEGORY>**

**<CATEGORY>**COLUMN\_DIR**</CATEGORY>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Y**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**2**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Y**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**2**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Val**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**X**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**2**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Y**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**0**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP> <SW-RECORD-LAYOUT-V-INDEX>**X Y**</SW-RECORD-LAYOUT-V-INDEX>**

**Listing 3.6: Record Layout: IntMap\_s16s16\_s16 in ARXML representation**

The [SwRecordLayout](#page-68-0) IntMap illustrated in figure [3.19](#page-28-3) is stored in case of category

31 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

AUTOSAR

**Figure 3.21: IntMap Memory Representation (ROW\_DIR)**

This means that the data are stored first in direction of rows and then in direction of

Extract of the record layout IntMap\_s8s16\_s16 from

**<SHORT-NAME NAME-PATTERN=**"{blueprintName}"**>**IntMap\_s8s16\_s16**</SHORT-NAME>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Nx**</SHORT-LABEL>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Ny**</SHORT-LABEL>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**X**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**X**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint8**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**1**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

32 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint8**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**1**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**COUNT**</SW-RECORD-LAYOUT-V-PROP>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint8**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**2**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**COUNT**</SW-RECORD-LAYOUT-V-PROP>**

columns ([1,1],[1,2],[1,3], ...).

**<SW-RECORD-LAYOUT>**

<span id="page-31-0"></span>**3.3.4.5 ARXML representation**

**<SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> <SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V>**

**<CATEGORY>**INDEX\_INCR**</CATEGORY>**

AUTOSAR\_MOD\_IFX\_RecordLayouts\_Blueprint.arxml.

AUTOSAR

**</SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

**<CATEGORY>**ROW\_DIR**</CATEGORY>**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP>**

<span id="page-32-0"></span>**3.3.5 Record Layout: IntMap 3 x 4**

their handling is given here.

(AXIS 1) of a matrix.

**<!-- SW-RECORD-LAYOUT: IntMap\_s16s8\_s8 -->**

**</SW-RECORD-LAYOUT>**

**<CATEGORY>**INDEX\_INCR**</CATEGORY>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Y**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**2**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Y**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**2**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Val**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**2**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Y**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**X**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**0**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP> <SW-RECORD-LAYOUT-V-INDEX>**Y X**</SW-RECORD-LAYOUT-V-INDEX>**

**Listing 3.7: Record Layout: IntMap\_s8s16\_s16 in ARXML representation**

Non-symmetrical matrices are commonly used and therefore a detailed description of

The logical view is represented by 3-by-4 matrix (two dimensional matrix). Each element of a matrix is denoted by an index with two subscripts [AXIS 2, AXIS 1]. For instance, [3,2] represents the element at the third row (AXIS 2) and second column

33 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

AUTOSAR

**Figure 3.22: 3 x 4 Matrix Representation**

**Figure 3.23: Transform 3 x 4 Matrix in column-major order**

**Figure 3.24: Transform 3 x 4 Matrix in row-major order**

The figure [3.25](#page-34-1) illustrates the logical view of the SwRecordLayout IntMap for the 3 x 4 matrix. Nx and Ny represent the number of sampling points given by the standardized values of [SwRecordLayoutV](#page-70-0).[swRecordLayoutVProp](#page-71-0). In the following example the dimensions are of Nx = 4 and Ny = 3. In the scope of this example the value COUNT is used. The [SwRecordLayoutGroup](#page-68-1) with the [shortLabel](#page-69-0) Val is shown in the lower

34 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

In case of column-major order transformation the 3 x 4 matrix results in

and in case of row-major order transformation the 3 x 4 matrix results in.

<span id="page-33-0"></span>**3.3.5.1 Logical view**

AUTOSAR

part. Its elements are indexed by [AXIS 2, AXIS 1] from value (AXIS 2: = 1, AXIS 1: = 1) to value (AXIS 2: = 3, AXIS 1: = 4). AXIS 1 is assigned to Valx and shown above

<span id="page-34-1"></span>**Figure 3.25: IntMap Logical View 3 x 4 Matrix**

The SwRecordLayout IntMap of 3 x 4 matrix illustrated in figure [3.26](#page-34-2) is stored in case

<span id="page-34-2"></span>**Figure 3.26: IntMap Memory Representation (COLUMN\_DIR) 3 x 4 Matrix**

This means that the data is stored first in direction of columns and then in direction of rows. This means for Valx(1) ([1,1],[2,1],[3,1]), for Valx(2) ([1,2],[2,2],[3,2]), for Valx(3)

The SwRecordLayout IntMap of 3 x 4 matrix illustrated in figure [3.27](#page-35-1) is stored in case

35 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

<span id="page-34-0"></span>**3.3.5.2 Memory representation**

of category COLUMN\_DIR as follows:

([1,3],[2,3],[3,3]) and for Valx(4) ([1,4],[2,4],[3,4]).

of category ROW\_DIR as follows:

the values. AXIS 2 is assigned to Valy and shown on the left side of the values.

AUTOSAR

<span id="page-35-1"></span>**Figure 3.27: IntMap Memory Representation (ROW\_DIR) 3 x 4 Matrix**

This means that the data is stored first in direction of rows and then in direction of columns. This means for Valy(1) ([1,1],[1,2],[1,3],[1,4]), for Valy(2)

This chapter describes the record layout for a map with fixed axis points. Fixed axis exist in three categories: FIX\_AXIS\_PAR, FIX\_AXIS\_PAR\_DIST and

The number of sampling points (Nx, Ny), the Offset, the shift and the distance values

**Figure 3.28: FIX\_AXIS\_PAR (left), FIX\_AXIS\_PAR\_DIST (middle), FIX\_AXIS\_PAR\_LIST**

36 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

These values are not defined inside [SwRecordLayout](#page-68-0)s with fixed axis points.

([2,1],[2,2],[2,3],[2,4]), for Valy(3) ([3,1],[3,2],[3,3],[3,4]).

FIX\_AXIS\_PAR\_LIST, see [TPS\_SWCT\_01748] in [\[7\]](#page-5-6).

are represented in the following chapters by these logical views:

<span id="page-35-0"></span>**3.3.6 Record Layout: FixIntMap**

**(right)**

AUTOSAR

The figure [3.29](#page-36-2) illustrates the logical view of the [SwRecordLayout](#page-68-0) FixIntMap. The [SwRecordLayoutGroup](#page-68-1) with the [shortLabel](#page-69-0) Val is shown in the lower part. Its elements are indexed by [AXIS 2, AXIS 1] from value (AXIS 2: = 1, AXIS 1: = 1) to

<span id="page-36-2"></span>**Figure 3.29: FixIntMap Logical View**

The matrix element a(2,3) in figure [3.29](#page-36-2) is represented by (AXIS 1) x = 3 and (AXIS 2)

The [SwRecordLayout](#page-68-0) FixIntMap illustrated in figure [3.29](#page-36-2) is stored in case of category

37 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

<span id="page-36-1"></span>**3.3.6.2 Memory representation (COLUMN\_DIR)**

value (AXIS 2: = -1, AXIS 1: = -1) there -1 gives the last value.

<span id="page-36-0"></span>**3.3.6.1 Logical view**

y = 2.

COLUMN\_DIR as follows:

AUTOSAR

**Figure 3.30: FixIntMap Memory Representation**

This means that the data is stored in direction of columns and then in direction of rows

Extract of the record layout FixIntMap\_s16\_s16 from

**<SHORT-NAME NAME-PATTERN=**"{blueprintName}"**>**FixIntMap\_s16\_s16**</SHORT-NAME>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Val**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**X**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**2**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Y**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**0**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP> <SW-RECORD-LAYOUT-V-INDEX>**X Y**</SW-RECORD-LAYOUT-V-INDEX>**

**Listing 3.8: Record Layout: FixIntMap\_s16\_s16 in ARXML representation**

38 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

([1,1],[2,1],[3,1], ...).

**<SW-RECORD-LAYOUT>**

**</SW-RECORD-LAYOUT>**

<span id="page-37-0"></span>**3.3.6.3 ARXML representation**

**<SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

AUTOSAR\_MOD\_IFX\_RecordLayouts\_Blueprint.arxml.

**<CATEGORY>**COLUMN\_DIR**</CATEGORY>**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP>**

**<!-- SW-RECORD-LAYOUT: FixIntMap\_s8\_s8 -->**

AUTOSAR

The following [SwRecordLayout](#page-68-0)s are not part of

This chapter describes record layouts for multidimensional arrays as cuboids, cube\_4

To define record layouts for arrays with more than two dimensions the same approach

In linear algebra, a 3-dimensional matrix is defined by A(l,m,n). Even though the specifics of symbolic matrix notation varies widely, the subscripts are intentionally defined as follows (see figure [3.31\)](#page-38-2): slice or plane index (l), the row index (m) and the column index (n). The row index (m) and the column index (n) span maps as known from figure [3.12.](#page-22-0) The slice or plane index (l) builds an array of maps defined by the

<span id="page-38-2"></span>**Figure 3.31: Linear Algebra Matrix with more than two dimensions**

39 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

AUTOSAR\_MOD\_IFX\_RecordLayouts\_Blueprint.arxml.

<span id="page-38-0"></span>**3.4 Multidimensional Arrays**

is used as for maps described in [3.3.1.](#page-21-3)

<span id="page-38-1"></span>**3.4.1 Definition of Indexing**

and cube\_5.

indexes (m,n).

AUTOSAR

The transformation from indexing in matrix definition to the representation in Cartesian

<span id="page-39-2"></span>**Figure 3.32: Cartesian Coordiate System with an array of maps**

The (AXIS 1) and (AXIS 2) span a map. The (AXIS 3) builds an array of these maps called slices. Each of these slices will define a three-dimensional Euclidean space which determines every point by three "'coordinates"': (AXIS 1), (AXIS 2) and the

It is essential to understand that the (AXIS 3) is not providing the value of the data point. The (AXIS 3) gives the number of the three-dimensional Euclidean spaces in the

The figure [3.33](#page-40-1) illustrates the logical view of the [SwRecordLayout](#page-68-0) Cuboid. The number of sampling points (Nx, Ny, Nz) are defined by separate [SwRecordLayoutV](#page-70-0)s inside the [SwRecordLayout](#page-68-0). In the following example the dimensions are of Nx = 5, Ny = 4 and Nz = 2. The elements of [AXIS 1, AXIS 2, AXIS 3] are defined by separate [SwRecordLayoutGroup](#page-68-1)s inside the enclosing [SwRecordLayoutGroup](#page-68-1). The [SwRecordLayoutGroup](#page-68-1) with the [shortLabel](#page-69-0) Val defines the values of the data

40 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

coordinate system is shown in figure [3.32.](#page-39-2)

value.

cuboid.

<span id="page-39-0"></span>**3.4.2 Record Layout: Cuboid**

points and is shown in the lower part.

<span id="page-39-1"></span>**3.4.2.1 Logical view**

This chapter describes the record layout for a cuboid.

AUTOSAR

<span id="page-40-1"></span>**Figure 3.33: Cuboid Logical View**

The first slice (AXIS 3: = 1) is illustrated by the dotted rectangular area named Valz(1),

The [SwRecordLayout](#page-68-0) Cuboid illustrated in figure [3.33](#page-40-1) is stored in case of category

41 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

the second slice (AXIS 3: = 2) correspondently named by Valz(2).

<span id="page-40-0"></span>**3.4.2.2 Memory representation**

COLUMN\_DIR as follows:

AUTOSAR

**Figure 3.34: Cuboid Memory Representation (COLUMN\_DIR)**

This means that the data is stored in direction of columns and then in direction of rows starting with the first slice ([1,1,1],[1,2,1],[1,3,1], ... ,[1,4,5]). The second slice starts

The ARXML representation of the record layout Cuboid\_s16s16s16\_s16 is given in two parts for illustrative reason. The first part defines the number of sampling points and

**<SHORT-NAME NAME-PATTERN=**"{blueprintName}"**>**Cuboid\_s16s16s16\_s16**</SHORT-**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Nx**</SHORT-LABEL>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Ny**</SHORT-LABEL>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Nz**</SHORT-LABEL>**

42 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**1**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**COUNT**</SW-RECORD-LAYOUT-V-PROP>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**2**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**COUNT**</SW-RECORD-LAYOUT-V-PROP>**

with ([2,1,1],[2,2,1],[2,3,1], ... ,[2,4,5]) and follows the same pattern.

<span id="page-41-0"></span>**3.4.2.3 ARXML representation**

**<SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> <SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> <SW-RECORD-LAYOUT-V>**

the elements of axis. **<SW-RECORD-LAYOUT>**

**NAME>**

AUTOSAR

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**3**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**COUNT**</SW-RECORD-LAYOUT-V-PROP>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**X**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**X**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**1**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Y**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**2**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Y**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**2**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Z**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**3**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Z**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**3**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

**Listing 3.9: Record Layout of Cuboid - part one**

The second part defines the values of the data points. Inside the [SwRecordLay](#page-68-1)[outGroup](#page-68-1) with the [shortLabel](#page-69-0) Val the definition of memory representation (COL-UMN\_DIR or ROW\_DIR) has to be unique. This means that memory representation of

43 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

**</SW-RECORD-LAYOUT-V> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

**<CATEGORY>**INDEX\_INCR**</CATEGORY>**

**<CATEGORY>**INDEX\_INCR**</CATEGORY>**

**<CATEGORY>**INDEX\_INCR**</CATEGORY>**

AUTOSAR

the map (AXIS 1 and AXIS 2) and those of the slice (AXIS 3) have to be equal. In case

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Val**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**3**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Z**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**X**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**2**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Y**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**0**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP> <SW-RECORD-LAYOUT-V-INDEX>**Z X Y**</SW-RECORD-LAYOUT-V-INDEX>**

**Listing 3.10: Record Layout of Cuboid - part two**

The combination of different base types e.g. a Cuboid\_u8s16u16\_u32 are technically

This chapter describes the record layouts for Cube\_4 and Cube\_5. The Cube\_4 stores an array of Cuboids with incremented or decremented (AXIS 4). The Cube\_5 correspondingly stores an array of Cube\_4s with incremented or decremented (AXIS 5). In

The figure [3.35](#page-45-0) illustrates the logical view of the [SwRecordLayout](#page-68-0) Cube\_4. The number of sampling points (Nx, Ny, Nz1, Nz2) are defined by separate [SwRecord-](#page-70-0)[LayoutV](#page-70-0)s inside the [SwRecordLayout](#page-68-0). In the following example the dimensions are

44 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

<span id="page-43-2"></span>of listing [3.10](#page-43-2) the memory representation COLUMN\_DIR is defined.

**<CATEGORY>**COLUMN\_DIR**</CATEGORY>**

**<CATEGORY>**COLUMN\_DIR**</CATEGORY>**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP>**

**<!-- SW-RECORD-LAYOUT: Cuboid\_s8s16s16\_s16 ROW-DIR -->**

possible but not further described in this document.

this version of the document only Cube\_4 is described.

<span id="page-43-0"></span>**3.4.3 Record Layout: Cube\_4 and Cube\_5**

**</SW-RECORD-LAYOUT>**

<span id="page-43-1"></span>**3.4.3.1 Logical view**

AUTOSAR

of Nx = 5, Ny = 4, Nz1 = 2 and Nz2 = 3. The elements of [AXIS 1, AXIS 2, AXIS 3, AXIS 4] are defined by separate [SwRecordLayoutGroup](#page-68-1)s inside the [SwRecordLayout](#page-68-0). The [SwRecordLayoutGroup](#page-68-1) with the [shortLabel](#page-69-0) Val defines the values of the data

45 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

points and is shown at the right side.

AUTOSAR

<span id="page-45-0"></span>**Figure 3.35: Cube\_4 Logical View**

46 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

AUTOSAR

The first array of cuboids (AXIS 4: = 1) is illustrated by the blue rectangular area named Valz2(1) at the top in figure [3.35.](#page-45-0) It contains the cuboid with the slices Valz1(1) and Valz1(2). The second array of cuboids (AXIS 4: = 2) and the third one (AXIS 4: = 3) are illustrated in the middle and at the bottom in figure [3.35.](#page-45-0) Both contain cuboids with the slices Valz1(1) and Valz1(2). Each element of a matrix is denoted by an index with

The [SwRecordLayout](#page-68-0) Cube\_4 illustrated in figure [3.35](#page-45-0) is stored in case of category

<span id="page-46-1"></span>**Figure 3.36: Cube\_4 Memory Representation (COLUMN\_DIR)**

The data values are stored in the following order: starting with the iteration along cuboids Valz2(1), Valz2(2) and Valz2(3). Inside each of these iterations the iteration along slices Valz1(1) and Valz1(2) run. Inside each of these iterations the iteration along the maps is executed as known from [3.3.2.](#page-23-0) The data values of cuboids Valz2(2)

47 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

and Valz2(3) are intentionally not completely illustrated in figure [3.36.](#page-46-1)

(AXIS 4 iterates, AXIS 3, AXIS 2 and AXIS 1 are fixed !)

(select cuboid; loop level 4)

start with first cuboid (AXIS 4: = 1)

iteration along cubuids

four subscripts [AXIS 4, AXIS 3, AXIS 2, AXIS 1].

<span id="page-46-0"></span>**3.4.3.2 Memory representation**

COLUMN\_DIR as follows:

[

[

AUTOSAR

(select slice; loop level 3)

start with first slice (AXIS 3: = 1)

(select row element; loop level 2)

start with first row (AXIS 1: = 1)

iteration along column

end with last row (AXIS 1: = 4)

end with last slice (AXIS 3: = 2)

end with last cuboid (AXIS 4: = 3)

(select column element; loop level 1)

start with column element (AXIS 2: = 1)

end with last column (AXIS 2: = 5)

(AXIS 3 iterates, AXIS 4, AXIS 2 and AXIS 1 are fixed !)

(AXIS 1 iterates, AXIS 4, AXIS 3 and AXIS 2 are fixed !)

(AXIS 2 iterates, AXIS 4, AXIS 3 and AXIS 1 are fixed !)

48 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

iteration along slices

iteration along row

[

[

]

]

]

]

...

AUTOSAR

The ARXML representation of the record layout Cube\_4\_s16s16s16s16\_s16 is given in three parts for illustrative reason. The first part defines the number of sampling

**<SHORT-NAME NAME-PATTERN=**"{blueprintName}"**>**Cube\_4\_s16s16s16s16\_s16**</SHORT-**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Nx**</SHORT-LABEL>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Ny**</SHORT-LABEL>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Nz1**</SHORT-LABEL>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Nz2**</SHORT-LABEL>**

**Listing 3.11: Record Layout of Cube\_4 - part one**

The second part defines the elements of axis [AXIS 1, AXIS 2, AXIS 3, AXIS 4]. **<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**X**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**X**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**1**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

49 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**1**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**COUNT**</SW-RECORD-LAYOUT-V-PROP>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**2**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**COUNT**</SW-RECORD-LAYOUT-V-PROP>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**3**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**COUNT**</SW-RECORD-LAYOUT-V-PROP>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**4**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**COUNT**</SW-RECORD-LAYOUT-V-PROP>**

<span id="page-48-0"></span>**3.4.3.3 ARXML representation**

points (Nx, Ny, Nz1, Nz2).

**<SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> <SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> <SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> <SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V>**

**<CATEGORY>**INDEX\_INCR**</CATEGORY>**

**<SW-RECORD-LAYOUT>**

**NAME>**

AUTOSAR

**</SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

**<CATEGORY>**INDEX\_INCR**</CATEGORY>**

**<CATEGORY>**INDEX\_INCR**</CATEGORY>**

**<CATEGORY>**INDEX\_INCR**</CATEGORY>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Y**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**2**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Y**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**2**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Z1**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**3**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Z1**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**3**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Z2**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**4**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Z2**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**4**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

**Listing 3.12: Record Layout of Cube\_4 - part two**

50 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

AUTOSAR

The third part defines the values of the data points. Inside the [SwRecordLayout-](#page-68-1)[Group](#page-68-1) with the [shortLabel](#page-69-0) Val the nesting of the axis definies the memory representation. In case of listing [3.13](#page-50-0) the memory representation COLUMN\_DIR is defined.

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Val**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**4**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Z2**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**3**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Z1**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**1**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**X**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<SW-RECORD-LAYOUT-GROUP-AXIS>**2**</SW-RECORD-LAYOUT-GROUP-AXIS> <SW-RECORD-LAYOUT-GROUP-INDEX>**Y**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**0**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

**Listing 3.13: Record Layout of Cube\_4 - part three**

51 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

**<SW-RECORD-LAYOUT-V-INDEX>**Z2 Z1 X Y**</SW-RECORD-LAYOUT-V-INDEX>**

<span id="page-50-0"></span>The (AXIS 2) iterates along the column.

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP>**

**<!-- SW-RECORD-LAYOUT: Cube\_5\_u8s16s16s16s16\_s16 COLUMN\_DIR -->**

**</SW-RECORD-LAYOUT>**

**<CATEGORY>**COLUMN\_DIR**</CATEGORY>**

**<CATEGORY>**COLUMN\_DIR**</CATEGORY>**

**<CATEGORY>**COLUMN\_DIR**</CATEGORY>**

AUTOSAR

The figure [3.37](#page-51-5) illustrates the logical view of the [SwRecordLayout](#page-68-0) Value. This

<span id="page-51-5"></span>**Figure 3.37: Value Logical View**

**Figure 3.38: Value Memory Representation**

**Listing 3.14: Record Layout of Value**

52 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

The [SwRecordLayout](#page-68-0) Val illustrated in figure [3.37](#page-51-5) is stored as follows:

**<SHORT-NAME NAME-PATTERN=**"{blueprintName}"**>**Val\_s16**</SHORT-NAME>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**0**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Val**</SHORT-LABEL>**

<span id="page-51-0"></span>**3.5 Value and ValueBlock**

<span id="page-51-3"></span>**3.5.1.2 Memory representation**

<span id="page-51-4"></span>**3.5.1.3 ARXML representation**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP>**

**<!-- SW-RECORD-LAYOUT: Val\_u16 -->**

**<SW-RECORD-LAYOUT>**

**</SW-RECORD-LAYOUT>**

[SwRecordLayout](#page-68-0) contains only one value.

<span id="page-51-1"></span>**3.5.1 Record Layout: Value**

<span id="page-51-2"></span>**3.5.1.1 Logical view**

AUTOSAR

<span id="page-52-0"></span>**3.5.2 Record Layout: One dimensional ValueBlock**

The figure [3.39](#page-52-4) illustrates the logical view of the [SwRecordLayout](#page-68-0) ValueBlock. This [SwRecordLayout](#page-68-0) is an array of values (similar to an axis but without the number of

<span id="page-52-4"></span>**Figure 3.39: ValueBlock Logical View**

The [SwRecordLayout](#page-68-0) ValueBlock illustrated in figure [3.40](#page-52-5) is stored as follows:

<span id="page-52-5"></span>**Figure 3.40: Value Memory Representation**

**<SHORT-NAME NAME-PATTERN=**"{blueprintName}"**>**ValBlk\_s16**</SHORT-NAME>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Val**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**Listing 3.15: Record Layout of ValueBlock**

53 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**0**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP>**

<span id="page-52-1"></span>**3.5.2.1 Logical view**

<span id="page-52-2"></span>**3.5.2.2 Memory representation**

<span id="page-52-3"></span>**3.5.2.3 ARXML representation**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP>**

**<!-- SW-RECORD-LAYOUT: ValBlk\_u16 -->**

**</SW-RECORD-LAYOUT>**

**<CATEGORY>**COLUMN\_DIR**</CATEGORY>**

**<SW-RECORD-LAYOUT>**

axis points).

AUTOSAR

<span id="page-53-0"></span>**3.5.3 Record Layout: Multi dimensional ValueBlock**

2. N<sup>j</sup> defines the number of values in a dedicated dimension.

for up to two dimensions.

<span id="page-53-1"></span>**3.5.3.1 Logical view**

<span id="page-53-2"></span>**3.5.3.2 Memory representation**

as follows:

In general AUTOSAR and ASAM support multi dimensional ValueBlocks. The following example shows a two dimensional SwRecordLayout. Therefore the AUTOSAR\_MOD\_ValBlk\_SwRecordLayouts\_Blueprint.arxml contains only blueprints

The figure [3.41](#page-53-3) illustrates the logical view of the SwRecordLayout Multi dimensional ValueBlock. This SwRecordLayout is an array of values (similar to a map or cuboid but without axis points). N<sup>i</sup> defines the dimension of the ValueBlock, in this example to i =

<span id="page-53-3"></span>**Figure 3.41: Multi dimensional ValueBlock Logical View**

The SwRecordLayout Multi dimensional ValueBlock illustrated in figure [3.41](#page-53-3) is stored

**Figure 3.42: Multi dimensional ValueBlock Memory Representation**

54 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

AUTOSAR

**<SHORT-NAME NAME-PATTERN=**"{blueprintName}"**>**ValBlk2Dim\_s16**</SHORT-NAME>**

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Val**</SHORT-LABEL>**

**<SW-RECORD-LAYOUT-GROUP-INDEX>**i**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/sint16**</BASE-TYPE-REF> <SW-RECORD-LAYOUT-V-AXIS>**0**</SW-RECORD-LAYOUT-V-AXIS> <SW-RECORD-LAYOUT-V-PROP>**VALUE**</SW-RECORD-LAYOUT-V-PROP> <SW-RECORD-LAYOUT-V-INDEX>**i j**</SW-RECORD-LAYOUT-V-INDEX>**

**Listing 3.16: Record Layout of Multi dimensional ValueBlock**

Hint: Comparable with FixIntMap. Due to ASAM the dimension is not limited, the

55 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

**<SW-RECORD-LAYOUT-GROUP-INDEX>**j**</SW-RECORD-LAYOUT-GROUP-INDEX> <SW-RECORD-LAYOUT-GROUP-FROM>**1**</SW-RECORD-LAYOUT-GROUP-FROM> <SW-RECORD-LAYOUT-GROUP-TO>**-1**</SW-RECORD-LAYOUT-GROUP-TO>**

<span id="page-54-0"></span>**3.5.3.3 ARXML representation**

**<SW-RECORD-LAYOUT-GROUP> <SW-RECORD-LAYOUT-GROUP>**

**<CATEGORY>**COLUMN\_DIR**</CATEGORY>**

**<SW-RECORD-LAYOUT-GROUP>**

**<SW-RECORD-LAYOUT-V>**

**</SW-RECORD-LAYOUT-V> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP> </SW-RECORD-LAYOUT-GROUP>**

**<!-- SW-RECORD-LAYOUT: ValBlk2Dim\_u16 -->**

examples in ASAM will represent up to 3 dimension.

**<SW-RECORD-LAYOUT>**

**</SW-RECORD-LAYOUT>**

AUTOSAR

<span id="page-55-0"></span>**4 Additional SwRecordLayouts**

dedicated SWS documents.

Contents will be updated.

In this chapter further [SwRecordLayout](#page-68-0) will be described which are not covered by

56 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

AUTOSAR

<span id="page-56-0"></span>**5 Units and Physical Dimensions**

SWCT\_01068], [constr\_1026] and [constr\_1255].

The Units and Physical Dimension are defined accordingly to the description in [\[10\]](#page-5-9) and [\[7\]](#page-5-6) by [TPS\_SWCT\_01285], [TPS\_SWCT\_01056], [TPS\_SWCT\_01057], [TPS\_SWCT\_01058], [TPS\_SWCT\_01736], [TPS\_SWCT\_01059], [TPS\_SWCT\_- 01737], [TPS\_SWCT\_01060], [TPS\_SWCT\_01060], [TPS\_SWCT\_01061], [TPS\_-

57 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

AUTOSAR

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

BaseTypeDefinition 1 aggr This is the actual definition of the base type.

<span id="page-57-1"></span>**Table A.1: BaseType**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::AbstractBlueprintStructure *Note* This meta-class represents the ability to indicate whether blueprintable elements will be modifiable or not

attributeName String 1 attr This identifies the related attribute of a BlueprintPolicy.

<span id="page-57-2"></span>**Table A.2: BlueprintPolicy**

*Note* Root element for the description of a single BSW module or BSW cluster. In case it describes a BSW module, the short name of this element equals the name of the BSW module.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

5

58 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

**Tags:**

xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

expressions is used.

For navigation over the model a subset of xpath

directly in the scope of describing specific meta-model semantics.

*Note* This abstract meta-class represents the ability to specify a platform dependent base type. *Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

<span id="page-57-0"></span>**A Mentioned Class Tables**

*Class BaseType* (abstract)

*Subclasses* SwBaseType *Aggregated by* ARPackage.element

baseType Definition

*Package* M2::MSR::AsamHdo::BaseTypes

*Class BlueprintPolicy* (abstract)

modifiable.

*Aggregated by AtpBlueprint*.blueprintPolicy

*Class* **BswModuleDescription**

*Base ARObject*

<span id="page-57-3"></span>*Element*, *Referrable*

*Attribute Type Mult. Kind Note*

*Subclasses BlueprintPolicyModifiable*, BlueprintPolicyNotModifiable

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswOverview

*Aggregated by* ARPackage.element, *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=BswModuleDescriptions

AUTOSAR

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Documentation.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Entry.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

providedEntry / expectedCallback. **Stereotypes:** atpSplitable; atpVariation

xml.sequenceOffset=20

xml.sequenceOffset=6

0..1 aggr This adds a documentation to the BSW module.

atp.Splitkey=bswModuleDependency.shortName, bsw ModuleDependency.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=bswModuleDocumentation, bswModule

Replacement of outgoingCallback / requiredEntry.

atp.Splitkey=expectedEntry.bswModuleEntry, expected

called by other modules. This includes "main" functions, interrupt routines, and callbacks. Replacement of

atp.Splitkey=implementedEntry.bswModuleEntry, implementedEntry.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

ModuleDescription can be distributed over several physical files. Therefore the aggregation is <<atp

AUTOSAR standard. For non-standardized modules, a proprietary identifier can be optionally chosen.

which can be called from another partition or core.This entry is declared locally to this context and will be connected to the requiredClientServerEntry of another or the same module via the configuration of the BSW

atp.Splitkey=providedClientServerEntry.shortName, providedClientServerEntry.variationPoint.shortLabel

atp.Splitkey=internalBehavior.shortName

\* aggr Specifies that this module provides a client server entry

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

xml.sequenceOffset=45

4

expectedEntry [BswModuleEntry](#page-60-0) \* ref Indicates an entry which is required by this module.

BswModuleDependency \* aggr Describes the dependency to another BSW module.

**Tags:**

**Tags:**

**Tags:**

[BswModuleEntry](#page-60-0) \* ref Specifies an entry provided by this module which can be

**Tags:**

Splitable>>.

Scheduler.

**Tags:**

5

59 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

**Tags:**

**Stereotypes:** atpSplitable

xml.sequenceOffset=65

**Tags:** xml.sequenceOffset=5

internalBehavior BswInternalBehavior \* aggr The various BswInternalBehaviors associated with a Bsw

moduleId PositiveInteger 0..1 attr Refers to the BSW Module Identifier defined by the

*Class* **BswModuleDescription**

SwComponent Documentation

bswModule Dependency

bswModule Documentation

implemented Entry

providedClient ServerEntry

BswModuleClientServer

Entry

AUTOSAR

order to be read from another partition or core.The providedData is declared locally to this context and will be connected to the requiredData of another or the same module via the configuration of the BSW Scheduler.

atp.Splitkey=providedData.shortName, provided

module or cluster. It can be connected to the required ModeGroups of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with modes provided via ports by an associated ServiceSwComponentType, EcuAbstraction SwComponentType or ComplexDeviceDriverSw

atp.Splitkey=providedModeGroup.shortName, provided

connected to the requiredTriggers of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with Triggers provided via ports by an associated ServiceSwComponentType, Ecu AbstractionSwComponentType or ComplexDeviceDriver

**Stereotypes:** atpSplitable; atpVariation

Data.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr A set of modes which is owned and provided by this

**Stereotypes:** atpSplitable; atpVariation

ModeGroup.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

\* aggr Specifies that this module requires a client server entry

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Trigger.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=35

xml.sequenceOffset=50

atp.Splitkey=releasedTrigger.shortName, released

which can be implemented on another partition or core.This entry is declared locally to this context and will be connected to the providedClientServerEntry of another or the same module via the configuration of the BSW

atp.Splitkey=requiredClientServerEntry.shortName, requiredClientServerEntry.variationPoint.shortLabel

xml.sequenceOffset=55

ComponentType.

xml.sequenceOffset=25

SwComponentType.

**Tags:**

**Tags:**

Scheduler.

**Tags:**

5

60 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

releasedTrigger Trigger \* aggr A Trigger released by this module or cluster. It can be

4

**Tags:**

providedData VariableDataPrototype \* aggr Specifies a data prototype provided by this module in

*Class* **BswModuleDescription**

ModeDeclarationGroup

BswModuleClientServer

Entry

Prototype

providedMode Group

requiredClient ServerEntry

AUTOSAR

to be provided from another partition or core.The required Data is declared locally to this context and will be connected to the providedData of another or the same module via the configuration of the BswScheduler.

**Stereotypes:** atpSplitable; atpVariation

\* aggr Specifies that this module or cluster depends on a certain

**Stereotypes:** atpSplitable; atpVariation

ModeGroup.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=argument.shortName, argument.variation

vh.latestBindingTime=blueprintDerivationTime

Trigger.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=40

atp.Splitkey=requiredTrigger.shortName, required

Data.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=60

xml.sequenceOffset=30

BswScheduler.

BswScheduler.

**Tags:**

The name of the C-function is equal to the short name of this element with one exception: In case of multiple instances of a module on the same CPU, special rules for "infixes" apply, see description of class

SwServiceArg \* aggr An argument belonging to this BswModuleEntry.

**Tags:**

Point.shortLabel

xml.sequenceOffset=45

**Tags:**

requiredTrigger Trigger \* aggr Specifies that this module or cluster reacts upon an

<span id="page-60-0"></span>**Table A.3: BswModuleDescription**

*Note* This class represents a single API entry (C-function prototype) into the BSW module or cluster.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *Identifiable*, *Multilanguage*

5

61 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

atp.Splitkey=requiredData.shortName, required

mode group. The requiredModeGroup is local to this context and will be connected to the providedModeGroup of another module or cluster via the configuration of the

atp.Splitkey=requiredModeGroup.shortName, required

external trigger.This requiredTrigger is declared locally to this context and will be connected to the providedTrigger of another module or cluster via the configuration of the

4

requiredData VariableDataPrototype \* aggr Specifies a data prototype required by this module in oder

**Tags:**

*Class* **BswModuleDescription**

ModeDeclarationGroup

Prototype

*Class* **BswModuleEntry**

*Aggregated by* ARPackage.element

argument (ordered)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

**Tags:** atp.recommendedPackage=BswModuleEntrys

*Referrable*, *PackageableElement*, *Referrable*

*Attribute Type Mult. Kind Note*

BswImplementation.

requiredMode Group

AUTOSAR

If the attribute is missing the entry is considered as

of entries into this module) or guaranteed (in case of entries called from this module) for this service.

prototypes. If set to "RTE", the RTE generates the function prototypes in the Module Interlink Header File.

• true: Enables the service to be invoked again, before

• false: It is prohibited to invoke the service again before

• true: This calls a synchronous service, i.e. the service

• false: The service (on semantical level) may not be

be equal to the standardized name of the service call, especially in cases where no ServiceIdentifier is specified, e.g. for callbacks. Note that the ShortName is not always sufficient because it maybe vendor specific (e.g. for callbacks which can have more than one instance).

non-standardized interfaces, it can optionally be used for

call, inline function or macro. This has to be specified on interface level because it determines the signature of the

4

bswEntryKind BswEntryKindEnum 0..1 attr This describes whether the entry is concrete or abstract.

callType BswCallType 0..1 attr The type of call associated with this service.

isReentrant Boolean 0..1 attr Reentrancy from the viewpoint of function callers:

isSynchronous Boolean 0..1 attr Synchronicity from the viewpoint of function callers:

returnType SwServiceArg 0..1 aggr The return type belonging to this bswModuleEntry.

serviceId PositiveInteger 0..1 attr Refers to the service identifier of the Standardized

role Identifier 0..1 attr Specifies the role of the entry in the given context. It shall

concrete.

BswExecutionContext 0..1 attr Specifies the execution context which is required (in case

NameToken 0..1 attr This attribute is used to control the generation of function

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=25

**Tags:** xml.sequenceOffset=30

the service has finished.

**Tags:** xml.sequenceOffset=15

is completed when the call returns.

complete when the call returns. **Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=35

proprietary identification. **Tags:** xml.sequenceOffset=5

call.

**Table A.4: BswModuleEntry**

62 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

Interfaces of AUTOSAR basic software. For

0..1 attr Denotes the implementation policy as a standard function

is has finished.

*Class* **BswModuleEntry**

execution Context

function Prototype Emitter

swServiceImpl Policy

SwServiceImplPolicy

Enum

AUTOSAR

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=operation.shortName, operation.variation

<span id="page-62-1"></span>vh.latestBindingTime=blueprintDerivationTime

client server interface the mapping is dedicated to.

between the ClientServerInterface and the BswModule

mapping between the ClientServerInterface and the Bsw

atp.Splitkey=portDefinedArgumentBlueprint, portDefined

1..\* aggr This specifies the operations used in the mapping

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=operationMapping, operation Mapping.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr This specifies the PortDefinedArguments used in the

**Stereotypes:** atpSplitable; atpVariation

ArgumentBlueprint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

*Class* **ClientServerInterface**

*Aggregated by* ARPackage.element

*Aggregated by* ARPackage.element

clientServer Interface

operation Mapping

portDefined Argument Blueprint (ordered)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mult. Kind Note*

*Class* **ClientServerInterfaceToBswModuleEntryBlueprintMapping**

Arguments matches the signature of the BswModuleEntry. **Tags:** atp.recommendedPackage=BlueprintMappingSets

ModuleEntryMapping

*PackageableElement*, *Referrable*

*Attribute Type Mult. Kind Note*

ClientServerOperation BlueprintMapping

PortDefinedArgument

Blueprint

<span id="page-62-0"></span>**Tags:** atp.recommendedPackage=PortInterfaces

*Note* A client/server interface declares a number of operations that can be invoked on a server by a client.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*

operation ClientServerOperation \* aggr ClientServerOperation(s) of this ClientServerInterface.

possibleError ApplicationError \* aggr Application errors that are defined as part of this interface. **Table A.5: ClientServerInterface**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::ClientServerInterfaceToBsw

*Note* This represents a mapping between one ClientServerInterface blueprint and BswModuleEntry blueprint

*Base ARElement*, *ARObject*, *AtpBlueprint*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*,

**Tags:**

Point.shortLabel

in order to express the intended implementation of ClientServerOperations by specific BswModuleEntries under consideration of PortDefinedArguments. Such a mapping enables the formal check whether the number of arguments and the data types of arguments of the operation + additional PortDefined

[ClientServerInterface](#page-62-0) 1 ref The referenced ClientServerInterface represents the

Entry.

**Tags:**

**Tags:**

**Table A.6: ClientServerInterfaceToBswModuleEntryBlueprintMapping**

63 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

ModuleEntry.

AUTOSAR

*Class* **CompuMethod**

*Aggregated by* ARPackage.element

compuInternal ToPhys

compuPhysTo Internal

*Class* **DataConstr**

*Aggregated by* ARPackage.element

*Package* M2::MSR::AsamHdo::ComputationMethod

<span id="page-63-1"></span>mathematical representation.

*Attribute Type Mult. Kind Note*

*Package* M2::MSR::AsamHdo::Constraints::GlobalConstraints

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to specify constraints on data. **Tags:** atp.recommendedPackage=DataConstrs

*Referrable*, *PackageableElement*, *Referrable*

*Note* This meta-class represents the ability to express the relationship between a physical value and the

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *Identifiable*, *Multilanguage*

formula how the internal value corresponds to its physical pendant.

**Tags:** atp.recommendedPackage=CompuMethods

*Referrable*, *PackageableElement*, *Referrable*

Note that this is still independent of the technical implementation in data types. It only specifies the

Compu 0..1 aggr This specifies the computation from internal values to physical values.

**Tags:**

Compu 0..1 aggr This represents the computation from physical values to

**Tags:**

displayFormat DisplayFormatString 0..1 attr This property specifies, how the physical value shall be

unit Unit 0..1 ref This is the physical unit of the Physical values for which

<span id="page-63-0"></span>**Table A.7: CompuMethod**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *Identifiable*, *Multilanguage*

dataConstrRule DataConstrRule \* aggr This is one particular rule within the data constraints.

**Table A.8: DataConstr**

64 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

**Tags:**

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=30 xml.typeElement=false xml.typeWrapperElement=false

**Stereotypes:** atpSplitable

xml.sequenceOffset=80

xml.sequenceOffset=90

the internal values. **Stereotypes:** atpSplitable

calibration tools.

atp.Splitkey=compuInternalToPhys

atp.Splitkey=compuPhysToInternal

**Tags:** xml.sequenceOffset=20

the CompuMethod applies. **Tags:** xml.sequenceOffset=30

displayed e.g. in documents or measurement and

AUTOSAR

*Class* **ImplementationDataType**

<span id="page-64-0"></span>C-code.

*Aggregated by* ARPackage.element

dynamicArray SizeProfile

isStructWith Optional Element

subElement (ordered)

*Element*, *Referrable*

ImplementationData TypeElement

*Class* **InterpolationRoutineMappingSet**

*Element*, *Referrable*

InterpolationRoutine

*Attribute Type Mult. Kind Note*

*Note* This meta-class specifies a set of interpolation routine mappings.

MappingSet

*Aggregated by* ARPackage.element

Mapping

interpolation Routine Mapping

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:** atp.recommendedPackage=ImplementationDataTypes

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

*AtpType*, *AutosarDataType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

String 0..1 attr Specifies the profile which the array will follow in case this

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

type.

**Tags:**

DataType.

<span id="page-64-1"></span>definitions.

**Stereotypes:** atpSplitable

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

**Table A.9: ImplementationDataType**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::MeasurementAndCalibration::InterpolationRoutine

**Table A.10: InterpolationRoutineMappingSet**

65 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

**Tags:** atp.recommendedPackage=InterpolationRoutineMappingSets *Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

data type is a variable size array.

If set to true, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=subElement.shortName, sub Element.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=symbolProps.shortName

\* aggr This specifies one particular mapping of recordlayout and its matching interpolationRoutines.

AUTOSAR toolchain is supposed to trigger data type

AUTOSAR

keyword. This abbreviation may e.g. be used for constructing valid shortNames according to the

Unlike shortName, it may contain any name token. E.g. it

Keyword such as MEAN, ACTION, CONDITION, INDEX,

mode is active before any mode switches occurred.

atp.Splitkey=modeDeclaration.shortName, mode

mode user side (e.g. terminated mode user).

expected by the mode manager in case of errors on the

expected by the mode user in case of errors on the mode manager side (e.g. terminated mode manager).

the RTE generator for programmatically representing a value used for the transition between two statuses.

**Stereotypes:** atpSplitable; atpVariation

Declaration.variationPoint.shortLabel vh.latestBindingTime=blueprintDerivationTime

ModeDeclarationGroup

AUTOSAR naming conventions.

may consist of digits only.

PREPOSITION

*Class* **Keyword**

*Aggregated by* KeywordSet.keyword

*Class* **ModeDeclarationGroup**

*Aggregated by* ARPackage.element

mode Declaration

modeManager ErrorBehavior

modeUserError Behavior

onTransition Value

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::Keyword

keywords is not limited to particular names. *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*UploadablePackageElement*

*Attribute Type Mult. Kind Note*

*Note* A collection of Mode Declarations. Also, the initial mode is explicitly identified. **Tags:** atp.recommendedPackage=ModeDeclarationGroups

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to predefine keywords which may subsequently be used to

abbrName NameToken 1 attr This attribute specifies an abbreviated name of a

classification NameToken \* attr This attribute allows to attach classification to the

<span id="page-65-0"></span>**Table A.11: Keyword**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

initialMode ModeDeclaration 0..1 ref The initial mode of the ModeDeclarationGroup. This

modeTransition ModeTransition \* aggr This represents the avaliable ModeTransitions of the

**Table A.12: ModeDeclarationGroup**

66 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDesignElement*,

ModeDeclaration \* aggr The ModeDeclarations collected in this ModeDeclaration Group.

**Tags:**

ModeErrorBehavior 0..1 aggr This represents the ability to define the error behavior

ModeErrorBehavior 0..1 aggr This represents the definition of the error behavior

PositiveInteger 0..1 attr The value of this attribute shall be taken into account by

<span id="page-65-1"></span>construct names following a given naming convention, e.g. the AUTOSAR naming conventions. Note that such names is not only shortName. It could be symbol, or even longName. Application of

AUTOSAR

0..1 aggr The ModeDeclarationGroupPrototype of this mode

interface.

ComponentPrototypes. The non volatile data of the NvBlockSwComponentType are accessible via

*Type*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *Sw*

BulkNvDataDescriptor \* aggr This aggregation formally defines the bulk Nv Blocks that

**Tags:**

NvBlockDescriptor \* aggr Specification of the properties of exactly one NVRAM Block.

**Tags:**

*DataInterface*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*

<span id="page-66-1"></span>**Table A.14: NvBlockSwComponentType**

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement VariableDataPrototype \* aggr The data elements of this SenderReceiverInterface. 5

67 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

NvBlockSwComponentType.

**Stereotypes:** atpSplitable; atpVariation

DataDescriptor.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Descriptor.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

are provided to the application software by the enclosing

atp.Splitkey=bulkNvDataDescriptor.shortName, bulkNv

atp.Splitkey=nvBlockDescriptor.shortName, nvBlock

*Class* **ModeSwitchInterface**

*Aggregated by* ARPackage.element

modeGroup ModeDeclarationGroup Prototype

*Class* **NvBlockSwComponentType**

*ComponentType*

*Aggregated by* ARPackage.element

*Class* **SenderReceiverInterface**

*Aggregated by* ARPackage.element

bulkNvData Descriptor

nvBlock Descriptor

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=PortInterfaces

**Tags:** atp.recommendedPackage=SwComponentTypes

*Attribute Type Mult. Kind Note*

provided and required ports.

*Attribute Type Mult. Kind Note*

<span id="page-66-0"></span>**Tags:** atp.recommendedPackage=PortInterfaces

*Note* A mode switch interface declares a ModeDeclarationGroupPrototype to be sent and received.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*

<span id="page-66-2"></span>**Table A.13: ModeSwitchInterface**

*Note* The NvBlockSwComponentType defines non volatile data which data can be shared between Sw

*Base ARElement*, *ARObject*, *AtomicSwComponentType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

AUTOSAR

associated with dataElements of the enclosing Sender

4

<span id="page-67-0"></span>**Table A.15: SenderReceiverInterface**

*Note* ServiceSwComponentType is used for configuring services for a given ECU. Instances of this class are

*Base ARElement*, *ARObject*, *AtomicSwComponentType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

<span id="page-67-1"></span>**Table A.16: ServiceSwComponentType**

*Note* Used to assign a common addressing method, e.g. common memory section, to data or code objects.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *Identifiable*, *Multilanguage*

option Identifier \* attr This attribute introduces the ability to specify further

5

68 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

These objects could actually live in different modules or components.

**Tags:** atp.recommendedPackage=SwAddrMethods

*Referrable*, *PackageableElement*, *Referrable*

*Attribute Type Mult. Kind Note*

MemoryAllocation KeywordPolicyType

InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

MetaDataItemSet \* aggr This aggregation defines fixed sets of meta-data items

only to be created in ECU Configuration phase for the specific purpose of the service configuration.

*Type*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *Sw*

0..1 attr Enumeration to specify the name pattern of the Memory

related objects shall be placed.

intended properties of the MemorySection in with the

These properties are handled as to be selected. The

In the Memory Mapping configuration, this option list is used to determine an appropriate MemMapAddressing

intended options are mentioned in the list.

Allocation Keyword.

ModeSet.

ReceiverInterface

*Class* **SenderReceiverInterface**

*Class* **ServiceSwComponentType**

*ComponentType*

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::MSR::DataDictionary::AuxillaryObjects

*Aggregated by* ARPackage.element

*Class* **SwAddrMethod**

*Aggregated by* ARPackage.element

memory Allocation KeywordPolicy

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:** atp.recommendedPackage=SwComponentTypes

invalidation Policy

Set

metaDataItem

AUTOSAR

(inclusive those which are implementing VariableData Prototypes). Therefore this is an implementation constraint for initialization code of BSW modules (especially RTE) as well as the start-up code which initializes the memory segment to which the AutosarData Prototypes referring to the SwAddrMethod's are later on

If the attribute is not defined it has the identical semantic

0..1 attr Specifies the expected initialization of the variables

as the attribute value "INIT"

associated with this addressing method.

4

sectionType MemorySectionType 0..1 attr Defines the type of memory sections which can be

*Note* Defines how the data objects (variables, calibration parameters etc.) are to be stored in the ECU

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

<span id="page-68-2"></span>[SwRecordLayoutGroup](#page-68-1) 0..1 aggr This is the top level record layout group.

<span id="page-68-1"></span>**Table A.18: SwRecordLayout**

*Note* Specifies how a record layout is set up. Using SwRecordLayoutGroup it recursively models iterations

*Aggregated by* [SwRecordLayout](#page-68-0)[.swRecordLayoutGroup,](#page-68-2) SwRecordLayoutGroupContent.swRecordLayoutGroup

5

69 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

**Tags:** atp.recommendedPackage=SwRecordLayouts

<span id="page-68-0"></span>**Table A.17: SwAddrMethod**

memory. As an example, this definition specifies the sequence of axis points in the ECU memory. Iterations through axis values are stored within the sub-elements swRecordLayoutGroup.

**Tags:**

through axis values. The subelement swRecordLayoutGroupContentType may reference other Sw RecordLayouts, SwRecordLayoutVs and SwRecordLayoutGroups for the modeled record layout.

xml.roleElement=true xml.roleWrapperElement=false xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

mapped.

*Class* **SwAddrMethod**

*Class* **SwRecordLayout**

*Aggregated by* ARPackage.element

*Class* **SwRecordLayoutGroup**

*Base ARObject*

*Package* M2::MSR::DataDictionary::RecordLayout

*Attribute Type Mult. Kind Note*

swRecord LayoutGroup SectionInitialization PolicyType

*Package* M2::MSR::DataDictionary::RecordLayout

*Element*, *Referrable*

*Attribute Type Mult. Kind Note*

section Initialization Policy

AUTOSAR

0..1 attr This attribute denotes the semantics in particular in terms

MSR to the specific A2l keywords.

0..1 aggr This aggregation allows a brief description about the

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=3

group will iterate over this array.

GenericAxisType is aggregated. **Tags:** xml.sequenceOffset=50

supports structured objects.

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=30

0..1 aggr This is the contents of the recordLayout which is produced for every step of iteration.

0..1 attr This attribute specifies the iterator index for the point in

missing, the iteration starts with '1'. **Tags:** xml.sequenceOffset=60

thus referenced axis.

xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=100 xml.typeElement=false xml.typeWrapperElement=false

0..1 ref This association allows to specify record layout groups to

this optional attribute. **Tags:** xml.sequenceOffset=5

of the corresponding A2L-Keyword. This is to support the mapping of the more general record layouts in AUTOSAR/

It is possible to express the specific semantics of A2l recordlayout keywords in swRecordlayoutGroup but not always vice versa. Therefore the mapping is provided in

particular record layout group which can help to identify the entry. In-depth documentation should be added to the

when ECU code is generated from the record layout

iterate over generic axis parameters. For example, if the generic axis parameter is an array, the record layout

Obviously, the axis referred to by swRecordLayoutGroup Axis shall be a generic axis in which the referenced Sw

the group in question applies. Thus, the record layout

RecordLayoutGroup. The current record layout group then refers exactly to the axis with this number. This means that the values are taken by iterating along the

the axis from which a record layout group is commenced. Negative values are also possible, i.e. the value -4 counts from the fourth value from the end. If this property is

This secures independence from the sequence of components, because they can be referred to via name.

introduction of the surrounding record layout.

4

<span id="page-69-0"></span>shortLabel Identifier 0..1 attr This attribute specifies a name which can be used e.g.

group.

Identifier 0..1 attr This attribute is used to denote the component to which

AxisIndexType 0..1 attr This attribute specifies the iteration axis number for a Sw

**Tags:**

5

70 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

*Class* **SwRecordLayoutGroup** category AsamRecordLayout

desc MultiLanguageOverview Paragraph

Type

SwGenericAxisParam

SwRecordLayoutGroup

RecordLayoutIterator

Content

Point

swGenericAxis ParamType

swRecord Layout Component

swRecord LayoutGroup Axis

swRecord LayoutGroup ContentType

swRecord LayoutGroup From

Semantics

AUTOSAR

the superimposed record layout group. This can be referenced as a loop index in contained SwRecordLayout

that is used for the current record layout group.

Note that negative values are also possible, in case of the starting point is higher than the endpoint. If the property

Negative values are also possible, i.e. the value -4 counts up to the fourth value from the end. If this property is not there, the iteration ends at "-1" which is the last element. Note that depending on the arraySizeSemantics of Sw TextProps the iteration ends at the value specified in sw

specific encoding is intended. If no base type is referred, the base type referenced initially in the corresponding

particular record layout value which can help to identify the entry. In-depth documentation should be added to the

when ECU code is generated from the record layout

generic axis definition shall be stored. This value is denoted by a particular generic axis parameter type.

4

NameToken 0..1 attr This attribute attributes a symbolic name to the iterator of

V elements.

Integer 0..1 attr This attribute specifies the step width for the iterator index

MaxTextSize.

<span id="page-70-0"></span>**Table A.19: SwRecordLayoutGroup**

*Note* This element specifies which values are stored for the current SwRecordLayoutGroup. If no baseType is

baseType SwBaseType 0..1 ref This association allows to refer to a base type in case a

shortLabel Identifier 0..1 attr This attribute specifies a name which can be used e.g.

5

71 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

value.

present, the SwBaseType referenced initially in the parent SwRecordLayoutGroup is valid. The specification of swRecordLayoutVAxis gives the axis of the values which shall be stored in accordance with the current record layout SwRecordLayoutGroup. In swRecordLayoutVProp one can specify the

**Tags:** xml.sequenceOffset=40

is missing, the step width is "1". **Tags:** xml.sequenceOffset=80

0..1 attr This attribute specifies the end point for the iteration.

**Tags:** xml.sequenceOffset=70

DataPrototype is to be used. **Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=3

**Tags:** xml.sequenceOffset=70

0..1 ref This association supports the case that a value from a

0..1 aggr This aggregation allows for a brief description about the

introduction of the surrounding record layout.

*Class* **SwRecordLayoutGroup**

RecordLayoutIterator

*Package* M2::MSR::DataDictionary::RecordLayout

information which shall be stored.

*Aggregated by* SwRecordLayoutGroupContent.swRecordLayoutV *Attribute Type Mult. Kind Note*

Point

*Class* **SwRecordLayoutV**

desc MultiLanguageOverview Paragraph

Type

SwGenericAxisParam

*Base ARObject*

swGenericAxis ParamType

swRecord LayoutGroup Index

swRecord LayoutGroup Step

swRecord LayoutGroupTo AUTOSAR

that are stored in the record. swRecordVIndex refers to the symbolic names of the iterators for which the axis

In case of nested iterators (mainly for multidimensional

These symbolic names relate to swRecordLayoutGroup Index. The iterators are processed from left to right in such a manner that they symbolize the loop index from

It is considered an error if more components are specified than axes exist in the related ApplicationDataType.

record layout, in the form of hex digits. It is also used to

separated by whitespaces, refer to the symbolic values

The iterators are processed from left to right, in such a manner that they symbolize the loop index from the

It is considered an error if the record layout is referenced by an entity which has less number of axes than index

More details see below. The standardized values foreseen for this attribute are defined in

specify the fix value for e.g. FIXRIGHTDIFF.

given in swRecordLayoutGroupIndex .

value shall be stored in the record.

whitespace-separated names.

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=80

outside to the inside.

names referenced here. **Tags:** xml.sequenceOffset=60

[TPS\_SWCT\_01489].

**Tags:** xml.sequenceOffset=50

the outside to the inside.

objects) the iterator names are specified as

4

AxisIndexType 0..1 attr This attribute gives the index of the axis of which values

Integer 0..1 attr This attribute specifies the filler character for the current

NameTokens 0..1 attr The symbolic value for iteration, or the symbolic values

<span id="page-71-0"></span>NameToken 0..1 attr This attribute describes the kind of values to be stored.

**Table A.20: SwRecordLayoutV**

72 of 72 Document ID 682: AUTOSAR\_CP\_TR\_GeneralBlueprintsSupplement

*Class* **SwRecordLayoutV**

swRecord LayoutVAxis

swRecord LayoutVFix Value

swRecord LayoutVIndex

swRecord LayoutVProp AUTOSAR