**Document Title** Macro Encapsulation of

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

**Document Identification No** 808

Interpolation Calls

**Document Change History**

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

5

1 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

published

• Changed Document Status from Final to

4

2 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

• Initial release

AUTOSAR Release Management

2016-11-30 4.3.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Acronyms and abbreviations](#page-4-0) 5

[2 Related documentation](#page-5-0) 6

[3 Introduction](#page-6-0) 7

[4 Motivation](#page-7-0) 8

[5 Disclaimer](#page-8-0) 9

[6 Use Cases](#page-9-0) 10

[7 Solution Proposal](#page-12-0) 13

[6.1 Generate Encapsulation Macros](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . 10 [6.2 Use Encapsulation Macros](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[7.1 Definition of Terminology](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.2 Architectural Components](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.2.1 Encapsulation Macros Header File](#page-12-3) . . . . . . . . . . . . . . . . 13 [7.3 Functional Description](#page-12-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.3.1 Basic Concept Description](#page-12-5) . . . . . . . . . . . . . . . . . . . . 13 [7.3.1.1 Principle of Encapsulation Concept](#page-12-6) . . . . . . . . . . . 13 [7.3.1.2 Concept Decision](#page-13-0) . . . . . . . . . . . . . . . . . . . . . 14 [7.3.1.3 Needed Information for the Macro Generation](#page-14-0) . . . . . 15 [7.3.1.4 Overview to get the Information for Macro Generation](#page-15-0) 16 [7.3.1.5 Non-Ambiguous InterpolationRoutineMapping](#page-17-0) . . . . . 18 [7.3.1.6 General Information to BswModuleEntry](#page-17-1) . . . . . . . . 18 [7.3.1.7 Interpolation Routine and Record layouts](#page-21-0) . . . . . . . 22 [7.3.1.8 Structure of the Name of a Interpolation Routine](#page-22-0) . . . 23 [7.3.1.9 Data Type of the Number of Axis Points](#page-24-0) . . . . . . . . 25 [7.3.2 Implementation of Macro Encapsulation Concept](#page-25-0) . . . . . . . . 26 [7.3.2.1 Generation of the Name of the Encapsulation Macro](#page-25-1) . 26 [7.3.2.2 Generation of the Name of the Interpolation Routine](#page-26-0) . 27

[7.3.2.3 Generation of the Parameters of the Interpolation](#page-26-1)

[7.3.2.4 Generation of the Parameters of the Interpolation](#page-27-0)

4 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

[Routine for ImplementationDataType of Category](#page-26-1)

[Routine for ImplementationDataType of Category](#page-27-0)

[STRUCTURE](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . 27

[ARRAY](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 28

[2.1 Input documents & Related specification](#page-5-1) . . . . . . . . . . . . . . . . . . 6

**Contents**

<span id="page-4-0"></span>**1 Acronyms and abbreviations**

*Abbreviation / Acronym: Description:*

DEM Diagnostic Event Manager DET Default Error Tracer

5 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

<span id="page-5-0"></span>**2 Related documentation**

<span id="page-5-2"></span>[1] Methodology for Classic Platform AUTOSAR\_CP\_TR\_Methodology

<span id="page-5-3"></span>[2] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-5-4"></span>[3] Software Component Template

<span id="page-5-1"></span>**2.1 Input documents & Related specification**

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

6 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

Interpolation routines are used by the application software for calculating the unknown points from the known points. The existing AUTOSAR interpolation routines supports two categories **curve (1D) and map (2D)** interpolation functionalities both in **integer and floating point**. It supports two methods per category **interpolation and lookup**. Additionally special variants called **group of curves/maps and fixed curves/maps** with two different calculation formulas are supported which can be either interpolation

Interpolation routines are very frequently used routines in the application software. As a consequence, the design of interpolation routines has a significant impact on the efforts of software development and will be first addressed by optimization. The explanatory document "Macro Encapsulation of Interpolation Calls" is developed to guide the Application Developer to perform the simplified invocation of the AUTOSAR

7 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

compatible and resource optimized interpolation routines.

<span id="page-6-0"></span>**3 Introduction**

(or) lookup.

The motivation for the explanatory document "MacroEncapsulationofInterpolation-Calls" is to simplify the routine handling by introducing a single source principle. This will reduce the maintenance efforts and avoid false usage leading to bugs. They are

8 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

the basis for the resulting cost reduction and increase in quality.

<span id="page-7-0"></span>**4 Motivation**

This explanatory document represents the macro encapsulation of library calls as one of the possible methods to reduce the application overhead in calling the mathematical interpolation functionalities. This document does not mandate that the user shall use

9 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

only macro encapsulation for making the interpolation calls.

<span id="page-8-0"></span>**5 Disclaimer**

Software Component Developer

«used tool»

«output» 1

«input»

0..\*

«input»

«output»

«performs»

1

<span id="page-9-0"></span>**6 Use Cases**

to an "Application Header File".

Postbuild Variant Set

0..1

Predefined Variant

System Constant Value Set

0..\*

0..1

0..1

<span id="page-9-2"></span>VFB Data Type Mapping Set

«input»

«input»

0..1

«input»

«input»

<span id="page-9-1"></span>**6.1 Generate Encapsulation Macros**

VFB Atomic Software Component

«input»

1

The document AUTOSAR\_TR\_Methodology [\[1\]](#page-5-2) R4.2 illustrates the general approach of generation of atomic software component header files (Figure [6.1\)](#page-9-2). The proposed encapsulation macros shall be saved in an "Encapsulation Macros Header File" similar

> Software Component Internal Behavior

VFB Interfaces VFB Modes

**Figure 6.1: Generate Atomic Software Component Contract Header Files**

Figure [6.2](#page-10-1) shows the generation process which is parallel to the generation process of the application header file. The marked block suggests the new part. The Macro Encapsulation Generator Tool can be implemented as add-on to the Component API Generation Tool (RTE [\[2\]](#page-5-3)). Inputs of both tools are information from the **VFB Atomic**

The generated encapsulation macros need interfaces from the application header file e.g. to get access to the curve and maps. Therefore the macro encapsulation concept

The proposed encapsulation macros shall be saved in an "Encapsulation Macros

10 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

«input»

Generate Atomic Software Component Contract Header Files

«input»

«input»

1

VFB Types Software

**Software Component** and the **Software Component Internal Behaviour**.

has to know the syntax and structure of the RTE [\[2\]](#page-5-3) generated interfaces.

Header File" (see Figure [6.2\)](#page-10-1) similar to an "Application Header File".

0..\*

«input»

AUTOSAR CP R24-11

Component API Generator Tool

VFB AUTOSAR Standard Package

Software Component Data Types Header

Component to BSW Mapping

0..1

0..1

Application Header File

*(interval)*

*Lookup Fix (shift)*

<span id="page-10-1"></span>**Figure 6.2: Generation Process of Encapsulation Macros Header File**

Following matrix show all types of interpolations services, provided by IFX Libraries,

*Linear Lookup Fix (interval) Fix (shift) Lookup Fix*

Following matrix show all types of interpolations services, provided by IFL Libraries,

11 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

*Curve* x x x x x x *Map* x x x x x x

<span id="page-10-0"></span>**6.2 Use Encapsulation Macros**

x x

*Grouped Map* x x

*Grouped Curve*

*Axis Search* x

which shall be handled by the macro encapsulation concept:

which shall be handled by the macro encapsulation concept:

*(interval)*

*Linear Lookup Fix (interval) Fix (shift) Lookup Fix*

**Fix:** No explicit axis available, distribution points are calculated via Offset and Shift or

**Grouped Curve / Grouped Map:** Distributed data point search and interpolation

For the grouped interpolation method the data point search is separated from the interpolation calculation. The data point search results in a structure which contains index and ratio information. This information can be used by curve interpolation, curve look-up interpolation, map interpolation and map look-up interpolation.Currently this document details on linear curve and map interpolations. The other types of interpola-

12 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

*Curve* x *Map* x

*Grouped Map* x *Axis Search* x

x

**Interpolation methods:**

Offset and Interval

**Interpolation calculation:**

**Lookup Fix:** Mixture of Lookup and Fix

**Linear:** Interpolates result considering two data points

**Curve / Map:** Integrated data point search and interpolation

tions can be handled similar but are not specified in this document.

**Lookup:** No interpolation, returns entry data point

*Grouped Curve*

AUTOSAR CP R24-11

*Lookup Fix (shift)*

<span id="page-12-0"></span>**7 Solution Proposal**

lation routines.

<span id="page-12-1"></span>**7.1 Definition of Terminology**

There are no other new terminologies provided.

<span id="page-12-2"></span>**7.2 Architectural Components**

*Kind* Code

*AggregatedBy* Delivered Software

<span id="page-12-4"></span>**7.3 Functional Description**

<span id="page-12-5"></span>**7.3.1 Basic Concept Description**

<span id="page-12-6"></span>**7.3.1.1 Principle of Encapsulation Concept**

*ParameterOut* Generate Atomic Software

*ParameterIn* Compile Atomic Software

<span id="page-12-3"></span>**7.2.1 Encapsulation Macros Header File**

*Artifact* Encapsulation Macros Header File

through this header.

Component Contract Header Files

Component

Component

*Relation Type Related Element Mul. Note*

ponent> is the name of the component for that the header is generated.

This concept will provide an additional header file, the "Encapsulation Macros Header File". It contains generated macros to encapsulate the call of curve and map interpo-

*Package* AUTOSAR Root::M2::Methodology::MethodologyLibrary::Component::Work Products *Brief Description* Header generated for an AtomicSoftwareComponentType from Macro Encapsulation Generator Tool after the RTE [\[2\]](#page-5-3) contract phase. *Description* Header generated for an AtomicSoftwareComponentType from Macro Encapsulation

1

The name of the header will have following form: "<component>\_Elc.h" where <com-

For illustration of the encapsulation macros, an example of the processing of a curve interpolation is demonstrated as follows. (Given names are possibly not conforming to

13 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

naming conventions because the focus is set to the principle of the concept.)

Generator Tool after the RTE [\[2\]](#page-5-3) contract phase. It represents the complete encapsulation macro interfaces between the component code and the RTE (calls into the RTE as well as prototypes called by the RTE). All calls of encapsulation interpolation routines are routed

1 Meth.bindingTime =

1 Meth.bindingTime =

CodeGenerationTime

CodeGenerationTime

Suggest the data specification (**VFB Atomic Software Component** description) of a particular SWC component defines a data prototype, named "**IgnitionCurve**". This data prototype is typed by an ApplicationDataType named "IgnitionCurveType" inclusive their x- and y-axis. The ApplicationDataType corresponds to an ImplementationDataType (e.g. "GenericCurve"). This ImplementationDataType specifies the details of the resulting structure including their **BaseTypes** (e.g. data type

**uint8** for curve values, **sint16** for the x-axis used by following example).

uint8 Ifx\_IntIpoCur\_s16\_u8(sint16 Xin, sint16 N, const sint16\* X\_Array,

Without the encapsulation concept the interpolation service has to be called as given

CurveValue = Ifx\_IntIpoCur\_s16\_u8(Xinput, Curve.N, Curve.Axis, Curve.Values

The encapsulation concept now provides a macro to encapsulate the interpolation ser-

#define Elc\_Get\_myRunnable\_IgnitionCurve Ifx\_IntIpoCur\_s16\_u8(Xinput, Curve

The order of parameters is not implicit; an explicit behavior is needed via a semantic mapping (details are defined in [7.3.2.3\)](#page-26-1). To provide values and pointers for single parameter of interpolation service, RTE [\[2\]](#page-5-3) accesses are used. Ex:Rte\_CData()

• Second type is the values and pointers to the respective curve or map.

The input values are normally derived from physical values which are represented as ApplicationDataTypes. But it is possible that such input values are slightly preprocessed before calling the interpolation routine. In this case the interpolation routine is called with local variables which are not passed through RTE [\[2\]](#page-5-3) contract phase. An explicit communication shall be needed but would be costly regarding resources.

14 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

The prototype of an interpolation service which looks like below:

const uint8\* Val\_Array);

// X\_Array: Pointer to X distribution // Val\_Array: Pointer to Curve values

.N, Curve.Axis, Curve.Values);

Generally there are two types of parameters:

<span id="page-13-0"></span>**7.3.1.2 Concept Decision**

CurveValue = Elc\_Get\_myRunnable\_IgnitionCurve();

Because the encapsulation macro is generated as below:

• First type is the input values to the curve or map.

// N: Number of axis points

// where,

below:

);

vice call:

// Xin: Input value

This will make the complete encapsulation of Interpolation calls complex and should

The parameters for the values and pointers of the respective curve or map will make no problem. These parameters have a more internal view because they are derived from the memory representation of a curve or map which is described via **RecordLayouts**.

To limit the complexity of the handling of the input values two alternatives are possible:

1. The generated macro has parameter(s) for the input value(s)

CurveValue = Elc\_Get\_myRunnable\_IgnitionCurve();

<span id="page-14-0"></span>**7.3.1.3 Needed Information for the Macro Generation**

To generate this macro following information is needed:

CurveValue = Elc\_Get\_myRunnable\_IgnitionCurve(local\_input);

CurveValue = Elc\_Get\_myRunnable\_IgnitionCurve(Rte\_X\_input);

2. Temporary variables are used in front of macro call without parameters

In solution 2 there must be specific knowledge of the name of the temporary variable because this variable is fixed within the generated macro. This might be too complex

Note, these macros are SWC specific and therefore particular naming schemes shall be applied. Only the input values of the curve or map has to be provided by the user. The remaining parameters of an interpolation routine and the interpolation routine itself are encapsulation from the generated macro. This information can be extracted from the data specification. With this approach fault introduction by non consistent definitions are eliminated. Additionally the software developer of a SWC component is freed completely from storage assignment and routine assignment which are performed automatically. As a consequence, the effort for software development decreases signifi-

Based on the concept decision in chapter [7,](#page-12-0) the macro to be generated looks like

#define Elc\_Get\_{Runnable}\_{Accesspoint} {RoutineName}((X), {ImplTypeStruct

15 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

}.{N}, {ImplTypeStruct}.{Axis}, {ImplTypeStruct}.{Values}

be avoided.

or

or

cantly.

below.

(Example for a curve):

local\_input = X\_input;

and hence solution 1 is chosen.

local\_input = Rte\_X\_input;

**Name of the generated Macro: Elc\_Get\_myRunnable\_{NameOfAccessPoint}** The generated macro is individual generated for each access point.

E.g. following curve interpolation routines has to be distinguished:

most complex part of this concept.

**Ifx\_IntIpoCur\_U8\_U8 Ifx\_IntIpoCur\_U8\_U16 Ifx\_IntIpoCur\_U8\_S8 Ifx\_IntIpoCur\_U8\_S16 Ifx\_IntIpoCur\_U16\_U8 Ifx\_IntIpoCur\_U16\_U16 Ifx\_IntIpoCur\_U16\_S8 Ifx\_IntIpoCur\_U16\_S16 Ifx\_IntIpoCur\_S8\_U8 Ifx\_IntIpoCur\_S8\_U16 Ifx\_IntIpoCur\_S8\_S8 Ifx\_IntIpoCur\_S8\_S16 Ifx\_IntIpoCur\_S16\_U8 Ifx\_IntIpoCur\_S16\_U16 Ifx\_IntIpoCur\_S16\_S8 Ifx\_IntIpoCur\_S16\_S16**

number of distribution points.

**Name of the Interpolation Routine: {RoutineName}** The name of an interpolation

**Parameters of the Interpolation Routine: {ImplTypeStruct}.{N}, ...** Provision of the

needed from the interpolation routine differs from kind of interpolation.

<span id="page-15-0"></span>**7.3.1.4 Overview to get the Information for Macro Generation**

parameter of the interpolation routine. RTE [\[2\]](#page-5-3) generates a structure corresponding to an ImplementationDataType and based on a SwRecordLayout. The macro encapsulation tool has to generate the accesses to the number of axis points, the axis and the values of the curve or map. The number of pointers

The data type of the number of axis points has a special relevance. This information is not needed explicitly but must be defined strictly within the ImplementationDataType. In chapter [7.3.1.9](#page-24-0) rules are given to define the data type of the

Figure [7.1](#page-16-0) illustrates a rough overview of the workflow of the Macro Encapsulation Concept. The picture anticipates which information has to be prepared by the concept

16 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

and which information are still available within the MetaModel of AUTOSAR.

routine depends on the type of the interpolation routine and the data types of the axis and output values. Each combination of data types of axis and output of interpolation values has an individual implementation and an individual name of the interpolation routine. To create the name of the interpolation routine it the

<span id="page-16-0"></span>**Figure 7.1: Overview of Workflow of Encapsulation Concept based on Meta Model**

**Figure 7.2: Legend**

Starting from the **DataAccessPoint** all information has to be collected to generate a macro which encapsulates the call of an interpolation routine. At the **DataAccessPoint** it is known what interpolation routine will be used and which values shall be the input and output of the interpolation routine. The name of the access point can be chosen directly from the **DataAccessPoint**. The name of the interpolation routine is taken from the BswModuleEntry. The BswModuleEntry is related to the **DataAccessPoint** via InterpolationRoutineMapping, **RecordLayout** and ApplicationDataTypes. RTE [\[2\]](#page-5-3) access macros and data types can be derived from the Implementation-DataTypes which are linked to a **DataAccessPoint** over DataTypeMap and Appli-

Interpolation routines varies depending on data types of the input and output values.

17 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

cationDataTypes.

Up to now no AUTOSAR SWS describes the complete mechanism to specify a BswModuleEntry with an interpolation routine for corresponding to **Application-Datatypes**, **SwRecordlayouts** and ImplementationDataTypes. In order that the Macro Encapsulation Concept can use the content of the BswModuleEntry it has to

There are scenarios where the InterpolationRoutineMapping is not ambiguous and the same RecordLayout fits to more than one Interpolation function. In this scenario from point of data specification it is not clear for the macro encapsulation tool to find out which kind interpolation routine is used. A curve or map can be interpolated or only the lookup behavior can be used. The reason here is the data of the curve or map in memory are still identical in both cases. The user only specifies the data and properties of the curve or map in ARXML and the kind of interpolation is than chosen

For example, Ifx\_IntIpoCur\_s16\_s16 and Ifx\_IntLkUpCur\_s16\_s16.

The possible solution for such a non-ambiguous scenario would be, the macro encapsulation tool generates more than one macros for different interpolation routines. In the case the macros shall have different names to distinguish the different kinds of

Example, consider Ifx\_IntIpoCur\_s16\_s16 and Ifx\_IntLkUpCur\_s16\_s16, #define Elc\_Get\_myRunnable\_IgnitionCurve\_Ipo Ifx\_IntIpoCur\_s16\_s16(X\_input,

#define Elc\_Get\_myRunnable\_IgnitionCurve\_Lkup Ifx\_IntLkUpCur\_s16\_s16(

CurveValue = Elc\_Get\_myRunnable\_IgnitionCurve\_Ipo(); // for Interpolation

CurveValue = Elc\_Get\_myRunnable\_IgnitionCurve\_Lkup(); // for Lookup method

The BswModuleEntry represents a single API entry (C-function prototype) into the BSW module or cluster. For IFX and IFL the BswModuleEntry is the reference to the interpolation routine and derived from the APIs of the interpolation defined from

For Example, the IntIpoCur\_u16\_u16 corresponds to the API Ifx\_IntIpoCur\_u16\_u16.

18 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

be defined. A concept how to do that is described in the next chapter.

<span id="page-17-0"></span>**7.3.1.5 Non-Ambiguous InterpolationRoutineMapping**

by the call of a related interpolation routine in code.

Curve.N, Curve.Axis, Curve.Values);

X\_input, Curve.N, Curve.Axis, Curve.Values);

<span id="page-17-1"></span>**7.3.1.6 General Information to BswModuleEntry**

interpolation routines.

The user can now invoke,

AUTOSAR in the SWS documents.

method

// or

More information is available in the AUTOSAR blueprint files in "AU-

Figure [7.3](#page-19-0) and Figure [7.4](#page-20-0) describes the complete overview with different focus.

19 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

TOSAR\_MOD\_GeneralBlueprints.zip" in below files.

AUTOSAR\_MOD\_BswModuleEntrys\_Blueprint.arxml

AUTOSAR\_MOD\_IFX\_RecordLayout\_Blueprint.arxml

AUTOSAR\_MOD\_IFL\_RecordLayout\_Blueprint.arxml

<span id="page-19-0"></span>**Figure 7.3: Complete MetaModel Overview to Find the Correct BswModuleEntry**

20 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

<span id="page-20-0"></span>**Figure 7.4: Complete MetaModel Overview to Find the Correct BSWModuleEntry with**

21 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

**Focus SwCalprms**

BswModuleEntry

+ swServiceImplPolicy: SwServiceImplPolicyEnum [0..1]

+ bswEntryKind: BswEntryKindEnum [0..1] + callType: BswCallType [0..1]

+ isReentrant: Boolean [0..1] + isSynchronous: Boolean [0..1] + role: Identifier [0..1] + serviceId: PositiveInteger [0..1]

+ executionContext: BswExecutionContext [0..1] + functionPrototypeEmitter: NameToken [0..1]

<span id="page-21-0"></span>**7.3.1.7 Interpolation Routine and Record layouts**

noted in InterpolationMethod of SwDataDefProps.

+interpolationRoutineMapping

0..\*

InterpolationRoutine + isDefault: Boolean [0..1] + shortLabel: Identifier [0..1]

+interpolationRoutine 0..\*

InterpolationRoutineMapping

The relationship between record layouts and interpolation routines is specified in InterpolationRoutineMappingSet. The interpolation routine is represented as BswModuleEntry and implements a particular interpolation method which is denoted in shortLabel of InterpolationRoutine. The intended interpolation method is de-

Figure [7.5](#page-21-1) shows the MetaModel of mapping a Record Layout to a specific interpolation routine (**Note**: This picture is taken from AU-

InterpolationRoutineMappingSet

<span id="page-21-1"></span>**Figure 7.5: Mapping of Record Layouts and Interpolation Routines**

22 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

ARElement SwRecordLayout

ARElement

+interpolationRoutine

0..1

TOSAR\_TPS\_SoftwareComponentTemplate Description, Figure 5.53 [\[3\]](#page-5-4)).

+swRecordLayout

0..1

AUTOSAR CP R24-11

ARElement AtpBlueprint AtpBlueprintable

element: ImplementationDataType

element: DataTypeMap

subElement: ImplementationDataTypeElement category = TYPE\_REFERENCE shortName = noOfAxisPts

subElement: ImplementationDataTypeElement

subElement: ImplementationDataTypeElement category = TYPE\_REEFRENCE arraySize = swMaxAxisPoints shortName = value

subElement: ImplementationDataTypeElement

subElement: ImplementationDataTypeElement category = TYPE\_REFERENCE arraySize = swMaxAxisPoints shortName = value

+implementationDataType

: ImplementationDataType shortName = uint8 category = VALUE

category = ARRAY shortName = outputValues shortLabel = Val

category = ARRAY shortName = inputValues

category = STRUCTURE shortName = Curve1Impl

+implementationDataType

+baseType

:SwDataDefProps

+swRecordLayout

: ApplicationPrimitiveDataType shortName = Curve1 category = CURVE

> :SwAxisIndividual swMaxAxisPoints = 16

inherent semantic.

element: SwRecordLayout shortName = IntCur\_u16\_u8

> shortLabel = X category = INDEX\_INCR swRecordLayoutGroupIndex = X swRecordLayoutGroupFrom = 1 swRecordLayoutGroupTo = -1

:SwRecordLayoutGroup swRecordLayoutGroupAxis = 1

:SwRecordLayoutGroup

:SwRecordLayoutV swRecordLayoutVAxis = 0 shortLabel = value swRecordLayoutVProp = VALUE swRecordLayoutVIndex = X

+baseType

TOSAR\_TPS\_SoftwareComponentTemplate, Figure 5.48 [\[3\]](#page-5-4).

<span id="page-22-0"></span>**7.3.1.8 Structure of the Name of a Interpolation Routine**

swRecordLayoutGroupAxis = 0 shortLabel = Val category = COLUMN\_DIR swRecordLayoutGroupFrom = 1 swRecordLayoutGroupTo = -1

:SwRecordLayoutV swRecordLayoutVAxis = 1 shortLabel = N

+applicationDataType

swRecordLayoutVProp = COUNT

:SwRecordLayoutV swRecordLayoutVAxis = 1 shortLabel = value swRecordLayoutVProp = VALUE

element: SwBaseType category = FIXED\_LENGTH shortName = uint16

+baseType +baseType

element: SwBaseType category = FIXED\_LENGTH shortName = uint8

<span id="page-22-1"></span>+baseType +baseType

**Figure 7.6: Curve implemented as two consecutive arrays**

The structure and memory representation of a curve or map is described on data specification level via **RecordLayout**. Figure [7.6](#page-22-1) is taken from the AU-

The name of the interpolation routine has a defined build convention based on an

23 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

AUTOSAR CP R24-11

: ImplementationDataType shortName = uint16 category = VALUE

+implementationDataType

+implementationDataType

Examples:

• Ifx\_IntIpoCur\_u8\_s8

input value of the curve.

:ApplicationDataType

• Ifl\_IntIpoMap\_f32f32\_f32

The structure of a name looks as follows:

The single naming parts are described as follows:

{ModuleID}\_{Method}{Type}\_{InputDataType(s)}\_{OutputDataType}

**{ModuleID}** Only two module IDs are possible: "Ifx" for integer interpolations and "Ifl" for float interpolations. A mix of integer and float interpolations is not intended.

**{Method}** There are different methods available. A translation map is suggested to

**{Type}** If the interpolation has to be done for a curve or map can be chosen via cate-

**{InputDataType(s)}** With the help of the ImplementationDataTypeElements

DataType.interpolationMethod. E.g. Linear IntIpo, Lookup IntLkUp

TOSAR\_TPS\_SoftwareComponentTemplate figure 5.33 [\[3\]](#page-5-4).

:SwDataDefProps :SwRecordLayout

of an interpolation routine exists inside the BswModuleEntry.

get a mapping between a specific method and the method part of the name of the interpolation routine. The method is described within Application-

gory of the ApplicationDataType.category. Category CURVE Cur, MAP Map

the data types for the inputs are identified. Additionally the types of the axis can be derived via DataTypeMap from the DataTypes of the ApplicationDataTypes.valueAxisDataType. Figure [7.7](#page-23-0) visualizes the dependency between DataTypes and SwRecordLayouts and is taken from AU-

Hint: The data type of the axis values may be different from the data type of the

<span id="page-23-0"></span>**Figure 7.7: Dependency of DataTypes and SwRecordLayouts**

**{OutputDataType}** The output data type depends on the data type of the access point.

With that principle the BswModuleEntry can be filled inside the Interpolation-RoutineMapping. The macro encapsulation generator tool can assume that a name

24 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

element: DataTypeMap :ImplementationDatatype

AUTOSAR CP R24-11

:SwBaseType category = FIXED\_LENGTH

<span id="page-24-0"></span>**7.3.1.9 Data Type of the Number of Axis Points**

number of axis points use the same data types too.

from an ApplicationDataType.

**Impacts for curves:**

**Impacts for maps:**

Struct {

} Map;

uint8 Nx; uint8 Ny; uint8 AxisX[]; uint16 AxisY[]; sint8 Values[];

The macro encapsulation concept does not need this data type explicitly but the interpolation routine applies a special data type for the parameter for the number of axis points. Additionally the number of axis point is an element which is located in memory as well as the axis and values of a curve or map. Therefore the data type for the number of axis points has to be defined when the ImplementationDataType is derived

A curve has only one axis. Therefore the number of axis points gets the same data type as the x axis. If the x axis is a **sint8** axis the number of axis points will be of data type **sint8** too. It is clear that negative numbers of axis points makes no sense but 127 axis points should be sufficient. If the axis is from **uint8**, **sint16** or **uin16** type the

A map has two axes. Here the number of axis points of the x and y axes gets the data type of the x axis. The reason for this is to avoid fill bytes within definition of ImplementationDataType. To understand this point further a definition has to be made. The order of elements within an ImplementationDataType has a well defined sequence. First the elements with the number of axis points have to be defined, than the axis/axes and finally the values of the curve or map are defined. The implementation of an ImplementationDataType can be done as structure or array. As example:

Assuming a processor with natural alignment ("**naturally aligned**" means that any element is aligned to at least a multiple of its own size. For example, a 4-byte object is aligned to an address that's a multiple of 4, an 8-byte object is aligned to an address that's a multiple of 8, etc.) of memory elements no gap byte is needed between Nx and

25 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

Ny. If Ny has the same type as the Y axis between Nx and Ny is a fill byte.

The rule to determine the data type for the number of axis points is quite easy:

The number of axis points gets the same data type as the first axis.

<span id="page-25-0"></span>**7.3.2 Implementation of Macro Encapsulation Concept**

needed information for the macro encapsulations is described.

#define {NameOfMacro} {RoutineName}((X),{Parameters})

#define Elc\_Get\_{Runnable}\_{NameOfAcessPoint} {RoutineName}(X)((X), {

The name of the encapsulation macro is derived from the name of the access point

In this context Figure [7.8](#page-25-2) shows the runnable access to a calibration port. This picture

«atpVariation» SwDataDefProps

**Figure 7.8: Runnable Access to a Calibration Port**

26 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

SwCalprmAxisSet

+swCalprmAxisSet 0..1

SwCalprmAxis

+swCalprmAxis 0..\*

{redefines swDataDefProps}

SwCalprmAxisTypeProps

0..1 +swCalprmAxisTypeProps

SwAxisIndividual

RteAccess}.{N}, {RteAccess}.{Axis}, {RteAccess}.{Values}

is taken from AUTOSAR\_TPS\_SoftwareComponentTemplate, 7.29 [\[3\]](#page-5-4).

SwVariableRefProxy

+swVariableRef

+swDataDefProps 0..1

0..\* {ordered}

<span id="page-25-1"></span>**7.3.2.1 Generation of the Name of the Encapsulation Macro**

Elc\_Get\_{NameOfRunnable}\_{NameOfAcessPoint}

AutosarVariableRef

+autosarVariable 0..1

 

"

 

+swComparisonVariable 0..\*

!

Details of the generated macro (Example using a curve):

Three parts have to be generated:

• Name of the encapsulation macro

• Name of the interpolation routine

Abstract form of the generated macro:

and a suffix according to the pattern:

ARElement AtpBlueprint AtpBlueprintable AtpType

AtpStructureElement ExecutableEntity RunnableEntity

«atpVariation,atpSplitable» +runnable 0..\*

InternalBehavior SwcInternalBehavior

AtomicSwComponentType

«atpVariation,atpSplitable» +internalBehavior 0..1

SwComponentType

• Parameters of the interpolation routine

This chapter describes how the encapsulation macros will be generated and the needed information is picked up. This chapter refers to chapter [7.3.1.3](#page-14-0) where the

AUTOSAR CP R24-11

AbstractAccessPoint AtpStructureElement Identifiable ParameterAccess

AtpPrototype

«instanceRef»

 

+autosarParameter 0..1

AutosarParameterRef

+accessedParameter 0..1

0..\*

DataPrototype

 

--

-

-

--

+localParameter 0..1

«atpSplitable»

<span id="page-25-2"></span>«atpVariation,atpSplitable» +parameterAccess

AbstractRequiredPortPrototype RPortPrototype

<span id="page-26-0"></span>**7.3.2.2 Generation of the Name of the Interpolation Routine**

sequence to get the name of the interpolation routine:

in BswModuleEntry.

information is used.

able to use that information.

The structure of a name looks as follows:

The name of the interpolation routine is defined in the MetaModel as BswModuleEntry. The Macro Encapsulation Generator Tool has to parse the MetaModel in following

6. Via SwRecordLayout and InterpolationRoutineMapping and InterpolationRoutine the needed interpolation routine candidate's call can be found

7. Finally the appropriate InterpolationRoutine is then determined by match-

<span id="page-26-1"></span>**7.3.2.3 Generation of the Parameters of the Interpolation Routine for Implemen-**

As decided in the concept decision in chapter [7.3.1.2](#page-13-0) input variables for the curve or map interpolation are not encapsulated. In general they are available over **DataAc-**

Only the parameters for the number of axis points, pointer to the axis and pointer to the curve or map values are generated. To get these parameters RTE [\[2\]](#page-5-3) generated

The RTE generates typedefs and structures depending on Implementation-DataTypes which are the based on SwRecordLayouts of the corresponding curves or maps. The Macro Encapsulation Generator Tool has to know the same methods like the RTE to derive a typedef and structure from an ImplementationDataType to be

By default the RTE generates for each ImplementationDataType with category attribute set to "STRUCTURE" following typedef in the RTE Data Type header file

27 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

"Rte\_Type.h". This is done in the "RTE Contract" and "RTE Generation" phase.

1. Start at **DataAccess** -> RunnableEntity -> ParameterAccess

2. Via AutosarParameterRef the DataPrototype can be found

4. The AutosarDataType has a relation to SwDataDefProps

5. Via SwDataDefProps a SwRecordLayout is chosen

ing the data types of the ImplementationDataType.

{ModuleID}\_{Method}{Type}\_{InputDataType(s)}\_{OutputDataType} ————— 6 ————- ———————————- 7 —————–

**tationDataType of Category STRUCTURE**

**cess.dataDefProperties.swCalprmAxisSet.variableRef**.

typedef struct { <elements> } <name>;

3. Via AutosarDataPrototype the AutosarDataType can be found

where **<elements>** is the record element specification and **<name>** is the **shortName** of the **Structure Implementation Data Type**. For each record element defined by one ImplementationDataTypeElement one record element specification **<elements>** is defined. The record element specifications are ordered according the order of the related ImplementationDataTypeElements in the input configuration. Sequent record elements are separated with a semicolon. It is ensured by RTE that the names of the structure and their elements are unique. The prefix Rte\_ is not used because

Based on such a typedef a located structure is generated in the Rte.c file. Standard

One point to clarify is the issue how to map the elements of the Implementation-DataType to the associated parameter of interpolation routine. On the one hand the elements of the ImplementationDataType could be defined in an arbitrary order and on the other hand the sequence of parameters of the interpolation routines is fixed. There must be a mapping that the element of the ImplementationDataType fits to the correct parameter of the interpolation routine. E.g. the element which describes the number of axis points must fit to the parameter of the interpolation routine

• Either a new map in MetaModel is needed to define the parameter sequence order regarding the corresponding elements of the ImplementationDataTypes

• Or a naming convention has to be defined to have well defined names for specific

The naming convention will be chosen because it is easier to define and to implement and the MetaModel need not be expanded. The below table shows the naming convention for the concatenation of ImplementationDataTypes and parameters of

<span id="page-27-0"></span>**7.3.2.4 Generation of the Parameters of the Interpolation Routine for Implemen-**

There are approaches where the ImplementationDataType for e.g. a Curve is not a STRUCTURE but an ARRAY. Obviously this requires that the same primitive data

28 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls

the type names representing AUTOSAR Data Types.

To handle this relation two proceedings are possible:

**Parameter Defined name**

**tationDataType of Category ARRAY**

types are used for number of Axispoints, Axis points, Values.

Number of x axis points Nx Number of y axis points Ny X axis AxisX Y axis AxisY Values of the curve or map Values

with same denotation.

interpolation routines.

element behaviours.

RTE access is used to address the elements of the structure.

Nevertheless, in this case the naming convention described in chapter [7.3.2.3](#page-26-1) is not fully applicable. Therefore the required positions in the implementation array need to be determined by a kind of "address calculation" based on the SwRecordLayout and the current size of the corresponding curve / map. The location of the size element can be found according to the naming conventions in chapter [7.3.2.3](#page-26-1) and the record layout.

29 of 29 Document ID 808: AUTOSAR\_CP\_EXP\_MacroEncapsulationofInterpolationCalls