**Document Title** Macro Encapsulation of

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 808

Interpolation Calls

No content changes

Final to published

Editorial changes

Editorial changes

Initial Release

Changed Document Status from

**Document Change History**

1 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

2 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

<span id="page-3-0"></span>**1 Acronyms and abbreviations**

DEM Diagnostic Event Manager

DET Default Error Tracer

*Description:*

*Abbreviation / Acronym:*

4 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

<span id="page-4-0"></span>**2 Related documentation**

[1] AUTOSAR Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_TR\_Methodology.pdf

<span id="page-4-2"></span>[5] Requirements on Software Component Template AUTOSAR\_RS\_SoftwareComponentTemplate.pdf

[1] Specification of Fixed Point Interpolation Routines

[2] Specification of Floating Point Interpolation Routines

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] AUTOSAR General Requirements on Basic Software Modules

[3] AUTOSAR General Specification for Basic Software Modules

<span id="page-4-1"></span>**2.1 Input documents** 

[4] AUTOSAR Methodology

**2.2 Related specification**

AUTOSAR\_SWS\_IFXLibrary.pdf

AUTOSAR\_SWS\_IFLLibrary.pdf

AUTOSAR\_SWS\_RTE.pdf

[3] Specification of Run Time Environment

5 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

Interpolation routines are used by the application software for calculating the

**lookup**. Additionally special variants called **group of curves/maps and fixed curves/maps** with two different calculation formulas are supported which can be

compatible and resource optimized interpolation routines.

unknown points from the known points. The existing AUTOSAR interpolation routines supports two categories **curve (1D) and map (2D)** interpolation functionalities both in **integer and floating point**. It supports two methods per category **interpolation and** 

Interpolation routines are very frequently used routines in the application software. As a consequence, the design of interpolation routines has a significant impact on the efforts of software development and will be first addressed by optimization. The explanatory document "Macro Encapsulation of Interpolation Calls" is developed to guide the Application Developer to perform the simplified invocation of the AUTOSAR

<span id="page-5-0"></span>**3 Introduction**

either interpolation (or) lookup.

6 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

<span id="page-6-0"></span>**4 Motivation**

and increase in quality.

The motivation for the explanatory document

"MacroEncapsulationofInterpolationCalls " is to simplify the routine handling by introducing a single source principle. This will reduce the maintenance efforts and avoid false usage leading to bugs. They are the basis for the resulting cost reduction

7 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

This explanatory document represents the macro encapsulation of library calls as one of the possible methods to reduce the application overhead in calling the

user shall use only macro encapsulation for making the interpolation calls.

mathematical interpolation functionalities. This document does not mandate that the

<span id="page-7-0"></span>**5 Disclaimer**

8 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

<span id="page-8-0"></span>**6 Use Cases**

<span id="page-8-1"></span>**6.1 Generate Encapsulation Macros**

similar to an "Application Header File".

The document AUTOSAR\_TR\_Methodology R4.2 illustrates the general approach of

