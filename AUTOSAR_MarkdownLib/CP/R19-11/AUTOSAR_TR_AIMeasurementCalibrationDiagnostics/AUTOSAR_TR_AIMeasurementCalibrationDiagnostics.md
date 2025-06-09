tion, Measurement and Cali-

Aspects including Automatic

No content changes

Final to published

Editoral changes

Editorial changes

Editorial changes

Minor changes

Minor changes

Changed Document Status from

 P/L-List now also available as .arxml as part of MOD\_AISpecification

bration: Modeling and Naming

**Document Title** Unique Names for Documenta-

Generation

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release

Release

Release

Release

Release

Management

Management

Management

Management

Management

**Document Identification No** 537

1 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

> Documentation issues included Additional data prototypes considered besides data in port and pa-

Example for flat map with arrays

Refined name space concept in ac-

cordance to meta model (e.g. usage

rameter interfaces

of symbolic names)

added

Initial Release

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

3 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

1 [References...........................................................................................................](#page-5-0) 6

2 [Scope...................................................................................................................](#page-6-0) 7

3 [How to read this document...................................................................................](#page-7-0) 8

4 [Requirements.....................................................................................................](#page-11-0) 12

5 [Requirements Traceability..................................................................................](#page-13-0) 14

6 Methodological Background [...............................................................................](#page-15-0) 16

7 [Overall Modeling and Generation Rules.............................................................](#page-31-0) 32

8 Data Prototypes [.................................................................................................](#page-34-0) 35

9 Data Prototypes in DataInterfaces [.....................................................................](#page-35-0) 36

10 [Data Prototypes in ClientServerInterfaces](#page-41-0) ......................................................... 42

11 Name Space [......................................................................................................](#page-43-0) 44

12 [SwSystemconsts................................................................................................](#page-46-0) 47

13 PortPrototypeBlueprints [.....................................................................................](#page-47-0) 48

14 ComponentHierarchy [.........................................................................................](#page-50-0) 51

15 [SwComponentPrototypes...................................................................................](#page-54-0) 55

16 [Unique SW-Signal Display Names.....................................................................](#page-55-0) 56

10.1 [Data Prototypes within InternalBehavior.......................................................](#page-41-1) 42

9.1 [Increase Readability of Display Names](#page-37-0) ........................................................ 38 9.2 [VariableDataPrototypes in SenderReceiverInterfaces..................................](#page-39-0) 40 9.3 [ParameterDataPrototypes in ParameterInterface.........................................](#page-39-1) 40

7.1 Name Part Length [........................................................................................](#page-32-0) 33

6.1 [SwCalibrationAccess....................................................................................](#page-15-1) 16 6.2 [FlatMap for Measurement and Calibration Data](#page-16-0) ........................................... 17 6.3 [AliasNameSet for Display Names.................................................................](#page-21-0) 22 6.4 [Unique Symbolic Names for SW Component Types et. al............................](#page-23-0) 24 6.5 [FlatMap for Unique Names of SW Component Prototypes...........................](#page-23-1) 24 6.6 [Virtual Name Spaces....................................................................................](#page-24-0) 25 6.7 References in Documentation [......................................................................](#page-24-1) 25 6.8 Instance cp- and pb-paths [............................................................................](#page-29-0) 30

3.1 [Conventions used...........................................................................................](#page-7-1) 8 3.2 [Numbering of Rules........................................................................................](#page-7-2) 8 3.3 Acronyms and Abbreviations [........................................................................](#page-9-0) 10

**Table of Contents**

4 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

17 [Appendix: Keywords Phys/Log \(P/L-List\) for Powertrain Domain.......................](#page-58-0) 59

Figure 1 FlatMap [4] [.................................................................................................](#page-16-1) 17

[Figure 2 Example AUTOSAR System EngN](#page-17-0) ............................................................ 18

[Figure 3 Example AUTOSAR Blueprints EngN](#page-19-0) ........................................................ 20

Figure 4 AliasNameAssignment [4] [..........................................................................](#page-21-1) 22

[Figure 5 Example with Multiple Instantiation –](#page-52-0) Coordinator Wheels ......................... 53

[Figure 6 Example ExtrLi with Multiple Instantiation](#page-56-0) .................................................. 57

[Table 1 Keywords Phys/Log \(P/L-List\) for Powertrain Domain.................................](#page-58-1) 59

**List of Figures and Tables**

5 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

<span id="page-5-0"></span>**1 References**

<span id="page-5-9"></span>[4] System Template

<span id="page-5-2"></span>[1] SW-C and System Modeling Guide AUTOSAR\_TR\_SWCModelingGuide.pdf

<span id="page-5-4"></span>[3] XML Specification of Application Interfaces

AUTOSAR\_TPS\_SoftwareComponentTemplate.pdf

AUTOSAR\_TPS\_StandardizationTemplate.pdf

AUTOSAR\_TPS\_GenericStructureTemplate.pdf

[8] Specification of BSW Module Description Template AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-5-3"></span>[11] Explanation of Application Interfaces of the Powertrain Domain

AUTOSAR\_MOD\_AISpecification.zip

AUTOSAR\_TPS\_SystemTemplate.pdf

<span id="page-5-7"></span>[5] Software Component Template

<span id="page-5-5"></span>[6] Standardization Template

<span id="page-5-11"></span>[7] Generic Structure Template

<span id="page-5-8"></span>[9] Specification of RTE

AUTOSAR\_SWS\_RTE.pdf

<span id="page-5-1"></span>[10] ASAM MCD-2 MC (ASAP2) [www.asam.net](http://www.asam.net/)

AUTOSAR\_EXP\_AIPowertrain.pdf

AUTOSAR\_TR\_PredefinedNames.pdf

<span id="page-5-6"></span>[12] AUTOSAR Predefined Names

<span id="page-5-10"></span>[2] Table of Application Interfaces AUTOSAR\_MOD\_AITable.zip

6 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

This document is specific for the powertrain domain. For the powertrain domain effi-

This document gives some methodological background on calibration relevant issues

Examples are provided. Although they might resemble standardized application inter-

The main focus of this document, however, is to give a proposal how to automatically

some assumptions and specific modeling rules are fulfilled then automatic generation leads to adequate display names. Of course, manual definition of display names is

This document does not describe a complete mapping to MCD-2 MC (A2L, [\[10\]\)](#page-5-1). Its current focus is on variable and parameter prototypes of sender receiver and parameter interfaces as well as system constants. Local measurables and calibration pa-

This document does **not** contain rules for modeling and naming of AUTOSAR elements in general. This is already covered by AUTOSAR\_TR\_SWCModelingGuide

The XML code which is shown in the document is compliant to the AUTOSAR xsd of

The algorithms described in this document where applied to the display names part

still possible and in cases the generated name is not suitable even necessary.

rameters as well as other interface types are not (yet) considered.

.

for measurement, calibration and diagnostic tools (MCD). If

cient handling of calibration and measurement is of great importance.

of AUTOSAR independent of any application domain.

faces they are simply to be seen as examples<sup>1</sup>

generate display names<sup>2</sup>

[\[1\].](#page-5-2)

Release 4.0.

of [\[11\].](#page-5-3)

 1

2

<span id="page-6-0"></span>**2 Scope**

7 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

Please note when using A2L [\[10\]:](#page-5-1) the display name as used in this document is not identical to the

E.g. the paths are not correct: normally it is /AUTOSAR/AISpecification/Units [\(\[3\]\)](#page-5-4) etc. but in this

document for better readability the paths were shortened to /AUTOSAR/Units a.s.o..

DISPLAY\_IDENTIFIER for A2L but identical to the attribute Name itself.

including Automatic Generation

<span id="page-7-0"></span>**3 How to read this document**

an absolute requirement of the specification.

<span id="page-7-2"></span>course, for the feature the option provides.)

tion followed by four digits ([TR\_MCM\_xxxx]).

tion followed by four digits ([TR\_MCG\_xxxx]).

**3.2 Numbering of Rules**

absolute prohibition of the specification.

course.

ment.

<span id="page-7-1"></span>**3.1 Conventions used**

8 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

The ID starts with "TR\_MCG" for the Generation Rules for Measurement and Calibra-

All rules or recommendations are identified by an ID. See [\[6\]](#page-5-5) for name pattern of such identifiers and [\[12\]](#page-5-6) for the predefined names including the ones used in this docu-

The ID starts with "TR\_MCM" for the Modeling Rules for Measurement and Calibra-

In requirements, the following specific semantics are used (taken from Request for

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted as described in RFC 2119. Note that the requirement

MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the definition is

MUST NOT: This phrase, or the phrase "SHALL NOT", means that the definition is an

SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a different

SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with this label. MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of

level of the document in which they are used modifies the force of these words.

Comment RFC 2119 from the Internet Engineering Task Force IETF)

including Automatic Generation

The ID starts with "TR\_MCA" for the Assumptions made for being able to use specific generation rules ([TR\_MCA\_xxxx]). They are introduced for easier stating which assumptions are true for your project (line) and then to decide which rules (TR\_MCR)

The ID starts with "TR\_MCR" for the Requirements for Measurement and Calibration

Terms taken from the Meta model like e.g. *AutosarDataPrototype* are written in italic.

[RS\_MCR\_9{0}0..n<number>] [MCR<number>] For avoiding same numbers

[TR\_MCM\_7{0}0..n<number>] [MCM<number>] For avoiding same numbers

[TR\_MCA\_8{0}0..n<number>] [MCA<number>] For avoiding same numbers

[TR\_MCA\_80789] [MCA030b] Renumbered according

[TR\_MCG\_00788] [MCG005b] Renumbered according

[RS\_MCR\_90781] [MCR010a] Renumbered according

[RS\_MCR\_90782] [MCR010b] Renumbered according

[RS\_MCR\_90783] [MCR013a] Renumbered according

[RS\_MCR\_90784] [MCR013b] Renumbered according

changed [TR\_MCM\_70030] changed [TR\_MCG\_00035] changed [TR\_MCM\_70022] changed [TR\_MCG\_00770]

[TR\_MCG\_00787] [MCG710] Because same number as

The following table gives an overview of renumbered or deleted rules:

**New Old Comment**

are applicable.

followed by four digits ([RS\_MCR\_xxxx]).

9 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

-- [TR\_MCG\_00712] Implicitly contained in other

-- [TR\_MCG\_00715] Implicitly contained in other

-- [TR\_MCG\_00400] Implicitly contained in rule

including Automatic Generation

for requirements and rules

for modeling rules from generation rules etc. [\[6\]](#page-5-5)

for assumptions and rules

[TPS\_STDT\_00042] in [\[6\]](#page-5-5)

[TPS\_STDT\_00042] in [\[6\]](#page-5-5)

[TPS\_STDT\_00042] in [\[6\]](#page-5-5)

[TPS\_STDT\_00042] in [\[6\]](#page-5-5)

[TPS\_STDT\_00042] in [\[6\]](#page-5-5)

[TPS\_STDT\_00042] in [\[6\]](#page-5-5)

in [TR\_MCA\_80710]

[TR\_MCG\_00021]

rules

rules

etc. [\[6\]](#page-5-5)

etc. [\[6\]](#page-5-5)

For formulating the rules the used syntax follows the one in [\[6\].](#page-5-5) However, some addi-

The name of a concrete identifiable is presented as (identifiable).name, e.g. *PortPro-*

component components are the *SwComponentPrototype*s of a *Composi-*

data prototype An *AutosarDataPrototype* like *VariableDataPrototype* or *Pa-*

Descriptor <X>Descriptor: Short form for "*ShortName FlatIn-*

Element Element might be a prototype element like *SwComponentPro-*

name Used as short form for *ShortName* if not mentioned otherwise parameter Element of a *ParameterInterface* of type *ParameterDataProto-*

*totype*, *AutosarDataPrototype* etc. or an *ARElement*

Element of a port interface of type *AutosarDataPrototype, dataElement*s are *VariableDataPrototype*s of a *PortInterface*

*stanceDesriptor* in a *FlatMap* of target element x of element

*type*, *parameter*s are the *ParameterDataPrototype*s of a *Port-*

**ement} or {prototype}**" to denote that the names of the corre-

*tionSwComponentType* cp-path *SwComponentPrototype*-Path, see chapter [6.3](#page-21-0)

*rameterDataPrototype* etc.

MCD Measurement, Calibration and Diagnostic

pb-path *PortPrototypeBlueprint*-Path, see chapter [6.3](#page-21-0)

P/L-list List with abbreviations for physical and logical types.

tional placeholders were "invented" to be able to express the intended rules.

The additionally used placeholders are listed in the following:

componentDescriptor componentHierarchy

portBlueprintDescriptor

**3.3 Acronyms and Abbreviations**

AI Application interfaces

type X"

*Interface*

text

SW-C Software Component

SW Software

See chapter [17](#page-58-0)

operationInfo

portBlueprint

systemDescriptor

**Abbreviation Explanation**

data dataInfo element

port

<span id="page-9-0"></span>*totype*.name

swSignal

dataElement or

data element

10 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

virtual name space In this document we use the term "**virtual name space for {el-**

port port prototype or port prototype blueprint – depending on con-

including Automatic Generation

sponding elements are unique within the corresponding

ARPackage, recursively.

See chapter [6.6](#page-24-0)

11 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

<span id="page-11-0"></span>**4 Requirements** 

Here you find a listing of the requirements together with a short description.

change Formats like for example A2L. Therefore this shall be supported.⌋ ()

[RS\_MCR\_90002]⌈ There shall be a default derivable display name.⌋ ()

The current restrictions of MCD tools shall be considered.⌋ ()

subgroups according to their physical or logical meaning.⌋ ()

[RS\_MCR\_90003]⌈ Automatic generation of display names shall be possible.⌋ () [RS\_MCR\_90004]⌈ Automatic generation/derivation of model element names from

[RS\_MCR\_90005]⌈ It should be possible but the exception in practice to manually define a display name for a data prototype. See also requirements for automatic

[RS\_MCR\_90006]⌈ A display name should be kept as short as possible. It should not exceed 31 characters. In the best case a display name would not exceed 16

In case of multiple instances the name length can be extended to ensure unique-

[RS\_MCR\_90008]⌈ In case of multiple instantiation it shall be ensured that instances with the same semantic meaning have the same display names in projects with dif-

[RS\_MCR\_90009]⌈ In case the MCD tools do not provide an easy-to-use mechanism for identification of maps, curves etc. the corresponding information should be

[RS\_MCR\_90781]⌈ If elements belong together it should be possible to sort them

[RS\_MCR\_90782]⌈ For elements belonging together it should be possible to sort

[RS\_MCR\_90011]⌈ The naming convention shall consider a number of about 20000 calibration relevant names per project. Thus readability is an important requirement.

[RS\_MCR\_90783]⌈ Modeling Rules or Recommendations for Measurement and Calibration shall not violate the general "shall"-rules for naming as defined in the Meta

[RS\_MCR\_90784]⌈ Modeling Rules or Recommendations for Measurement and Cal-

ibration shall not violate the general "shall"-rules for naming as defined in

product or product line software architecture.⌋ ()

display names should be possible.⌋ ()

ferent numbers of instances.⌋ ()

part of the display name itself. ⌋ ()

AUTOSAR\_TR\_SWCModelingGuide.⌋ ()

alphabetically.⌋ ()

characters.

ness.

⌋ ()

Model.⌋ ()

generation and default display names.⌋ ()

[RS\_MCR\_90000]⌈ For display names a global name space within one ECU is sometimes required by Measurement and Calibration Tools or Calibration Data Ex-

[RS\_MCR\_90001]⌈ For one calibration team at OEM or Supplier site: The display name of a software signal shall be stable and identical in all systems to be calibrated by the team independent of the project, the project configuration or the underlying

12 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

[RS\_MCR\_90014]⌈ The display names should be useable also for legacy systems to

A2L e.g. does not explicitly forbid having the same display identifier for different data. However, to use this mechanism can lead to confusion and seems not to have any

[RS\_MCR\_90016]⌈ One and the same software signal should only have exactly one

[RS\_MCR\_90015]⌈ Different data should have different display names.

implement global variables.⌋ ()

display name in one calibration project.⌋ ()

advantages⌋ ().

13 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

<span id="page-13-0"></span>**5 Requirements Traceability**

RS\_MCR\_90001 - TR\_MCM\_70040

the fulfillments of these.

The following table references the requirements specified in chapter [4](#page-11-0) and links to

TR\_MCG\_00020, TR\_MCG\_00021, TR\_MCG\_00030, TR\_MCG\_00033, TR\_MCG\_00035, TR\_MCG\_00040, TR\_MCG\_00045, TR\_MCG\_00070, TR\_MCG\_00080, TR\_MCG\_00090, TR\_MCG\_00120, TR\_MCG\_00310, TR\_MCG\_00320, TR\_MCG\_00330, TR\_MCG\_00340, TR\_MCG\_00350, TR\_MCG\_00360, TR\_MCG\_00510, TR\_MCG\_00512, TR\_MCG\_00520, TR\_MCG\_00610, TR\_MCG\_00705, TR\_MCG\_00706, TR\_MCG\_00713, TR\_MCG\_00716, TR\_MCG\_00740, TR\_MCG\_00750, TR\_MCG\_00752, TR\_MCG\_00760, TR\_MCG\_00770, TR\_MCG\_00780, TR\_MCG\_00785, TR\_MCG\_00786, TR\_MCG\_00787, TR\_MCG\_00788, TR\_MCG\_00790,

TR\_MCG\_00020, TR\_MCG\_00021, TR\_MCG\_00030, TR\_MCG\_00033, TR\_MCG\_00035, TR\_MCG\_00040, TR\_MCG\_00045, TR\_MCG\_00070, TR\_MCG\_00080, TR\_MCG\_00090, TR\_MCG\_00120, TR\_MCG\_00310, TR\_MCG\_00320, TR\_MCG\_00330, TR\_MCG\_00340, TR\_MCG\_00350, TR\_MCG\_00360, TR\_MCG\_00510, TR\_MCG\_00512, TR\_MCG\_00520, TR\_MCG\_00610, TR\_MCG\_00705, TR\_MCG\_00706, TR\_MCG\_00713, TR\_MCG\_00716, TR\_MCG\_00740, TR\_MCG\_00750, TR\_MCG\_00752, TR\_MCG\_00760, TR\_MCG\_00770, TR\_MCG\_00780, TR\_MCG\_00785, TR\_MCG\_00786, TR\_MCG\_00787, TR\_MCG\_00788, TR\_MCG\_00790,

TR\_MCA\_80710, TR\_MCA\_80715, TR\_MCA\_80720, TR\_MCA\_80730, TR\_MCA\_80789, TR\_MCG\_00010, TR\_MCG\_00015, TR\_MCG\_00020, TR\_MCG\_00030, TR\_MCG\_00045, TR\_MCG\_00120, TR\_MCG\_00713, TR\_MCG\_00740, TR\_MCG\_00750, TR\_MCG\_00752, TR\_MCG\_00790, TR\_MCG\_00791, TR\_MCM\_70020, TR\_MCM\_70022, TR\_MCM\_70030, TR\_MCM\_70040,

TR\_MCG\_00330, TR\_MCG\_00340, TR\_MCG\_00350,

**Requirement Description Satisfied by**

RS\_MCR\_90000 - TR\_MCG\_00790, TR\_MCG\_00791, TR\_MCM\_70002

RS\_MCR\_90002 - TR\_MCG\_00005, TR\_MCG\_00010, TR\_MCG\_00015,

TR\_MCG\_00791

TR\_MCG\_00791

RS\_MCR\_90006 - TR\_MCA\_80020, TR\_MCA\_80030, TR\_MCA\_80530,

TR\_MCM\_70390 RS\_MCR\_90008 - TR\_MCA\_80720, TR\_MCA\_80730, TR\_MCG\_00004 RS\_MCR\_90009 - TR\_MCG\_00090, TR\_MCG\_00310, TR\_MCG\_00320,

RS\_MCR\_90004 - TR\_MCG\_00785, TR\_MCG\_00786

RS\_MCR\_90005 - TR\_MCG\_00004

RS\_MCR\_90003 - TR\_MCG\_00005, TR\_MCG\_00010, TR\_MCG\_00015,

14 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

TR\_MCG\_00510, TR\_MCG\_00520, TR\_MCG\_00790,

TR\_MCG\_00030, TR\_MCG\_00045, TR\_MCG\_00070, TR\_MCG\_00090, TR\_MCG\_00120, TR\_MCG\_00310, TR\_MCG\_00320, TR\_MCG\_00330, TR\_MCG\_00340, TR\_MCG\_00350, TR\_MCG\_00713, TR\_MCG\_00740, TR\_MCG\_00750, TR\_MCG\_00752, TR\_MCM\_70060

TR\_MCG\_00786, TR\_MCG\_00787, TR\_MCG\_00788,

TR\_MCG\_00791

RS\_MCR\_90011 - TR\_MCG\_00010, TR\_MCG\_00015, TR\_MCG\_00020,

RS\_MCR\_90014 - TR\_MCG\_00001, TR\_MCG\_00790, TR\_MCG\_00791 RS\_MCR\_90015 - TR\_MCA\_80034, TR\_MCG\_00005, TR\_MCG\_00785,

RS\_MCR\_90016 - TR\_MCG\_00785, TR\_MCG\_00786, TR\_MCG\_00787,

RS\_MCR\_90781 - TR\_MCM\_70070

RS\_MCR\_90783 - TR\_MCM\_70005

RS\_MCR\_90782 - TR\_MCM\_70050, TR\_MCM\_70065

RS\_MCR\_90784 - TR\_MCM\_70010, TR\_MCM\_70060

TR\_MCG\_00790, TR\_MCG\_00791

TR\_MCG\_00790, TR\_MCG\_00791

15 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

<span id="page-15-0"></span>**6 Methodological Background** 

<span id="page-15-1"></span>topics of the document.

or "readWrite".

Example:

…

…

…

overwrites

…

**6.1 SwCalibrationAccess**

in [\[5\],](#page-5-7) [SWS\_Rte\_07196] in [\[9\]\)](#page-5-8).

<VARIABLE-DATA-PROTOTYPE>

<SW-DATA-DEF-PROPS>…

 …</SW-DATA-DEF-PROPS> </VARIABLE-DATA-PROTOTYPE>

<SW-DATA-DEF-PROPS>

<TYPE-TREF

<SHORT-NAME>EngN</SHORT-NAME>

 <APPLICATION-PRIMITIVE-DATA-TYPE> <SHORT-NAME>N1</SHORT-NAME> <CATEGORY>VALUE</CATEGORY>

<SW-DATA-DEF-PROPS-VARIANTS>

</APPLICATION-PRIMITIVE-DATA-TYPE>

<SW-DATA-DEF-PROPS-CONDITIONAL> …

…</SW-DATA-DEF-PROPS-CONDITIONAL>

DEST="APPLICATION-DATA-TYPE">

The following chapters give background information on aspects of the AUTOSAR metal model and methodology. They can be skipped except for chapter [6.6](#page-24-0) and [6.7](#page-24-1) that introduce some new aspects that are important for understanding the following

Display Names have to be provided for all instances of *AutosarDataPrototype*s for which the attribute *SwCalibrationAccess* is set via its *SwDataDefProps* to "readOnly"

The information *SwCalibrationAccess* is mandatory for *ApplicationDataType*s but can be overwritten. For example the *SwCalibrationAccess* can be overwritten in *Autosar-DataPrototypes* or *FlatInstanceDescriptor.swDataDefProps* a.s.o. (see [constr\_1015]

In the current standardization of application interfaces [\(\[3\]\)](#page-5-4) the information *SwCali-*

 **<SW-CALIBRATION-ACCESS>NOT-ACCESSIBLE</SW-CALIBRATION-ACCESS>**

*brationAccess* of *ApplicationDataType*s is set to *ReadOnly*.

/OEM1/ApplicationDataTypes/N1</TYPE-TREF>

16 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

 **<SW-CALIBRATION-ACCESS>READ-ONLY</SW-CALIBRATION-ACCESS>**

</SW-DATA-DEF-PROPS-VARIANTS></SW-DATA-DEF-PROPS>

including Automatic Generation

<span id="page-16-0"></span>**6.2 FlatMap for Measurement and Calibration Data**

identical to the display names that are discussed in this document.

+flatMap 0..1

*ARElement AtpBlueprint AtpBlueprintable*

*Identifiable*

+ displayFormat :DisplayFormatString [0..1]

+ swImplPolicy :SwImplPolicyEnum [0..1] + swIntendedResolution :Numerical [0..1] + swInterpolationMethod :Identifier [0..1]

+ swValueBlockSize :Numerical [0..1]

+ mcFunction :Identifier [0..1] + swAlignment :AlignmentType [0..1]

+ swIsVirtual :Boolean [0..1]

«atpVariation»

<span id="page-16-1"></span>**Figure 1 FlatMap [\[4\]](#page-5-9)**

+swDataDefProps 0..1

FlatMap

«atpVariation,atpSplitable»

FlatInstanceDescriptor + role :Identifier [0..1]

+instance 1..\*

Whereas *SystemSignal*s serve for inter-ECU-communication, software signals are implicitly used within ECU-internal communication. There is no model element called software signal because they are represented by instance references (*InstanceRef*) to an *AutosarDataPrototype*. However, for calibration engineers there is the need to have unique names for software signals similar as there is the need to have unique names for inter-ECU-communication. These unique names for software signals are

> «atpVariation» Tags: Vh.latestBindingTime = PreCompileTime

> > «instanceRef» +upstreamReference

«instanceRef» +ecuExtractReference

0..1

0..1

«atpVariation» SwDataDefProps

+ additionalNativeTypeQualifier :NativeDeclarationString [0..1]

+ swCalibrationAccess :SwCalibrationAccessEnum [0..1]

17 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

The AUTOSAR methodology provides means to specify unique names e.g. to be used to generate A2L-files out of it [\[10\].](#page-5-1) This is done via so-called *FlatMap*s (see [Fig](#page-16-1)[ure 1\)](#page-16-1). The *FlatMap* consists of several *FlatInstanceDescriptor*s. In our context a *FlatInstanceDescriptor* represents exactly one *VariableDataPrototype* or a *Parame-*

including Automatic Generation

*AtpPrototype Identifiable*

*Identifiable*

RootSwCompositionPrototype

*AtpFeature*

*terDataPrototype* and attaches a unique name (*shortName*) to it. This *shortName* can later be used as the display name of the software signal. In [\[4\]](#page-5-9) the following mapping

In [\[9\],](#page-5-8) chapter 4.2.8, it is described how the RTE deals with Measurement and Cali-

[TR\_MCM\_70002]⌈ For display names a global name space within one ECU is mod-

An instance of a *FlatMap* containing the definition of display names for a set of software signals is an XML-artifact which can be represented by a single file. Depending on its scope, it is attached (via reference) to the top-level-composition of a system description or to the top-level-composition (*RootSwCompositionPrototype*) of an

The mapping table (*FlatMap*) can be maintained manually or the display names may be automatically generated. Of course, also a mix of both approaches is possible.

is recommended to A2L:

bration.

ECU-extract.

Example:

<AR-PACKAGE>

*FlatInstanceDescriptor.shortName* ->

eled as a *FlatMap*. ⌋ (RS\_MCR\_90000)

This mix is supported by <<*atpSplitable*>>.

<span id="page-17-0"></span>**Figure 2 Example AUTOSAR System EngN**

<SHORT-NAME>OEM1</SHORT-NAME> <AR-PACKAGES><AR-PACKAGE>

<SHORT-NAME>FlatMaps</SHORT-NAME><ELEMENTS>

 MEASUREMENT Name for *VariableDataPrototype*s CHARACTERISTIC Name for *ParameterDataPrototype*s

18 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

[Figure 2](#page-17-0) shows an example of an AUTOSAR system. In the following a *FlatMap* for

the software signal with the display name "Eng\_n" is described in arxml:

including Automatic Generation

<FLAT-MAP>

<INSTANCES>

<SHORT-NAME>OEMMap</SHORT-NAME>

 <SHORT-NAME>Eng\_n</SHORT-NAME> <UPSTREAM-REFERENCE-IREF>

/OEM1/Systems/System/TopLvl

<CONTEXT-ELEMENT-REF DEST="ROOT-SW-COMPOSITION-PROTOTYPE">

For array types an index has to be added if only a single element out of the array is intended to be referenced. Example (no figure) for the first array element (INDEX:

<CONTEXT-ELEMENT-REF DEST="ROOT-SW-COMPOSITION-PROTOTYPE">

<CONTEXT-ELEMENT-REF DEST="SW-COMPONENT-PROTOTYPE">

/OEM1/SwComponentTypes/Pt/EscVWhlInd

 <CONTEXT-ELEMENT-REF DEST="VARIABLE-DATA-PROTOTYPE"> /OEM1/PortInterfaces/WhlSpdCircuml1/WhlSpdCircuml

 <TARGET-REF DEST="APPLICATION-ARRAY-ELEMENT" INDEX="0"> /OEM1/ApplicationDataTypes/WhlSpdCircumlPerWhl1

/OEM1/SwComponentTypes/TopLvl/Pt

<CONTEXT-ELEMENT-REF DEST="PORT-PROTOTYPE">

<CONTEXT-ELEMENT-REF DEST="SW-COMPONENT-PROTOTYPE">

/OEM1/SwComponentTypes/TopLvl/Eng

 <CONTEXT-ELEMENT-REF DEST="PORT-PROTOTYPE"> /OEM1/SwComponentTypes/Eng/EngN

 <TARGET-REF DEST="VARIABLE-DATA-PROTOTYPE"> /OEM1/PortInterfaces/EngN1/EngN

<FLAT-INSTANCE-DESCRIPTOR>

</CONTEXT-ELEMENT-REF>

</CONTEXT-ELEMENT-REF>

</CONTEXT-ELEMENT-REF>

 </UPSTREAM-REFERENCE-IREF> </FLAT-INSTANCE-DESCRIPTOR>

</TARGET-REF>

</FLAT-MAP></ELEMENTS>

<FLAT-INSTANCE-DESCRIPTOR>

<UPSTREAM-REFERENCE-IREF>

</CONTEXT-ELEMENT-REF>

</CONTEXT-ELEMENT-REF>

</CONTEXT-ELEMENT-REF>

</CONTEXT-ELEMENT-REF>

 </UPSTREAM-REFERENCE-IREF> </FLAT-INSTANCE-DESCRIPTOR>

</TARGET-REF>

from the port prototype blueprint.

<SHORT-NAME>Esc\_vWhlInd\_0</SHORT-NAME>

/OEM1/Systems/System/TopLvl

</INSTANCES>

 </ELEMENTS> </AR-PACKAGE>…

"0") of an array:

19 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

When only standardizing *PortPrototypeBlueprint*s and not the software components themselves the display names can only be standardized by using the reference to the *PortPrototypeBlueprint*. In this case the display names are themselves blueprints and are used as basis for deriving display names of port prototypes that were derived

including Automatic Generation

For multiple instantiated components the display names cannot be completely standardized because in general neither the number of instances nor the instance names

Due to [constr\_2528] in [\[6\]](#page-5-5) an element referencing blueprints has to be a blueprint itself or a *BlueprintMap* a *FlatMap* defining display names for blueprints is also a

Assume the port prototype blueprint "EngN" refers to port interface "EngN1". "EngN1" might be a blueprint itself. For a blueprint the *NamePattern* has to be added. This is done for the complete *FlatMap* but also for its single *FlatInstanceDescriptor*s. In this example we know that there is no multiple instantiation for this blueprint. Therefore the *NamePattern* is equal to the *ShortName* of the descriptor

Additionally a *BlueprintCondition* is introduced to denote that e.g. not all standardized application interfaces are present in every system. Thus, it is allowed to derive a *FlatMap* that contains fewer elements than the blueprint *FlatMap* plus additional

blueprint (i.e. it must be element of an *ARPackage* of Category *Blueprint*).

are known in advance but only on ECU level.

<span id="page-19-0"></span>**Figure 3 Example AUTOSAR Blueprints EngN**

<SHORT-NAME>AUTOSAR</SHORT-NAME>

<CATEGORY>BLUEPRINT></CATEGORY>

<FLAT-INSTANCE-DESCRIPTOR>

<UPSTREAM-REFERENCE-IREF>

</CONTEXT-ELEMENT-REF>

</UPSTREAM-REFERENCE-IREF>

<SHORT-NAME>FlatMaps\_Blueprint</SHORT-NAME>

<SHORT-NAME NAME-PATTERN="{anyName}">ARMap</SHORT-NAME>

<LONG-NAME><L-4 L="EN">Actual Engine Speed</L-4></LONG-NAME>

 <CONTEXT-ELEMENT-REF DEST="PORT-PROTOTYPE-BLUEPRINT"> /AUTOSAR/PortPrototypeBlueprints\_Blueprint/EngN

<SHORT-NAME NAME-PATTERN="{blueprintName}">

 <TARGET-REF DEST="VARIABLE-DATA-PROTOTYPE"> /AUTOSAR/PortInterfaces\_Blueprint/EngN1/EngN

<AR-PACKAGES><AR-PACKAGE>

Example, see Figure 3:

(*{blueprintName}*).

ones.

<AR-PACKAGE>

 <ELEMENTS> <FLAT-MAP>

<INSTANCES>

 AR\_Eng\_n </SHORT-NAME>

</TARGET-REF>

20 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

<SHORT-LABEL NAME-PATTERN="{blueprintName}">VP1</SHORT-LABEL>

<P><L-1 L="EN">used only if port prototypes are derived from

<P><L-1 L="EN">The condition swSyscond has to be implemented

The *FlatMap* presented earlier might so have been derived from this blueprint *Flat-*

in the derived element (Upcoming)</L-1></P>

<SW-SYSCOND>undefined</SW-SYSCOND></VARIATION-POINT>

<VARIATION-POINT>

*Map*, formally described as:

<BLUEPRINT-MAPPING-SET>

</BLUEPRINT-REF>

</BLUEPRINT-REF>

 </BLUEPRINT-REF> <DERIVED-OBJECT-REF

 </ELEMENTS> </AR-PACKAGE>

 <BLUEPRINT-MAPS> <BLUEPRINT-MAPPING>

 </INSTANCES> </FLAT-MAP> </ELEMENTS> </AR-PACKAGE>…

<AR-PACKAGE>

<ELEMENTS>

<BLUEPRINT-CONDITION>

</BLUEPRINT-CONDITION>

</FLAT-INSTANCE-DESCRIPTOR>

this blueprint</L-1></P>

<SHORT-NAME>BlueprintMappingSets</SHORT-NAME>

<BLUEPRINT-REF DEST="FLATMAP">

/OEM1/Flatmaps/OEMMap

 </DERIVED-OBJECT-REF> </BLUEPRINT-MAPPING> <BLUEPRINT-MAPPING> <BLUEPRINT-REF

 </DERIVED-OBJECT-REF> </BLUEPRINT-MAPPING> <BLUEPRINT-MAPPING> <BLUEPRINT-REF

 </DERIVED-OBJECT-REF> </BLUEPRINT-MAPPING> </BLUEPRINT-MAPPING-SET>

<SHORT-NAME>OEM1BlueprintMapSet</SHORT-NAME>

/AUTOSAR/Flatmaps\_Blueprint/ARMap

<DERIVED-OBJECT-REF DEST="FLAT-MAP">

DEST="PORT-PROTOTYPE-BLUEPRINT">

/OEM1/SwComponentTypes/Eng/EngN

<DERIVED-OBJECT-REF DEST="P-PORT-PROTOTYPE">

DEST="SENDER-RECEIVER-INTERFACE">

 DEST="SENDER-RECEIVER-INTERFACE"> /OEM1/PortInterfaces/EngN1

/AUTOSAR/PortInterfaces\_Blueprint/EngN1

/AUTOSAR/PortPrototypeBlueprints\_Blueprint/EngN

21 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

*MultilanguageReferrable*

*ARElement AtpBlueprint AtpBlueprintable*

*Identifiable* + category :CategoryString [0..1]

FlatInstanceDescriptor + role :Identifier [0..1]

+instance 1..\*

«atpVariation,atpSplitable»

FlatMap

+ uuid :String [0..1]

<span id="page-21-0"></span>**6.3 AliasNameSet for Display Names**

*AliasNameAssignment.shortLabel* ->

*ARElement AtpBlueprint AtpBlueprintable*

AliasNameAssignment + shortLabel :String

+label 0..1

<span id="page-21-1"></span>**Figure 4 AliasNameAssignment [\[4\]](#page-5-9)**

+aliasName 1..\*

«atpVariation,atpSplitable»

AliasNameSet

but

name to a flat instance descriptor or an *Identifiable* [\[4\].](#page-5-9)

In [\[4\]](#page-5-9) the following mapping is recommended to A2L [\[10\]:](#page-5-1)

SYSTEM\_CONSTANT -> Name for *SwSystemconst*s

«atpVariation» Tags: Vh.latestBindingTime = PreCompileTime

An *AliasNameAssignment* (see Figure 4) can be used to associate an alternative

 MEASUREMENT -> DISPLAY\_IDENTIFIER for *VariableDataPrototype*s CHARACTERISTIC -> DISPLAY\_IDENTIFIER for *ParameterDataPrototype*s

22 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

MultilanguageLongName

+identifiable

+flatInstance

0..1

0..1

including Automatic Generation

AUTOSAR CP R19-11

«atpVariation» Tags: Vh.latestBindingTime = PreCompileTime

Example for system constants:

 <SHORT-LABEL>ENGNRCYL\_SC</SHORT-LABEL> <IDENTIFIABLE-REF DEST="SW-SYSTEMCONST">

used to specify unique display names for *SwSystemconst*s.

port is used as alias name for the r-ports the p-port is connected with.

generated automatically e.g. and now is intended to be "overwritten":

<SHORT-LABEL NAME-PATTERN="{blueprintName}">Esc\_vWhlIndFrntLe

<FLAT-INSTANCE-REF DEST="FLAT-INSTANCE-DESCRIPTOR">

meta model provides an explicit *DisplayName* Tag [\[5\].](#page-5-7)

/AUTOSAR/Flatmaps/ARMap/Esc\_vWhlInd\_0

*AliasNameAssignment.shortLabel* ->

/OEM1/SwSystemconsts/EngNrCyl

AUTOSAR nor in ASAM MCD-2MC [\[10\].](#page-5-1)

case for *PortPrototypeBlueprints*.

<ALIAS-NAME-ASSIGNMENT>

 </FLAT-INSTANCE-REF>… </ALIAS-NAME-ASSIGNMENT>

We have [\(\[4\]](#page-5-9) and [\[5\]\)](#page-5-7)

 UNIT -> Name for Units *Unit.DisplayName*

UNIT -> Display for Units

</SHORT-LABEL>

<ALIAS-NAME-ASSIGNMENT>

 </IDENTIFIABLE-REF> </ALIAS-NAME-ASSIGNMENT>

23 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

Note that the usage of the *AliasNameSet* is not defined within AUTOSAR. It is intended to be used by the A2L - generator which is not standardized by AUTOSAR.

Nevertheless [\[4\]](#page-5-9) gives some recommendations how to make the mapping.

Since *FlatMap*s do not allow referencing *SwSystemconsts* the alias mechanism is

Aliases or DISPLAY\_IDENTIFIER are not supported for *SwSystemconst*s, neither in

*AliasNameAssignment*s are also needed if r- and p-ports both have an entry in the FlatMap but shalll have the same name in the generated A2L-file. Within the FlatMap the names of the r- and p-ports have to be different because of the name space the *FlatMap* defines. In general the *ShortName* of the *FlatInstanceDescriptor* of the p-

Additionally this mechanism is used if no unique display names can be generated but only a part of a display name that is to be extended for uniqueness. This might be the

Example for blueprinted alias of an already existing flat instance descriptor that was

This document does not contain rules for display names of *Unit*s. Nevertheless here some hints w.r.t. units. The units are standardized in [\[2\]](#page-5-10) or [\[3\],](#page-5-4) resp. For *Unit*s the

including Automatic Generation

<span id="page-23-0"></span>**6.4 Unique Symbolic Names for SW Component Types et. al.**

introduced [\[5\].](#page-5-7)

<SYMBOL-PROPS>

<SYMBOL-PROPS>

Example:

<FLAT-MAP>

<INSTANCES>

In some cases the RTE requires unique names although elements are contained in different name spaces to avoid name clashes in c code. For these cases the concept of symbol properties (*SymbolProps*) as special case of *ImplementationProps* was

Symbol properties are only available for atomic software component types because

Symbol properties are also available for other elements like for example *Runna-*

**6.5 FlatMap for Unique Names of SW Component Prototypes**

Within the ECU extract of a system the *FlatMap* entries are needed to specify unique

The example specifies a unique name for the component prototype "Eng". Please note that the example from [Figure 2](#page-17-0) was extended by an additional component hier-

<CONTEXT-ELEMENT-REF DEST="ROOT-SW-COMPOSITION-PROTOTYPE">

<CONTEXT-ELEMENT-REF DEST="SW-COMPONENT-PROTOTYPE">

compositions are flattened and not visible in c code.

 <APPLICATION-SW-COMPONENT-TYPE> <SHORT-NAME>TMdl</SHORT-NAME>

<SYMBOL>AR\_TMdl</SYMBOL>

</APPLICATION-SW-COMPONENT-TYPE>

<span id="page-23-1"></span>*bleEntity* and *ImplementationDataType*.

names for component prototypes [\[4\].](#page-5-9)

archy "Pt" to make example more real.

<SHORT-NAME>ARMap</SHORT-NAME>

 <FLAT-INSTANCE-DESCRIPTOR> <SHORT-NAME>Eng</SHORT-NAME> <UPSTREAM-REFERENCE-IREF>

</CONTEXT-ELEMENT-REF>

</CONTEXT-ELEMENT-REF>

 </UPSTREAM-REFERENCE-IREF> </FLAT-INSTANCE-DESCRIPTOR>

</TARGET-REF>

</INSTANCES>

</FLAT-MAP>

/OEM1/Systems/System/TopLvl

/OEM1/SwComponentTypes/TopLvl/Pt

 <TARGET-REF DEST="SW-COMPONENT-PROTOTYPE"> /OEM1/SwComponentTypes/Pt/Eng

<SHORT-NAME>AR\_TMdl</SHORT-NAME>

24 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

In this document we use the term "virtual name space for {element}" to denote that the name of all elements of kind {element} are unique within a specific *ARPackage*. This means that for all *ARPackage*s being subpackages of this package as well as other elements of the meta model like *SwComponentType*s that define their own name spaces according to the meta model this property of being able to define its

It also should be taken into account that there are restrictions to the AUTOSAR meta model specified for the RTE [\[9\],](#page-5-8) i.e. the meta model allows defining more name spaces than the actual implementations of the RTE would support. E.g. [SWS\_Rte\_07190] requires unique names for *SwComponentType*s regardless of the *ARPackage* hierarchy. However, there is the possibility to add a symbolic name in a

AUTOSAR allows defining so called global elements [\[7\].](#page-5-11) Global elements can be referenced by using this reference base. It means that the *ShortName*s of these elements are unique within the current package (if the base is the current package) or assumed to be unique in the referenced *ARPackage*. However, their usage is restricted ([constr\_2538]) and shall not be misused for defining virtual name spaces.

Thus, AUTOSAR does not provide the possibility to explicitly specify virtual name

As we will later see however we will need abbreviations for paths to packages. This

/AUTOSAR/SwComponentTypes</IDENTIFIABLE-REF>

later stage of development via *SymbolProp*s (see chapter [6.4\)](#page-23-0).

can be realized via *AliasNameAssignment*s.

<ALIAS-NAME-ASSIGNMENT>

</ALIAS-NAME-ASSIGNMENT>

**6.7 References in Documentation**

context the two most important ones are:

Both are used within paragraphs (<P>).

<SHORT-NAME>NameSpaceAbbr</SHORT-NAME>

 <SHORT-LABEL>AR\_Types</SHORT-LABEL> <IDENTIFIABLE-REF DEST="AR-PACKAGE">

<ALIAS-NAME-SET>

<ALIAS-NAMES>

<span id="page-24-1"></span> </ALIAS-NAMES> </ALIAS-NAME-SET>

> Usage of *Xref* Usage of *Tt*

<span id="page-24-0"></span>**6.6 Virtual Name Spaces**

own name space is ignored.

spaces.

Example:

25 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

There are several possibilities for references within textual documentation. In this

including Automatic Generation

Example:

<L-1 L="EN">

 </XREF>. </L-1> </P>

Example:

<L-1 L="EN">

 </XREF>. </L-1> </P>

</REFERRABLE-REF>

This would e.g. be printed like this:

<P>

 This is a direct reference to a system constant <XREF SHOW-RESOURCE-SHORT-NAME="SHOW-SHORT-NAME">

"This is a direct reference to a system constant 'DIESEL'."

 <XREF SHOW-RESOURCE-SHORT-NAME="SHOW-SHORT-NAME"> <REFERRABLE-REF DEST="FLAT-INSTANCE-DESCRIPTOR">

Since instance references are not supported within paragraphs one possibility would

be to first define a *FlatInstanceDescriptor* and to reference this element.

/AUTOSAR/AISpecification/Flatmaps/PowertrainFlatmap/Eng\_n

names. A *DocumentContext* is very similar to a *FlatInstanceDescriptor*.

<REFERRABLE-REF DEST="SW-SYSTEMCONST">

/OEM1/SwSystemconsts/DIESEL

This is a reference to a sw signal

"This is a reference to a sw signal 'Eng\_n'."

</REFERRABLE-REF>

This would e.g. be printed like this:

<P>

26 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

If there is no flat map then also *DocumentContext* information can be used for unique

including Automatic Generation

Example:

<DOCUMENTATION-CONTEXT>

<FEATURE-IREF>

<SHORT-NAME>AR\_Eng\_n</SHORT-NAME>

/OEM1/Systems/System/TopLvl

</CONTEXT-ELEMENT-REF>

</CONTEXT-ELEMENT-REF>

</CONTEXT-ELEMENT-REF>

</CONTEXT-ELEMENT-REF>

</DOCUMENTATION-CONTEXT>

</REFERRABLE-REF>

This would e.g. be printed like this:

via a technical term.

This would e.g. be printed like this:

</FEATURE-IREF>

<L-1 L="EN">

 </XREF>. </L-1> </P>

<P>

Example:

 </L-1> </P>

<L-1 L="EN">

<P>

<CONTEXT-ELEMENT-REF DEST="ROOT-SW-COMPOSITION-PROTOTYPE">

 <CONTEXT-ELEMENT-REF DEST="SW-COMPONENT-PROTOTYPE"> /AUTOSAR\_AISpecification/SwComponentTypes/TopLvl/Pt

 <CONTEXT-ELEMENT-REF DEST="SW-COMPONENT-PROTOTYPE"> /AUTOSAR\_AISpecification/SwComponentTypes/Pt/Eng

/AUTOSAR\_AISpecification/SwComponentTypes/Eng/EngN

 <XREF SHOW-RESOURCE-SHORT-NAME="SHOW-SHORT-NAME"> <REFERRABLE-REF DEST="DOCUMENTATION-CONTEXT"> /OEM1/Documentations/Eng\_Docu/AR\_Eng\_n

<CONTEXT-ELEMENT-REF DEST="PORT-PROTOTYPE">

This is a reference to a sw signal

"This is a reference to a sw signal 'AR\_Eng\_n'."

 This is a reference to system constant <TT TYPE="SwSystemconsts">DIESEL</TT>

27 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

In the technical terms overview chapter there would be a heading "SwSystemconsts"

and one entry "DIESEL" with reference to the pages this technical term is used:

In some cases also the usage of technical terms, i.e. *Tt,* is interesting. This even can

be an alternative to XREF in general if some prerequisites are fulfilled.

"This is a reference to system constant *DIESEL* via a technical term."

including Automatic Generation

"Technical Terms - **SwSystemconsts**

Concrete example from Powertrain Explanation Document [\[11\]:](#page-5-3) Given the corresponding xml-specifications the table could have been automatically derived:

 <COLSPEC COLNUM="1" COLNAME="col1" COLWIDTH="1.00\*" /> <COLSPEC COLNUM="2" COLNAME="col2" COLWIDTH="1.00\*" /> <COLSPEC COLNUM="3" COLNAME="col3" COLWIDTH="1.00\*" />

DIESEL 23, 50, 90

" 

In arxml:

<TABLE>

 <THEAD> <ROW>

<P>

<P>

<P>

<DOCUMENTATION-CONTENT>

<ENTRY COLNAME="col1">

 </L-1></P></ENTRY> <ENTRY COLNAME="col2">

<ENTRY COLNAME="col3">

<L-1 L="EN">

<L-1 L="EN">

<L-1 L="EN">

<TGROUP COLS="3">

28 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

<TT TYPE="ARMetaModelElement">LongName</TT> of

extended in case of multiple data prototypes or arrays)

<TT TYPE="ARGlossary">DisplayName</TT> w/o Name Space.

<TT TYPE="ARMetaModelElement">ShortName</TT> of Port

With Name Space add AR\_ before name, e.g. AR\_Abs\_flgActv

/ additional information if needed</L-1></P></ENTRY>

<TT TYPE="ARGlossary">DisplayName</TT> (= name

including Automatic Generation

</L-1></P></ENTRY>

<ENTRY COLNAME="col1">

<ENTRY COLNAME="col2">

<ENTRY COLNAME="col3">

<ENTRY COLNAME="col1">

<ENTRY COLNAME="col2">

<ENTRY COLNAME="col3">

<ENTRY COLNAME="col1">

<XREF SHOW-RESOURCE-SHORT-NAME="SHOW-SHORT-NAME">

<XREF SHOW-RESOURCE-SHORT-NAME="SHOW-SHORT-NAME">

<XREF SHOW-RESOURCE-LONG-NAME="SHOW-LONG-NAME">

<XREF SHOW-RESOURCE-SHORT-NAME="SHOW-SHORT-NAME">

<XREF SHOW-RESOURCE-SHORT-NAME="SHOW-SHORT-NAME">

<XREF SHOW-RESOURCE-LONG-NAME="SHOW-LONG-NAME">

<XREF SHOW-RESOURCE-SHORT-NAME="SHOW-SHORT-NAME">

</REFERRABLE-REF></XREF></L-1></P></ENTRY>

/AUTOSAR/AISpecification/Flatmaps/PowertrainFlatmap/Pt\_nEngSp </REFERRABLE-REF></XREF></L-1></P></ENTRY></ROW>

 /AUTOSAR/AISpecification/PortPrototypeBlueprints/PtNEngSp </REFERRABLE-REF></XREF></L-1></P></ENTRY>

 /AUTOSAR/AISpecification/Flatmaps/PowertrainFlatmap/Pt\_nEngSp </REFERRABLE-REF></XREF></L-1></P></ENTRY>

 /AUTOSAR/AISpecification/Flatmaps/PowertrainFlatmap/Pt\_nClu </REFERRABLE-REF></XREF></L-1></P></ENTRY></ROW>

/AUTOSAR/AISpecification/PortPrototypeBlueprints/PtNClu </REFERRABLE-REF></XREF></L-1></P></ENTRY>

 /AUTOSAR/AISpecification/Flatmaps/PowertrainFlatmap/Pt\_nClu </REFERRABLE-REF></XREF></L-1></P></ENTRY>

<REFERRABLE-REF DEST="FLAT-INSTANCE-DESCRIPTOR">

<REFERRABLE-REF DEST="PORT-PROTOTYPE-BLUERPRINT">

<REFERRABLE-REF DEST="FLAT-INSTANCE-DESCRIPTOR">

<REFERRABLE-REF DEST="FLAT-INSTANCE-DESCRIPTOR">

<REFERRABLE-REF DEST="PORT-PROTOTYPE-BLUERPRINT">

<REFERRABLE-REF DEST="FLAT-INSTANCE-DESCRIPTOR">

<L-1 L="EN">

<L-1 L="EN">

<L-1 L="EN">

<L-1 L="EN">

<L-1 L="EN">

<L-1 L="EN">

<L-1 L="EN">

</ROW></THEAD>

 <TBODY> <ROW>

<P>

<P>

<P>

<ROW>

<P>

<P>

<P>

<ROW>

<P>

29 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

/AUTOSAR/AISpecification/Flatmaps/PowertrainFlatmap/Pt\_ratTqDistbnReqFrntLe

<REFERRABLE-REF DEST="FLAT-INSTANCE-DESCRIPTOR">

including Automatic Generation

<ENTRY COLNAME="col2">

<ENTRY COLNAME="col3">

<ENTRY COLNAME="col1">

<ENTRY COLNAME="col2">

<ENTRY COLNAME="col3">

<XREF SHOW-RESOURCE-SHORT-NAME="SHOW-SHORT-NAME">

</REFERRABLE-REF></XREF></L-1></P></ENTRY>

<XREF SHOW-RESOURCE-LONG-NAME="SHOW-LONG-NAME">

</REFERRABLE-REF></XREF></L-1></P></ENTRY></ROW>

<XREF SHOW-RESOURCE-SHORT-NAME="SHOW-SHORT-NAME">

<XREF SHOW-RESOURCE-SHORT-NAME="SHOW-SHORT-NAME">

/AUTOSAR/AISpecification/PortPrototypeBlueprints/PtRatTqDistbnReqFrnt

</REFERRABLE-REF></XREF></L-1></P></ENTRY>

</REFERRABLE-REF></XREF></L-1></P></ENTRY>

<XREF SHOW-RESOURCE-LONG-NAME="SHOW-LONG-NAME">

</REFERRABLE-REF></XREF></L-1></P></ENTRY></ROW>

/AUTOSAR/AISpecification/PortPrototypeBlueprints/PtRatTqDistbnReqFrnt

<REFERRABLE-REF DEST="PORT-PROTOTYPE-BLUERPRINT">

<REFERRABLE-REF DEST="FLAT-INSTANCE-DESCRIPTOR">

/AUTOSAR/AISpecification/Flatmaps/PowertrainFlatmap/Pt\_ratTqDistbnReqFrntLe

 <REFERRABLE-REF DEST="FLAT-INSTANCE-DESCRIPTOR"> /AUTOSAR/AISpecification/Flatmaps/PowertrainFlatmap/Pt\_ratTqDistbnReqFrntRi

 <REFERRABLE-REF DEST="FLAT-INSTANCE-DESCRIPTOR"> /AUTOSAR/AISpecification/Flatmaps/PowertrainFlatmap/Pt\_ratTqDistbnReqFrntRi

<REFERRABLE-REF DEST="PORT-PROTOTYPE-BLUERPRINT">

<L-1 L="EN">

<L-1 L="EN">

<L-1 L="EN">

<L-1 L="EN">

<L-1 L="EN">

<span id="page-29-0"></span></DOCUMENTATION-CONTENT>

types are of relevance.

e.g.

**6.8 Instance cp- and pb-paths**

<P>

<P>

<ROW>

<P>

<P>

<P>

 </TBODY> </TGROUP> </TABLE>

30 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

{instance path to sw component prototype}/{port prototype}/{data prototype})1..n

In this chapter new terms are introduced that allow a shortened description of the flat instance descriptors. In the context of calibration and measurement the data proto-

Definition. The instance cp-path (*SwComponentPrototype*-Path) is the instance path to the software component prototype + one of its ports prototypes + one of the data

prototypes (recursively) of the port interface of the port prototype:

including Automatic Generation

parent SwComponentPrototype resp.}/)0..n

Parent sw component prototype means the *SwComponentPrototype* referring to the

"Pt" is the parent sw component prototype of "Eng" (see example later in document).

Definition. The instance pb-path (*PortPrototypeBlueprint*-Path) is the instance path to the port prototype blueprint + one of the data prototypes of the port interface of the

*SwComponentType* the *SwComponentPrototype* is part of. E.g. in the cp-path

{instance path to port prototype blueprint)/({data prototype})1..n

/AUTOSAR/PortPrototypeBlueprints\_Blueprint/EngN/EngN

(/{AutosarDataPrototype of referenced PortInterface or

/({ARPackage of PortPrototypeBlueprint}/)1..n

/OEM1/Systems/System/TopLvl/Pt/Eng/EngN/EngN

 - part of referenced SwComponentType of RootSwCompositionPrototype or

{PortPrototype of referenced SwComponentType}

(/{AutosarDataPrototype of referenced PortInterface or

i.e. in Backus Naur Form:

{System.name}/

port prototype blueprint:

i.e. in Backus Naur Form:

{PortPrototypeBlueprint}

within parent data prototype})1..n

e.g.

/({ARPackage of System}/)1..n

({SwComponentPrototype

{RootSwCompositionPrototype.name}/

within parent data prototype})1..n

/OEM1/Systems/System/TopLvl/Pt/Eng/EngN/EngN

31 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

<span id="page-31-0"></span>**7 Overall Modeling and Generation Rules**

to the Meta Model.⌋ (RS\_MCR\_90783)

ever, may be violated.⌋ (RS\_MCR\_90784)

gramming language. ⌋ (RS\_MCR\_90014)

element : {nameSpace}\_{data}

data : {ARElement.name}(\_{typeId})

element : {ARElement.symbol}(\_{typeId})

Now the display name schema for prototypes is presented:

[\[7\].](#page-5-11)

*ARElement*s.

RS\_MCR\_90016)

*Unit*s and *System*s.

have the following name parts:

parameters.

with

[TR\_MCM\_70005]⌈ The model and the generated model elements shall be compliant

The meta model parts relevant for this document are documented in [\[4\],](#page-5-9) [\[5\],](#page-5-7) [\[6\]](#page-5-5) and

[TR\_MCM\_70010]⌈ The model shall be compliant to the Shall-Rules defined in AUTOSAR\_TR\_SWCModelingGuide [\[1\].](#page-5-2) Recommendations and optional rules, how-

[TR\_MCG\_00001]⌈ The generated display names shall be conformant to the C pro-

[TR\_MCG\_00004]⌈ If a manually defined display name is available then it shall not

There are two separate display name schemas, one for prototypes and one for

⌋ (RS\_MCR\_90002, RS\_MCR\_90003, RS\_MCR\_90004, RS\_MCR\_90015,

The {nameSpace} corresponds to the package hierarchy since *ARPackage*s define name spaces. The {typeId} corresponds to additional information, e.g. for calibration

Elements discussed in the following are *PortPrototypeBlueprint*s, *SwSystemconst*s,

[TR\_MCG\_00790]⌈ For *ARElement*s that have a symbolic name (*SymbolProp*s) we

⌋ (RS\_MCR\_90000, RS\_MCR\_90002, RS\_MCR\_90003, RS\_MCR\_90006,

RS\_MCR\_90009, RS\_MCR\_90014, RS\_MCR\_90015, RS\_MCR\_90016)

[TR\_MCG\_00786]⌈ For prototypes we have the following name parts:

For explanation of "shall" and "recommendation/should" please see chapter [3.1.](#page-7-1)

be overwritten by a generated one.⌋ (RS\_MCR\_90005, RS\_MCR\_90008)

[TR\_MCG\_00785]⌈ For *ARElement*s we have the following name parts:

nameSpace : {ARPackage.name}(\_{ARPackage.name})0..n

32 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

prototype : {nameSpace}\_{componentHierarchy}\_{data}

componentHierarchy : ({SwComponentPrototype.name}\_)0..n

componentHierarchy : {RootSwCompositionPrototype.name}

⌋ (RS\_MCR\_90002, RS\_MCR\_90003, RS\_MCR\_90004, RS\_MCR\_90015,

The {nameSpace} corresponds to path to the relevant system. The {componentHierarchy} considers the *SwComponentPrototype*s hierarchy including multiple instantiation. The *RootSwCompositionPrototype* can typically be ignored in the {componentHierarchy} because there is exactly one within a system. Only if the port directly

The {data} refers to the port and one of the data prototypes of its port interface plus

[TR\_MCG\_00791]⌈ For prototypes that have a symbolic name (*SymbolProp*s) we

⌋ (RS\_MCR\_90000, RS\_MCR\_90002, RS\_MCR\_90003, RS\_MCR\_90006,

Prototypes discussed in the following are *SwComponentPrototype*s and *Autosar-DataPrototype*s of a *PortInterface* of a complex data type like e.g. an array. Note: *PortPrototypeBlueprint*s are elements, no prototypes. *PortPrototype* names themselves are only relevant as part of display names but not for themselves in the con-

In the following we will have a closer look at every name part and will discuss how to

A display name of a sw signal should not exceed 31 characters. Therefore we recommend fulfilling the following rules. We are aware that this will not always be possi-

[TR\_MCM\_70022]⌈ The {nameSpace} of a sw signal should not exceed 3 characters.

[TR\_MCM\_70020]⌈ It is recommended to further restrict the length of model element names relevant for generating the display names. *AutosarDataPrototype* names and

*PortPrototype* names should not exceed 23 characters.

<span id="page-32-0"></span>shorten it or discuss in which cases the name part can be omitted completely.

RS\_MCR\_90009, RS\_MCR\_90014, RS\_MCR\_90015, RS\_MCR\_90016)

nameSpace : ({ARPackage.name}\_)1..n{System.name}

The {data} differs depending on the kind of the prototype.

belongs to the root component then its name is relevant.

an optional suffix. The details on {data} see next chapters.

with

or

RS\_MCR\_90016)

have the following name parts:

text of measurement and calibration.

**7.1 Name Part Length**

⌋ (RS\_MCR\_90006)

⌋ (RS\_MCR\_90006)

ble.

prototype : {Prototype.symbol}

33 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

[TR\_MCM\_70390]⌈ The suffixes added to distinguish different type identifiers ({typeId}) of *AutosarDataPrototype*s should not exceed 3 characters.

⌋ (RS\_MCR\_90006)

34 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

In this chapter we deal with the {dataInfo} name part that will be needed for {data}.

Assume we have the port prototype LockgCenSts referencing *PortInterface* LockgCenSts with data element LockgCenSts with the following *ApplicationRe-*

Since *ArrayElement*s do not have names only the index number can be used for automatic generation. So in general it is better to define display names manually in this

Arrays are handled in chapter [6.2;](#page-16-0) they will need the {index} name part. Note that the

<span id="page-34-0"></span>**8 Data Prototypes**

{dataInfo} refers to one *AutosarDataPrototype*.

dataInfo : {AutosarDataPrototype.name}

(\_{parentData})0..n\_{AutosarDataPrototype.name}

depending which of the two sw signals you are interested in.

Display name of the single elements of the 4-element array

 Esc\_vWhlInd\_0, Esc\_vWhlInd\_1, Esc\_vWhlInd\_2 and Esc\_vWhlInd\_3 or – manually extending the generated display name of the array itself –

parentData : ({AutosarDataPrototype.name}|{index})

In case of primitive types we have:

In case of complex types we have:

{AutosarDataPrototype.name}

{index} is needed in case of *ArrayElement*s.

⌋ (RS\_MCR\_90002, RS\_MCR\_90003)

dataInfo : LockgCenSts\_LockgSt

dataInfo : LockgCenSts\_TrigSrc

{parentData} above may be an *ArrayElement*.

could be generated by using [TR\_MCG\_00021]

 Esc\_vWhlIndFrntLe, Esc\_vWhlIndFrntRi, Esc\_vWhlIndReLe and Esc\_vWhlIndReRi

[TR\_MCG\_00021]⌈

dataInfo :

Example for Records:

Then we would have

Example for Arrays:

for front left wheel etc.

EscVWhlInd

 ShortName: LockgCenSts1 recordElement 1: LockgSt recordElement 2: TrigSrc

*cordDataType*:

with

or

case.

35 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

<span id="page-35-0"></span>**9 Data Prototypes in DataInterfaces**

data : {port}\_{dataInfo}\_{typeId}

port : (PortPrototype.name)

an *nvData* within the data interface of the port.

data : LockgCenSts\_LockgCenSts\_LockgSt

data : LockgCenSts\_LockgCenSts\_TrigSrc

sumptions this name can be shortened.

name of the element. We have

data : {dataInfo}(\_{typeId})0..1

depending which of the two sw signals you are interested in.

These rules and assumptions are documented in the following.

[TR\_MCG\_00020] and [TR\_MCG\_00030] can be applied.

data : {port}\_{dataInfo}(\_{typeId})0..1 {port} may refer to *PortPrototype* or *PortPrototypeBlueprint*, i.e.

port : {PortPrototypeBlueprint.name}

{typeId} depends on the type of the final data prototype. ⌋ (RS\_MCR\_90002, RS\_MCR\_90003, RS\_MCR\_90015)

schema is (see [TR\_MCG\_00786]):

following name parts:

or

or

Example:

*cordDataType*:

Then we would have

 ShortName: LockgCenSts1 recordElement 1: LockgSt recordElement 2: TrigSrc

In this chapter we deal with the {data} name part of data interfaces. The general

[TR\_MCG\_00005]⌈ For {data} of data prototypes within data interfaces we have the

{dataInfo} refers to one data prototype in the role of a *dataElement*, a *parameter* or

Assume we have the port prototype LockgCenSts referencing *PortInterface* LockgCenSts with data element LockgCenSts with the following *ApplicationRe-*

The {data} name part is often quite long, contains a lot of redundancy and does not always fulfill all the requirements. Depending on specific additional rules and as-

Only one of the following four rules [TR\_MCG\_00010], [TR\_MCG\_00015],

[TR\_MCG\_00010]⌈ If the data element name is identical to the port name then the port prototype or port prototype blueprint name can be ignored within the display

36 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

⌋ (RS\_MCR\_90002, RS\_MCR\_90003, RS\_MCR\_90006, RS\_MCR\_90011)

including Automatic Generation

[TR\_MCG\_00015] ⌈ If the data element name is identical to "Val" (for "Value") then

[TR\_MCG\_00020] ⌈ If the *PortInterface* contains exactly one data element then the

2) the *PortPrototype* or *PortPrototypeBlueprint* name is a substring of the data ele-

Take the following examples for {port}\_{data} from [Figure 2](#page-17-0) in chapter [6.2](#page-16-0) (with primi-

the data prototype name can be ignored within the display name.

({parentData}\_)0..n{AutosarDataPrototype.name}

data element name can be ignored within the display name.

({parentData}\_)0..n{AutosarDataPrototype.name}

1) the *PortInterface* contains more than *one data element* and

then the port name can be ignored in the display name. We have

data : {port}\_{dataInfo}(\_{typeId})0..1

⌋ (RS\_MCR\_90002, RS\_MCR\_90003, RS\_MCR\_90006, RS\_MCR\_90011)

⌋ (RS\_MCR\_90002, RS\_MCR\_90003, RS\_MCR\_90006, RS\_MCR\_90011)

⌋ (RS\_MCR\_90002, RS\_MCR\_90003, RS\_MCR\_90006, RS\_MCR\_90011)

data : {port}\_{dataInfo}(\_{typeId})0..1

In case of primitive types we have: data : {port}(\_{typeId})0..1 In case of complex types we have:

In case of primitive types we have: data : {port}(\_{typeId})0..1 In case of complex types we have:

data : {dataInfo}(\_{typeId})0..1

with

with

dataInfo :

dataInfo :

[TR\_MCG\_00030]⌈ If

ment name

Example 1:

tive data type):

 EngN\_EngN EngNMax\_EngN

EngN\_Val

and the following example:

EngNMax and EngNMin:

[TR\_MCG\_00030] then would lead to

EngN\_EngNMax

37 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

Rules [TR\_MCG\_00010], [TR\_MCG\_00015], [TR\_MCG\_00020] and

And finally the following example assuming the port interface has two data prototypes

including Automatic Generation

 EngN or EngN EngNMax EngN EngNMax

([TR\_MCG\_00010]):

recommended.

EngN

fore it:

small letters:

TrsmCluStTar

TrsmClu\_StTar

TrsmClu\_stTar

list.⌋ (RS\_MCR\_90782)

and may even be much longer.

data : LockgCenSts\_LockgSt

data : LockgCenSts\_TrigSrc

depending which of the two sw signals you are interested in.

Our examples from the previous chapter were very short, e.g.:

**9.1 Increase Readability of Display Names**

However, the generated name could also look like this:

<span id="page-37-0"></span>Similar rules can be added for data prototypes within complex data types.

Example 2:

or

38 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

In chapter [17](#page-58-0) a proposal for such a P/L-List for the powertrain domain is presented.

[TR\_MCM\_70050]⌈ There shall be a small and manageable list of physical and logical types for generating display names. This list is called the P/L-

See above, our record example LockgCenSts would then lead to

To further increase the readability of display names the following modeling rules are

In this case it would improve readability to point out the mean/source as well as the physical or logical meaning of the *AutosarDataPrototype* and add an underscore be-

To even improve readability more the physical or logical types should be written in

To be able to do so additional generating and modeling rules are necessary:

including Automatic Generation

[TR\_MCM\_70060]⌈ The P/L-List is a subset of the keyword abbreviations from

However, not all physical types or actions of AUTOSAR\_MOD\_AISpecification [\[3\]](#page-5-4) are elements of the P/L-list; it would be too large. Also other keywords not belonging to the semantic field "Physical Type/Action" might be part of the P/L-list. For example no logical types are contained in the field "Physical type/Action" in the modeling guideline but these are very useful for distinguishing control flow and functional software

[TR\_MCM\_70065]⌈ Assuming the P/L-list is not empty every *AutosarDataPrototype*

The P/L-list can be empty. Then there is no effect on display name generation and

[TR\_MCG\_00070]⌈ For generating the display name only the first occurrence of a keyword out of the P/L-list within the port or data element name is relevant: an underscore is added before and the keyword is written in small letters. If there are both, port prototype name and data prototype name then the underscore between them is

Assume we have {port}\_{*AutosarDataPrototype*.name} : EngN\_Max. Then rule

[TR\_MCG\_00080]⌈ If a name starts with a keyword out of the P/L-list then no "\_" is added before the keyword from the P/L-list.⌋ (RS\_MCR\_90002, RS\_MCR\_90003)

Reason: Within the *FlatMap Identifiable*s are used for the display name. For *Identifia-*

[TR\_MCM\_70070] ⌈ A *PortPrototype* or *PortPrototypeBlueprint* name should not start with a keyword out of the P/L-list. I.e. it is recommended to first add a keyword of *Classification* "Mean-Environment-Device" or other semantic information to it.

The rules above lead to the following schema in syntax of name pattern language of

name should contain at least one keyword from the P/L-list.⌋ (RS\_MCR\_90782)

deleted.⌋ (RS\_MCR\_90002, RS\_MCR\_90003, RS\_MCR\_90011)

*ble*s it is not allowed to start the name with "\_" or to contain "\_\_" [\[7\].](#page-5-11)

display Name : ({part1)\_}0..1 ({physLog})0..1 {part2}(\_{typeId})0..1

physLog : {keyword from P/L-List, written in small letters}

part1 : ( ({keyword}) 1..n ({index}) 0..n)1..n

typeId : { 'MP' | 'SC' | 'C' | 'T' | 'M' | 'CA' | 'Ax' }

part2 : ({keyword} | {index} | '\_')0..n

AUTOSAR\_MOD\_AISpecification [\[3\].](#page-5-4)⌋ (RS\_MCR\_90011, RS\_MCR\_90784)

signals.

modeling.

Example:

[TR\_MCG\_00070] leads to

Eng\_nMax.

⌋ (RS\_MCR\_90781)

[\[6\]:](#page-5-5)

with

39 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

<span id="page-39-0"></span>The kinds of suffix allowed are described in the following.

*type*s that are measurement points. We have

data : {port}\_{dataInfo }\_MP

With rule [TR\_MCG\_00090] we then have

a *ParameterDataPrototype* itself.

data : {port}\_{dataInfo}\_C

data : {port}\_{dataInfo}\_T

*Policy of SwDataDefProps.*

fined:

Example:

TrsmClu\_stTar

<span id="page-39-1"></span>TrsmClu\_stTar\_MP

**9.2 VariableDataPrototypes in SenderReceiverInterfaces**

⌋ (RS\_MCR\_90002, RS\_MCR\_90003, RS\_MCR\_90009, RS\_MCR\_90011)

**9.3 ParameterDataPrototypes in ParameterInterface**

To distinguish between variables that are needed for inter-runnable exchange and variables that are only defined for measurement purposes, the following rule is de-

[TR\_MCG\_00090] ⌈ Add a suffix "\_MP" for the display name of *VariableDataProto-*

Whether a data prototype is a measurement point or not is specified within *SwImpl-*

Assume the following software signal to be defined only for measurement purposes:

The type of a parameter is characterized by the category of its data type, e.g. MAP, CURVE [5]. An *AutosarDataPrototype* is in the role of a parameter if it is an *ApplicationCompositeElementDataPrototype* being part of a *ParameterDataPrototype* or it is

It increases readability if it can be seen at one glance whether it is a variable or a parameter. Thus the following rules are added to distinguish parameters from variables:

[TR\_MCG\_00310] ⌈ Add a suffix "\_C" for "constant" for the display name of a *AutosarDataPrototype* in the role of a parameter being a single data point (*Category* of

[TR\_MCG\_00320] ⌈ Add a suffix "\_T" for "table" or "curve" for the display name of a *AutosarDataPrototype* in the role of a parameter being a set of data points with one axis (dependency) (*Category* of *ApplicationDataType* equal to *CURVE*). We have

*ApplicationDataType* equal to VALUE, STRING or BOOLEAN). We have

⌋ (RS\_MCR\_90002, RS\_MCR\_90003, RS\_MCR\_90009, RS\_MCR\_90011)

⌋ (RS\_MCR\_90002, RS\_MCR\_90003, RS\_MCR\_90009, RS\_MCR\_90011)

encies) (*Category* of *ApplicationDataType* equal to *MAP*). We have

40 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

[TR\_MCG\_00330]⌈ Add a suffix "\_M" for "map", i.e. a *AutosarDataPrototype* in the role of a parameter with a two dimensional set of data points with two axes (depend-

including Automatic Generation

data : {port}\_{dataInfo}\_M

data : {port}\_{dataInfo}\_CA

data : {port}\_{dataInfo}\_Ax

of the P/L-list and applying rule [TR\_MCG\_00310]):

VAL\_BLK. We have

added.

Example:

and *RES\_AXIS*). We have

CtryNrCod

Ctry\_nrCod\_C

⌋ (RS\_MCR\_90002, RS\_MCR\_90003, RS\_MCR\_90009, RS\_MCR\_90011)

⌋ (RS\_MCR\_90002, RS\_MCR\_90003, RS\_MCR\_90009, RS\_MCR\_90011)

⌋ (RS\_MCR\_90002, RS\_MCR\_90003, RS\_MCR\_90009, RS\_MCR\_90011)

[TR\_MCG\_00340] ⌈ Add a suffix "\_CA" for "array of calibration parameters" for the display name of a *AutosarDataPrototype* in the role of a parameter of type *ApplicationArrayDataType* with type of *ApplicationArrayElements* of Category CURVE or

[TR\_MCG\_00350]⌈ Add a suffix "\_Ax" for "axis" for the display name of a *Autosar-DataPrototype* in the role of a parameter with axis elements (Category *COM\_AXIS*

For the other categories of *ParameterDataPrototype*s additional suffixes should be

would lead to (assuming CtryNrCod is a parameter of Category VALUE, "Nr" is part

41 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

<span id="page-41-0"></span>**10 Data Prototypes in ClientServerInterfaces**

data : {port}\_{operationInfo}\_{typeId}

{port} may refer to *PortPrototype* or *PortPrototypeBlueprint*, i.e.

port : {PortPrototypeBlueprint.name}

{typeId} depends on the type of the final data prototype.

<span id="page-41-1"></span>**10.1 Data Prototypes within InternalBehavior** 

port : (PortPrototype.name)

eral schema is:

or

have the following name parts:

For {operationInfo} we have

*InternalBehavior*.

For *InterhalBehavior* we have: *constantMemory staticMemory*

For *SwcInternalBehavior* we have: *arTypedPerInstanceMemory explicitInterRunnableVariable implicitInterRunnableVariable*

 *perInstanceParameter sharedParameter*

*For BswInternalBehavior we have: perInstanceParameter*

The general schema is:

operation (*ArgumentDataPrototype*)..

⌋ (RS\_MCR\_90002, RS\_MCR\_90003)

In this chapter we deal with the {data} name part of client server interfaces. The gen-

[TR\_MCG\_00360]⌈ For {data} of data prototypes within client server interfaces we

operationInfo: {ClientServerOperation.name}\_{dataInfo}

with {dataInfo} being the data prototype information of one of the arguments of the

In this chapter we deal with the {data} name part of *AutosarDataPrototype*s within

data : {port}\_{operationInfo}(\_{typeId})0..1

42 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

data : {swcInternalBehavior}\_{dataInfo}\_{typeId}

It is assumed that the internal behavior is not reused within different *SwComponentType*s or *BswModuleDescription*s, i.e. it is assumed that there is at most one

including Automatic Generation

*SwComponentType* per *SwcInternalBehavior* and one *BswModuleDescription* per

has to be considered. Only atomic components do have an internal behavior.

data : {swcInternalBehavior}\_{dataInfo}(\_{typeId})0..1

swcInternalBehavior : {{SwcInternalBehavior.name} | Int}

*SwcInternalBehavior* defines the name space for internal data prototypes similar to the port prototype for the requested or provided data prototypes. Therefore it also

[TR\_MCG\_00033]⌈ For {data} of data prototypes within *InternalBehavior* we have the

"Int" is the abbreviation for "Internal". No *PortPrototype* of the component shall have a name identical to "Int". Otherwise the name of the *SwcInternalBehavior* shall be used

{dataInfo} refers to one *AutosarDataPrototype* in the role of an *arTypedPerInstance-Memory*, an *explicitInterRunnableVariable*, an *implicitInterRunnableVariable*, a *perIn-*

[TR\_MCA\_80034]⌈ No *PortPrototype* of a component shall have a name identical to

*stanceParameter,* a *sharedParameter,* a *constantMemory* or a *staticMemory.*

{typeId} depends on the type of the final data prototype.

"Int". "Int" is reserved as abbreviation of the internal behavior.

⌋ (RS\_MCR\_90002, RS\_MCR\_90003)

*BswBehavior.*

with

following name parts:

to make name unique.

⌋ (RS\_MCR\_90015)

43 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

In this chapter we deal with the name space identifier {nameSpace}. The general schema for the name space for *ARElement*s ({element}) is (see [TR\_MCG\_00785])

The general schema of the name space for prototypes ({prototype}) is (see

Details on the name space concept of AUTOSAR can be found in [\[7\].](#page-5-11) Virtual name

Some prototype elements like *SwComponentPrototype*s are element of a different name space, for *SwComponentPrototype*s it is the *SwComponentType*. For those the {componentHierarchy} is more important than the *ARPackage* the component type is part of. But for *ARElement*s like *PortPrototypeBlueprint*s, *Unit*s, *System* etc. the

[TR\_MCM\_70030]⌈ An arbitrary abbreviation for the {nameSpace} may be defined for

[TR\_MCM\_70040]⌈ For elements within the predefined *ARPackage* "AUTOSAR" the abbreviation "AR" should be used as part of the {nameSpace}.⌋ (RS\_MCR\_90001,

[TR\_MCG\_00035]⌈ Package paths within generated display names should be short-

As explained in chapter [6.6](#page-24-0) *AliasNameAssignment*s can be used to formally specify

ened by using defined abbreviations⌋ (RS\_MCR\_90002, RS\_MCR\_90003).

In the following some rules are given how to deal with the {nameSpace}.

the elements within an *ARPackage*.⌋ (RS\_MCR\_90006)

Assume we define the following abbreviations for the paths

AUTOSAR/SwComponentTypes AR\_Types

Then rule [TR\_MCG\_00035] would lead to

instead of AUTOSAR\_SwComponentTypes

nameSpace : AR\_Types

<span id="page-43-0"></span>**11 Name Space**

[TR\_MCG\_00786]):

nameSpace : ({ARPackage.name}/)1..n

spaces are defined in chapter [6.6.](#page-24-0)

{nameSpace} is very important.

RS\_MCR\_90006).

Example:

such abbreviations for paths.

Every element is part of an *ARPackage*.

nameSpace : ({ARPackage.name}/)1..n\_{System.name}

44 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

Please note too that the short label was chosen as "AR\_Types" and not "Types" or "hugo": This is because [TR\_MCM\_70040] to have a name space for AUTOSAR dis-

[TR\_MCG\_00120] ⌈ If an *ARPackage* belongs to a virtual name space for the element class then the package name can be ignored in the display name of this element. Only the name of the *ARPackage* defining the virtual name space and the {nameSpace} of this *ARPackage* itself are to be considered.⌋ (RS\_MCR\_90002,

/AUTOSAR/ currently defines a virtual name space for all port prototypes blueprints. Therefore with [TR\_MCG\_00120] the display name of a blueprint can be shortened

With [TR\_MCG\_00035] and [TR\_MCM\_70040] the name can further be shortened to

If we could not ensure uniqueness for /AUTOSAR/ then we could only say that /AUTOSAR/AISpecification defines a virtual name space for all port prototypes blueprints. Therefore with [TR\_MCG\_00120] the display name of a blueprint can only

[TR\_MCA\_80710]⌈ Assumption: There is only one *System* relevant for display name

This assumption is typically fulfilled because there is no need to have display names consistent over different systems: a *FlatMap* always covers only one system or one

[TR\_MCG\_00713] ⌈ If there is only one system the {nameSpace}, i.e. the names of the *ARPackage*s as well as the system name, can be ignored in the display name of

In rule [TR\_MCG\_00713] assumption [TR\_MCA\_80710] is assumed to be fulfilled:

If there is a *FlatMap* defining a unique name for a *System* also this name can be

Reason: the starting point is the *RootSwCompositionPrototype* for the *System*.

⌋ (RS\_MCR\_90002, RS\_MCR\_90003, RS\_MCR\_90006, RS\_MCR\_90011)

play names still should be fulfilled.

Example:

AR\_{data}

be shortened to

generation.⌋ (RS\_MCR\_90006)

ECU but in different variations.

a prototype element. We have

there is only one system.

used for {nameSpace}.

In

to

RS\_MCR\_90003, RS\_MCR\_90006, RS\_MCR\_90011)

element : {portBlueprint} : AUTOSAR\_{data}

portBlueprint : AUTOSAR\_AISpecification\_{data}

prototype : {componentHierarchy}\_{data}

AUTOSAR is the {nameSpace} of *ARPackage* AISpecification.

/AUTOSAR/AISpecification/PortPrototypesBlueprints\_Blueprint/

45 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

[TR\_MCG\_00770] ⌈ The display names specified in a *FlatMap* for *System* can be used for specifying the {nameSpace} name part of the display name of a sw signal.

General rule:

nameSpace : {systemDescriptor}

⌋ (RS\_MCR\_90002, RS\_MCR\_90003)

46 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

Even constants values already evaluated at compile time can be visible ("*readOnly*") within a MCD system. For system constants (element : {systemconst}) the general

systemconst : {nameSpace}\_{SwSystemconst.name}\_{typeId}

[TR\_MCG\_00510] ⌈ Add a suffix "\_SC" for "software configuration" for the display

[TR\_MCG\_00520]⌈ For a display name of a Sw*Systemconst* use only capital letters.

Please note: [TR\_MCG\_00070] does not hold for system constants. This is because system constants typically do not contain physical or logical information but represent

[TR\_MCA\_80530]⌈ Assumption: There is exactly one virtual name space sw for sys-

[TR\_MCG\_00512] ⌈ If there is only one system and exactly one virtual name space

In rule [TR\_MCG\_00512] assumption [TR\_MCA\_80530] and [TR\_MCA\_80710] are

would lead to (applying [TR\_MCG\_00510], [TR\_MCG\_00520]; assuming uniqueness

of names ( [TR\_MCA\_80530]); even assuming "Nr" is part of the P/L-list):

<span id="page-46-0"></span>**12 SwSystemconsts**

name of a *SwSystemconst*. We have

a feature or functionality.

tem constants.⌋ (RS\_MCR\_90006)

⌋ (RS\_MCR\_90002, RS\_MCR\_90003)

/OEM1/SwSystemconsts/EngNrCyl

for *SwSystemconsts* we have

ENGNRCYL\_SC

assumed to be fulfilled.

Example:

with

systemconst : {nameSpace}\_{data}

data : {SwSystemconst.name}\_SC

schema is defined as follows (see [TR\_MCG\_00785]):

⌋ (RS\_MCR\_90002, RS\_MCR\_90003, RS\_MCR\_90009)

⌋ (RS\_MCR\_90002, RS\_MCR\_90003, RS\_MCR\_90009)

systemconst : {SwSystemconst.name}\_SC

47 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

In this chapter we deal with unique names for port prototype blueprints. Since *PortPrototypeBlueprint*s are *ARElement*s ({element} : {portBlueprint}) the general

{typeId} is not relevant for port prototype blueprints because they cannot be measured or calibrated themselves but may serve only as part of display names of sw sig-

[TR\_MCG\_00788] ⌈ For port prototype blueprints the following basic display name

For the data prototype EngN in example in Figure 3 in chapter [6.2](#page-16-0) the complete in-

and the generated display name according to [TR\_MCG\_00788] without any shorten-

This name is quite long, contains a lot of redundancy and does not fulfill all the requirements. Depending on specific additional rules and assumptions this name can be shortened. The rules for the port and data prototypes can be found in chapter [8.](#page-34-0) The rules for shortening the name space identifier can be found in chapter [11.](#page-43-0) The

In the following we will make some assumptions about virtual name spaces. If these assumptions are fulfilled in a system then the display names can be further short-

<span id="page-47-0"></span>**13 PortPrototypeBlueprints**

schema is (see [TR\_MCG\_00785]):

data : {port}\_{dataInfo}

The port interface names are ignored.

overall rules can be found in chapter [7.](#page-31-0)

Virtual name spaces are defined in chapter [6.6.](#page-24-0)

Example (continue [Figure 2](#page-17-0) and Figure 3 in chapter [6.2\)](#page-16-0):

data prototype "EngN" will be ([TR\_MCM\_70040], [TR\_MCG\_00120]):

stance pb-path would be

ing would be

ened.

with

nals.

schema

portBlueprint : {nameSpace}\_{data}

nameSpace : ({ARPackage.name}\_)1..n

portBlueprint : {nameSpace}\_ {data}

⌋ (RS\_MCR\_90002, RS\_MCR\_90003, RS\_MCR\_90015)

The corresponding path of a port prototype blueprint is

({ARPackage.name}/)1..n{PortPrototypeBlueprint.name}

is used for generating the display name of a single data element.

AUTOSAR/PortPrototypeBlueprints\_Blueprint/EngN/EngN

AUTOSAR\_PortPrototypeBlueprints\_Blueprint\_EngN\_EngN

48 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

Assume the *ARPackage*s "AUTOSAR" and "OEM1" define a virtual name space for port prototype blueprints. Within this virtual name space the port prototype blueprint names are unique. Given this additional information the generated display name for

including Automatic Generation

If there is only one virtual name space ([TR\_MCA\_80030]) covering the packages

Port prototype blueprint names are unique within a given package, no additional assumption w.r.t. uniqueness of port prototype blueprint names within a given *ARPack-*

For being able to apply [TR\_MCG\_00120] (see chapter [11\)](#page-43-0) the following assumption

[TR\_MCA\_80020] ⌈ Assumption: Each Top-Level *ARPackage*s defines a virtual

The following rule is subsumed in rule [TR\_MCG\_00120] and thus does not define

[TR\_MCG\_00040]⌈ Only packages explicitly defining virtual name spaces for port prototype blueprints within a product or product family shall be considered in the dis-

With rule [TR\_MCG\_00040] and [TR\_MCM\_70040] and assumption

[TR\_MCA\_80030]⌈ Assumption: There is exactly one virtual name space for port pro-

[TR\_MCG\_00045]⌈ If there is only one virtual name space for port prototype blueprints the {nameSpace}, i.e. all *ARPackage* names, can be completely ignored in the

⌋ (RS\_MCR\_90002, RS\_MCR\_90003, RS\_MCR\_90006, RS\_MCR\_90011)

With rule [TR\_MCG\_00045] and assumption [TR\_MCA\_80030]

In [TR\_MCG\_00045] assumption [TR\_MCA\_80030] is assumed to be fulfilled.

"AUTOSAR" and "OEM1" the name can even be reduced to

name space for port prototype blueprints.⌋ (RS\_MCR\_90006)

anything new. For better understandability it is stated explicitly.

should be fulfilled for port prototype blueprints:

play name. ⌋ (RS\_MCR\_90002, RS\_MCR\_90003)

AR\_PortPrototypeBlueprints\_Blueprint\_EngNMax

totype blueprints.⌋ (RS\_MCR\_90006)

In the following we will express these assumptions and rules formally:

AR\_EngN

EngN

*age* is needed.

Example:

Example:

AR\_EngNMax

[TR\_MCA\_80020]

AR\_EngNMax

could be shortened to

display name. We have

portBlueprint : {data}

49 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

could be further shortened to

EngNMax

50 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

In this chapter we deal with the component hierarchy {componentHierarchy}. The {componentHierarchy} is relevant for prototypes ({prototype}). The general schema

Component hierarchies are relevant for sw signals because they are always instantiated in the context of a *SwComponentPrototype*. They are not relevant for port proto-

In rule [TR\_MCG\_00706] assumption [TR\_MCA\_80710] (see chapter [11\)](#page-43-0) is assumed

[TR\_MCG\_00706] ⌈ If there is only one System relevant then the {componentHierar-

For being able to apply [TR\_MCG\_00120] (see chapter [11\)](#page-43-0) one of the following as-

[TR\_MCA\_80715]⌈ Assumption: Sw component prototype names are unique within a given *ARPackage*, i.e. this *ARPackage* defines a virtual nam*e* space for *SwCompo-*

[TR\_MCA\_80720]⌈ Assumption: Each Top-Level *ARPackage* defines a separate vir-

[TR\_MCG\_00740]⌈ If an *ARPackage* defines a virtual name space for *SwC*o*mponentPrototype*s then the parent sw component prototype names of the sw component prototypes defined within this package can be ignored in the display name of the sw signal or the sw component prototype, resp. - except for the first one and the ones that have the same *SwComponentType*, i.e. that are multiple instances of the same

 componentHierarchy : {RootSwCompositionPrototype.name} (\_{SwComponentPrototype.name})0..n

type blueprints and other first class elements of an *ARPackage*.

componentHierarchy : {SwComponentPrototype.name}

sumptions should be fulfilled for sw component prototypes:

(\_{SwComponentPrototype.name})0..n

componentHierarchy : {RootSwCompositionPrototype.name}

[TR\_MCG\_00705] ⌈ The {componentHierarchy} is defined as follows: componentHierarchy : {RootSwCompositionPrototype.name} (\_{SwComponentPrototype.name})0..n

<span id="page-50-0"></span>**14 ComponentHierarchy**

⌋ (RS\_MCR\_90002, RS\_MCR\_90003)

to be fulfilled: there is only one system.

⌋(RS\_MCR\_90002, RS\_MCR\_90003)

Similar to [TR\_MCA\_80020] we have:

*nentPrototype*s.⌋ (RS\_MCR\_90006)

⌋ (RS\_MCR\_90006, RS\_MCR\_90008)

tual name space for sw component prototypes.

chy} is defined as follows:

is:

or

51 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

*SwComponentType*.⌋ (RS\_MCR\_90002, RS\_MCR\_90003, RS\_MCR\_90006,

The first sw component prototype name is necessary because it cannot be excluded that there are sw component prototypes with the same name in different packages.

[TR\_MCA\_80730]⌈ Assumption: There is exactly one virtual name space for sw

[TR\_MCG\_00750]⌈ If there is only one virtual name space for all sw component prototypes then the parent component names can be ignored in the display name except the ones that have the same *SwComponentType*, i.e. that are multiple instances of the same *SwComponentType*.⌋ (RS\_MCR\_90002, RS\_MCR\_90003,

Generation rule [TR\_MCG\_00750] shortens the display name. However, strange names might be the result. So they should be checked and if necessary changed

In [TR\_MCG\_00750] assumption [TR\_MCA\_80730] is assumed to be fulfilled.

component prototypes. ⌋ (RS\_MCR\_90006, RS\_MCR\_90008)

In rule [TR\_MCG\_00740] assumption [TR\_MCA\_80715] is assumed to be fulfilled.

RS\_MCR\_90011)

manually.

.

RS\_MCR\_90006, RS\_MCR\_90011)

52 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

53 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

We have only one system, so [TR\_MCA\_80710] is fulfilled and [TR\_MCG\_00713] can be applied. Every top-level package defines a virtual name space for *SwComponentPrototype*s*,* i.e. [TR\_MCA\_80720] is fulfilled. However, there is no global virtual

Assume we want to create display names for all sw component prototypes with name

With rule [TR\_MCG\_00706] we would have the following display names for sw com-

name space for sw component prototypes, i.e. [TR\_MCA\_80730] is not fulfilled .

For *SwComponentType* Wheel we have two instances: WheelLeft and WheelRight.

<span id="page-52-0"></span>**Figure 5 Example with Multiple Instantiation – Coordinator Wheels**

 /OEM1/Systems/System/TopLvl/Veh/Body/WheelLeft/Coordinator /OEM1/Systems/System/TopLvl/Veh/Body/WheelRight/Coordinator

For Coordinator we have the following paths: /OEM1/Systems/System/TopLvl/Pt/Coordinator

/OEM1/Systems/System/TopLvl/Veh/Coordinator

ponent prototype hierarchies ({componentHierarchy}):

Example (see Figure 5):

and

"Coordinator".

including Automatic Generation

 Pt\_Coordinator Veh\_Coordinator

 Pt\_Coordinator Veh\_Coordinator

and

and

Veh\_Body\_WheelLeft\_Coordinator

With rule [TR\_MCG\_00740] we have:

Veh\_WheelLeft\_Coordinator

Veh\_WheelRight\_Coordinator

Veh\_Body\_WheelRight\_Coordinator

54 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

In this chapter we deal with the display name of a single *SwComponentPrototype*.

{data} corresponds to the name of the sw component prototype or root composition. I.e. the last component prototype is not part of the {componentHierarchy}. We have

{nameSpace}\_{componentHierarchy}\_{SwComponentPrototype.name}

Component hierarchies are relevant for sw signals because they are always instantiated in the context of a *SwComponentPrototype*. They are not relevant for port proto-

[TR\_MCG\_00610]⌈ For sw component prototypes the following basic display name

In case the *SwComponentPrototype* corresponds to the *RootSwCompositionProto-*

 ({*ARPackage*.name}/)1..n{*System*.name}/{*RootSwCompositionPrototype*.name}/ ({*SwComponentPrototype*.name}/)0..n({*SwComponentPrototype*.name})0..1

{nameSpace}\_{componentHierarchy}\_{SwComponentPrototype.name}

type blueprints and other first class elements of an *ARPackage* ({element}).

component : {nameSpace}\_{RootSwCompositionPrototype.name}

{nameSpace}\_{RootSwCompositionPrototype.name}

The general schema for sw component prototypes (prototype : {component}) is

component : {nameSpace}\_{componentHierarchy}\_{data}

<span id="page-54-0"></span>**15 SwComponentPrototypes**

component :

component :

component :

*type* we have

is used for generating the display names.

⌋ (RS\_MCR\_90002, RS\_MCR\_90003)

The corresponding path of a component is

or

schema

55 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

<span id="page-55-0"></span>**16 Unique SW-Signal Display Names** 

data : {port}\_{dataInfo}\_{typeId}

[TR\_MCG\_00787] is derived from [TR\_MCG\_00001]:

is used for generating the display names of sw signals.

The instance cp-path of a sw signal is

Example: (see Figure 6 ExtrLi) Several systems to be considered.

SwComponentType: ExtrLiAdpr

Given the instance cp-path

display name schema

terface names are ignored.

Example: (see Figure 6 ExtrLi) Assumption: only one System

⌋ (RS\_MCR\_90002, RS\_MCR\_90003)

AdprFrntRi

fulfilled.

({*ARPackage*.name}/)1..n{*System*.name}/

considered the following display name schema for a sw signal swSignal : {nameSpace}\_{componentHierarchy}\_{data}

 *{PortPrototype.name*}/({*AutosarDataPrototype*.name})1..n

with

The general schema for sw signals looks like this ((prototype) : {swSignal}):

[TR\_MCG\_00787] ⌈ For multiple instantiation and in case several systems have to be

swSignal : {nameSpace}\_{componentHierarchy}\_{data}

⌋ (RS\_MCR\_90002, RS\_MCR\_90003,RS\_MCR\_90015, RS\_MCR\_90016)

{*RootSwCompositionPrototype.*name}/({*SwComponentPrototype*.name}/)0..n

*SwComponentPrototype*s referencing Type ExtrLiAdpr: ExtrLiAdprFrntLe and ExtrLi-

OEM1/Systems/System/TopLvl/ExtrLiAdprFrntRi/ActvnOfIndcFrntRi/Cmd

The following rule is derived from [TR\_MCG\_00713]. Additionally assumption

[TR\_MCG\_00716] ⌈ For multiple instantiation for a single system the following basic

The {nameSpace}, the sw component type names, the package names and port in-

In rule [TR\_MCG\_00716] assumption [: there is only one system.] is assumed to be

this would lead to the following display name with rule [TR\_MCG\_00787]: OEM1\_Systems\_System\_ ExtrLiAdprFrntRi\_ActvnOfIndcFrntRi\_Cmd

[TR\_MCA\_80710] is assumed to be fulfilled: there is only one system..

swSignal : {componentHierarchy}\_{data}

is used for generating the display name of a sw signal

56 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

*SwComponentPrototype*s referencing Type ExtrLiAdpr: ExtrLiAdprFrntLe and ExtrLi-

OEM1/Systems/System/TopLvl/ExtrLiAdprFrntRi/ActvnOfIndcFrntRi/Cmd

Since there has to be a *FlatMap* for the ECU-Extract specifying unique names for component prototypes the rules in chapter [16](#page-55-0) can be applied to generate these unique component prototype names. Rule [TR\_MCG\_00760] can substitute rule

[TR\_MCG\_00760]⌈ The unique component prototype names specified in a *FlatMap* can be used for specifying part of the display name of a sw signal. General Rule:

this would lead to the following display name applying [TR\_MCG\_00716]:

And after applying [TR\_MCG\_00020], chapter [11,](#page-43-0) we would have

SwComponentType: ExtrLiAdpr

ExtrLiAdprFrntRi\_ActvnOfIndcFrntRi\_Cmd

ExtrLiAdprFrntRi\_ActvnOfIndcFrntRi

swSignal : {componentDescriptor}\_{data}

<span id="page-56-0"></span>**Figure 6 Example ExtrLi with Multiple Instantiation**

<SHORT-NAME>ARMap</SHORT-NAME>

 <FLAT-INSTANCE-DESCRIPTOR> <SHORT-NAME>I1</SHORT-NAME> <UPSTREAM-REFERENCE-IREF>

Example (Figure 6 ExtrLi):

<FLAT-MAP>

<INSTANCES>

⌋ (RS\_MCR\_90002, RS\_MCR\_90003)

Given the instance cp-path

[TR\_MCG\_00787].

AdprFrntRi

57 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

<CONTEXT-ELEMENT-REF DEST="ROOT-SW-COMPOSITION-PROTOTYPE">

Assume we have the following *FlatMap* defining names for sw component prototypes:

including Automatic Generation

/OEM1/Systems/System/TopLvl

TopLvl\_ExtrLiAdprFrntRi\_ActvnOfIndcFrntRi\_Cmd

Similar to [TR\_MCG\_00045] we have the following rule:

swSignal : {portBlueprintDescriptor}

normalized in the flatmaps for the blueprints.

⌋ (RS\_MCR\_90002, RS\_MCR\_90003)

scriptor name.

<TARGET-REF DEST="SW-COMPONENT-PROTOTYPE">

name defined in the *FlatMap* for TopLvl\_ExtrLiAdprFrntRi we have:

/OEM1/SwComponentTypes/TopLvl/ExtrLiAdprFrntRi

with rule [TR\_MCG\_00760] and [TR\_MCG\_00020] and I1 being the unique short

[TR\_MCA\_80789]⌈ Assumption: There is exactly one virtual name space for port pro-

[TR\_MCG\_00752]⌈ If there is only one virtual name space for port prototypes and the sw component types are only instantiated once then the component prototype names (the {componentHierarchy}) and the {nameSpace} can be ignored in the display

If the port prototypes are based on port prototype blueprints the following rule holds:

[TR\_MCG\_00780]⌈ The display names specified in a *FlatMap* for the data elements within port prototype blueprints can be used for specifying the display name of a sw

It has to be ensured that the display names of signals not derived from blueprints or for signals no flatmap with display names is available are different from those already

The {componentHierarchy} can be ignored because there is no multiple instantiation. The {nameSpace} can be ignored because it is already contained in the blueprint de-

⌋ (RS\_MCR\_90002, RS\_MCR\_90003, RS\_MCR\_90006, RS\_MCR\_90011)

</CONTEXT-ELEMENT-REF>

 </UPSTREAM-REFERENCE-IREF> </FLAT-INSTANCE-DESCRIPTOR>

</TARGET-REF>

</INSTANCES>

I1\_ActvnOfIndcFrntRi

totypes.⌋ (RS\_MCR\_90006)

name of a sw signal. We simply have:

swSignal : {data}

signal derived from this blueprint:

</FLAT-MAP>

Instead of

58 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation

<span id="page-58-0"></span>**17 Appendix: Keywords Phys/Log (P/L-List) for Powertrain** 

<The> following table defines a P/L-list for the Powertrain Domain and can be used as

The keyword abbreviations are defined as a view of the standardized keyword set of

"AUTOSAR\_MOD\_AISpecification\_Collection\_AIMC\_Keyword\_Blueprint.arxml".

The corresponding .arxml file containing the P/L-List is found as part of

**Domain**

AUTOSAR called "PL\_List".

input for the rules described in chapter [9.1.](#page-37-0)

AUTOSAR\_MOD\_AISpecification [\[3\]](#page-5-4) and is called

**Keyword Abbreviation Description** A acceleration Adr address Ag angle Ar area Cntr counter Fac factor

Frq frequency I electric current

N (rotational) speed

Rat ratio, duty cycle St / Sts state, status T temperature Ti time, duration

Idx index

Nr number P pressure Posn position Pwr power R resistance

Tq torque U voltage V velocity Vol volume W work

<span id="page-58-1"></span>**Table 1 Keywords Phys/Log (P/L-List) for Powertrain Domain**

Flg flag, bit, boolean, binary signal

59 of 59 Document ID 537: AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics - AUTOSAR confidential -

including Automatic Generation