generation of atomic software component header files ([Figure 1](#page-8-2)). The proposed encapsulation macros shall be saved in an "Encapsulation Macros Header File"

9 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

[Figure 2](#page-9-0) shows the generation process which is parallel to the generation process of the application header file. The marked block suggests the new part. The Macro Encapsulation Generator Tool can be implemented as add-on to the Component API Generation Tool (RTE). Inputs of both tools are information from the *VFB Atomic* 

<span id="page-8-2"></span>**Figure 1: Generate Atomic Software Component Contract Header Files**

*Software Component* and the *Software Component Internal Behaviour*.

The generated encapsulation macros need interfaces from the application header file

Macro Encapsulation

Tool

«input»

«input»

«input»

«input»

Generate Atomic Software Component Contract Header Files

Generate Encapsulation Macros

Macro Encapsulation Generator

«used tool»

Component API Generator Tool

«used tool»

e.g. to get access to the curve and maps. Therefore the macro encapsulation concept has to know the syntax and structure of the RTE generated interfaces. **The proposed encapsulation macros shall be saved in an "Encapsulation Macros Header File" (see figure 2) similar to an "Application Header File** 

10 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

<span id="page-9-0"></span>**Figure 2: Generation Process of Encapsulation Macros Header File**

Software Component Internal

1

1

Behavior

VFB Atomic Software Component

AUTOSAR CP R19-11

Encapsulation Macros Header File

«input»

Compile Atomic Software Component

Application Header File

1

«output»

+uses the RTE-Calls

«output»1

«input»

Fix (shift)

Fix (shift)

<span id="page-10-0"></span>**6.2 Use Encapsulation Macros**

Grouped Curve x x Grouped Map x x

Axis Search x

Curve x Map x Grouped Curve x Grouped Map x Axis Search x

**Interpolation methods:**

**Interpolation calculation:**

Offset and Interval

which shall be handled by the macro encapsulation concept:

Linear Lookup

which shall be handled by the macro encapsulation concept:

Linear Lookup

**Linear:** Interpolates result considering two data points **Lookup:** No interpolation, returns entry data point

**Curve / Map:** Integrated data point search and interpolation

**Lookup Fix:** Mixture of Lookup and Fix

Following matrix show all types of interpolations services, provided by IFX Libraries,

Curve x x x x x x Map x x x x x x

Following matrix show all types of interpolations services, provided by IFL Libraries,

**Fix:** No explicit axis available, distribution points are calculated via Offset and Shift or

**Grouped Curve / Grouped Map:** Distributed data point search and interpolation

For the grouped interpolation method the data point search is separated from the interpolation calculation. The data point search results in a structure which contains index and ratio information. This information can be used by curve interpolation,

this document details on linear curve and map interpolations. The other types of interpolations can be handled similar but are not specified in this document.

curve look-up interpolation, map interpolation and map look-up interpolation.Currently

Fix (interval)

Fix (interval)

11 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

AUTOSAR CP R19-11

Lookup Fix (interval)

Lookup Fix (interval)

Lookup Fix (shift)

Lookup Fix (shift)

<span id="page-11-0"></span>**7 Solution Proposal**

interpolation routines.

*Brief* 

*Description*

*Kind* Code

AggregatedBy Delivered Software

Component

Header Files

ParameterOut Generate Atomic Software

ParameterIn Compile Atomic Software Component

<span id="page-11-1"></span>**7.1 Definition of Terminology**

**7.2 Architectural Components**

<span id="page-11-3"></span>**7.2.1 Encapsulation Macros Header File**

*Artifact* **Encapsulation Macros Header File**

routed through this header.

*Relation Type Related Element Mul. Note*

Component Contract

Work Products

<span id="page-11-2"></span>There are no other new terminologies provided.

12 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

The name of the header will have following form: "<component>\_Elc.h" where <component> is the name of the component for that the header is generated.

This concept will provide an additional header file, the "Encapsulation Macros Header

*Package* AUTOSAR Root::M2::Methodology::MethodologyLibrary::Component::

*Description* Header generated for an AtomicSoftwareComponentType from Macro

Encapsulation Generator Tool after the RTE contract phase.

1

Encapsulation Generator Tool after the RTE contract phase. It

Header generated for an AtomicSoftwareComponentType from Macro

represents the complete encapsulation macro interfaces between the component code and the RTE (calls into the RTE as well as prototypes called by the RTE). All calls of encapsulation interpolation routines are

1 Meth.bindingTime =

1 Meth.bindingTime =

CodeGenerationTime

CodeGenerationTime

File". It contains generated macros to encapsulate the call of curve and map

<span id="page-12-0"></span>**7.3 Functional Description**

<span id="page-12-1"></span>**7.3.1 Basic Concept Description**

*where,*

below:

*CurveValue =* 

service call:

*Xin: Input value*

*N: Number of axis points*

*X\_Array: Pointer to X distribution Val\_Array: Pointer to Curve values*

*CurveValue = Elc\_Get\_myRunnable\_IgnitionCurve();*

Because the encapsulation macro is generated as below:

*#define Elc\_Get\_myRunnable\_IgnitionCurve \ Ifx\_IntIpoCur\_s16\_u8(X\_input, \*

 *Curve.N, \*

**7.3.1.1 Principle of Encapsulation Concept**

For illustration of the encapsulation macros, an example of the processing of a curve interpolation is demonstrated as follows. (Given names are possibly not conforming to naming conventions because the focus is set to the principle of the concept.)

Suggest the data specification (*VFB Atomic Software Component* description) of a particular SWC component defines a data prototype, named "**IgnitionCurve**". This data prototype is typed by an *ApplicationDataType* named "IgnitionCurveType"

*ImplementationDataType* (e.g. "GenericCurve"). This *ImplementationDataType* specifies the details of the resulting structure including their *BaseTypes* (e.g. data

*uint8 Ifx\_IntIpoCur\_s16\_u8(sint16 Xin, sint16 N, const sint16\* X\_Array,*

Without the encapsulation concept the interpolation service has to be called as given

The encapsulation concept now provides a macro to encapsulate the interpolation

 *Ifx\_IntIpoCur\_s16\_u8(X\_input, Curve.N, Curve.Axis, Curve.Values);*

*Curve.Axis, \ Curve.Values);*

parameter of interpolation service, RTE accesses are used. Ex:Rte\_CData()

inclusive their x- and y-axis. The *ApplicationDataType* corresponds to an

type **uint8** for curve values, **sint16** for the x-axis used by following example).

The prototype of an interpolation service which looks like below:

 *const uint8\* Val\_Array)*

13 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

The order of parameters is not implicit; an explicit behavior is needed via a semantic mapping (details are defined in [7.3.2.3\)](#page-29-0). To provide values and pointers for single

**7.3.1.2 Concept Decision**

and should be avoided.

*local\_input = X\_input;*

and hence solution 1 is chosen.

decreases significantly.

*local\_input = Rte\_X\_input;*

*RecordLayouts*.

possible:

*or*

*or*

Generally there are two types of parameters:

First type is the input values to the curve or map.

Second type is the values and pointers to the respective curve or map.

*ApplicationDataTypes*. But it is possible that such input values are slightly

from the memory representation of a curve or map which is described via

1. The generated macro has parameter(s) for the input value(s)

*CurveValue = Elc\_Get\_myRunnable\_IgnitionCurve ();*

To limit the complexity of the handling of the input values two alternatives are

*CurveValue = Elc\_Get\_myRunnable\_IgnitionCurve (local\_input);*

*CurveValue = Elc\_Get\_myRunnable\_IgnitionCurve (Rte\_X\_input);*

In solution 2 there must be specific knowledge of the name of the temporary variable because this variable is fixed within the generated macro. This might be too complex

Note, these macros are SWC specific and therefore particular naming schemes shall be applied. Only the input values of the curve or map has to be provided by the user. The remaining parameters of an interpolation routine and the interpolation routine itself are encapsulation from the generated macro. This information can be extracted from the data specification. With this approach fault introduction by non consistent definitions are eliminated. Additionally the software developer of a SWC component is freed completely from storage assignment and routine assignment which are performed automatically. As a consequence, the effort for software development

2. Temporary variables are used in front of macro call without parameters

The input values are normally derived from physical values which are represented as

preprocessed before calling the interpolation routine. In this case the interpolation routine is called with local variables which are not passed through RTE contract phase. An explicit communication shall be needed but would be costly regarding resources. This will make the complete encapsulation of Interpolation calls complex

The parameters for the values and pointers of the respective curve or map will make no problem. These parameters have a more internal view because they are derived

14 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

<span id="page-14-0"></span>**7.3.1.3 Needed Information for the Macro Generation**

 *{ImplTypeStruct}.{N}, \ {ImplTypeStruct}.{Axis}, \*

To generate this macro following information is needed:

*Name of the Interpolation Routine: {RoutineName}*

below.

(Example for a curve):

*Ifx\_IntIpoCur\_U8\_U8 Ifx\_IntIpoCur\_U8\_U16 Ifx\_IntIpoCur\_U8\_S8 Ifx\_IntIpoCur\_U8\_S16 Ifx\_IntIpoCur\_U16\_U8 Ifx\_IntIpoCur\_U16\_U16 Ifx\_IntIpoCur\_U16\_S8 Ifx\_IntIpoCur\_U16\_S16 Ifx\_IntIpoCur\_S8\_U8 Ifx\_IntIpoCur\_S8\_U16 Ifx\_IntIpoCur\_S8\_S8 Ifx\_IntIpoCur\_S8\_S16 Ifx\_IntIpoCur\_S16\_U8 Ifx\_IntIpoCur\_S16\_U16 Ifx\_IntIpoCur\_S16\_S8 Ifx\_IntIpoCur\_S16\_S16*

interpolation.

type of the number of distribution points.

Based on the concept decision in chapter 7, the macro to be generated looks like

*{ImplTypeStruct}.{Values}*

*Name of the generated Macro: Elc\_Get\_myRunnable\_{NameOfAccessPoint}*

The name of an interpolation routine depends on the type of the interpolation routine and the data types of the axis and output values. Each combination of

implementation and an individual name of the interpolation routine. To create the

*#define Elc\_Get\_{Runnable}\_{Accesspoint} {RoutineName}((X), \*

The generated macro is individual generated for each access point.

data types of axis and output of interpolation values has an individual

E.g. following curve interpolation routines has to be distinguished:

*Parameters of the Interpolation Routine: {ImplTypeStruct}.{N}, …*

corresponding to an *ImplementationDataType* and based on a

name of the interpolation routine it the most complex part of this concept.

15 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

*ImplementationDataType*. In chapter [7.3.1.9](#page-24-0) rules are given to define the data

The data type of the number of axis points has a special relevance. This information is not needed explicitly but must be defined strictly within the

Provision of the parameter of the interpolation routine. RTE generates a structure

*SwRecordLayout*. The macro encapsulation tool has to generate the accesses to the number of axis points, the axis and the values of the curve or map. The number of pointers needed from the interpolation routine differs from kind of

**7.3.1.4 Overview to get the Information for Macro Generation**

**[Figure 3](#page-15-0)** illustrates a rough overview of the workflow of the Macro Encapsulation Concept. The picture anticipates which information has to be prepared by the

concept and which information are still available within the MetaModel of AUTOSAR.

16 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

Interpolation routines varies depending on data types of the input and output values. Up to now no AUTOSAR SWS describes the complete mechanism to specify a *BswModuleEntry* with an interpolation routine for corresponding to *Application*-*Datatypes*, *SwRecordlayouts* and *ImplementationDataTypes*. In order that the

<span id="page-15-0"></span>**Figure 3: Overview of Workflow of Encapsulation Concept based on Meta Model**

*DataAccessPoint* it is known what interpolation routine will be used and which values shall be the input and output of the interpolation routine. The name of the access point can be chosen directly from the *DataAccessPoint*. The name of the interpolation routine is taken from the *BswModuleEntry*. The *BswModuleEntry* is related to the *DataAccessPoint* via *InterpolationRoutineMapping*, *RecordLayout* and *ApplicationDataTypes*. RTE access macros and data types can be derived from the *ImplementationDataTypes* which are linked to a *DataAccessPoint* over

macro which encapsulates the call of an interpolation routine. At the

*DataTypeMap* and *ApplicationDataTypes*.

Starting from the *DataAccessPoint* all information has to be collected to generate a

Macro Encapsulation Concept can use the content of the *BswModuleEntry* it has to

There are scenarios where the InterpolationRoutineMapping is not ambiguous and the same RecordLayout fits to more than one Interpolation function. In this scenario from point of data specification it is not clear for the macro encapsulation tool to find out which kind interpolation routine is used. A curve or map can be interpolated or only the lookup behavior can be used. The reason here is the data of the curve or map in memory are still identical in both cases. The user only specifies the data and properties of the curve or map in ARXML and the kind of interpolation is than chosen

be defined. A concept how to do that is described in the next chapter.

For example, Ifx\_IntIpoCur\_s16\_s16 and Ifx\_IntLkUpCur\_s16\_s16.

The possible solution for such a non-ambiguous scenario would be, the macro encapsulation tool generates more than one macros for different interpolation routines. In the case the macros shall have different names to distinguish the

Example, consider *Ifx\_IntIpoCur\_s16\_s16 and Ifx\_IntLkUpCur\_s16\_s16,* 

*Curve.Axis, \ Curve.Values);*

*Curve.Values);*

*CurveValue = Elc\_Get\_myRunnable\_IgnitionCurve\_Ipo(); // for Interpolation* 

*CurveValue = Elc\_Get\_myRunnable\_IgnitionCurve\_Lkup(); // for Lookup* 

**7.3.1.5 Non-Ambiguous InterpolationRoutineMapping**

by the call of a related interpolation routine in code.

*#define Elc\_Get\_myRunnable\_IgnitionCurve\_Ipo \ Ifx\_IntIpoCur\_s16\_s16(X\_input, \*

*#define Elc\_Get\_myRunnable\_IgnitionCurve\_Lkup \ Ifx\_IntLkUpCur\_s16\_s16(X\_input, \*

 *Curve.N, \*

 *Curve.N, \ Curve.Axis, \*

The user can now invoke,

*method* (or)

*method*

different kinds of interpolation routines.

17 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

**7.3.1.6 General Information to BswModuleEntry**

More information is available in the AUTOSAR blueprint files in

[Figure 4](#page-18-0) **and** [Figure 5](#page-19-0) describes the complete overview with different focus.

"AUTOSAR\_MOD\_GeneralBlueprints.zip" in below files. AUTOSAR\_MOD\_BswModuleEntrys\_Blueprint.arxml AUTOSAR\_MOD\_IFX\_RecordLayout\_Blueprint.arxml AUTOSAR\_MOD\_IFL\_RecordLayout\_Blueprint.arxml

AUTOSAR in the SWS documents.

The BswModuleEntry represents a single API entry (C-function prototype) into the BSW module or cluster. For IFX and IFL the BswModuleEntry is the reference to the interpolation routine and derived from the APIs of the interpolation defined from

For Example, the IntIpoCur\_u16\_u16 corresponds to the API Ifx\_IntIpoCur\_u16\_u16.

18 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

**AutosarParameterRef**

*DataPrototype*

+arParameter 0..1

«instanceRef»

*AutosarDataPrototype*

«isOfType»

1

+type

*AutosarDataType*

**ImplementationDataType**

*ARElement*

**BswModuleEntry**

+interpolationRoutine 1

shortLabel corresponds to swInterpolationMethod in SwDataDefProps.

+implementationDataType

*AtpPrototype*

*ARElement AtpType*

{redefines atpType}

*Identifiable*

«atpVariation»

**ImplementationDataTypeElement**

+subElement 0..\* {ordered}

ServiceArgument refers

ImplementationDataty

to

p e

+argument 0..\* {ordered}

*Identifiable* **SwServ iceArg**

shortLabel of RecordLayout shall be the same as the shortName of the ImplementationDataTypeElement. This give the current mapping of the semantic. as specified by swRecordLayoutVProp.

19 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

*Identifiable*

1

<span id="page-18-0"></span>**Figure 4: Complete MetaModel Overview to Find the Correct BswModuleEntry**

1

1..\*

**ParameterAccess**

*IsSyscond*

+/swDataDefProps

+accessedParameter

1

0..1

*ExecutableEntity* **RunnableEntity**

«atpVariation»

*ApplicationDataType*

**ApplicationPrimitiv eDataType**

+swDataDefProps 0..1

«atpVariation» **Sw DataDefProps**

+swDataDefProps 0..1

+parameterAccess 0..\*

+valueAxisDataType 0..1

+applicationDataType 1

**DataTypeMap**

**InterpolationRoutineMapping InterpolationRoutine**

+interpolationRoutine

**Sw RecordLayoutGroupContent Sw RecordLayoutV**

+swRecordLayoutGroup

1

+swRecordLayoutV

*ARElement* **Sw RecordLayout**

+swRecordLayout 0..1

+swRecordLayout 1

**Sw RecordLayoutGroup**

«atpMixed»

0..1

+swRecordLayoutGroupContentType

+swRecordLayoutGroup

1

**Sw CalprmAxisSet**

+swCalprmAxis 0..\*

+swCalprmAxisTypeProps 1

0..1

«isOfType» +type

{redefines atpType}

*Identifiable*

*IsSyscond*

+swVariableRef 0..\*

+valueAxisDataType

**ParameterAccess**

+parameterAccess 0..\*

+swDataDefProps 0..1

«atpVariation» **Sw DataDefProps** + swInterpolationMethod: Identifier [0. .1]

**SwVariableRefProxy**

**AutosarVariableRef**

+autosarVariable 0..1

+localVariable 0..1

**VariableDataPrototype**

*ExecutableEntity* **RunnableEntity**

«atpVariation»

20 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

<span id="page-19-0"></span>**Figure 5: Complete MetaModel Overview to Find the Correct BSWModuleEntry with** 

1

1..\*

**Sw RecordLayoutGroupContent Sw RecordLayoutV**

+swRecordLayoutGroup

1

+swRecordLayoutV

**InterpolationRoutineMapping InterpolationRoutine**

+interpolationRoutine

+ shortLabel: Identifier

+interpolationRoutine 1

**BswModuleEntry**

shortLabel corresponds to swInterpolationMethod in SwDataDefProps.

*DataPrototype*

1

*ApplicationDataType* **ApplicationPrimitiv eDataType**

0..1 +inputVariableType

+swCalprmAxisSet 0..1

*AutosarDataPrototype*

**Focus SwCalprms**

+swRecordLayoutGroupContentType

+swRecordLayoutGroup

1

*ARElement* **Sw RecordLayout**

+swRecordLayout 0..1

+swRecordLayout 1

**Sw RecordLayoutGroup**

«atpMixed»

0..1

AUTOSAR CP R19-11

**Sw CalprmAxis** + category: CalprmAxisCategoryEnum [0..1] + displayFormat: DisplayFormatString [0..1] + swAxisIndex: AxisIndexType [0..1]

+ swCalibrationAccess: SwCalibrationAccessEnum [0..1]

*SwCalprmAxisTypeProps*

**Sw AxisIndiv idual**

*ARElement AtpType*

**ImplementationDataTypeElement**

ServiceArgument refers

ImplementationDataty

to

p e

+argument 0..\* {ordered}

*Identifiable* **SwServ iceArg**

shortLabel of RecordLayout shall be the same as the shortName of the ImplementationDataTypeElement. This give the current mapping of the semantic. as specified by swRecordLayoutVProp.

*Identifiable*

+subElement 0..\* {ordered}

«atpVariation»

*AutosarDataType*

«atpVariation» + swMaxAxisPoints: Integer + swMinAxisPoints: Integer

**ImplementationDataType**

*ARElement*

**7.3.1.7 Interpolation Routine and Record layouts**

denoted in *InterpolationMethod* of *SwDataDefProps*.

routine (**Note:** This picture is taken from

The relationship between record layouts and interpolation routines is specified in *InterpolationRoutineMappingSet*. The interpolation routine is represented as

in *shortLabel* of *InterpolationRoutine*. The intended interpolation method is

AUTOSAR\_TPS\_SoftwareComponentTemplate Description, 5.53).

*BswModuleEntry* and implements a particular interpolation method which is denoted

[Figure 6](#page-20-0) shows the MetaModel of mapping a Record Layout to a specific interpolation

21 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

<span id="page-20-0"></span>**Figure 6: Mapping of Record Layouts and Interpolation Routines**

22 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

The structure and memory representation of a curve or map is described on data

<span id="page-21-0"></span>**Figure 7: Curve implemented as two consecutive arrays**

specification level via *RecordLayout*. [Figure 7](#page-21-0) is taken from the AUTOSAR\_TPS\_SoftwareComponentTemplate, figure 5.48.

**7.3.1.8 Structure of the Name of a Interpolation Routine**

inherent semantic.

*Ifx\_IntIpoCur\_u8\_s8 Ifl\_IntIpoMap\_f32f32\_f32*

The structure of a name looks as follows:

Only two module IDs are possible: "Ifx" for integer interpolations and

E.g. Linear IntIpo, Lookup IntLkUp

of the **ApplicationDataType.category.** Category CURVE Cur, MAP Map

"Ifl" for float interpolations.

**interpolationMethod**.

**{InputDataType(s)}**

**valueAxisDataType**.

input value of the curve.

The single naming parts are described as follows:

A mix of integer and float interpolations is not intended.

Examples:

**{ModuleID}**

**{Method}**

**{Type}**

The name of the interpolation routine has a defined build convention based on an

There are different methods available. A translation map is suggested to get a mapping between a specific method and the method part of the name of the interpolation routine. The method is described within **ApplicationDataType**.

If the interpolation has to be done for a curve or map can be chosen via category

With the help of the **ImplementationDataTypeElements** the data types for the

[Figure 8](#page-23-0) visualizes the dependency between **DataTypes** and **SwRecordLayouts** and is taken from AUTOSAR\_TPS\_SoftwareComponentTemplate figure 5.33.

**Hint:** The data type of the axis values may be different from the data type of the

inputs are identified. Additionally the types of the axis can be derived via **DataTypeMap** from the **DataTypes** of the **ApplicationDataTypes**.

**{ModuleID}\_{Method}{Type}\_{InputDataType(s)}\_{OutputDataType}**

23 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

24 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

<span id="page-23-0"></span>**Figure 8: Dependency of DataTypes and SwRecordLayouts**

The output data type depends on the data type of the access point.

**InterpolationRoutineMapping**. The macro encapsulation generator tool can

With that principle the **BswModuleEntry** can be filled inside the

assume that a name of an interpolation routine exists inside the

**{OutputDataType}**

**BswModuleEntry**.

<span id="page-24-0"></span>**7.3.1.9 Data Type of the Number of Axis Points**

derived from an **ApplicationDataType**.

**Impacts for curves:**

**Impacts for maps:**

array. As example:

**Struct**

**} Map;**

fill byte.

 **uint8 Nx; uint8 Ny; uint8 AxisX[]; uint16 AxisY[]; sint8 Values[];**

**{**

The macro encapsulation concept does not need this data type explicitly but the interpolation routine applies a special data type for the parameter for the number of axis points. Additionally the number of axis point is an element which is located in memory as well as the axis and values of a curve or map. Therefore the data type for the number of axis points has to be defined when the **ImplementationDataType** is

The rule to determine the data type for the number of axis points is quite easy:

same data type as the x axis. If the x axis is a sint8 axis the number of axis points will be of data type sint8 too. It is clear that negative numbers of axis points makes no sense but 127 axis points should be sufficient. If the axis is from uint8, sint16 or

axes gets the data type of the x axis. The reason for this is to avoid fill bytes within definition of **ImplementationDataType**. To understand this point further a definition has to be made. The order of elements within an **ImplementationDataType** has a well defined sequence. First the elements with the number of axis points have to be defined, than the axis/axes and finally the values of the curve or map are defined. The implementation of an **ImplementationDataType** can be done as structure or

Assuming a processor with natural alignment *("naturally aligned" means that any element is aligned to at least a multiple of its own size. For example, a 4-byte object* 

*is aligned to an address that's a multiple of 4, an 8-byte object is aligned to an address that's a multiple of 8, etc.)* of memory elements no gap byte is needed between Nx and Ny. If Ny has the same type as the Y axis between Nx and Ny is a

A curve has only one axis. Therefore the number of axis points gets the

A map has two axes. Here the number of axis points of the x and y

The number of axis points gets the same data type as the first axis.

uin16 type the number of axis points use the same data types too.

25 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

<span id="page-25-0"></span>**7.3.2 Implementation of Macro Encapsulation Concept**

needed information for the macro encapsulations is described.

**#define {NameOfMacro} {RoutineName}((X),{Parameters})**

Details of the generated macro (Example using a curve):

 **{RteAccess}.{N}, \ {RteAccess}.{Axis}, \ {RteAccess}.{Values}**

Three parts have to be generated: Name of the encapsulation macro Name of the interpolation routine

Parameters of the interpolation routine

Abstract form of the generated macro:

This chapter describes how the encapsulation macros will be generated and the needed information is picked up. This chapter refers to chapter [7.3.1.3](#page-14-0) where the

**#define Elc\_Get\_{Runnable}\_{NameOfAcessPoint} {RoutineName}(X)((X), \**

26 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

**7.3.2.1 Generation of the Name of the Encapsulation Macro**

taken from AUTOSAR\_TPS\_SoftwareComponentTemplate, 7.29.

**Elc\_Get\_{NameOfRunnable}\_{NameOfAcessPoint}**

and a suffix according to the pattern:

The name of the encapsulation macro is derived from the name of the access point

In this context [Figure 9](#page-27-0) shows the runnable access to a calibration port. This picture is

27 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

28 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

<span id="page-27-0"></span>**Figure 9: Runnable Access to a Calibration Port**

**7.3.2.2 Generation of the Name of the Interpolation Routine**

following sequence to get the name of the interpolation routine:

4. The **AutosarDataType** has a relation to **SwDataDefProps**

5. Via **SwDataDefProps** a **SwRecordLayout** is chosen

data types of the **ImplementationDataType**.

found in **BSWModuleEntry**.

The structure of a name looks as follows:

1. Start at DataAccess **RunnableEntity ParameterAccess** 2. Via **AutosarParameterRef** the **DataPrototype** can be found 3. Via **AutosarDataPrototype** the **AutosarDataType** can be found

6. Via **SwRecordLayout** and **InterpolationRoutineMapping** and

*{***ModuleID}\_{Method}{Type}\_{InputDataType(s)}\_{OutputDataType} --------------- 6 ------------- ---------------------------------- 7 -----------------**

The name of the interpolation routine is defined in the MetaModel as **BSWModule-Entry**. The Macro Encapsulation Generator Tool has to parse the MetaModel in

**InterpolationRoutine** the needed interpolation routine candidate's call can be

7. Finally the appropriate **InterpolationRoutine** is then determined by matching the

29 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

<span id="page-29-0"></span>**7.3.2.3 Generation of the Parameters of the Interpolation Routine for ImplementationDataType of Category STRUCTURE**

map interpolation are not encapsulated. In general they are available over

**DataAccess.dataDefProperties.swCalprmAxisSet.variableRef.**

information is used.

same denotation.

element behaviours.

able to use that information.

**typedef struct { <elements> } <name>;**

As decided in the concept decision in chapter 7.3.1.2 input variables for the curve or

Only the parameters for the number of axis points, pointer to the axis and pointer to the curve or map values are generated. To get these parameters RTE generated

The RTE generates typedefs and structures depending on **ImplementationData-Types** which are the based on **SwRecordLayouts** of the corresponding curves or maps. The Macro Encapsulation Generator Tool has to know the same methods like the RTE to derive a typedef and structure from an **ImplementationDataType** to be

By default the RTE generates for each **ImplementationDataType** with category attribute set to "STRUCTURE" following typedef in the RTE Data Type header file "Rte\_Type.h". This is done in the "RTE Contract" and "RTE Generation" phase.

where **<elements>** is the record element specification and **<name>** is the

because the type names representing AUTOSAR Data Types.

RTE access is used to address the elements of the structure.

To handle this relation two proceedings are possible:

**shortName** of the **Structure Implementation Data Type.** For each record element defined by one **ImplementationDataTypeElement** one record element specification **<elements>** is defined. The record element specifications are ordered according the order of the related **ImplementationDataTypeElements** in the input configuration. Sequent record elements are separated with a semicolon. It is ensured by RTE that the names of the structure and their elements are unique. The prefix Rte\_ is not used

Based on such a typedef a located structure is generated in the Rte.c file. Standard

One point to clarify is the issue how to map the elements of the **Implementation-DataType** to the associated parameter of interpolation routine. On the one hand the elements of the **ImplementationDataType** could be defined in an [arbitrary](http://dict.leo.org/ende?lp=ende&p=Ci4HO3kMAA&search=arbitrary&trestr=0x8004) order and on the other hand the sequence of parameters of the interpolation routines is fixed. There must be a mapping that the element of the **ImplementationDataType** fits to the correct parameter of the interpolation routine. E.g. the element which describes the number of axis points must fit to the parameter of the interpolation routine with

 Either a new map in MetaModel is needed to define the parameter sequence order regarding the corresponding elements of the **ImplementationDataTypes** Or a naming convention has to be defined to have well defined names for specific

The naming convention will be chosen because it is easier to define and to

30 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

implement and the MetaModel need not be expanded. The below table shows the

naming convention for the concatenation of **ImplementationDataTypes** and

Parameter Defined name

Number of x axis points Nx Number of y axis points Ny X axis AxisX Y axis AxisY Values of the curve or map Values

parameters of interpolation routines.

31 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -

**7.3.2.4 Generation of the Parameters of the Interpolation Routine for** 

There are approaches where the **ImplementationDataType** for e.g. a Curve is not a STRUCTURE but an ARRAY. Obviously this requires that the same primitive data

Nevertheless, in this case the naming convention described in chapter [7.3.2.3](#page-29-0) is not fully applicable. Therefore the required positions in the implementation array need to be determined by a kind of "address calculation" based on the **SwRecordLayout** and the current size of the corresponding curve / map. The location of the size element can be found according to the naming conventions in chapter [7.3.2.3](#page-29-0) and the record

**ImplementationDataType of Category ARRAY**

types are used for number of Axispoints, Axis points, Values.

layout.

32 of 32 Document ID808: AUTOSAR\_EXP\_MacroEncapsulationofInterpolationCalls - AUTOSAR confidential -