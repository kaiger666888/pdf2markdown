<span id="page-0-0"></span>**Document Title** Specification of Sensor

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 912

Interfaces

**Document Change History**

1 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

• Initial release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-9-0) 10

[2 Acronyms and Abbreviations](#page-10-0) 11

[3 Related documentation](#page-11-0) 12

[4 Constraints and assumptions](#page-12-0) 13

[5 Dependencies to other modules](#page-13-0) 14

[6 Requirements Tracing](#page-14-0) 15

[7 Functional Specification](#page-15-0) 16

[8 API specification](#page-21-0) 22

[9 Service Interfaces](#page-22-0) 23

3 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[9.1 Type definitions](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [9.1.1 CapabilityVector](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [9.1.2 Version](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [9.1.3 InterfaceCycleTimeVariation](#page-22-4) . . . . . . . . . . . . . . . . . . 23 [9.1.4 InterfaceID](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [9.1.5 DataQualifier](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [9.1.6 RecognizedStatus](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . 25 [9.1.7 TrackingMotionModel](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . 25 [9.1.8 MotionType](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [9.1.9 ColourModelType](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . 26 [9.1.10 RadialVelocityAmbiguityDomain](#page-26-0) . . . . . . . . . . . . . . . . 27 [9.1.11 RangeAmbiguityDomain](#page-26-1) . . . . . . . . . . . . . . . . . . . . 27

[7.1 Outline](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.1 Goals and scope](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.2 Relation to other standards](#page-17-0) . . . . . . . . . . . . . . . . . . . 18 [7.2 AD Sensor Service Design](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.1 ISO mapping to Sensor Services](#page-18-1) . . . . . . . . . . . . . . . 19 [7.2.1.1 Sensor Types](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.1.2 Sensor Data level](#page-18-3) . . . . . . . . . . . . . . . . . . . 19 [7.2.1.3 Supportive Sensor interfaces](#page-19-0) . . . . . . . . . . . . . 20 [7.2.2 Service Optional Elements](#page-19-1) . . . . . . . . . . . . . . . . . . . 20

[3.1 Input documents & related standards and norms](#page-11-1) . . . . . . . . . . . . 12 [3.2 Further applicable specification](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . 12

[4.1 Limitations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.1.1 ISO Optionals](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.1.2 Sensor Control Interfaces](#page-12-3) . . . . . . . . . . . . . . . . . . . . 13 [4.1.3 Sensor Capabilities](#page-12-4) . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Applicability to car domains](#page-12-5) . . . . . . . . . . . . . . . . . . . . . . . . 13

**Table of Contents**

[9.1.12 AngleAzimuthAmbiguityDomain](#page-26-2) . . . . . . . . . . . . . . . . 27 [9.1.13 AngleElevationAmbiguityDomain](#page-27-0) . . . . . . . . . . . . . . . . 28 [9.1.14 ScopeOfInterfaces](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . 28 [9.1.15 VehicleCoordinateSystemType](#page-28-0) . . . . . . . . . . . . . . . . . 29 [9.1.16 Point3D](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [9.1.17 Point3DError](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [9.1.18 Orientation3D](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [9.1.19 Orientation3DError](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . 30 [9.1.20 VanishingPointDirection2DSpheric](#page-29-2) . . . . . . . . . . . . . . . 30 [9.1.21 VanishingPointDirection2DSphericError](#page-30-0) . . . . . . . . . . . . 31 [9.1.22 SensorMountingInfo](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . 31 [9.1.23 VanishingPointInfo](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . 31 [9.1.24 HeaderBasic](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [9.1.25 HeaderBasicDetection](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . 32 [9.1.26 PMOHeader](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [9.1.27 GeneralHeader](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [9.1.28 MeasurementStatus](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . 34 [9.1.29 ReferencePoints](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . 34 [9.1.30 MovementStatus](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [9.1.31 Roadlevel](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [9.1.32 DimensionBox](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [9.1.33 DimensionBoxError](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . 36 [9.1.34 GeometricStructures](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . 37 [9.1.35 PMOClassificationType](#page-36-1) . . . . . . . . . . . . . . . . . . . . . 37 [9.1.36 LightStatus](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [9.1.37 LightType](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [9.1.38 PersonPoseType](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . 39 [9.1.39 ObjectLaneAssociation](#page-38-1) . . . . . . . . . . . . . . . . . . . . . 39 [9.1.40 Angle2ObjectEdge2Line](#page-39-0) . . . . . . . . . . . . . . . . . . . . 40 [9.1.41 Angle2ObjectEdge2LineError](#page-39-1) . . . . . . . . . . . . . . . . . . 40 [9.1.42 PercentageSideLane](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . 40 [9.1.43 PMObjectDynamics](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . 41 [9.1.44 ObjectStatus](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [9.1.45 PMOBoundingBox](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . 42 [9.1.46 PMOTypeCertainty](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . 42 [9.1.47 PMOCertainty](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [9.1.48 PMOCertaintyVector](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . 43 [9.1.49 Light](#page-42-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [9.1.50 LightVector](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [9.1.51 PMOLights](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [9.1.52 Pose](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [9.1.53 PoseVector](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [9.1.54 PMOPersonPose](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . 45 [9.1.55 LaneInfo](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [9.1.56 MotionInfo](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [9.1.57 PMObject](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46

4 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[9.1.58 PMObjectVector](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . 47 [9.1.59 PMObjects](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [9.1.60 RoadType](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [9.1.61 RoadSurfaceType](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . 48 [9.1.62 RoadConditionType](#page-47-2) . . . . . . . . . . . . . . . . . . . . . . . 48 [9.1.63 RoadMarkingType](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . 49 [9.1.64 ArrowDirection](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [9.1.65 SignType](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [9.1.66 SignValueUnit](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [9.1.67 ConnectionType](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . 52 [9.1.68 PolynomialCoefficient](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . 52 [9.1.69 RoadBoundaryProperties](#page-52-0) . . . . . . . . . . . . . . . . . . . . 53 [9.1.70 PolynomialRange](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . 53 [9.1.71 SupportedDataRange](#page-52-2) . . . . . . . . . . . . . . . . . . . . . . 53 [9.1.72 InterpolationMethod](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . 54 [9.1.73 VertexPointConfidence](#page-53-1) . . . . . . . . . . . . . . . . . . . . . 54 [9.1.74 RoadBoundaryType](#page-53-2) . . . . . . . . . . . . . . . . . . . . . . . 54 [9.1.75 LaneBoundaryRole](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . 55 [9.1.76 RoadSurfaceClass](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . 55 [9.1.77 ProPercentage](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [9.1.78 RoadSurfaceClassVector](#page-55-1) . . . . . . . . . . . . . . . . . . . . 56 [9.1.79 RoadSurfaceCon](#page-55-2) . . . . . . . . . . . . . . . . . . . . . . . . 56 [9.1.80 RoadSurfaceConVector](#page-56-0) . . . . . . . . . . . . . . . . . . . . . 57 [9.1.81 RoadSurface](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [9.1.82 ColourValueVector](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . 58 [9.1.83 ROMarkingT](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [9.1.84 ROMarkingTVector](#page-57-2) . . . . . . . . . . . . . . . . . . . . . . . 58 [9.1.85 RoadMarkingTypeInfo](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . 59 [9.1.86 ConnectionInfo](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [9.1.87 ConnectionInfoVector](#page-58-2) . . . . . . . . . . . . . . . . . . . . . . 59 [9.1.88 PolynomialsInfo](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . 60 [9.1.89 SupportedDataRangeVector](#page-59-1) . . . . . . . . . . . . . . . . . . 60 [9.1.90 PolynomialsInfoVector](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . 61 [9.1.91 Polynomials](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [9.1.92 VertexPointInfo](#page-60-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [9.1.93 VertexPointInfoVector](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . 62 [9.1.94 PolylineInfo](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [9.1.95 PolylineinfoVector](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . 63 [9.1.96 Polylines](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [9.1.97 Roadmarking](#page-62-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [9.1.98 RoadmarkingVector](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . 64 [9.1.99 Roadmarkings](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [9.1.100 ROBoundaryType](#page-63-2) . . . . . . . . . . . . . . . . . . . . . . . . 64 [9.1.101 ROBoundaryTypeVector](#page-64-0) . . . . . . . . . . . . . . . . . . . . . 65 [9.1.102 ROBoundaryTypeInfo](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . 65 [9.1.103 RoadBoundaryInfo](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . 66

5 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[9.1.104 RoadBoundaryInfoVector](#page-65-1) . . . . . . . . . . . . . . . . . . . . 66 [9.1.105 RoadBoundaries](#page-65-2) . . . . . . . . . . . . . . . . . . . . . . . . . 66 [9.1.106 RObjects](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [9.1.107 LandmarkClass](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . . 67 [9.1.108 SignGeometry](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [9.1.109 VariableMessageSign](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . 68 [9.1.110 OutOfService](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [9.1.111 LaneRelevance](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . . 69 [9.1.112 SupplementarySignType](#page-69-0) . . . . . . . . . . . . . . . . . . . . 70 [9.1.113 RelativePosition](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . . 70 [9.1.114 StructureLightType](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . 71 [9.1.115 ColourType](#page-70-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [9.1.116 LightModeType](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [9.1.117 LightShape](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [9.1.118 LandmarkType](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [9.1.119 LandmarkTypeVector](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . 73 [9.1.120 LandMarkTypeCertainty](#page-73-0) . . . . . . . . . . . . . . . . . . . . . 74 [9.1.121 Landmarkposition](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . . 74 [9.1.122 BboxInfo](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [9.1.123 Landmark](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [9.1.124 LandmarkVector](#page-74-2) . . . . . . . . . . . . . . . . . . . . . . . . . 75 [9.1.125 GeneralLandmarks](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . 76 [9.1.126 MSignTypeInfo](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [9.1.127 MSignInfo](#page-75-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [9.1.128 MSignPos](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [9.1.129 SubObjectStatus](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . . . . 77 [9.1.130 SSignType](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [9.1.131 SSignInfo](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [9.1.132 SSignPos](#page-77-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [9.1.133 SSign](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [9.1.134 SSginVector](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [9.1.135 SSigns](#page-78-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [9.1.136 TrafficSign](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [9.1.137 TrafficSignVector](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . . . . 80 [9.1.138 TrafficSigns](#page-79-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [9.1.139 TrafficLightTypeInfo](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . 81 [9.1.140 TrafficLightPos](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [9.1.141 ColourTypeInfo](#page-80-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [9.1.142 ColourTypeInfoVector](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . 82 [9.1.143 TrafficLightColour](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . . 82 [9.1.144 LightModeTypeInfo](#page-81-2) . . . . . . . . . . . . . . . . . . . . . . . 82 [9.1.145 LightModeTypeInfoVector](#page-82-0) . . . . . . . . . . . . . . . . . . . . 83 [9.1.146 TrafficLightModeType](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . 83 [9.1.147 TrafficLightSpotShape](#page-82-2) . . . . . . . . . . . . . . . . . . . . . . 83 [9.1.148 TrafficLightSpotPos](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . 84 [9.1.149 TrafficLightSpot](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . . . . 84

6 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[9.1.150 TrafficLightSpotVector](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . 85 [9.1.151 TrafficLightSpots](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . . . 85 [9.1.152 TrafficLight](#page-84-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [9.1.153 TrafficLightVector](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . . 86 [9.1.154 TrafficLights](#page-85-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [9.1.155 StaticObjects](#page-85-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [9.1.156 HorizontalAngle](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . . . 87 [9.1.157 VerticalAngle](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [9.1.158 SensorResolution](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . 88 [9.1.159 BeamDivergence](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . 88 [9.1.160 SensorPerformanceStatus](#page-87-2) . . . . . . . . . . . . . . . . . . . 88 [9.1.161 BlockageStatus](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . 89 [9.1.162 FOVReductionInfo](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . . . 89 [9.1.163 FieldOfViewReductionType](#page-89-0) . . . . . . . . . . . . . . . . . . . 90 [9.1.164 FOVReductionTypeInfoVector](#page-89-1) . . . . . . . . . . . . . . . . . 90 [9.1.165 FOVReductionTypeInfo](#page-90-0) . . . . . . . . . . . . . . . . . . . . . 91 [9.1.166 RecognizedObjectType](#page-90-1) . . . . . . . . . . . . . . . . . . . . . 91 [9.1.167 DetectionRange](#page-90-2) . . . . . . . . . . . . . . . . . . . . . . . . . 91 [9.1.168 ObjectDetectionRateInfo](#page-91-0) . . . . . . . . . . . . . . . . . . . . 92 [9.1.169 ObjectDetectionRateInfoVector](#page-91-1) . . . . . . . . . . . . . . . . . 92 [9.1.170 ObjectDetectionRates](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . 93 [9.1.171 ReferTargetRateInfo](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . . 93 [9.1.172 ReferTargetRateInfoVector](#page-92-2) . . . . . . . . . . . . . . . . . . . 93 [9.1.173 ReferenceTargetDetectionRates](#page-93-0) . . . . . . . . . . . . . . . . 94 [9.1.174 RelativeSpeedRange](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . 94 [9.1.175 PefSegmentInfo](#page-93-2) . . . . . . . . . . . . . . . . . . . . . . . . . 94 [9.1.176 SensorOperationState](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . 95 [9.1.177 SensorOperationMode](#page-94-1) . . . . . . . . . . . . . . . . . . . . . 95 [9.1.178 SensorDefectDetected](#page-94-2) . . . . . . . . . . . . . . . . . . . . . 95 [9.1.179 SensorDefectReason](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . 96 [9.1.180 SensorDiagnosticMode](#page-95-1) . . . . . . . . . . . . . . . . . . . . . 96 [9.1.181 StatusSupplyVoltage](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . 97 [9.1.182 SensorTemperatureStatus](#page-96-1) . . . . . . . . . . . . . . . . . . . 97 [9.1.183 PefSegmentInfoVector](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . 98 [9.1.184 SensorInputSignalType](#page-97-1) . . . . . . . . . . . . . . . . . . . . . 98 [9.1.185 SensorInputSignalStatus](#page-98-0) . . . . . . . . . . . . . . . . . . . . 99 [9.1.186 SensorExternalDisturbed](#page-98-1) . . . . . . . . . . . . . . . . . . . . 99 [9.1.187 SensorTransmitPowerReduced](#page-99-0) . . . . . . . . . . . . . . . . . 100 [9.1.188 StatusSensorHeating](#page-99-1) . . . . . . . . . . . . . . . . . . . . . . 100 [9.1.189 StatusSensorCleaning](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . 101 [9.1.190 StatusTimSync](#page-100-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [9.1.191 PerformanceSegmentsInfo](#page-100-2) . . . . . . . . . . . . . . . . . . . 101 [9.1.192 SensorPerformance](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . 102 [9.1.193 SensorCalibratableComponent](#page-101-1) . . . . . . . . . . . . . . . . . 102 [9.1.194 SensorCalibrationStatus](#page-102-0) . . . . . . . . . . . . . . . . . . . . 103 [9.1.195 InputSignalInfo](#page-102-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 103

7 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[9.1.196 InputSignalInfoVector](#page-102-2) . . . . . . . . . . . . . . . . . . . . . . 103 [9.1.197 SensorHealthStatus](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . 104 [9.1.198 CaliComponentInfo](#page-103-1) . . . . . . . . . . . . . . . . . . . . . . . 104 [9.1.199 CaliComponentInfoVector](#page-104-0) . . . . . . . . . . . . . . . . . . . . 105 [9.1.200 SensorCaliInfo](#page-104-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [9.1.201 SensorHealthInfo](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . 106 [9.1.202 ShapeType](#page-105-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [9.1.203 ShapeClassType](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . . . . 107 [9.1.204 UltrasonicFeatureType](#page-106-1) . . . . . . . . . . . . . . . . . . . . . . 107 [9.1.205 Point2D](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 108 [9.1.206 Point2DError](#page-107-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 108 [9.1.207 TrilaterationStatus](#page-107-2) . . . . . . . . . . . . . . . . . . . . . . . . 108 [9.1.208 MeasurementStatusFeature](#page-108-0) . . . . . . . . . . . . . . . . . . 109 [9.1.209 ShapeClassTypeInfo](#page-108-1) . . . . . . . . . . . . . . . . . . . . . . . 109 [9.1.210 ShapeClassTypeInfoVector](#page-109-0) . . . . . . . . . . . . . . . . . . . 110 [9.1.211 ShapeInfo](#page-109-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [9.1.212 ShapePointInfo](#page-109-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [9.1.213 ShapePointInfoVector](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . 111 [9.1.214 ShapePoints](#page-110-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [9.1.215 ShapeReferPointInfo](#page-110-2) . . . . . . . . . . . . . . . . . . . . . . 111 [9.1.216 ShapeReferPointInfoVector](#page-111-0) . . . . . . . . . . . . . . . . . . . 112 [9.1.217 ShapeReferPoints](#page-111-1) . . . . . . . . . . . . . . . . . . . . . . . . 112 [9.1.218 FeatureStatus](#page-111-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [9.1.219 CameraFeature](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . . . . 113 [9.1.220 CameraGeneralHeader](#page-112-1) . . . . . . . . . . . . . . . . . . . . . 113 [9.1.221 CameraFeatureVector](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . 114 [9.1.222 CameraFeatures](#page-113-1) . . . . . . . . . . . . . . . . . . . . . . . . . 114 [9.1.223 UltrasonicSegmentInfo](#page-113-2) . . . . . . . . . . . . . . . . . . . . . 114 [9.1.224 ValidPointInfo](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [9.1.225 ValidPointInfoVector](#page-114-1) . . . . . . . . . . . . . . . . . . . . . . . 115 [9.1.226 SegmentPointsInfo](#page-114-2) . . . . . . . . . . . . . . . . . . . . . . . . 115 [9.1.227 UltrasonicFeature](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . 116 [9.1.228 UltrasonicFeatureVector](#page-115-1) . . . . . . . . . . . . . . . . . . . . . 116 [9.1.229 UltrasonicFeatures](#page-115-2) . . . . . . . . . . . . . . . . . . . . . . . . 116 [9.1.230 Position3DSpheric](#page-116-0) . . . . . . . . . . . . . . . . . . . . . . . . 117 [9.1.231 Position3DSphericError](#page-116-1) . . . . . . . . . . . . . . . . . . . . . 117 [9.1.232 DetectionClassType](#page-117-0) . . . . . . . . . . . . . . . . . . . . . . . 118 [9.1.233 ShapeClassVariant](#page-117-1) . . . . . . . . . . . . . . . . . . . . . . . 118 [9.1.234 EllipseAxesError](#page-117-2) . . . . . . . . . . . . . . . . . . . . . . . . . 118 [9.1.235 DetectionStatus](#page-118-0) . . . . . . . . . . . . . . . . . . . . . . . . . 119 [9.1.236 DetectionClassTypeInfo](#page-118-1) . . . . . . . . . . . . . . . . . . . . . 119 [9.1.237 DetectionClassTypeInfoVector](#page-118-2) . . . . . . . . . . . . . . . . . 119 [9.1.238 RadarDetectionInfo](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . 120 [9.1.239 RadarDetection](#page-119-1) . . . . . . . . . . . . . . . . . . . . . . . . . 120 [9.1.240 RadarDetectionVector](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . 121 [9.1.241 RadarDetectionsInfo](#page-120-1) . . . . . . . . . . . . . . . . . . . . . . . 121

8 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[9.1.242 AmbiguityDomainInfo](#page-120-2) . . . . . . . . . . . . . . . . . . . . . . 121 [9.1.243 RadarDetections](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . . . . 122 [9.1.244 LidarDetectionInfo](#page-121-1) . . . . . . . . . . . . . . . . . . . . . . . . 122 [9.1.245 LidarDetection](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [9.1.246 LidarDetectionVector](#page-122-1) . . . . . . . . . . . . . . . . . . . . . . 123 [9.1.247 LidarDetectionsInfo](#page-122-2) . . . . . . . . . . . . . . . . . . . . . . . 123 [9.1.248 LidarDetections](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . . . . 124 [9.1.249 CDShapeClassTypeInfo](#page-123-1) . . . . . . . . . . . . . . . . . . . . . 124 [9.1.250 CDShapeClassTypeInfoVector](#page-123-2) . . . . . . . . . . . . . . . . . 124 [9.1.251 CameraDetectionInfo](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . 125 [9.1.252 CDShapePoint](#page-124-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [9.1.253 CDShapePointVectorType](#page-125-0) . . . . . . . . . . . . . . . . . . . . 126 [9.1.254 CDShapePointsInfo](#page-125-1) . . . . . . . . . . . . . . . . . . . . . . . 126 [9.1.255 CameraDetection](#page-125-2) . . . . . . . . . . . . . . . . . . . . . . . . 126 [9.1.256 CameraDetectionVector](#page-125-3) . . . . . . . . . . . . . . . . . . . . . 126 [9.1.257 CameraDetectionsInfo](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . 127 [9.1.258 CameraDetections](#page-126-1) . . . . . . . . . . . . . . . . . . . . . . . . 127 [9.1.259 UltrasonicDetectionInfo](#page-126-2) . . . . . . . . . . . . . . . . . . . . . 127 [9.1.260 UltrasonicDetection](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . 128 [9.1.261 UltrasonicDetectionVector](#page-127-1) . . . . . . . . . . . . . . . . . . . . 128 [9.1.262 UltrasonicDetectionsInfo](#page-127-2) . . . . . . . . . . . . . . . . . . . . 128 [9.1.263 UltrasonicDetections](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . . 129 [9.2 Service Interfaces](#page-128-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 129 [9.2.1 Sensor Interfaces Port](#page-128-2) . . . . . . . . . . . . . . . . . . . . . . 129 [9.2.2 Object level Interfaces](#page-129-0) . . . . . . . . . . . . . . . . . . . . . . 130 [9.2.3 Feature level Interfaces](#page-130-0) . . . . . . . . . . . . . . . . . . . . . 131 [9.2.4 Detection level Interfaces](#page-131-0) . . . . . . . . . . . . . . . . . . . . 132 [9.2.5 Supportive Interfaces](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . 135

[10 Capability Configuration](#page-136-0) 137

9 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[10.1 Object Level Service](#page-136-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 137 [10.1.1 PMObjectsService Capability Vector](#page-136-2) . . . . . . . . . . . . . . 137 [10.1.2 RObjectsService Capability Vector](#page-137-0) . . . . . . . . . . . . . . . 138 [10.1.3 SObjectsService Capability Vector](#page-139-0) . . . . . . . . . . . . . . . 140 [10.2 Feature Level Service](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 142 [10.2.1 CameraFeatureService Capability Vector](#page-141-1) . . . . . . . . . . . 142 [10.2.2 USSFeatureService Capability Vector](#page-142-0) . . . . . . . . . . . . . 143 [10.3 Detection Level Service](#page-142-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 143 [10.3.1 RadarDetectionService Capability Vector](#page-142-2) . . . . . . . . . . . 143 [10.3.2 LidarDetectionService Capability Vector](#page-143-0) . . . . . . . . . . . . 144 [10.3.3 CameraDetectionService Capability Vector](#page-144-0) . . . . . . . . . . 145 [10.3.4 USSDetectionService Capability Vector](#page-145-0) . . . . . . . . . . . . 146 [10.4 Supportive Service](#page-145-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 146 [10.4.1 SensorPerformanceService Capability Vector](#page-145-2) . . . . . . . . . 146 [10.4.2 SensorHealthService Capability Vector](#page-146-0) . . . . . . . . . . . . 147

This specification describes the functional description and interfaces of the function cluster Sensor Interfaces which belongs to AUTOSAR Adaptive Platform Services.The Sensor Interfaces has the responsibility of connecting sensors to

The Sensor Interfaces are based on the logical interface defined in [\[1\]](#page-11-3). The sen-

Besides data reporting interfaces, the sensor supporing interfaces, i.e.sensor health

The sensors as the AUTOSAR service provider and the AUTOSAR Adaptive applications are located in different ECUs. To allow the flexiblity usage of the Sensor Interfaces, it will expose its functionality via ara::com service interfaces,

10 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

AUTOSAR Adaptive computing unit via a service interface.

sor types covered by the specification are the following:

There are three levels for the sensor data reporting:

<span id="page-9-0"></span>**1 Introduction**

• Camera Sensors

• Lidar Sensors

• Radar Sensors

• Detection level

• Feature level

• Object level

not direct APIs.

• Ultrasonic Sensors

and performance, are also defined.

Further functional details are described in [\[2\]](#page-11-4).

<span id="page-10-0"></span>**2 Acronyms and Abbreviations**

faces that are not included in AUTOSAR Glossary [\[3\]](#page-11-5).

<span id="page-10-1"></span>ADI Automated Driving Interfaces AEB Autonomous Emergency Braking

LIDAR LIght Detection And Ranging

OEM Original Equipment Manufacturer OSI Open Simulation Interface RADAR RAdio Detection And Ranging SAE Society of Automotive Engineers

ISO International Organization for Standardization

HiL Hardware in the Loop

MiL Model in the Loop

USS UltraSonic Sensor XiL ... in the Loop

**Terms: Description:**

**Abbreviation / Acronym: Description:** AD Automated Driving

The glossary below includes acronyms and abbreviations relevant to the Sensor Inter-

V2X Vehicle-to-X-Communication is the generic term for various

11 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

mobile networks.

communication technologies in automotive, including vehicle-tovehicle (V2V) and vehicle-to-infrastructure (V2I) communication. The information is either transmitted directly between vehicles, between vehicle and roadside infrastructure or by using existing

<span id="page-11-0"></span>**3 Related documentation**

<span id="page-11-4"></span>[2] Explanation of Sensor Interfaces

AUTOSAR\_TR\_Glossary

<span id="page-11-6"></span>[4] Specification of the Adaptive Core AUTOSAR\_SWS\_AdaptiveCore

<span id="page-11-7"></span>[5] Specification of Communication Management

AUTOSAR\_SWS\_CommunicationManagement

<span id="page-11-8"></span>[6] Specification of Identity and Access Management AUTOSAR\_SWS\_IdentityAndAccessManagement

<span id="page-11-9"></span>[7] Requirements on Automated Driving Interfaces AUTOSAR\_RS\_AutomatedDrivingInterfaces

for implementation of Automated Driving Interfaces.

<span id="page-11-2"></span>**3.2 Further applicable specification**

<span id="page-11-5"></span>[3] Glossary

AUTOSAR\_EXP\_SensorInterfaces

<span id="page-11-1"></span>**3.1 Input documents & related standards and norms**

fusion unit for automated driving functions–Logical interface

<span id="page-11-3"></span>[1] ISO-DIS-23150 Road vehicles–Data communication between sensors and data

AUTOSAR provides a core specification [\[4\]](#page-11-6) which is also applicable for Automated Driving Interfaces. The chapter "General requirements for all FunctionalClusters" of this specification shall be considered as an additional and required specification

12 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-12-0"></span>**4 Constraints and assumptions**

vided.

run time.

calibration.

<span id="page-12-1"></span>**4.1 Limitations**

<span id="page-12-2"></span>**4.1.1 ISO Optionals**

<span id="page-12-3"></span>**4.1.2 Sensor Control Interfaces**

<span id="page-12-4"></span>**4.1.3 Sensor Capabilities**

<span id="page-12-5"></span>**4.2 Applicability to car domains**

and detection range.

Dedicated interfaces for particular sensors like radar, lidar, USS and camera are pro-

All the ISO optionals are supported in the service defintiion, but the presence of an optional signal is decided during the design time. The optional signal presence is indicated by a capability vector. There is no change of optional presence during the

Sensor control interfaces are not supported, e.g. actions like reset, initialization, and

The configuration of sensor capabilities is not supported, e.g. sensor opening angle

AUTOSAR Sensor Interfaces are used as service interfaces between dedicated sen-

13 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

sors for enviroment precesion and the AUTOSAR Adaptive applications.

<span id="page-13-0"></span>**5 Dependencies to other modules**

consuming sensor data.

bandwidth requirements.

**tions.**

The Automated Driving Interfaces serve as common interfaces for the AUTOSAR Adaptive applications. The sensor information is provided by a non-platform service.The sensor interfaces are exposed to client applications via the ara::com middleware. Communication Management,[\[5\]](#page-11-7) uses Identity and Access Management [\[6\]](#page-11-8) to validate the authorization of requests made to the specific service interfaces, i.e. the Communication Management shall check if the invoker is allowed to access the requested service interface of a specific sensor. The following Figure shows a radar and camera sensor instance which provide sensor information to a Data Fusion instance

**Figure 5.1: Sensor Interfaces dependencies to other AUTOSAR Adaptive Applica-**

For each sensor type like radar, lidar, USS or camera, the ISO standard will contain lots of optional sensor data or signals in addition to the required signals, e.g. the classification of an object might be optional. During development of a driving function or data fusion system, a specific set of optional signals is selected by the function or data fusion developer according to the requirements of the driving function. To reduce development costs, especially in terms of functional safety, the set of optionals and thus the resulting logical sensor interface are required to be fixed during design-time, i.e. the specified sensor signals must not suddenly disappear from the interface of the sensor during runtime of the system so that a data fusion system can rely on the presence of the specified signals. Vice versa, a sensor interface must not add additional signals during runtime, e.g. not to risk an unintentional behavior change due to the increased

14 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-14-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[7\]](#page-11-9) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

15 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

<span id="page-15-0"></span>**7 Functional Specification**

The specification is to provide well-defined sensor interfaces which is compliant to the sensor interface specification [\[1\]](#page-11-3). The ISO document covers just semantic definitions of interfaces whereas this specification aims to cover all aspects of the interfaces to

The specification shall enable the compatibility of sensors and data fusion algorithms independently of the supplier. To ensure the compatibility between sensors the inter-

The Automated Driving Interfaces serve as common interfaces for the AUTOSAR Adaptive applications. Consumers of the interfaces are AUTOSAR Adaptive applications containing functional elements as sensor data receivers, sensor data processors, data fusion applications, and automated driving functions. The sensor information is provided by a non-platform service.The non-platform service consumer is running in the apdative platfom as an AUTOSAR adaptive application, where the sensor could be deployed on different AUTOSAR platforms (Classic and Adaptive)

**Figure 7.1: Functional elements communicating via ADI**

Apart from the Automated Driving Interfaces (ADI), the other relevent elements are

16 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

make them fully compliant to the AUTOSAR Adaptive platform.

faces are provided on implementation data type level.

<span id="page-15-1"></span>**7.1 Outline**

<span id="page-15-2"></span>**7.1.1 Goals and scope**

as shown in the following figure.

defined as follows :

• Sensor Data Reception: A functional element which receives or reads sensor data from a sensor. Such an element can provide raw sensor data. Raw sensor data means that it provides the actual data a sensor can measure. There is no

• Sensor Data Processing: This element which usually processes raw sensor data, provides pre-processed and post-processed sensor data. It provides data a sen-

• Sensor Fusion Application: The data fusion algorithm is an application which collects sensor data and fuses it to provide a unified environmental model. Data fusion applications are typical consumers of sensor data. They provide their out-

• Automated Driving Function: Automated Driving Functions can also directly use

• Sensor Supplier Interface: The automated driving use case defines the requirements to the fusion algorithm and the used sensors. The OEM wants to rely on a standardized interface which provides well defined sensor information which are defined by the ISO-23150 and on an AUTOSAR standardized interface. The scope shall be the data format between a sensor and a computing unit running

• Standardized Sensor API: Sensor developers need well described and standardized interfaces to provide an implementation which can be used by automated driving applications and data fusion algorithms. So, the same information is pro-

• Sensor Fusion Algorithm: To combine information from different sensors and to develop sensor fusion algorithms for automated driving a detailed description of

• Sensor Fusion Integration: Sensor fusion algorithms shall be integrated on a high-performance computing platform within an Adaptive Application as the cen-

• Sensor Implementation Testing: Testing is performed at each stage of the development of the sensor system. To create a test specification for the system testable implementations are needed which are based on well-defined interfaces

• Sensor Simulation: By simulating the sensor fusion algorithms before actual target integration, it is possible to ensure smooth integration during the design, development, test and safeguarding steps. This ensures compatibility of algorithm

17 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

The Automated Driving interfaces can be used in following usages to enable the interoperability between different players and improve the efficiency for the development

processing of the sensor data. There are no data streams provided.

sor cannot directly measure but needs a processing stage for.

put to Automated Driving Functions.

and validation of automated driving functions :

an AUTOSAR Adaptive application.

all signals provided is needed.

and descriptions.

tral unit of automated driving functions.

integration into AUTOSAR Adaptive ECUs.

vided to all potential consumers of the data.

the interfaces.

**AUTOSAR FT-ADI** Concrete implementation of the standardized interface towards application

• Sensor Data Record and Replay: To be able to test and debug sensor fusion algorithms offline it is necessary to replay sensor data recorded in real world scenarios. This enables sensor fusion designers to reproduce failures and determine

The currently ongoing standardization of the international standard ISO 23150 "Road vehicles - Data communication between sensors and data fusion unit for automated driving functions - Logical interface" will be applicable to road vehicles with automated driving functions. It specifies the logical interface between smart in-vehicle sensors that sense the environment (e.g. camera, lidar, radar, ultrasonic, etc.) and the vehicle fusion unit. The interface is described in a modular, semantic representation allowing different types of sensor technologies and fusion concepts. The "Open Simulation Interface" (OSI) is a generic software interface for the environmental perception of automated driving functions in virtual scenarios (https://github.com/OpenSimulationInterface/opensimulation-interface). OSI ensures modularity, integrability and interchangeability of the individual components. These can be environment simulation models, sensor models, logical models for the detected environment or sensor fusion and models for automated driving functions. Additional informations can be found on https://opensimulationinterface.github.io/open-simulation-interface/.

> **Standardization in ISO** Semantic description of the Interfaces, current VDA proposal

**Figure 7.2: Scope of Standardization**

18 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

The Open Simulation Interface and the Autosar ADI will support the ISO 23150.

faults.

**Standardization** 

**Level of detail**

**OSI (Open Simulation Interface)**  Simulation specific implementation of the standardized interface in github

<span id="page-17-0"></span>**7.1.2 Relation to other standards**

<span id="page-18-0"></span>**7.2 AD Sensor Service Design**

<span id="page-18-1"></span>**7.2.1 ISO mapping to Sensor Services**

To comply with the ISO 23150, the specific service is defined with different sensor types. Currently, Camera, Lidar, Radar, and Ultrasonic sercives are supported in the specification. The new service will be introduced along with the evolution of [\[1\]](#page-11-3). **[SWS\_ADI\_00001]**{DRAFT} **The Camera Sensor Data periodical Transmission** dA Camera senor with Automated Driving interfaces shall provide the camera sensor data

**[SWS\_ADI\_00002]**{DRAFT} **The Lidar Sensor Data periodical Transmission** dA Lidar sensor with Automated Driving interfaces shall provide the lidar sensor data pe-

**[SWS\_ADI\_00003]**{DRAFT} **The Radar Sensor Data periodical Transmission** dA radar sensor with Automated Driving interfaces shall be able to provide the radar sen-

**[SWS\_ADI\_00004]**{DRAFT} **The Ultrasonic Sensor Data periodical Transmission** dA ultrasonic sensor with Automated Driving interfaces shall be able to provide the ultrasonic sensor data periodically to the Adaptive Applicationsc*[\(RS\\_ADI\\_00004\)](#page-0-0)*

**[SWS\_ADI\_00005]**{DRAFT} **Receving periodical sensor data** dThe Adaptive Applications as the sevice consumer shall process the sensor data according to the timestamp in the package, not the package arrival time. The most recent data is

In ISO 23150, there are three ISO logic interface levels to support different levels of

• Feature level interface: Camera feature interface and USS feature interface;

A sensor could provide several ISO logical interfaces, and shall provide at least one

**[SWS\_ADI\_00006]**{DRAFT} **Sensor specific services for different level ISO interfaces** dTo allow the flexibility of service providing by a sensor, each ISO interface shall be mapped to a propriate ara::com means like events. The service interface shall

19 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

Camera detection interface and USS detection interface.

ISO interface either on object, feature, or detection level.

• Object level interface: Potentially moving object interface, Road object interface

• Detection level interface: Radar detection interface,Lidar detection interface,

sor data periodically to the Adaptive Applicationsc*[\(RS\\_ADI\\_00003\)](#page-0-0)*

periodically to the Adaptive Applicationsc*[\(RS\\_ADI\\_00001\)](#page-0-0)*

riodically to the Adaptive Applicationsc*[\(RS\\_ADI\\_00002\)](#page-0-0)*

always the highest priority for processing.c*[\(RS\\_ADI\\_00018\)](#page-0-0)*

fusion: object level, feature level and detection level:

<span id="page-18-2"></span>**7.2.1.1 Sensor Types**

<span id="page-18-3"></span>**7.2.1.2 Sensor Data level**

and Static object interface;

support the defintions of ISO signals.The services for new types of sensors shall be added along with the evolution of [\[1\]](#page-11-3). The follwing AP services are defined in this

• Camera,Lidar,Radar,Ultrasonic: Potentially moving object service, road object

• Camera: Camera features service, camera detections service;

• Ultrasonic: Ultrasonic features service, Ultrasonic detection service.

c*[\(RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014,](#page-0-0) [RS\\_ADI\\_00019,](#page-0-0) [RS\\_ADI\\_00005\)](#page-0-0)*

In ISO, there are two supportive senor interfaces for the Adaptive Applications process the reliability of the used measurement method or data, which are also used to the implementation of safety concept. The two supportive sensor interfaces are sensor technology indepedent, i.e. common to camera, lidar, radar and ultrasonic sensor, but

**[SWS\_ADI\_00007]**{DRAFT} **Sensor independent supportive services** dThe supportive interfaces shall be mapped to two sensor indpendent AP services and support the defintions of ISO signals.The follwing services are defined in this specification:

An individual Sensor Service design faces the challenge that each ISO interface contains a lot of optional elements. The optional elements are known and fixed at design time by service providers and service users. The present of optional elements shall not

**[SWS\_ADI\_00010]**{DRAFT} **Capability Vector** dA service capability vector indicates which optional element is provided by the Service provider. The optional elements indicated by the capability vector shall be always sent during the runtime of the service. The service consumer should check the vector at the initialization time and subcribe the service if it includes all the optional elements that the consumer requires.The consumer may ignore the optional elements, if these elements are not required.c*[\(RS\\_ADI\\_00006,](#page-0-0)*

20 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

c*[\(RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014,](#page-0-0) [RS\\_ADI\\_00019\)](#page-0-0)*

specification:

service, static object service

• Lidar: Lidar detections service;

• Radar: Radar detections service;

<span id="page-19-0"></span>**7.2.1.3 Supportive Sensor interfaces**

with sensor technology specific data.

• Sensor Performance service;

<span id="page-19-1"></span>**7.2.2 Service Optional Elements**

be changed during run time.

• Sensor Health information service.

*[RS\\_ADI\\_00015,](#page-0-0) [RS\\_ADI\\_00016,](#page-0-0) [RS\\_ADI\\_00017\)](#page-0-0)*

**[SWS\_ADI\_00011]**{DRAFT} **Service Profiles** dIn different use cases, there are different requirements on the sensor data i.e.for different data Types, behavior, content, performance, resolution, etc. Different Service Profiles for a Sensor Type enables the flexiblity of the corresponding sensor service for different use cases. In this release, only one profile is supported and more profiles should be considered in future

**[SWS\_ADI\_00012]**{DRAFT} **Service Versioning** dService Versioning covers different configurations, i.e. optionals, additional data representation, etc. The same services with different service versioning, but with the same profile, shall be backward compati-

21 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

ble.c*[\(RS\\_ADI\\_00006,](#page-0-0) [RS\\_ADI\\_00015,](#page-0-0) [RS\\_ADI\\_00016,](#page-0-0) [RS\\_ADI\\_00017\)](#page-0-0)*

releases.c*[\(RS\\_ADI\\_00007\)](#page-0-0)*

<span id="page-21-0"></span>**8 API specification**

There are no APIs defined in this release.

22 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-22-0"></span>**9 Service Interfaces**

This chapter lists all types provided by the [ADI](#page-10-1).

*Description* To identify presence of optional signal. The exact bit reference is denfined in the

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

23 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

in chapter 10.

<span id="page-22-5"></span>Minor uint8\_t Patch uint8\_t

*Description* Represents the version of the service.

<span id="page-22-6"></span>specification. For each service, there is exact one capabilityVector table, which is deifined

<span id="page-22-1"></span>**9.1 Type definitions**

<span id="page-22-2"></span>**9.1.1 CapabilityVector**

**[SWS\_ADI\_00100]**{DRAFT} d

*Name* CapabilityVector *Kind* VECTOR *Subelements* bool *Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00101]**{DRAFT} d

*Name* Version *Kind* STRUCTURE *Subelements* Major uint8\_t

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00102]**{DRAFT} d

<span id="page-22-4"></span>**9.1.3 InterfaceCycleTimeVariation**

<span id="page-22-3"></span>**9.1.2 Version**

<span id="page-23-3"></span>*Name* InterfaceCycleTimeVariation *Kind* TYPE\_REFERENCE

*Description* To indicate the cycle time variation. It represents a linear value between 0% and 100%.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-23-4"></span>5

24 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00103]**{DRAFT} d

<span id="page-23-2"></span>*Name* InterfaceID

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00104]**{DRAFT} d

*Name* DataQualifier *Kind* TYPE\_REFERENCE

*Derived from* uint8\_t

<span id="page-23-1"></span>**9.1.5 DataQualifier**

*Kind* TYPE\_REFERENCE

*Description* Uniquely identify the interface. *Range / Symbol Limit Description*

kPotentialMovingObject 0x00 The Potential Moving Object interface.

kRoadObject 0x01 The Road Object interface. kStaticObject 0x02 The Static Object interface. kCameraFeature 0x03 The Camera Feature interface. kUltrasonicFeature 0x04 The Ultrasonic Feature interface. kRadarDetection 0x05 The Radar Detection interface. kLidarDetection 0x06 The Lidar Detection interface. kCameraDetection 0x07 The Camera Detection interface. kUltrasonicDetection 0x08 The Ultrasonic Detection interface. kSensorPerformance 0x09 The Sensor Performance interface. kSensorHealthInformation 0x0A The Sensor Health interface. kUnknown 0x0B The interface ID is unknown.

*Description* To identify the data quality of the transmitted data.

<span id="page-23-0"></span>**9.1.4 InterfaceID**

4

kNormal 0x00 Information can be used without restriction. kNotAvailable 0x01 Information from the senor is not available.

kReduceInCoverage 0x02 Reported data are from the sensor in a restricted view.

kTestMode 0x05 Reported data are from the sensor in a test mode.

kReduceInPerformance 0x03 Reported data are from the sensor in a restricted performance.

performance.

kInvalid 0x06 Mesaurement cycle was invalid and no valid objects will be reported.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

*Description* To indicate the recognition process status of the sensor due to resource limitations.

kNormal 0x00 The performance of the sensor is enough to process all recognized

kPreLimits 0x01 The performance of the sensor is close to the limits to process all recognized entities.

recognized entities.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

25 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kLimited 0x02 The performance of the sensor is not enough to process all

kUnknown 0x03 The performance status of the sensor is unknown.

<span id="page-24-2"></span>entities. If additional entities would have been in the environment the

sensor would have processed additional entities.

0x04 Reported data are from the sensor in a restricted view and

*Range / Symbol Limit Description*

kUnknown 0x07 Datat quality is unknown.

kReduceInViewAnd Performance

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-24-0"></span>**9.1.6 RecognizedStatus**

**[SWS\_ADI\_00105]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-24-1"></span>**9.1.7 TrackingMotionModel**

**[SWS\_ADI\_00106]**{DRAFT} d

*Name* RecognizedStatus *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

<span id="page-25-2"></span>*Name* TrackingMotionModel *Kind* TYPE\_REFERENCE

*Description* The motion model for tracking moving objects.

kConstantVelocity 0x00 Motion model uses constant velocity. kConstantAcceleration 0x01 Motion model uses constant acceleration. kConstantTurnRate 0x02 Motion model uses constant turn rate.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

*Description* To identify the applied motion type in the message, i.e. absolute or relative motion values.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

*Range / Symbol Limit Description*

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00107]**{DRAFT} d

<span id="page-25-3"></span>*Name* MotionType

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-25-1"></span>**9.1.9 ColourModelType**

**[SWS\_ADI\_00108]**{DRAFT} d

*Derived from* uint8\_t

*Name* ColourModelType *Kind* TYPE\_REFERENCE

*Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

kRelativeValues 0x00 Relative motion values are used. kAbsoluteValues 0x01 Absolute motion values are used.

*Description* To identify the applied colour model in the service.

kGrey 0x00 Grey scale - 1 colour value is used for grey value.

kRGB 0x01 Red, green, blue - 3 colour values are used for the values for red, green, blue. kHSV 0x02 Hue, saturation, value - 3 colour values are used for the values for

> <span id="page-25-4"></span>hue, saturation, value. 5

26 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Range / Symbol Limit Description*

<span id="page-25-0"></span>**9.1.8 MotionType**

4 kLUV 0x03 Luminance and colour coordinates U, V - 3 colour values are used for

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

kColourList 0x04 Each value reference a pre-defined colour - 1 colour value.

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00109]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE *Subelements* Begin float

<span id="page-26-1"></span>**9.1.11 RangeAmbiguityDomain**

*Kind* STRUCTURE *Subelements* Begin float

*Name* RangeAmbiguityDomain

<span id="page-26-2"></span>**9.1.12 AngleAzimuthAmbiguityDomain**

**[SWS\_ADI\_00110]**{DRAFT} d

*Derived from* -

**[SWS\_ADI\_00111]**{DRAFT} d

<span id="page-26-0"></span>**9.1.10 RadialVelocityAmbiguityDomain**

*Name* RadialVelocityAmbiguityDomain

<span id="page-26-3"></span>End float

<span id="page-26-4"></span>End float

*Description* The range of the ambiguity domain. m

*Description* The Doppler ambiguity caused by under sampling. m/s

c*[\(RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

c*[\(RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

27 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

the values for hue, saturation, value.

*Name* AngleAzimuthAmbiguityDomain

<span id="page-27-0"></span>**9.1.13 AngleElevationAmbiguityDomain**

*Name* AngleElevationAmbiguityDomain

<span id="page-27-4"></span>End float

<span id="page-27-2"></span>{rad,rad}.

*Description* To identify the related interface of the service.

kFLIandDLI 0x03 Feature level and detection level interfaces. kPMOI 0x04 Potential Moving Objects Interface.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

28 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kObjectLevelInterfaces 0x00 Object level interfaces. kFeatureLevelInterface 0x01 Feature level interface. kDetectionLevelInterface 0x02 Detection level interface.

kRDOI 0x05 Road Objects Interface. kSOI 0x06 Static Objects Interface.

*Range / Symbol Limit Description*

kAll 0x07 All interfaces.

<span id="page-27-3"></span>End float

{rad,rad}

c*[\(RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

c*[\(RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Description* The azimuth angle of the ambiguity domain is defined by {begin} and {end}. The unit is

*Description* The elevation angle of the ambiguity domain is defined by {begin} and {end}.The unit is

*Kind* STRUCTURE *Subelements* Begin float

*Derived from* -

**[SWS\_ADI\_00112]**{DRAFT} d

*Derived from* -

<span id="page-27-1"></span>**9.1.14 ScopeOfInterfaces**

**[SWS\_ADI\_00113]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Name* ScopeOfInterfaces *Kind* TYPE\_REFERENCE

*Kind* STRUCTURE *Subelements* Begin float

<span id="page-28-0"></span>**9.1.15 VehicleCoordinateSystemType**

*Kind* TYPE\_REFERENCE

<span id="page-28-5"></span>*Name* VehicleCoordinateSystemType

*Range / Symbol Limit Description*

<span id="page-28-3"></span>y float

<span id="page-28-4"></span>y float

z float (optional)

refering data type.

z float (optional)

*Description* Defines the reference vehicle coordinate system for the interfaces of the sensor.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

*Description* Represents a 3 dimension vector, the unit will be vary according to the refering data type.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

*Description* Represents Error value in 3 dimension vector, the unit will be vary according to the

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

29 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kRearAxle 0x00 Use vehicle rear axle coordinate system. kRoadLevel 0x01 Use vehicle road level coordinate system.

**[SWS\_ADI\_00114]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00115]**{DRAFT} d

*Name* Point3D *Kind* STRUCTURE *Subelements* x float

*Derived from* -

<span id="page-28-2"></span>**9.1.17 Point3DError**

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00116]**{DRAFT} d

*Derived from* -

*Name* Point3DError *Kind* STRUCTURE *Subelements* x float

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-28-1"></span>**9.1.16 Point3D**

<span id="page-29-0"></span>**9.1.18 Orientation3D**

**[SWS\_ADI\_00117]**{DRAFT} d

*Derived from* -

*Name* Orientation3D *Kind* STRUCTURE *Subelements* Yaw float

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-29-1"></span>**9.1.19 Orientation3DError**

**[SWS\_ADI\_00118]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00119]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE *Subelements* Azimuth float

<span id="page-29-2"></span>**9.1.20 VanishingPointDirection2DSpheric**

*Name* VanishingPointDirection2DSpheric

Elevation float

*Name* Orientation3DError *Kind* STRUCTURE *Subelements* Yaw float

<span id="page-29-3"></span>Pitch float Roll float

<span id="page-29-4"></span>Pitch float Roll float

refering data type.

*Description* Represents a 3 dimension vector {yaw, pitch,roll}, the unit will be vary according to the

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

*Description* Represents Error value in 3 dimension vector {yaw, pitch, roll}, the unit will be vary

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-29-5"></span>5

30 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

according to the refering data type.

4 *Description* A set of lines in the image plane that corresponds to a set of parallel surface lines in the

point {azimuth, elevation}.The unit is {rad,rad}.

*Description* Uncertainty of the Vanishing point {azimuth, elevation},using Error value.The unit is

<span id="page-30-4"></span>OriginPositionError [Point3DError](#page-28-4) (optional)

OriginOrientationError [Orientation3DError](#page-29-4) (optional)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

31 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

OriginOrientation [Orientation3D](#page-29-3)

*Description* Sensor Mounting information in vehicle coordinate system.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-30-0"></span>**9.1.21 VanishingPointDirection2DSphericError**

*Name* VanishingPointDirection2DSphericError

<span id="page-30-3"></span>Elevation float

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

{rad,rad}.

**[SWS\_ADI\_00120]**{DRAFT} d

*Derived from* -

<span id="page-30-1"></span>**9.1.22 SensorMountingInfo**

**[SWS\_ADI\_00121]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-30-2"></span>**9.1.23 VanishingPointInfo**

**[SWS\_ADI\_00122]**{DRAFT} d

*Name* SensorMountingInfo *Kind* STRUCTURE

*Subelements* OriginPosition [Point3D](#page-28-3)

*Kind* STRUCTURE *Subelements* Azimuth float

3D world space converges to a common point in the image space known as the Vanishing

*Name* VanishingPointInfo *Kind* STRUCTURE

*Derived from* -

<span id="page-31-0"></span>**9.1.24 HeaderBasic**

**[SWS\_ADI\_00123]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-31-1"></span>**9.1.25 HeaderBasicDetection**

**[SWS\_ADI\_00124]**{DRAFT} d

*Name* HeaderBasicDetection *Kind* STRUCTURE *Subelements* VersionID [Version](#page-22-5)

*Name* HeaderBasic *Kind* STRUCTURE *Subelements* VersionID [Version](#page-22-5)

*Subelements* VPDirection [VanishingPointDirection2DSpheric](#page-29-5)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-31-2"></span>SensorID uint8\_t

TimeStampP uint64\_t

Qualifier [DataQualifier](#page-23-4)

*Description* Represents the basic info of message header.

SensorID uint8\_t

TimeStampM uint64\_t

IterfaceID [InterfaceID](#page-23-2) (optional)

InterfaceID [InterfaceID](#page-23-2) (optional)

CycleCounter uint8\_t (optional) ItfCycleTime uint32\_t (optional)

ItfCycleTimeV [InterfaceCycleTimeVariation](#page-23-3) (optional)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

5

32 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

5

*Description* Represents the vanishing point info.

<span id="page-31-3"></span>VPError [VanishingPointDirection2DSphericError](#page-30-3) (optional)

4

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-32-2"></span>VehicleCoordinateST [VehicleCoordinateSystemType](#page-28-5)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-32-3"></span>VehicleCoordinateST [VehicleCoordinateSystemType](#page-28-5)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

33 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

ColourModelType [ColourModelType](#page-25-4) (optional)

TMModel [TrackingMotionModel](#page-25-2) (optional)

Motion [MotionType](#page-25-3)

*Description* Represents the basic info of potential moving object message.

ItfCycleTimeV [InterfaceCycleTimeVariation](#page-23-3) (optional)

ItfCycleTime uint32\_t (optional)

Qualifier [DataQualifier](#page-23-4)

*Description* Represents the basic info of service header.

*Derived from* -

<span id="page-32-0"></span>**9.1.26 PMOHeader**

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00125]**{DRAFT} d

*Derived from* -

<span id="page-32-1"></span>**9.1.27 GeneralHeader**

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00126]**{DRAFT} d

*Name* GeneralHeader *Kind* STRUCTURE *Subelements* Basic [HeaderBasic](#page-31-2)

*Description* Represents the Genreal header infomation.

*Name* PMOHeader *Kind* STRUCTURE *Subelements* Basic [HeaderBasic](#page-31-2)

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

4

<span id="page-33-0"></span>**9.1.28 MeasurementStatus**

**[SWS\_ADI\_00200]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-33-1"></span>**9.1.29 ReferencePoints**

**[SWS\_ADI\_00201]**{DRAFT} d

*Derived from* uint8\_t

<span id="page-33-2"></span>*Name* ReferencePoints *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description* kFrontLeftTop 0x00 Front Left Top. kFrontMidwidthTop 0x01 Front Midwidth Top. kFrontRightTop 0x02 Front Right Top. kMidsideLeftTop 0x03 Midside Left Top. kMidsideMidwidthTop 0x04 Midside Midwidth Top. kMidside Right Top. 0x05 Midside Right Top. kRearLeftTop 0x06 Rear Left Top. kRearMidwidthTop 0x07 Rear Midwidth Top. kRearRightTop 0x08 Rear Right Top. kFrontLeftMidheight 0x09 Front Left Midheight. kFrontMidwidthMidheight 0x0A Front Midwidth Midheight. kFrontRightMidheight 0x0B Front Right Midheight. kMidsideLeftMidheight 0x0C Midside Left Midheight. kMidsideMidwidthMidheight 0x0D Midside Midwidth Midheight. kMidsideRightMidheight 0x0E Midside Right Midheight.

<span id="page-33-3"></span>*Name* MeasurementStatus *Kind* TYPE\_REFERENCE

*Description* Represent the measurement Status. *Range / Symbol Limit Description*

kMeasured 0x00 The tracked object is measured. kNew 0x01 The tracked object is new. kPredicted 0x02 The result is by predicted.

kPartiallyMeasured 0x03 The tracked object is partically measured. kInvalid 0x04 The measurement result is invalid.

*Description* Represent outer edges of the recognized object's bounding box.

kPredictedOccluded 0x05 Tracked object is temporarily occluded by another entity.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

5

34 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

4

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

35 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kRearLeftMidheight 0x0F Rear Left Midheight. kRearMidwidthMidheight 0x10 Rear Midwidth Midheight. kRearRightMidheight 0x11 Rear Right Midheight. kFrontLeftBottom 0x12 Front Left Bottom. kFrontMidwidthBottom 0x13 Front Midwidth Bottom. kFrontRightBottom 0x14 Front Right Bottom. kMidsideLeftBottom 0x15 Midside Left Bottom. kMidsideMidwidthBottom 0x16 Midside Midwidth Bottom. kMidsideRightBottom 0x17 Midside Right Bottom. kRearLeftBottom 0x18 Rear Left Bottom. kRearMidwidthBottom 0x19 Rear Midwidth Bottom. kRearRightBottom 0x1A Rear Right Bottom.

kUnknown 0x1B Unkonwn.

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-34-0"></span>**9.1.30 MovementStatus**

**[SWS\_ADI\_00202]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00203]**{DRAFT} d

<span id="page-34-1"></span>**9.1.31 Roadlevel**

<span id="page-34-2"></span>*Name* MovementStatus *Kind* TYPE\_REFERENCE

*Description* Represent the relevance to ego vehicle road level.

*Range / Symbol Limit Description*

kUnknow 0x00 The status is unknow. kStoppedMoving 0x01 The object stopped moving. kStationary 0x02 The object is stationary. kMoving 0x03 The object is moving.

<span id="page-35-2"></span>*Name* Roadlevel

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00204]**{DRAFT} d

*Name* DimensionBox *Kind* STRUCTURE *Subelements* Length float

<span id="page-35-0"></span>**9.1.32 DimensionBox**

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-35-1"></span>**9.1.33 DimensionBoxError**

**[SWS\_ADI\_00205]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Name* DimensionBoxError *Kind* STRUCTURE *Subelements* Length float

*Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Description* Represent the relevance to ego vehicle road level.

kEgoRoadLevel 0x01 The object is on the same road level of the ego vehicle. kRoadLevelAbove 0x02 The object is above the road level of the ego vehicle . kRoadLevelBelow 0x03 The object is below the road level of the ego vehicle .

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

kUnknown 0x00 The road level is unknown.

<span id="page-35-3"></span>Width float

<span id="page-35-4"></span>Width float

Height float (optional)

*Description* Represents the Error value of the bounding box, the unit is {m,m,m}.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

36 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

Height float (optional)

*Description* Represents the dimension of the bounding box. The unit is {m,m,m}.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-36-0"></span>**9.1.34 GeometricStructures**

**[SWS\_ADI\_00206]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-36-1"></span>**9.1.35 PMOClassificationType**

<span id="page-36-3"></span>*Name* PMOClassificationType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description* kCar 0x00 Probability type car.

kHeavyTruck 0x01 Probability type heavy truck. kVan 0x02 Probability type van. kBus 0x03 Probability type bus. kTrailer 0x04 Probability type trailer. kSemitrailer 0x05 Probability type semitrailer. kTram 0x06 Probability type tram. kTrain 0x07 Probability type train.

kOtherVehicle 0x08 Probability type unidentified vehicle.

kMotorbike 0x09 Probability type motorbike. kAnimal 0x0A Probability type animal. kBicycle 0x0B Probability type bicycle. kTricycle 0x0C Probability type tricycle. kPedestrian 0x0D Probability type pedestrian. kWheelchair 0x0E Probability type wheelchair. kUnknown 0x0F Probability type unknown.

**[SWS\_ADI\_00207]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-36-2"></span>*Name* GeometricStructures *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Description* Represent the geometrical structures that are taken into account in the bounding boxes.

kUnknow 0x02 Geometrical structures including the mirrors or not is unknown.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

37 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kWithoutMirrors 0x00 Geometrical structures don't include the mirrors. kWithMirrors 0x01 Geometrical structures include the Mirrors.

*Description* Represents the potentially moving object classification probability type.

<span id="page-37-0"></span>**9.1.36 LightStatus**

**[SWS\_ADI\_00208]**{DRAFT} d

<span id="page-37-3"></span>*Name* LightStatus

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00209]**{DRAFT} d

<span id="page-37-2"></span>*Name* LightType

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Kind* TYPE\_REFERENCE

*Description* Represents the light classification. *Range / Symbol Limit Description*

kLeftFlashLight 0x00 Vehicle's left flash light. kRightFlashLight 0x01 Probability type heavy truck. kHazardFlashLight 0x02 Vehicle's hazard flash light. kLeftBrakeLight 0x03 Vehicle's left break light. kRightBrakeLight 0x04 Vehicle's right break light. kCentreBrakeLight 0x05 Vehicle's centre break light.

kUnknown 0x09 Light type unknown.

kLeftOtherLight 0x06 Vehicle's left light (no flash or break light). kRightOtherLight 0x07 Vehicle's right light (no flash or break light).

kCentreOtherLight 0x08 Vehicle's light not on the left or right site (no flash or break light).

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

38 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-37-1"></span>**9.1.37 LightType**

*Kind* TYPE\_REFERENCE

*Description* Represents the status of an object's light.

kFlash 0x02 Light status is cyclic flashing. kBrake 0x03 Light status indicates braking. kWarning 0x04 Light status indicates warning. kOther 0x06 Light status could not be determined.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

*Range / Symbol Limit Description* kOff 0x00 ight status is off. kOn 0x01 Light status is on.

<span id="page-38-0"></span>**9.1.38 PersonPoseType**

**[SWS\_ADI\_00210]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-38-1"></span>**9.1.39 ObjectLaneAssociation**

*Name* ObjectLaneAssociation *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

kEgoLine 0x00 Object is in ego lane.

**[SWS\_ADI\_00211]**{DRAFT} d

*Derived from* uint8\_t

*Name* PersonPoseType *Kind* TYPE\_REFERENCE

*Description* Represents the person pose possibility type.

kHead 0x00 The person head pose. kUpperBody 0x01 The person upper body pose.

kUnknown 0x0C The person pose is unknown.

*Description* Represents an association of the object to neighbouring lanes

kLeftHand 0x02 Described angles are measured between the normal to the hand palm

kRightHand 0x03 Described angles are measured between the normal to the hand palm

kLeftLowerArm 0x04 Described angles are measured between long axis of the left lower

kRightLowerArm 0x05 Described angles are measured between long axis of the right lower

kRightUpperLeg 0x06 Described angles are measured between long axis of the right upper

kLeftLowerLeg 0x07 Described angles are measured between long axis of the left lower leg

kRightLowerLeg 0x08 Described angles are measured between long axis of the right lower

kLeftLowerLeg 0x09 Described angles are measured between long axis of the left lower leg

kLeftFoot 0x0A Described angles are measured between long axis of the left foot

kRightFoot 0x0B Described angles are measured between long axis of the right foot

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-38-3"></span>5

39 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-38-2"></span>relative to the ego-vehicle axis system.

relative to the ego-vehicle axis system.

arm relative to the ego-vehicle axis system.

arm relative to the ego-vehicle axis system.

leg relative to the ego-vehicle axis system.

leg relative to the ego-vehicle axis system.

relative to the ego-vehicle axis system.

relative to the ego-vehicle axis system.

relative to the ego-vehicle axis system.

relative to the ego-vehicle axis system.

*Range / Symbol Limit Description*

4

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

kEgoRightLane 0x03 Object is located between ego and right neighbouring lane. kEgoLeftLane 0x04 Object is located between ego and left neighbouring lane.

kLeftNeighbouringLane 0x01 Object is in left neighbouring lane. kRightNeighbouringLane 0x02 Object is in right neighbouring lane.

kUnknown 0x05 Object's lane association is unknown.

<span id="page-39-3"></span>RightEdgeLeftLane float

<span id="page-39-4"></span>RightEdgeLeftLane float

*Description* Represents the Error value of the angles to object edge to lane. The unit is {rad,rad}.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

40 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Description* Represents the Angles to object edge to lane. The unit is {rad,rad}.

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-39-0"></span>**9.1.40 Angle2ObjectEdge2Line**

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00213]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-39-2"></span>**9.1.42 PercentageSideLane**

**[SWS\_ADI\_00214]**{DRAFT} d

<span id="page-39-1"></span>**9.1.41 Angle2ObjectEdge2LineError**

*Name* Angle2ObjectEdge2LineError

*Subelements* LeftEdgeRightLane float

*Name* Angle2ObjectEdge2Line

*Subelements* LeftEdgeRightLane float

**[SWS\_ADI\_00212]**{DRAFT} d

*Derived from* -

*Name* PercentageSideLane *Kind* STRUCTURE *Subelements* Left uint\_16

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-40-0"></span>**9.1.43 PMObjectDynamics**

**[SWS\_ADI\_00215]**{DRAFT} d

*Derived from* -

<span id="page-40-1"></span>**9.1.44 ObjectStatus**

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00216]**{DRAFT} d

*Name* PMObjectDynamics *Kind* STRUCTURE

*Subelements* PMORPs [ReferencePoints](#page-33-2) (optional)

<span id="page-40-3"></span>PMOPosition [Point3D](#page-28-3)

PMOVelocity [Point3D](#page-28-3)

*Description* Represents the dynamics of the possible moving objects.

PMOPositionError [Point3DError](#page-28-4) PMOrientation [Orientation3D](#page-29-3) (optional)

KinematicPoint [Point3D](#page-28-3) (optional) KPError [Point3DError](#page-28-4) (optional) KPOrientation float (optional) KPOrentationError float (optional) PMORoadLevel [Roadlevel](#page-35-2) (optional)

<span id="page-40-2"></span>Right uint\_16

*Description* Represents the percentage value of the object width in the corresponding {left, right} lane.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

PMOrientationError [Orientation3DError](#page-29-4) (optional)

PMOVelocityError [Point3DError](#page-28-4) (optional) PMOAcceleration [Point3D](#page-28-3) (optional)

PMOAccelerationError [Point3DError](#page-28-4) (optional)

PMOMovementStatus [MovementStatus](#page-34-2) (optional)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

41 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Name* ObjectStatus *Kind* STRUCTURE

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-41-0"></span>**9.1.45 PMOBoundingBox**

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-41-1"></span>**9.1.46 PMOTypeCertainty**

*Derived from* -

**[SWS\_ADI\_00218]**{DRAFT} d

*Name* PMOTypeCertainty *Kind* STRUCTURE

*Subelements* ExistenceProbability uint\_16

**[SWS\_ADI\_00217]**{DRAFT} d

*Name* PMOBoundingBox *Kind* STRUCTURE

*Subelements* BoxDimension [DimensionBox](#page-35-3)

*Subelements* ObjectID uint\_16 (optional)

Age uint\_64

*Description* Represents the dynamics of the possible moving objects.

<span id="page-41-2"></span>GroupingObjectID uint\_8 (optional)

PMOMeasurementSatus MeasurementSatus

<span id="page-41-3"></span>BoxError [DimensionBoxError](#page-35-4) (optional) GroundClearance float (optional)

*Description* Represents the bounding box information of the possible moving objects.

<span id="page-41-4"></span>NoValidClassification uint\_8

PMOCertaintyList [PMOCertaintyVector](#page-42-3)

5

42 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

IncludedGeometricStructures [GeometricStructures](#page-36-2) (optional)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

Observation uint\_32 (optional) TrackQuality uint\_16 (optional)

4

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

*Description* Represents the certainty information regarding possible moving object types list.

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00219]**{DRAFT} d

*Derived from* -

*Name* PMOCertainty *Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-42-1"></span>**9.1.48 PMOCertaintyVector**

**[SWS\_ADI\_00220]**{DRAFT} d

*Kind* VECTOR *Subelements* [PMOCertainty](#page-42-4)

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00221]**{DRAFT} d

*Derived from* -

<span id="page-42-2"></span>**9.1.49 Light**

*Name* PMOCertaintyVector

*Description* Represents a list of PMOCertainty.

*Subelements* PMOClassificationType [PMOClassificationType](#page-36-3)

<span id="page-42-4"></span><span id="page-42-3"></span>PMOTypeProbabilityValue float

*Description* Represents the certainty information regarding a possible moving object type.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

43 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-42-0"></span>**9.1.47 PMOCertainty**

*Name* Light

*Derived from* -

<span id="page-43-0"></span>**9.1.50 LightVector**

<span id="page-43-1"></span>**9.1.51 PMOLights**

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00222]**{DRAFT} d

<span id="page-43-4"></span>*Name* LightVector *Kind* VECTOR *Subelements* [Light](#page-43-3) *Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00223]**{DRAFT} d

*Derived from* -

<span id="page-43-2"></span>**9.1.52 Pose**

*Name* PMOLights *Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00224]**{DRAFT} d

*Subelements* noValidPMOLights uint\_8

<span id="page-43-5"></span>PMOLightList [LightVector](#page-43-4)

*Description* Represents the lights information of the tracked object.

*Description* Represents a list of light.

*Subelements* PMOLightType [LightType](#page-37-2)

<span id="page-43-3"></span>PMOLightStatus [LightStatus](#page-37-3)

*Description* Represents the light information including light type and light status.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

44 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Name* Pose *Kind* STRUCTURE

*Derived from* -

<span id="page-44-0"></span>**9.1.53 PoseVector**

**[SWS\_ADI\_00225]**{DRAFT} d

<span id="page-44-1"></span>**9.1.54 PMOPersonPose**

*Derived from* -

**[SWS\_ADI\_00227]**{DRAFT} d

<span id="page-44-2"></span>**9.1.55 LaneInfo**

**[SWS\_ADI\_00226]**{DRAFT} d

*Name* PMOPersonPose *Kind* STRUCTURE

*Subelements* noValidPersonPoses uint\_8

<span id="page-44-4"></span>*Name* PoseVector *Kind* VECTOR *Subelements* [Pose](#page-44-3) *Derived from* -

*Description* Represents a list of Pose.

*Subelements* PoseType [PersonPoseType](#page-38-2)

<span id="page-44-3"></span>PersonPoseInfo [Orientation3D](#page-29-3)

*Description* Represents the Pose information including pose type and pose status.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-44-5"></span>Poselist [PoseVector](#page-44-4)

*Description* Represents the poses information of the tracked person.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

45 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

PoseError [Orientation3DError](#page-29-4) (optional)

*Name* LaneInfo *Kind* STRUCTURE

*Derived from* -

<span id="page-45-0"></span>**9.1.56 MotionInfo**

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00228]**{DRAFT} d

*Derived from* -

<span id="page-45-1"></span>**9.1.57 PMObject**

*Name* MotionInfo *Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00229]**{DRAFT} d

*Name* PMObject *Kind* STRUCTURE

*Subelements* PMObjectInfo [ObjectStatus](#page-41-2)

*Subelements* AngularPositionA float

<span id="page-45-3"></span>angularVelocityA float

*Description* Represents the motion related information.

*Subelements* LaneAssociation [ObjectLaneAssociation](#page-38-3)

*Description* Represents the lane related information.

<span id="page-45-2"></span>Angles [Angle2ObjectEdge2Line](#page-39-3) (optional)

Percentage [PercentageSideLane](#page-40-2) (optional)

AngleError [Angle2ObjectEdge2LineError](#page-39-4) (optional)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-45-4"></span>ObjectDynamics [PMObjectDynamics](#page-40-3)

ObjectBoundingBox [PMOBoundingBox](#page-41-3) (optional) ObjectTypeCertainty [PMOTypeCertainty](#page-41-4) ObjectLights [PMOLights](#page-43-5) (optional) PersonPoses [PMOPersonPose](#page-44-5) (optional) LaneInforation [LaneInfo](#page-45-2) (optional) PMOMotionInfo [MotionInfo](#page-45-3) (optional)

5

46 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

5

4

*Description* Represents the possible moving objects tracked by a camera,radar, lidar or Ultrasonic.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

ScaleChange float (optional) EntityRCS float (optional)

*Derived from* -

<span id="page-46-0"></span>**9.1.58 PMObjectVector**

*Derived from* -

<span id="page-46-1"></span>**9.1.59 PMObjects**

**[SWS\_ADI\_00230]**{DRAFT} d

<span id="page-46-2"></span>*Name* PMObjectVector *Kind* VECTOR *Subelements* [PMObject](#page-45-4)

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00231]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Name* PMObjects *Kind* STRUCTURE

*Subelements* PMOHeader [PMOHeader](#page-32-2)

<span id="page-46-3"></span>PMOCap uint\_16 (optional)

PMObjectList [PMObjectVector](#page-46-2)

NoValidPMO uint\_16

Ultrasonic sensor.

PMOStatus [RecognizedStatus](#page-24-2) (optional)

*Description* Represents the possible moving object informaiton provided by a camera,lidar, radar or

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

47 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Description* Represents a list of PMO.

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

EntityLidarReflectivity float (optional)

4

<span id="page-47-0"></span>**9.1.60 RoadType**

**[SWS\_ADI\_00300]**{DRAFT} d

<span id="page-47-4"></span>*Name* RoadType

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-47-1"></span>**9.1.61 RoadSurfaceType**

**[SWS\_ADI\_00301]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-47-2"></span>**9.1.62 RoadConditionType**

**[SWS\_ADI\_00302]**{DRAFT} d

<span id="page-47-3"></span>*Name* RoadSurfaceType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description* kRomanRoad 0x00 Roman Road. kOffRoad 0x01 Off the road. kFlat 0x02 Flat surface. kBumpy 0x03 Bumpy surface.

kUnknown 0x04 Surface type is unknown.

*Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Description* To identify the ego-vehicle relevant type of the road.

kUnknown 0x04 Represents the road type unknown.

*Description* To identify the ego-vehicle relevant type of the road surface.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

48 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kHighway 0x00 Represents the highway. kRural 0x01 Represents the rural road. kCity 0x02 Represents the city road. kOffRoad 0x03 Represents off the road.

<span id="page-48-1"></span>*Name* RoadConditionType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description* kDry 0x00 Dry Road. kWet 0x01 Wet road. kSnow 0x02 Snow road. kIce 0x03 Ice Road.

*Description* To identify the ego-vehicle relevant type of the road surface.

*Description* To identify the ego-vehicle relevant type of the road surface.

kCentreLineDashedMarking 0x01 The centre line road marking is dashed. kEdgeLineDashedMarking 0x02 The edge line road marking is dashed. kTriangular 0x03 The road marking is a line of triangles.

kSolid 0x00 The road marking is solid. It could also be a stop line.

kDoubleLineSolid 0x04 The road marking has two lines and the most inner line (w.r.t. the

kCentreLineDoubleLineDashed 0x05 The centre line road marking has two lines and the most inner line

kMultipleLineSolid 0x06 The road marking has more than two lines and the most inner line

kEdgeLineMultipleLineDashed 0x08 The edge line road marking has more than two lines and the most

kAttentionMarker 0x0A The road marking is an attention marker e.g. US, China and Japan.

5

49 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kBottsDotsCatsEyes 0x09 The road marking consists of Botts' dots or cats' eyes.

kZebraCrossing 0x0F The road marking is a zebra crossing / continental / ladder.

kHatched 0x0B The edge line road marking is dashed. kBox 0x0C The road marking of a junction. kColouredArea 0x0D The road marking is a coloured area. kArrow 0x0E The road marking is an arrow.

<span id="page-48-2"></span>ego-vehicle) is solid.

(w.r.t. the ego-vehicle) is dashed.

0x07 The centre line road marking has more than two lines and the most inner line (w.r.t. the ego-vehicle) is dashed.

inner line (w.r.t. the ego-vehicle) is dashed.

(w.r.t. the ego-vehicle) is solid.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

kUnknown 0x04 Road Condition is unknown.

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-48-0"></span>**9.1.63 RoadMarkingType**

**[SWS\_ADI\_00303]**{DRAFT} d

*Derived from* uint8\_t

kCentreLineMultipleLine

Dashed

*Name* RoadMarkingType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

4 kGenericSymbol 0x10 The edge line road marking has more than two lines and the most

kTShapeMarkingBegin 0x14 The road marking is a parking T-shape beginning parking line. kTShapeMarkingEnd 0x15 The road marking is a parking T-shape ending parking line. kIShapeMarkingBegin 0x16 The road marking is a parking I-shape beginning parking line. kIShapeMarkingEnd 0x17 The road marking is a zebra crossing / continental / ladder. kLShapeMarkingBegin 0x18 The road marking is a parking L-shape beginning parking line. kLShapeMarkingEnd 0x19 The road marking is a parking L-shape ending parking line. kNets 0x1A The road marking is a net, i.e. a non-stopping area.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

kStraightLeft 0x03 Arrow is straight left and has an estimated direction of +pi/2 rad to +90. kStraightRight 0x04 Arrow is straight right and has an estimated direction of -pi/2 rad to -90.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

50 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kTrafficSignOnLane 0x11 The road marking is a traffic sign. kGenericLine 0x12 The road marking is a generic line. kParkingArea 0x13 The edge line road marking is dashed.

kUnknown 0x1B The road marking is unknown.

*Description* To identify estimated direction of the displayed arrow.

kForeward 0x00 Arrow has an estimated direction of 0 rad to 0. kLeft 0x01 Arrow has an estimated direction of +pi/2 rad to +90. kRight 0x02 Arrow has an estimated direction of -pi/2 rad to -90.

kTurningPointLeft 0x05 Arrow has an estimated direction of +pi/2 rad to +180. kTurningPointRight 0x06 Arrow has an estimated direction of -pi/2rad to -180. k45DegLeft 0x07 Arrow has an estimated direction of +pi/4 rad to +45. k45DegRight 0x08 Arrow has an estimated direction of -pi/4 rad to -45.

*Range / Symbol Limit Description*

kNoArrow 0x09 No arrow is present.

kUnknown 0x0A The arrow direction is unknown.

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-49-0"></span>**9.1.64 ArrowDirection**

**[SWS\_ADI\_00304]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-49-1"></span>*Name* ArrowDirection *Kind* TYPE\_REFERENCE

inner line (w.r.t. the ego-vehicle) is dashed.

<span id="page-50-0"></span>**9.1.65 SignType**

**[SWS\_ADI\_00305]**{DRAFT} d

<span id="page-50-2"></span>*Name* SignType

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00306]**{DRAFT} d

<span id="page-50-3"></span>*Name* SignValueUnit *Kind* TYPE\_REFERENCE

*Derived from* uint8\_t

<span id="page-50-1"></span>**9.1.66 SignValueUnit**

*Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description* kStopSign 0x00 Stop sign. kYieldSign 0x01 Yield sign. kSpeedLimitSign 0x02 Speed limit sign.

kGreenArrowSign 0x04 Green Arrow Sign. kHeightLimitSign 0x05 Height limit sign.

kUnknown 0x07 The Sign type is unknown.

*Description* To identify the value unit of the linked sign.

*Range / Symbol Limit Description* kKilometrePerHour 0x00 Kilometre per hour kMilePerHour 0x01 Mile per hour kMeter 0x02 Meter kKilometre 0x03 Kilometre kFeet 0x04 Feet kMile 0x05 Mile kMetricTon 0x06 Metric Ton kShortTon 0x07 Short Ton kLongTon 0x08 LongTon. kMinute 0x09 Minute kHour 0x0A Hour Day 0x0B Day kWeekday 0x0C Weekday

*Description* To identify the type of the sign as main traffic sign or road marking.

kNoMainSign 0x03 No main sign, only supplementary signs.

kEmptySign 0x06 Sign may be a changeable traffic sign without displaying a traffic sign symbol.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

5

51 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

4

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

*Description* To identify the type of connection of at least two road markings, polylines or polynomials.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_-](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

52 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kMerge 0x00 The connection of road markings is a merge of road markings. kSplit 0x01 The connection of road markings is a split of road markings. kInterconnection 0x02 The connection of road markings is an interconnection of road markings. kExtension 0x03 The connection of road markings is an extension of two road markings.

kPercentage 0x0D Percentage kUnknown 0x0E Unknown.

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-51-0"></span>**9.1.67 ConnectionType**

*[00014\)](#page-0-0)*

**[SWS\_ADI\_00307]**{DRAFT} d

*Derived from* uint8\_t

<span id="page-51-1"></span>**9.1.68 PolynomialCoefficient**

**[SWS\_ADI\_00308]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Name* PolynomialCoefficient *Kind* STRUCTURE *Subelements* C0 float

> <span id="page-51-3"></span>C1 float C2 float C3 float

*Description* Calculated coefficient. (m, 1, 1/m, 1/m2)

<span id="page-51-2"></span>*Name* ConnectionType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

kUnknown 0x04 The connection type is unknown.

<span id="page-52-0"></span>**9.1.69 RoadBoundaryProperties**

*Kind* STRUCTURE

*Name* RoadBoundaryProperties

*Subelements* ColourValueList [ColourValueVector](#page-57-3)

<span id="page-52-3"></span>End float

<span id="page-52-4"></span>End float

*Description* Valid range of the polynomial [x Start, x End].(m, m)

<span id="page-52-5"></span>ColourConfidence [ProPercentage](#page-55-3) (optional)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

*Description* Supported range of the polynomial [x Start, x End] covered with measured points.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

53 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Description* Road Boundary Colour information, only relevant to Camera.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00309]**{DRAFT} d

*Derived from* -

<span id="page-52-1"></span>**9.1.70 PolynomialRange**

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-52-2"></span>**9.1.71 SupportedDataRange**

**[SWS\_ADI\_00312]**{DRAFT} d

*Derived from* -

*Name* SupportedDataRange

*Kind* STRUCTURE *Subelements* Start float

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00311]**{DRAFT} d

*Name* PolynomialRange *Kind* STRUCTURE *Subelements* Start float

<span id="page-53-0"></span>**9.1.72 InterpolationMethod**

**[SWS\_ADI\_00313]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-53-1"></span>**9.1.73 VertexPointConfidence**

*Kind* STRUCTURE *Subelements* Vpcx float

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-53-2"></span>**9.1.74 RoadBoundaryType**

**[SWS\_ADI\_00315]**{DRAFT} d

*Derived from* uint8\_t

*Name* RoadBoundaryType *Kind* TYPE\_REFERENCE

*Description* Indicated the type of the road boundary. *Range / Symbol Limit Description*

*Name* VertexPointConfidence

**[SWS\_ADI\_00314]**{DRAFT} d

*Derived from* -

<span id="page-53-4"></span>*Name* InterpolationMethod *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Description* To identify the type of connection of at least two road markings, polylines or polynomials.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

kLinear 0x00 Linear interpolation between two sequential points. kSpline 0x01 Spline interpolation between two sequential points. kCubic 0x02 Cubic interpolation between two sequential points.

kUnknown 0x03 Interpolation Method is unknown.

<span id="page-53-3"></span>Vpcy float Vpcz float

*Description* Measured longitudinal, lateral and vertical distance of the vertex confidence.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-53-5"></span>5

54 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

4

kRoadEdge 0x05 The road boundary is a road edge e.g. grass, vegetation, sand, gravel, soil, etc.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

kGuardrail 0x00 The road boundary is a guardrail. kFence 0x01 The road boundary is a fence.

kBarrier 0x03 The road boundary is a barrier.

kCurb 0x06 The road boundary is a curb stone.

kUnknown 0x08 The Road boundary type is unknown.

*Description* Definition of the road boundary role w.r.t. the ego-vehicle lane.

kHostLeft 0x00 The lane boundary role is left to the ego-vehicle. kHostRight 0x01 The lane boundary role is right to the ego-vehicle.

kNotValid 0x04 The road boundary is not valid as lane boundary.

kUnknown 0x05 The road boundary role is unknown.

kAdjacentLeft 0x02 The lane boundary role is to the left adjacent ego-vehicle lane. kAdjacentRight 0x03 The lane boundary role is to the right adjacent ego-vehicle lane.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

55 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-54-0"></span>**9.1.75 LaneBoundaryRole**

**[SWS\_ADI\_00316]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-54-1"></span>**9.1.76 RoadSurfaceClass**

**[SWS\_ADI\_00318]**{DRAFT} d

<span id="page-54-2"></span>*Name* LaneBoundaryRole *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

kWand 0x02 The road boundary is a wand, a wall, a building, etc.

kUnclassifiedElevated 0x07 The road boundary is an unclassified elevated structure.

kTensionCableSystem 0x04 The road boundary is a tension cable system.

*Name* RoadSurfaceClass *Kind* STRUCTURE

*Derived from* -

<span id="page-55-0"></span>**9.1.77 ProPercentage**

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00319]**{DRAFT} d

*Derived from* float

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-55-1"></span>**9.1.78 RoadSurfaceClassVector**

<span id="page-55-5"></span>*Name* RoadSurfaceClassVector

*Description* Represents a list of Road Surface.

*Subelements* [RoadSurfaceClass](#page-55-4)

**[SWS\_ADI\_00320]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Derived from* -

<span id="page-55-2"></span>**9.1.79 RoadSurfaceCon**

**[SWS\_ADI\_00321]**{DRAFT} d

<span id="page-55-3"></span>*Name* ProPercentage *Kind* TYPE\_REFERENCE

*Description* Represet probability in percentage.

*Subelements* ROSurfaceType [RoadSurfaceType](#page-47-3)

*Description* Represents the road suface type and probability.

<span id="page-55-4"></span>SurfaceProbability [ProPercentage](#page-55-3)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

56 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Name* RoadSurfaceCon *Kind* STRUCTURE

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-56-0"></span>**9.1.80 RoadSurfaceConVector**

*Name* RoadSurfaceConVector

*Description* Represents a list of Road Surface condition.

<span id="page-56-4"></span>NoRoadSurface uint8\_t

*Description* Represents the road suface Information.

ROsurfaceList [RoadSurfaceClassVector](#page-55-5) NoConditionClass uint8\_t (optional) ROsurfaceConList [RoadSurfaceConVector](#page-56-3)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

57 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

SurfaceRoughness float (optional)

*Subelements* [RoadSurfaceCon](#page-56-2)

**[SWS\_ADI\_00322]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00323]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Name* RoadSurface *Kind* STRUCTURE *Subelements* ROType [RoadType](#page-47-4)

*Derived from* -

<span id="page-56-1"></span>**9.1.81 RoadSurface**

*Subelements* ROSurfaceConType [RoadConditionType](#page-48-1)

*Description* Represents the road suface condition and probability.

<span id="page-56-3"></span><span id="page-56-2"></span>RoadConditionProbability [ProPercentage](#page-55-3)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-57-0"></span>**9.1.82 ColourValueVector**

**[SWS\_ADI\_00324]**{DRAFT} d

*Kind* VECTOR *Subelements* float *Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00325]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-57-2"></span>**9.1.84 ROMarkingTVector**

**[SWS\_ADI\_00326]**{DRAFT} d

*Name* ROMarkingT *Kind* STRUCTURE

<span id="page-57-1"></span>**9.1.83 ROMarkingT**

<span id="page-57-3"></span>*Name* ColourValueVector

*Description* Represents a list of Colour Value.

*Subelements* ROMarkingType [RoadMarkingType](#page-48-2)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-57-4"></span>RoadMarkingTypeConfidence [ProPercentage](#page-55-3)

SignTypeConfidence [ProPercentage](#page-55-3) (optional)

ColourValueList [ColourValueVector](#page-57-3) (optional) ColourConfidence [ProPercentage](#page-55-3) (optional)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

58 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

ArrowOrientation float (optional) ArrowDirect [ArrowDirection](#page-49-1) SignT [SignType](#page-50-2) (optional)

SignUnit [SignValueUnit](#page-50-3) (optional)

SignValue float (optional)

*Description* Represents the road marking type Information.

<span id="page-58-3"></span>*Name* ROMarkingTVector

*Description* Represents a list of Road Marking type.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-58-5"></span>ROMarkingTList [ROMarkingTVector](#page-58-3)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0)*

59 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Kind* VECTOR *Subelements* [ROMarkingT](#page-57-4)

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-58-0"></span>**9.1.85 RoadMarkingTypeInfo**

**[SWS\_ADI\_00327]**{DRAFT} d

*Derived from* -

<span id="page-58-1"></span>**9.1.86 ConnectionInfo**

*Derived from* -

<span id="page-58-2"></span>**9.1.87 ConnectionInfoVector**

**[SWS\_ADI\_00329]**{DRAFT} d

*[RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00328]**{DRAFT} d

*Name* ConnectionInfo *Kind* STRUCTURE

*Subelements* Type [ConnectionType](#page-51-2)

*Name* RoadMarkingTypeInfo

*Subelements* NoRoadMarkingType uint8\_t

*Description* Represents the road marking type Information.

<span id="page-58-4"></span>ConnectionID uint8\_t

*Description* Represents the road marking connection information.

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Derived from* -

<span id="page-59-4"></span>*Name* ConnectionInfoVector

*Subelements* [ConnectionInfo](#page-58-4)

*Description* Represents a list of Road marking connection information.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0)*

WidthPolynomialsConfidence [ProPercentage](#page-55-3) (optional)

HeightPolynomialsConfidence [ProPercentage](#page-55-3) (optional)

DataRangeList [SupportedDataRangeVector](#page-59-2) (optional)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0)*

<span id="page-59-2"></span>5

60 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Kind* VECTOR

*Derived from* -

<span id="page-59-0"></span>**9.1.88 PolynomialsInfo**

*Derived from* -

<span id="page-59-1"></span>**9.1.89 SupportedDataRangeVector**

*Name* SupportedDataRangeVector

*Subelements* [SupportedDataRange](#page-52-4)

**[SWS\_ADI\_00331]**{DRAFT} d

*Kind* VECTOR

*Derived from* -

*[RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00330]**{DRAFT} d

*Name* PolynomialsInfo *Kind* STRUCTURE

*Subelements* Coefficient [PolynomialCoefficient](#page-51-3)

*Description* Represents the road marking type Information.

<span id="page-59-3"></span>PolynomialError float (optional) Range [PolynomialRange](#page-52-3) WidthPolynomials float (optional) WidthPolynomialsError float (optional)

HeightPolynomials float (optional) HeightPolynomialsError float (optional)

NoDataRanges uint8\_t (optional)

*[RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-60-3"></span>4

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0)*

<span id="page-60-4"></span>ConnectionList [ConnectionInfoVector](#page-59-4)

PolynomialsList [PolynomialsInfoVector](#page-60-3)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0)*

61 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

NoPolynomials uint8\_t

*Description* Represents the Polynomials related Information.

*Description* Represents a list of supported data range information.

*[RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-60-0"></span>**9.1.90 PolynomialsInfoVector**

**[SWS\_ADI\_00332]**{DRAFT} d

*Kind* VECTOR

*Derived from* -

*[RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-60-1"></span>**9.1.91 Polynomials**

**[SWS\_ADI\_00333]**{DRAFT} d

*Derived from* -

<span id="page-60-2"></span>**9.1.92 VertexPointInfo**

**[SWS\_ADI\_00334]**{DRAFT} d

*[RS\\_ADI\\_00014\)](#page-0-0)*

*Name* Polynomials *Kind* STRUCTURE

*Subelements* NoConnections uint8\_t

*Name* PolynomialsInfoVector

*Subelements* [PolynomialsInfo](#page-59-3)

*Description* Represents a list of polynomials information.

*Name* VertexPointInfo *Kind* STRUCTURE *Subelements* VertexPoint [Point3D](#page-28-3)

*Derived from* -

<span id="page-61-0"></span>**9.1.93 VertexPointInfoVector**

**[SWS\_ADI\_00335]**{DRAFT} d

*Kind* VECTOR

*Derived from* -

*[RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-61-1"></span>**9.1.94 PolylineInfo**

**[SWS\_ADI\_00336]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00014\)](#page-0-0)*

*Name* PolylineInfo *Kind* STRUCTURE *Subelements* NoVertices uint8\_t

*Name* VertexPointInfoVector

*Subelements* [VertexPointInfo](#page-61-2)

*Description* Represents a list of vertex points information.

*Description* Represents the Polyline related Information.

*[RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-61-2"></span>VertexPointError [Point3DError](#page-28-4)

WidthVertex float (optional) WidthVertexError float (optional)

HeightVertex float (optional) HeightVertexError float (optional)

*Description* Represents the vertex point Information.

Confidence [VertexPointConfidence](#page-53-3) (optional)

WidthVertexConfidence [ProPercentage](#page-55-3) (optional)

<span id="page-61-3"></span>HeightVertexConfidence [ProPercentage](#page-55-3) (optional)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0)*

<span id="page-61-4"></span>Vertexpointlist [VertexPointInfoVector](#page-61-3)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0)*

62 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-62-0"></span>**9.1.95 PolylineinfoVector**

**[SWS\_ADI\_00337]**{DRAFT} d

*Kind* VECTOR *Subelements* [PolylineInfo](#page-61-4)

**[SWS\_ADI\_00338]**{DRAFT} d

*Name* Polylines *Kind* STRUCTURE

*Derived from* -

*[RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-62-2"></span>**9.1.97 Roadmarking**

**[SWS\_ADI\_00339]**{DRAFT} d

*Name* Roadmarking *Kind* STRUCTURE

*Subelements* ROStatus [ObjectStatus](#page-41-2)

*Subelements* NoConnections uint8\_t

*Description* Represents the Polylines Information.

*Derived from* -

*[RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-62-1"></span>**9.1.96 Polylines**

<span id="page-62-3"></span>*Name* PolylineinfoVector

*Description* Represents a list of Polyline information.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0)*

<span id="page-62-4"></span>ConnectionList [ConnectionInfoVector](#page-59-4) PInterpolationMethod [InterpolationMethod](#page-53-4)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0)*

PolylineList [PolylineinfoVector](#page-62-3)

<span id="page-62-5"></span>ExistancePro [ProPercentage](#page-55-3)

ROPolylines [Polylines](#page-62-4) (optional)

ROmarkingTypeInfo [RoadMarkingTypeInfo](#page-58-5) ROPolynomialsInfor [Polynomials](#page-60-4) (optional)

5

63 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

NoPolynomials uint8\_t

<span id="page-63-3"></span>4

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-63-4"></span>RecognizedRoadMarkingStatus [RecognizedStatus](#page-24-2) (optional)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

64 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-63-0"></span>**9.1.98 RoadmarkingVector**

**[SWS\_ADI\_00340]**{DRAFT} d

*Kind* VECTOR *Subelements* [Roadmarking](#page-62-5)

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00341]**{DRAFT} d

*Name* Roadmarkings *Kind* STRUCTURE

*Derived from* -

<span id="page-63-1"></span>**9.1.99 Roadmarkings**

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-63-2"></span>**9.1.100 ROBoundaryType**

**[SWS\_ADI\_00342]**{DRAFT} d

*Name* RoadmarkingVector

*Description* Represents the road marking Information.

*Description* Represents a list of road marking object information.

*Subelements* RecognizedRoadMarkingCap uint16\_t (optional)

*Description* Represents the road marking Information.

NoValidRoadMarking uint16\_t ROmarkinglist [RoadmarkingVector](#page-63-3)

*Name* ROBoundaryType *Kind* STRUCTURE

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-64-0"></span>**9.1.101 ROBoundaryTypeVector**

*Name* ROBoundaryTypeVector

*Subelements* [ROBoundaryType](#page-64-2)

**[SWS\_ADI\_00343]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-64-1"></span>**9.1.102 ROBoundaryTypeInfo**

*Name* ROBoundaryTypeInfo *Kind* STRUCTURE

*Subelements* NoRoadBoundaryType uint8\_t

*Description* Represents the road boundary type Information.

**[SWS\_ADI\_00344]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Derived from* -

*Subelements* Type [RoadBoundaryType](#page-53-5)

<span id="page-64-2"></span>RoadBoundaryTypeConfidence [ProPercentage](#page-55-3)

<span id="page-64-3"></span>LaneBoundaryRoleConfidence [ProPercentage](#page-55-3) RBProperties [RoadBoundaryProperties](#page-52-5) (optional)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-64-4"></span>ROBoundaryTypeList [ROBoundaryTypeVector](#page-64-3)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

65 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

Role [LaneBoundaryRole](#page-54-2)

*Description* Represents a list of road boundary type object information.

*Description* Represents the road boundary type Information.

<span id="page-65-0"></span>**9.1.103 RoadBoundaryInfo**

**[SWS\_ADI\_00345]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00346]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-65-2"></span>**9.1.105 RoadBoundaries**

*Derived from* -

**[SWS\_ADI\_00317]**{DRAFT} d

*Name* RoadBoundaries *Kind* STRUCTURE

*Derived from* -

<span id="page-65-1"></span>**9.1.104 RoadBoundaryInfoVector**

*Name* RoadBoundaryInfoVector

*Subelements* [RoadBoundaryInfo](#page-65-3)

*Name* RoadBoundaryInfo *Kind* STRUCTURE

*Subelements* ROBoundaryStatus [ObjectStatus](#page-41-2)

*Description* Represents the road boundary Information.

*Description* Represents a list of road boundary object information.

*Subelements* RecognizedRoadBoundariesCap uint16\_t (optional)

NoValidRoadBoundaries uint16\_t

RoadBoundaryList [RoadBoundaryInfoVector](#page-65-4)

5

66 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-65-3"></span>ExistancePro [ProPercentage](#page-55-3)

<span id="page-65-4"></span>RBPolylines [Polylines](#page-62-4) (optional)

ROBoundaryInfo [ROBoundaryTypeInfo](#page-64-4) RBPolynomialsInfor [Polynomials](#page-60-4) (optional)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-65-5"></span>RecognizedRoadBoundariesStatus [RecognizedStatus](#page-24-2) (optional)

4

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-66-3"></span>RoadSurface [RoadSurface](#page-56-4) (optional) ROmarkings [Roadmarkings](#page-63-4) (optional) ROBoundaries [RoadBoundaries](#page-65-5) (optional)

*Description* Represents the road object informaiton provided by a camera,lidar, radar or Ultrasonic

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

5

67 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Description* Represents the road boundaries Information.

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00310]**{DRAFT} d

*Name* RObjects *Kind* STRUCTURE

*Derived from* -

<span id="page-66-1"></span>**9.1.107 LandmarkClass**

**[SWS\_ADI\_00401]**{DRAFT} d

*Derived from* uint8\_t

*Name* LandmarkClass *Kind* TYPE\_REFERENCE

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Subelements* ROheader [GeneralHeader](#page-32-3)

<span id="page-66-2"></span>sensor.

*Description* Classification of the general landmark. *Range / Symbol Limit Description*

kBridge 0x00 Bridge as general landmark. kBeacon 0x01 Beacon as general landmark. kCone 0x02 Cone as general landmark. kBarrel 0x03 TBarrel as general landmark. kGuidePost 0x04 Guide post as general landmark. kLampPost 0x05 Lamp post as general landmark. kVerticalStructure 0x06 Vertical structure as general landmark. kOverheadObject 0x07 Overhead object as general landmark. kRectangularStructure 0x08 Rectangular structure as general landmark.

<span id="page-66-0"></span>**9.1.106 RObjects**

4

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

kTunnel 0x09 Tunnel as general landmark. kReflector 0x0A Reflector as general landmark. kUnknown 0x0B The landmark class is unknown.

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-67-0"></span>**9.1.108 SignGeometry**

**[SWS\_ADI\_00402]**{DRAFT} d

<span id="page-67-2"></span>*Name* SignGeometry *Kind* TYPE\_REFERENCE

*Description* The shape of the sign.

*Range / Symbol Limit Description*

kCircle 0x00 Circle shape as sign geometry.

kSquare 0x03 Square shape as sign geometry. kPole 0x04 Pole shape as sign geometry. kRectangle 0x05 Rectangle shape as sign geometry. kPlate 0x06 Plate with multiple traffic information. kDiamond 0x07 Diamond shape as sign geometry.

kOctagon 0x0A Octagon shape as sign geometry. kUnknown 0x0B The sign geometry is unknown.

kArrowLeft 0x08 Arrow left five edge shape as sign geometry. kArrowRight 0x09 Arrow right five edge shape as sign geometry.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-67-3"></span>5

68 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kTriangleTop 0x01 Triangle with tip pointing downwards as sign geometry. kTriangleDown 0x02 Triangle with tip pointing upwards as sign geometry.

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-67-1"></span>**9.1.109 VariableMessageSign**

**[SWS\_ADI\_00403]**{DRAFT} d

*Derived from* uint8\_t

*Name* VariableMessageSign *Kind* TYPE\_REFERENCE

4 *Description* Describing whether or not the message of the sign is variable/changeable, static or if that

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

*Description* Information if the sign is relevant for the ego-vehicle's lane, the nearest lane to the

5

69 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-68-3"></span>ego-vehicle or other relevant lanes.

kOnTrack 0x00 Relevant on track of ego-vehicle.

information is not available.

kStatic 0x00 Message sign is no variable message sign. kVariable 0x01 Spline interpolation between two sequential points.

*Description* Traffic sign is out of service, e.g. the symbol is crossed out.

kUnknown 0x04 Message sign service status is unknown.

kInService 0x00 Message sign is in service. kFullOutOfService 0x01 Message sign is full out of service. kPartlyOutOfService 0x02 Part of the message sign is out of service.

kOutOfView 0x03 Message sign is rotated.

kNotAvailable 0x02 Message sign is out of service. kUnknown 0x03 Message changable is unknown.

*Range / Symbol Limit Description*

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00404]**{DRAFT} d

<span id="page-68-2"></span>*Name* OutOfService *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-68-1"></span>**9.1.111 LaneRelevance**

**[SWS\_ADI\_00405]**{DRAFT} d

*Derived from* uint8\_t

*Name* LaneRelevance *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

<span id="page-68-0"></span>**9.1.110 OutOfService**

4

kNextLaneLeft 0x01 Relevant for the next lane to the ego-vehicle on the left site. kNextLaneRight 0x02 Relevant for the next lane to the ego-vehicle on the right site. kNextNextLaneLeft 0x03 Relevant for the second next lane to the ego-vehicle on the left site. kNextNextLaneRight 0x04 Relevant for the second next lane to the ego-vehicle on the right site.

kOnTrackAndNextLaneLeft 0x05 Relevant on track of ego-vehicle and the next left lane. kOnTrackAndNextLaneRight 0x06 Relevant on track of ego-vehicle and the next right lane.

kAllLanes 0x09 Relevant for all lanes, lane to the right and left site and on track.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

70 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kMostLeftLane 0x07 Relevant for the leftest lane. kMostRightLane 0x08 Relevant for the rightest lane.

kOtherLane 0x0A Relevant for another far lane. kUnknown 0x0B The lane relevance is unknown.

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-69-0"></span>**9.1.112 SupplementarySignType**

<span id="page-69-2"></span>*Name* SupplementarySignType *Kind* TYPE\_REFERENCE

*Description* The type of the sign.

*Range / Symbol Limit Description* kValidInformationBegin 0x00 Begin of valid zone. kValidInformationEnd 0x01 End of valid zone. kFrost 0x02 Frost sign. kWetRoad 0x03 Wet road sign. kDistance 0x04 Distance information. kLimitation 0x05 Limitation information.

kUnknown 0x06 Supplementary Sign type is unknown.

**[SWS\_ADI\_00406]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-69-1"></span>**9.1.113 RelativePosition**

**[SWS\_ADI\_00407]**{DRAFT} d

<span id="page-70-2"></span>*Name* RelativePosition *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Description* The relative position of the supplemental sign w.r.t. its main sign.

kAbove 0x00 Supplementary sign is above the main sign.

kBelow 0x02 Supplementary sign is below the main sign. kRight 0x03 Supplementary sign is right of the main sign.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-70-4"></span>5

71 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kLeft 0x01 Message sign is full out of service.

kUnknown 0x04 Relative position is unknown.

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-70-0"></span>**9.1.114 StructureLightType**

**[SWS\_ADI\_00408]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00409]**{DRAFT} d

*Name* ColourType

*Derived from* uint8\_t

*Kind* TYPE\_REFERENCE

*Description* Colour of light spot.

*Range / Symbol Limit Description*

<span id="page-70-1"></span>**9.1.115 ColourType**

<span id="page-70-3"></span>*Name* StructureLightType *Kind* TYPE\_REFERENCE

*Description* The traffic light can have different shapes.

kDogHouse 0x02 Multi light sources. kUnknown 0x03 Structure is unknown.

kVertical3 0x00 Three light sources vertical. kHorizontal3 0x01 Three light sources horizontal.

*Range / Symbol Limit Description*

4

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-71-3"></span>5

72 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kRed 0x00 The spot colour is red. kYellow 0x01 The spot colour is yellow. kGreen 0x02 The spot colour is green. kWhite 0x03 The spot colour is white. kUnknown 0x04 The spot colour is unknown.

<span id="page-71-0"></span>**9.1.116 LightModeType**

**[SWS\_ADI\_00410]**{DRAFT} d

*Derived from* uint8\_t *Description* The light's mode.

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00411]**{DRAFT} d

*Name* LightShape

*Derived from* uint8\_t *Description* The light's shape.

*Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

kNoShape 0x00 No additional shape. kArrowStraightAhead 0x01 Arrow straight ahead shape.

kArrowDiagLeft 0x03 Arrow diagonal left shape.

kArrowLeft 0x02 Arrow left shape.

<span id="page-71-1"></span>**9.1.117 LightShape**

<span id="page-71-2"></span>*Name* LightModeType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

kContinuous 0x00 Light source is continuous on. kBlinking 0x01 One light source is blinking kTurnedOff 0x02 Light source is turned off. kCounting 0x03 Light source with counting. kUnknown 0x04 Light Mode type is unknown.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

4

kCountdownSecond 0x12 Countdown in seconds figure.Signal Light shape value contains the value in s. kCountdownPercent 0x13 Countdown in percent figure. Signal Light shape value contains the value in %.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-72-2"></span>LandmarkClassProbability [ProPercentage](#page-55-3)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

73 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kArrowStraightAheadLeft 0x04 Arrow straight ahead and arrow left shape.

kArrowStraightAheadRight 0x07 Arrow straight ahead and arrow right shape.

kArrowRight 0x05 Arrow right shape.

kArrowDown 0x09 Arrow down shape. kArrowDownLeft 0x0A Arrow U-turn left shape. kArrowDownRight 0x0B Arrow U-turn right shape.

kCross 0x0C Cross figure. kPedestrian 0x0D Pedestrian figure. kWalk 0x0E Text walk figure. kDontWalk 0x0F Text don't walk figure. kBicycle 0x10 Bicycle figure.

kTram 0x14 Tram figure. kBus 0x15 Bus figure.

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-72-0"></span>**9.1.118 LandmarkType**

*Derived from* -

**[SWS\_ADI\_00412]**{DRAFT} d

*Name* LandmarkType *Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-72-1"></span>**9.1.119 LandmarkTypeVector**

**[SWS\_ADI\_00413]**{DRAFT} d

kBusAndTram 0x16 Bus and Tram figure. kUnknown 0x17 The light shape is unknown.

*Subelements* GeneralLandMarkType [LandmarkClass](#page-66-2)

*Description* Represents the general landmark type and probability.

kArrowDiagRight 0x06 Arrow diagonal right shape.

kArrowLeftRight 0x08 Arrow left and arrow right shape.

kPedestrianAndBicycle 0x11 Pedestrian and bicycle figure.

<span id="page-73-2"></span>*Name* LandmarkTypeVector

*Description* Represents a list of Landmark type.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

74 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-73-3"></span>NoGeneralLandMarkClass uint8\_t LandmarkTypelist [LandmarkTypeVector](#page-73-2) LandmarkClassConfidence [ProPercentage](#page-55-3)

*Description* Represents the ladmark type certainty Information.

*Kind* VECTOR *Subelements* [LandmarkType](#page-72-2)

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-73-0"></span>**9.1.120 LandMarkTypeCertainty**

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-73-1"></span>**9.1.121 Landmarkposition**

**[SWS\_ADI\_00415]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Name* Landmarkposition *Kind* STRUCTURE

*Subelements* RPs [ReferencePoints](#page-33-2) (optional)

*Description* Represents the landmark position.

<span id="page-73-4"></span>Position [Point3D](#page-28-3)

PositionError [Point3DError](#page-28-4) OrientationVertical float (optional) OrientationVerticalError float (optional)

*Name* LandMarkTypeCertainty

*Subelements* ExistPro [ProPercentage](#page-55-3)

**[SWS\_ADI\_00414]**{DRAFT} d

*Derived from* -

*Derived from* -

<span id="page-74-0"></span>**9.1.122 BboxInfo**

**[SWS\_ADI\_00416]**{DRAFT} d

*Name* BboxInfo *Kind* STRUCTURE

*Derived from* -

<span id="page-74-1"></span>**9.1.123 Landmark**

**[SWS\_ADI\_00417]**{DRAFT} d

*Name* Landmark *Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-74-2"></span>**9.1.124 LandmarkVector**

*Derived from* -

**[SWS\_ADI\_00418]**{DRAFT} d

<span id="page-74-5"></span>*Name* LandmarkVector *Kind* VECTOR *Subelements* [Landmark](#page-74-4)

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Description* Represents a list of Landmark.

*Derived from* -

*Subelements* BoxDimension [DimensionBox](#page-35-3)

*Subelements* Landmarkstatus [ObjectStatus](#page-41-2)

*Description* Represents the landmark Information.

<span id="page-74-3"></span>BoxError [DimensionBoxError](#page-35-4) (optional)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Description* Represents the bounding box information of the static objects. This is only for camera

<span id="page-74-4"></span>LandmarkTypeCen [LandMarkTypeCertainty](#page-73-3)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

75 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

LandmarkBoundingbox [BboxInfo](#page-74-3) (optional)

LandmarkPos [Landmarkposition](#page-73-4)

<span id="page-75-0"></span>**9.1.125 GeneralLandmarks**

**[SWS\_ADI\_00419]**{DRAFT} d

*Derived from* -

<span id="page-75-1"></span>**9.1.126 MSignTypeInfo**

*Derived from* -

<span id="page-75-2"></span>**9.1.127 MSignInfo**

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00421]**{DRAFT} d

*Name* MSignInfo *Kind* STRUCTURE

**[SWS\_ADI\_00420]**{DRAFT} d

*Name* MSignTypeInfo *Kind* STRUCTURE

*Subelements* ExistPro [ProPercentage](#page-55-3)

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Name* GeneralLandmarks *Kind* STRUCTURE

*Subelements* RecognizedGeneralLandmarksCap uint16\_t (optional)

<span id="page-75-3"></span>MSignType [SignType](#page-50-2)

*Description* Represents the main sign type certainty Information.

SignTypeConfidence [ProPercentage](#page-55-3)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-75-4"></span>5

76 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Description* Represents the general landmarks Information.

NoValidGeneralLandmarks uint16\_t LandmarkList [LandmarkVector](#page-74-5)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-75-5"></span>RecognizedGeneralLandmarksStatus [RecognizedStatus](#page-24-2) (optional)

4

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-76-3"></span>LaneRelevanceConfidence [ProPercentage](#page-55-3)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

MSignUnit [SignValueUnit](#page-50-3) MSignGeometry [SignGeometry](#page-67-2) MVariableSign [VariableMessageSign](#page-67-3)

MOoS [OutOfService](#page-68-2)

*Description* Represents the main sign Information.

*Subelements* MSignValue float

*Derived from* -

<span id="page-76-0"></span>**9.1.128 MSignPos**

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00422]**{DRAFT} d

*Derived from* -

*Name* MSignPos *Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-76-1"></span>**9.1.129 SubObjectStatus**

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00423]**{DRAFT} d

*Name* SubObjectStatus *Kind* STRUCTURE *Subelements* Age uint\_64

*Subelements* MSignLaneR [LaneRelevance](#page-68-3)

*Description* Represents the main sign position.

Position [Point3D](#page-28-3)

PositionError [Point3DError](#page-28-4)

<span id="page-76-2"></span>Observation uint\_32 (optional) TrackQuality uint\_16 (optional)

*Description* Represents the dynamics of the static object.

PMOMeasurementStatus [MeasurementStatus](#page-33-3)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

77 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-77-0"></span>**9.1.130 SSignType**

**[SWS\_ADI\_00424]**{DRAFT} d

*Derived from* -

<span id="page-77-1"></span>**9.1.131 SSignInfo**

*Name* SSignType *Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00425]**{DRAFT} d

*Name* SSignInfo *Kind* STRUCTURE *Subelements* SSignValue float

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00426]**{DRAFT} d

*Name* SSignPos *Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Derived from* -

*Derived from* -

<span id="page-77-2"></span>**9.1.132 SSignPos**

*Subelements* ExistPro [ProPercentage](#page-55-3)

<span id="page-77-3"></span>Type [SupplementarySignType](#page-69-2)

*Description* Represents the Supplementary sign type Information.

<span id="page-77-4"></span>SSignUnit [SignValueUnit](#page-50-3) SOoS [OutOfService](#page-68-2)

*Description* Represents the Supplementary sign Information.

*Subelements* SSRelativePosition [RelativePosition](#page-70-2)

<span id="page-77-5"></span>RelativePosOrder uint\_8

*Description* Represents the Supplementary sign position Information.

SupplementarSignTypeConfidence [ProPercentage](#page-55-3)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

78 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-78-0"></span>**9.1.133 SSign**

**[SWS\_ADI\_00427]**{DRAFT} d

*Name* SSign *Kind* STRUCTURE

*Derived from* -

<span id="page-78-1"></span>**9.1.134 SSginVector**

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00428]**{DRAFT} d

<span id="page-78-4"></span>*Name* SSginVector *Kind* VECTOR *Subelements* [SSign](#page-78-3) *Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00429]**{DRAFT} d

*Name* SSigns *Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Derived from* -

<span id="page-78-2"></span>**9.1.135 SSigns**

*Subelements* SSStatus [SubObjectStatus](#page-76-2)

<span id="page-78-3"></span>SStype [SSignType](#page-77-3) SSInfo [SSignInfo](#page-77-4) SSPos [SSignPos](#page-77-5)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

79 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Description* Represents the Supplementary sign Information.

*Description* Represents a list of Supplementary sign.

*Subelements* NoTrafficSupplementarSigns uint8\_t

<span id="page-78-5"></span>SSignList [SSginVector](#page-78-4)

*Description* Represents the Supplementary signs Information.

<span id="page-79-0"></span>**9.1.136 TrafficSign**

**[SWS\_ADI\_00430]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-79-1"></span>**9.1.137 TrafficSignVector**

*Derived from* -

<span id="page-79-2"></span>**9.1.138 TrafficSigns**

**[SWS\_ADI\_00431]**{DRAFT} d

<span id="page-79-4"></span>*Name* TrafficSignVector *Kind* VECTOR *Subelements* [TrafficSign](#page-79-3)

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00432]**{DRAFT} d

*Derived from* -

*Name* TrafficSigns *Kind* STRUCTURE

*Description* Represents a list of traffic sign.

*Subelements* RecognizedTrafficSignsCap uint16\_t (optional)

NoValidTrafficSigns uint16\_t TrafficSignsList [TrafficSignVector](#page-79-4)

*Name* TrafficSign *Kind* STRUCTURE

*Subelements* MainSignstatus [ObjectStatus](#page-41-2)

*Description* Represents the traffic sign Information.

<span id="page-79-3"></span>MainSignType [MSignTypeInfo](#page-75-3) MainSignInfo [MSignInfo](#page-75-4) MainSignPos [MSignPos](#page-76-3) SupplementarySigns [SSigns](#page-78-5)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-79-5"></span>RecognizedTrafficSignsStatus [RecognizedStatus](#page-24-2) (optional)

5

80 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

4

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-80-3"></span>TLightType [StructureLightType](#page-70-3)

<span id="page-80-4"></span>RPs [ReferencePoints](#page-33-2) (optional)

PositionError [Point3DError](#page-28-4) OrientationVertical float (optional) OrientationVerticalError float (optional)

Position [Point3D](#page-28-3)

*Description* Represents the traffic light type certainty Information.

StructureLightTypeConfidence [ProPercentage](#page-55-3)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

81 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Description* Represents the traffic sings Information.

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-80-0"></span>**9.1.139 TrafficLightTypeInfo**

**[SWS\_ADI\_00433]**{DRAFT} d

*Derived from* -

<span id="page-80-1"></span>**9.1.140 TrafficLightPos**

*Derived from* -

<span id="page-80-2"></span>**9.1.141 ColourTypeInfo**

**[SWS\_ADI\_00435]**{DRAFT} d

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00434]**{DRAFT} d

*Name* TrafficLightPos *Kind* STRUCTURE

*Subelements* MinimumVisibilityDistance uint16\_t

*Description* Represents the traffic light position.

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Name* TrafficLightTypeInfo *Kind* STRUCTURE

*Subelements* ExistPro [ProPercentage](#page-55-3)

*Name* ColourTypeInfo *Kind* STRUCTURE *Subelements* CType [ColourType](#page-70-4)

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-81-0"></span>**9.1.142 ColourTypeInfoVector**

*Name* ColourTypeInfoVector

*Subelements* [ColourTypeInfo](#page-81-3)

*Description* Represents a list of colour type.

**[SWS\_ADI\_00436]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-81-1"></span>**9.1.143 TrafficLightColour**

**[SWS\_ADI\_00437]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-81-2"></span>**9.1.144 LightModeTypeInfo**

**[SWS\_ADI\_00438]**{DRAFT} d

*Name* TrafficLightColour *Kind* STRUCTURE

*Subelements* NoValidColourClass uint8\_t

*Derived from* -

*Description* Represents the colour type and probability.

*Derived from* -

<span id="page-81-4"></span><span id="page-81-3"></span>ColourTypeProbability [ProPercentage](#page-55-3)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-81-5"></span>ColourTypeList [ColourTypeInfoVector](#page-81-4) ColourConfidence [ProPercentage](#page-55-3)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

82 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Description* Represents the trafic light colour type certainty Information.

*Name* LightModeTypeInfo *Kind* STRUCTURE

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00439]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-82-1"></span>**9.1.146 TrafficLightModeType**

*Name* TrafficLightModeType *Kind* STRUCTURE

*Subelements* NoValidLightMode uint8\_t

**[SWS\_ADI\_00440]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-82-2"></span>**9.1.147 TrafficLightSpotShape**

**[SWS\_ADI\_00441]**{DRAFT} d

*Derived from* -

<span id="page-82-0"></span>**9.1.145 LightModeTypeInfoVector**

*Name* LightModeTypeInfoVector

*Description* Represents a list of traffic light mode type.

*Subelements* [ColourTypeInfo](#page-81-3)

*Subelements* LModeType [LightModeType](#page-71-2)

<span id="page-82-3"></span>LightModeProbability [ProPercentage](#page-55-3)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-82-4"></span>LightModeTypeList [LightModeTypeInfoVector](#page-82-3)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

83 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

LightModeConfidence [ProPercentage](#page-55-3)

*Description* Represents the trafic light traffic light mode type certainty Information.

*Description* Represents the traffic light mode type and probability.

*Name* TrafficLightSpotShape

*Subelements* TLightSpotShape [LightShape](#page-71-3)

*Description* Represents the trafic light spot shape Information.

<span id="page-83-2"></span>LightShapeConfidence [ProPercentage](#page-55-3) LightShapeValue uint8\_t (optional)

<span id="page-83-3"></span>PositionError [Point3DError](#page-28-4) (optional)

<span id="page-83-4"></span>TLightSpotTypeCertainty [ProPercentage](#page-55-3) TLightSpotColour [TrafficLightColour](#page-81-5) TLightModeType [TrafficLightModeType](#page-82-4) TLightSpotShape [TrafficLightSpotShape](#page-83-2) TLightSpotPos [TrafficLightSpotPos](#page-83-3)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

84 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-83-0"></span>**9.1.148 TrafficLightSpotPos**

**[SWS\_ADI\_00442]**{DRAFT} d

*Derived from* -

<span id="page-83-1"></span>**9.1.149 TrafficLightSpot**

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00443]**{DRAFT} d

*Name* TrafficLightSpot *Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Name* TrafficLightSpotPos *Kind* STRUCTURE *Subelements* Position [Point3D](#page-28-3)

*Description* Represents the Traffic Light Spot position.

*Subelements* TLightSpotStatus [SubObjectStatus](#page-76-2)

*Description* Represents the traffic light sopt Information.

*Derived from* -

<span id="page-84-0"></span>**9.1.150 TrafficLightSpotVector**

<span id="page-84-3"></span>*Name* TrafficLightSpotVector

*Subelements* [TrafficLightSpot](#page-83-4)

*Description* Represents a list of traffic light spot.

*Subelements* NoTrafficLightSpots uint8\_t (optional)

*Description* Represents the trafic light spots Information.

NoValidLightSpots uint8\_t

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-84-4"></span>NoTrafficLightSpotsConfidence [ProPercentage](#page-55-3) (optional)

TrafficSLightSpotList [TrafficLightSpotVector](#page-84-3)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-84-5"></span>TLightTypeCer [TrafficLightTypeInfo](#page-80-3)

5

85 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

TLightPos [TrafficLightPos](#page-80-4) TLightBox [BboxInfo](#page-74-3) (optional) TLightSpots [TrafficLightSpots](#page-84-4)

**[SWS\_ADI\_00444]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-84-1"></span>**9.1.151 TrafficLightSpots**

*Derived from* -

<span id="page-84-2"></span>**9.1.152 TrafficLight**

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00446]**{DRAFT} d

*Derived from* -

*Name* TrafficLight *Kind* STRUCTURE

*Subelements* TLightStatus [ObjectStatus](#page-41-2)

**[SWS\_ADI\_00445]**{DRAFT} d

*Name* TrafficLightSpots *Kind* STRUCTURE

*Derived from* -

<span id="page-85-3"></span>4

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-85-4"></span>RecognizedTrafficLightsStatus [RecognizedStatus](#page-24-2) (optional)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

86 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Description* Represents the traffic light Information.

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-85-0"></span>**9.1.153 TrafficLightVector**

**[SWS\_ADI\_00447]**{DRAFT} d

*Derived from* -

<span id="page-85-1"></span>**9.1.154 TrafficLights**

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00448]**{DRAFT} d

*Derived from* -

<span id="page-85-2"></span>**9.1.155 StaticObjects**

*Name* TrafficLights *Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00449]**{DRAFT} d

*Name* TrafficLightVector *Kind* VECTOR *Subelements* [TrafficLight](#page-84-5)

*Description* Represents a list of traffic light.

*Subelements* RecognizedTrafficLightsCap uint16\_t (optional)

*Description* Represents the traffic lights Information.

NoValidTrafficLights uint8\_t

TrafficLightList [TrafficLightVector](#page-85-3)

*Name* StaticObjects *Kind* STRUCTURE

*Derived from* -

<span id="page-86-0"></span>**9.1.156 HorizontalAngle**

*Derived from* -

<span id="page-86-1"></span>**9.1.157 VerticalAngle**

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00502]**{DRAFT} d

*Derived from* -

*Name* VerticalAngle *Kind* STRUCTURE *Subelements* Begin float

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00501]**{DRAFT} d

*Name* HorizontalAngle *Kind* STRUCTURE *Subelements* Begin float

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Subelements* Header [GeneralHeader](#page-32-3)

sensor.

<span id="page-86-2"></span>End float

<span id="page-86-3"></span>End float

*Description* FOV defined by opening angles in sensor XZ-plane. (rad, rad)

*Description* FOV defined by opening angles in sensor XY-plane. (rad, rad)

<span id="page-86-4"></span>SOLandmarks [GeneralLandmarks](#page-75-5) (optional) SOTrafficSigns [TrafficSigns](#page-79-5) (optional) SOTrafficLights [TrafficLights](#page-85-4) (optional)

*Description* Represents the static object informaiton provided by a camera,lidar, radar or Ultrasonic

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

87 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-87-0"></span>**9.1.158 SensorResolution**

**[SWS\_ADI\_00503]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-87-1"></span>**9.1.159 BeamDivergence**

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00505]**{DRAFT} d

*Kind* STRUCTURE

<span id="page-87-2"></span>**9.1.160 SensorPerformanceStatus**

*Name* SensorPerformanceStatus

*Subelements* HAngle [HorizontalAngle](#page-86-2)

<span id="page-87-5"></span>VerticalAngle [VerticalAngle](#page-86-3)

BStatus [BlockageStatus](#page-88-2)

SResolution [SensorResolution](#page-87-3) (optional) BeamDivergence [BeamDivergence](#page-87-4) (optional) RangeGain [ProPercentage](#page-55-3) (optional)

5

88 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

**[SWS\_ADI\_00504]**{DRAFT} d

*Name* BeamDivergence *Kind* STRUCTURE *Subelements* Horizontal float

*Name* SensorResolution *Kind* STRUCTURE *Subelements* Horizontal float

<span id="page-87-3"></span>Vertical float

<span id="page-87-4"></span>Vertical float

*Description* The resolution of the sensor within the specified segment is the angle between the maxima of two adjacent measurement points. (rad, rad)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

*Description* The Beam divergence {horizontal, vertical} of the sensor within the specified segment is

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

the full width at half maximum (FWHM) of the beam (given as the angle in rad).(rad, rad)

4

kFullBlockage 0x00 The sensor is completely blocked, no more feature and functionality

kPartialBlockageHighImpact 0x01 The sensor has detected a blockage condition which has a significant

kPartialBlockageMediumImpact 0x02 The sensor has detected a blockage condition which already has

kDefect 0x04 The full specified range is blocked, due to e.g. a pixel defect. This

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-88-3"></span>FOVReductionTypeList [FOVReductionTypeInfoVector](#page-89-2)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

89 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kPartialBlockageLowImpact 0x03 The sensor detects that a blockage condition is present or is

<span id="page-88-2"></span>working due to blockage condition.

impact on sensor performance (e.g. range).

impact on sensor performance (e.g. range).

segment may overlap with other segments.

impact on sensor performance and functionality.

increasing, but the degree of blockage has not yet had a significant

*Description* Represents the sensor performance information.

*Description* Defines the overall blockage of the FOV segment.

*Range / Symbol Limit Description*

kNone 0x05 Normal mode.

kUnknown 0x06 The blockage Status is unknown.

c*[\(RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Derived from* -

<span id="page-88-0"></span>**9.1.161 BlockageStatus**

**[SWS\_ADI\_00506]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-88-1"></span>**9.1.162 FOVReductionInfo**

**[SWS\_ADI\_00507]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Name* FOVReductionInfo *Kind* STRUCTURE

*Subelements* NoValidReductionReasons uint8\_t

*Description* Represents the FOV reduction related information.

*Name* BlockageStatus *Kind* TYPE\_REFERENCE

<span id="page-89-0"></span>**9.1.163 FieldOfViewReductionType**

<span id="page-89-3"></span>*Name* FieldOfViewReductionType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Description* Defines the overall blockage of the FOV segment.

kSnow 0x00 Range reduction due to snow. kRain 0x01 Range reduction due to rain. kClutter 0x02 Range reduction due to clutter. kFlyingLeaves 0x03 Range reduction due to flying leaves. kNightAndLights 0x04 Range reduction due to night and lights. kShades 0x05 Range reduction due to shades. kContrastIssues 0x06 Range reduction due to contrast issues.

kSand 0x09 Range reduction due to sand. kWetRoads 0x0A Range reduction due to wet roads. kGhosts 0x0B Range reduction due to ghosts.

kUnknown 0x10 FOV Reduction type is unknown.

*Description* Represents a list of FOV reduction reason type information.

kJamming 0x07 Range reduction, e.g. electromagnetic compatibility. kDeviceInterference 0x08 Range reduction, e.g. electromagnetic compatibility.

kSnowOnSensorSurface 0x0C Near range blockage due to snow on the sensor surface. kWaterOnSensorSurface 0x0D Near range blockage due to water on the sensor surface. kSoilOnSensorSurface 0x0E Near range blockage due to soil on the sensor surface. kScratchesOnSensorSurface 0x0F Near range blockage due to scratches on the sensor surface.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

90 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

**[SWS\_ADI\_00508]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00509]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Derived from* -

<span id="page-89-1"></span>**9.1.164 FOVReductionTypeInfoVector**

<span id="page-89-2"></span>*Name* FOVReductionTypeInfoVector

*Subelements* [FOVReductionTypeInfo](#page-90-3)

<span id="page-90-0"></span>**9.1.165 FOVReductionTypeInfo**

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-90-1"></span>**9.1.166 RecognizedObjectType**

*Name* RecognizedObjectType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

**[SWS\_ADI\_00511]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-90-2"></span>**9.1.167 DetectionRange**

**[SWS\_ADI\_00512]**{DRAFT} d

*Name* FOVReductionTypeInfo

*Subelements* FOVReductionType [FieldOfViewReductionType](#page-89-3)

*Description* Represents the FOV Reduction type information.

*Description* Defines the overall blockage of the FOV segment.

kMovingObject 0x05 Recognized entity is an unknown moving object.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

91 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kRoadBoundary 0x06 Recognized entity is a road boundary. kRoadMarking 0x07 Recognized entity is a road marking. kStaticObject 0x08 Recognized entity is a static object. kTrafficSign 0x09 Recognized entity is a traffic sign. kTrafficLight 0x0A Recognized entity is a traffic light. kUnknown 0x0B The Recognized Object Type is unknown.

kCar 0x00 Recognized entity is a car. kTruck 0x01 Recognized entity is a truck. kMotorBike 0x02 Recognized entity is a motor bike. kBicycle 0x03 Recognized entity is a bicycle. kPedestrian 0x04 Recognized entity is a pedestrian.

<span id="page-90-4"></span><span id="page-90-3"></span>FieldOfViewReductionTypePro [ProPercentage](#page-55-3)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

**[SWS\_ADI\_00510]**{DRAFT} d

*Derived from* -

*Name* DetectionRange *Kind* STRUCTURE *Subelements* Min float

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-91-0"></span>**9.1.168 ObjectDetectionRateInfo**

*Kind* STRUCTURE

*Name* ObjectDetectionRateInfo

*Subelements* RObjectType [RecognizedObjectType](#page-90-4)

*Description* Represents the Object Detection Rate information.

<span id="page-91-3"></span>ODetectionRange [DetectionRange](#page-91-2)

<span id="page-91-4"></span>MinimunClassRate [ProPercentage](#page-55-3) (optional) MaxFalsePositiveRate [ProPercentage](#page-55-3) (optional) PositivePredictiveValue [ProPercentage](#page-55-3) (optional)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

92 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

**[SWS\_ADI\_00513]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00514]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Derived from* -

<span id="page-91-1"></span>**9.1.169 ObjectDetectionRateInfoVector**

*Name* ObjectDetectionRateInfoVector

*Subelements* [ObjectDetectionRateInfo](#page-91-3)

*Description* Represents a list of Object Detection Rate information.

<span id="page-91-2"></span>Max float

*Description* Sensor detection range for one object type with Minimum classification rate this object

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

type and Maximum false positive rate for this object type. (m, m)

<span id="page-92-0"></span>**9.1.170 ObjectDetectionRates**

*Name* ObjectDetectionRates

*Subelements* NoValidRecognizedObjectType uint8\_t

*Description* Represents the Object Detection Rate related information.

<span id="page-92-5"></span>ObjectDetectionRatesList [ObjectDetectionRateInfoVector](#page-91-4)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-92-3"></span>ReflectivityRefTarget float (optional)

RTDetectionRange [DetectionRange](#page-91-2)

RTSpeedRange [RelativeSpeedRange](#page-93-3) (optional)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

93 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

DeltaEDiff float (optional)

<span id="page-92-4"></span>SNRatio float

*Description* Represents the Reference Target Rate information.

*Description* Represents a list of Reference Target Rate information.

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-92-1"></span>**9.1.171 ReferTargetRateInfo**

**[SWS\_ADI\_00517]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00518]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Derived from* -

<span id="page-92-2"></span>**9.1.172 ReferTargetRateInfoVector**

*Name* ReferTargetRateInfoVector

*Subelements* [ReferTargetRateInfo](#page-92-3)

*Name* ReferTargetRateInfo *Kind* STRUCTURE

*Subelements* RCSRefTarget float (optional)

**[SWS\_ADI\_00515]**{DRAFT} d

*Derived from* -

<span id="page-93-0"></span>**9.1.173 ReferenceTargetDetectionRates**

*Name* ReferenceTargetDetectionRates

*Subelements* NoValidRefDetectionClass uint8\_t

*Description* Represents the Reference Target Rate related information.

<span id="page-93-4"></span>ReferTargetRateList [ReferTargetRateInfoVector](#page-92-4)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

**[SWS\_ADI\_00519]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-93-1"></span>**9.1.174 RelativeSpeedRange**

**[SWS\_ADI\_00520]**{DRAFT} d

*Derived from* -

<span id="page-93-2"></span>**9.1.175 PefSegmentInfo**

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00521]**{DRAFT} d

*Name* PefSegmentInfo *Kind* STRUCTURE

*Subelements* PefStatus [SensorPerformanceStatus](#page-87-5)

*Description* Represents the Performance sgement information.

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Name* RelativeSpeedRange *Kind* STRUCTURE *Subelements* Min float

<span id="page-93-3"></span>Max float

*Description* Describes the relative radial speed range in the sensor coordinate system.

<span id="page-93-5"></span>PefFOVReductionInfo [FOVReductionInfo](#page-88-3)

RealWorldODRates [ObjectDetectionRates](#page-92-5) (optional)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

94 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

RefDetectionRates [ReferenceTargetDetectionRates](#page-93-4) (optional)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-94-0"></span>**9.1.176 SensorOperationState**

*Name* SensorOperationState *Kind* TYPE\_REFERENCE

*Description* Status information of the sensor. *Range / Symbol Limit Description*

kOff 0x02 Status during shut-off.

kNormal 0x00 All sensor components up and running: e.g. all initialization given and

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

kLimited 0x01 Only limited processing power available.

kError 0x03 Internal error detected: e.g. memory check. kInitializing 0x04 During sensor initialization is carried out. kNotDefined 0x05 Sensor operation state is not defined. kUnknown 0x06 The sensor operation state is unknown.

kSensorMeasuringActive 0x00 Sensor is active and performs measurements.

kUnknown 0x03 The Sensor operation mode is unknown.

kSensorMeasuringDisabled 0x01 Sensor is disabled and performs no measurement at the moment. kSensorMeasuringTestmode 0x02 Sensor is in active measurement mode, however in test mode.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

95 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-94-3"></span>communication fully established.

**[SWS\_ADI\_00522]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-94-1"></span>**9.1.177 SensorOperationMode**

<span id="page-94-4"></span>*Name* SensorOperationMode *Kind* TYPE\_REFERENCE

*Description* Status information of the sensor. *Range / Symbol Limit Description*

**[SWS\_ADI\_00523]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-94-2"></span>**9.1.178 SensorDefectDetected**

**[SWS\_ADI\_00524]**{DRAFT} d

<span id="page-95-2"></span>0x01 Sensor has detected defects. Sensor can measure with limited

performance. kOutOfOrder 0x02 Sensor has detected defects and cannot perform measurements anymore.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

*Description* Signal for detailed information why the signal Sensor defect detected is notifying a sensor

0x06 Sensor has detected an implausible parametrisation.

*Name* SensorDefectDetected *Kind* TYPE\_REFERENCE

*Description* Signal for a sensor defect is detected. *Range / Symbol Limit Description*

kSensorFullyFunctional 0x00 Sensor has no defects detected.

kUnknown 0x03 The sensor defect detected is unknown.

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-95-0"></span>**9.1.179 SensorDefectReason**

**[SWS\_ADI\_00525]**{DRAFT} d

*Derived from* uint8\_t

kElectronicDefect 0x02

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-95-1"></span>**9.1.180 SensorDiagnosticMode**

**[SWS\_ADI\_00526]**{DRAFT} d

kImplausibleSensor Parametrisation

*Name* SensorDefectReason *Kind* TYPE\_REFERENCE

<span id="page-95-3"></span>problem.

kNoDefectDetected 0x00 No defects detected by the sensor.

kSurgeDefect 0x04 Sensor has detected a surge defect. kCalibrationError 0x05 Sensor has detected a calibration error.

kInternalMemoryError 0x01 Sensor has detected an internal memory error.

kThermalDefect 0x03 Sensor has detected a thermal problem error.

kMechanicalDefect 0x07 Sensor has detected a mechanical defect. kSoftwareDefect 0x08 Sensor has detected a software defect. kComputingPowerNotSufficient 0x09 Sensor has detected a to low power supply.

kOutOfTimeSyncronisation 0x10 Sensor has detected an out of time synchronisation. kSensorExternalDisturbed 0x11 Sensor has detected an external disturbance. kUnknown 0x12 The sensor defect reason is unknown.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

96 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Range / Symbol Limit Description*

kNotFullyFunctionalDueTo

Defect

<span id="page-96-2"></span>*Name* SensorDiagnosticMode *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Description* Signal for the current Sensor diagnostic mode.

kSensorInEndOfLineMode 0x01 End of line alignment in operation.

*Description* Signal for the current Status supply voltage status.

kWithinLimits 0x00 Supply voltage is optimal.

kUnknown 0x03 The Sensor diagnostic mode is unknown.

kIdle 0x00 Sensor not in diagnostic mode. Sensor in normal operation.

kSensorInSelfDiagnoseMode 0x02 Sensor in self-diagnosis mode, normal sensor operation is not provided.

kLow 0x01 Supply voltage is out of valid range. Supply voltage is too low. kPreLow 0x02 Supply voltage still in the valid range, but close to the limit and

kPreHigh 0x03 Supply voltage still in the valid range, but close to the limit and

kHigh 0x04 Supply voltage is out of valid range. Supply voltage is too high.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

97 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kUnknown 0x05 The sensor supply voltage status is unknown.

<span id="page-96-3"></span>expected to leave the valid range soon.

expected to leave the valid range soon.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-96-0"></span>**9.1.181 StatusSupplyVoltage**

**[SWS\_ADI\_00527]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00528]**{DRAFT} d

<span id="page-96-1"></span>**9.1.182 SensorTemperatureStatus**

*Name* StatusSupplyVoltage *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

<span id="page-97-4"></span>*Name* SensorTemperatureStatus *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

kTemperatureInLimits 0x02 Normal mode.

*Description* Signal for the current Sensor temperature status status.

kUnderTemperature 0x00 No measurement updates available. kPreUnderTemperature 0x01 Close before under temperature.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

*Description* Classification of the Sensor input signal - type , which defines a group of sensor input

5

98 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-97-3"></span>signals received by the sensor.

kDynamicMotionControl 0x00 Dynamic motion control sensor input signals. kVehicleDynamic 0x01 Vehicle dynamic sensor input signals.

kPreOverTemperature 0x03 Close before over temperature. kOverTemperature 0x04 No measurement updates available. kUnknown 0x05 The sensor temperature status is unknown.

*Description* Represents a list of performance segment information.

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-97-0"></span>**9.1.183 PefSegmentInfoVector**

<span id="page-97-2"></span>*Name* PefSegmentInfoVector

*Subelements* [PefSegmentInfo](#page-93-5)

**[SWS\_ADI\_00529]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-97-1"></span>**9.1.184 SensorInputSignalType**

*Name* SensorInputSignalType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

**[SWS\_ADI\_00530]**{DRAFT} d

*Derived from* uint8\_t

*Derived from* -

4

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

*Description* Enumeration if valid input signals for Sensor input signal - type are received by the sensor.

<span id="page-98-2"></span>other signals or internal calculations.

kImplausible 0x01 Signal in context of sensor signals is not plausible compared with

kTimeout 0x04 Signal was received, however not in time period as expected.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

kFullDisturbance 0x00 The sensor is completely disturbed, no more feature and functionality

kDisturbanceMediumImpact 0x02 The sensor has detected an external disturbance which already has

5

99 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kDisturbanceHighImpact 0x01 The sensor has detected an external disturbance which has a

<span id="page-98-3"></span>working due to external disturbance.

impact on sensor performance.

significant impact on sensor performance.

kUnknown 0x05 The sensor input signal status is unknown.

*Description* Signal about the disturbance of the sensor by an external source.

kUnknown 0x02 Sensor input signal type is unknown.

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-98-0"></span>**9.1.185 SensorInputSignalStatus**

*Name* SensorInputSignalStatus *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description* kValid 0x00 Normal mode.

kMissing 0x02 Signal was never received. kOufOfRange 0x03 Signal violated the signal range.

**[SWS\_ADI\_00531]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00532]**{DRAFT} d

*Derived from* uint8\_t

<span id="page-98-1"></span>**9.1.186 SensorExternalDisturbed**

*Name* SensorExternalDisturbed *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

increasing, but the degree of disturbance has not yet had a significant

<span id="page-99-2"></span>impact on sensor performance and functionality.

4

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

100 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kDisturbanceLowImpact 0x03 The sensor detects that an external disturbance is present or is

kUnknown 0x05 The sensor external disturbed status is unknown.

kNone 0x04 Normal mode.

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00533]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-99-1"></span>**9.1.188 StatusSensorHeating**

**[SWS\_ADI\_00534]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-99-3"></span>*Name* StatusSensorHeating *Kind* TYPE\_REFERENCE

*Description* Status of the sensor heating. *Range / Symbol Limit Description* kHeatingOff 0x00 No heating active. kHeatingLevel 0x01 Sensor heating active. kHeatingError 0x02 Sensor heating is defect.

<span id="page-99-0"></span>**9.1.187 SensorTransmitPowerReduced**

*Name* SensorTransmitPowerReduced

*Range / Symbol Limit Description*

*Description* Enumeration if the sensor works with full output power.

kUnknown 0x02 Sensor Transmit Power status is unknown.

kUnknown 0x03 The sensor heating status is unknown.

kNormalOperation 0x00 Transmit output power normal. kOutputPowerLimited 0x01 Transmit output power reduced.

*Kind* TYPE\_REFERENCE

<span id="page-100-0"></span>**9.1.189 StatusSensorCleaning**

<span id="page-100-3"></span>*Name* StatusSensorCleaning *Kind* TYPE\_REFERENCE

*Description* Status of the sensor cleaning. *Range / Symbol Limit Description*

kCleaningIdle 0x00 Sensor cleaning is not active. kCleaningActive 0x01 Sensor cleaning is active

kCleaningNeeded 0x02 Sensor cleaning should be performed. kUnknown 0x03 The sensor cleaning status is unknown.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

**[SWS\_ADI\_00535]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-100-1"></span>**9.1.190 StatusTimSync**

**[SWS\_ADI\_00536]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00537]**{DRAFT} d

<span id="page-100-2"></span>**9.1.191 PerformanceSegmentsInfo**

*Name* StatusTimSync *Kind* TYPE\_REFERENCE

*Description* Status of the sensor time synchronisation.

kWithinLimits 0x00 Time synchronization inside limits.

kOutOfLimits 0x01 Time synchronization time accuracy limits violated.

kUnknown 0x04 The time synchronization status is unknown.

kOffset 0x03 Time offset value. Requires: Sensor time sync offset value

kTimeout 0x02 Time synchronization timeout elapsed (no valid time synchronization

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

101 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-100-4"></span>cycle within timeout interval).

*Range / Symbol Limit Description*

*Name* PerformanceSegmentsInfo

*Subelements* NoValidFoVSegments uint8\_t

<span id="page-101-2"></span>PefSegmentsList [PefSegmentInfoVector](#page-97-2)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-101-4"></span>SPScopeIntf [ScopeOfInterfaces](#page-27-2) (optional) SensorMountingPos [SensorMountingInfo](#page-30-4) VPInfo [VanishingPointInfo](#page-31-3) (optional)

<span id="page-101-3"></span>PerformanceSegments [PerformanceSegmentsInfo](#page-101-2)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

*Description* Represents the performance segments related information.

*Description* Represents the sensor performance interface information.

*Description* Enumeration for the sensor component which may be calibrated.

kUnknown 0x03 The sensor calibratable component is unknown.

kIntrinsic 0x00 Calibration status for the intrinsic parameters of the sensor. kExtrinsic 0x01 Calibration status for the extrinsic parameters of the sensor. kOnline 0x02 Calibration status for the online parameters of the sensor.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

102 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-101-0"></span>**9.1.192 SensorPerformance**

**[SWS\_ADI\_00538]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00539]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-101-1"></span>**9.1.193 SensorCalibratableComponent**

*Name* SensorCalibratableComponent

*Range / Symbol Limit Description*

*Kind* TYPE\_REFERENCE

*Name* SensorPerformance *Kind* STRUCTURE

*Subelements* SPHeader [GeneralHeader](#page-32-3)

*Derived from* -

<span id="page-102-0"></span>**9.1.194 SensorCalibrationStatus**

<span id="page-102-4"></span>*Name* SensorCalibrationStatus *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Description* Enumeration for the current calibration status of the Sensor calibratable component.

kDegraded 0x02 Sensor calibrated, however performance degraded due to limited correction accuracy.

kNotCalibrated 0x01 Calibration not done or calibration failed.

kInitialCalibrationNotPerformed 0x03 Sensor initial calibration not performed yet. kInitialCalibrationFailed 0x04 Sensor initial calibration process failed.

kUnknown 0x08 The sensor Calibration status is unknown.

kRecalibrationNeededIntrinsic 0x05 Recalibration of sensor's intrinsic parameters required. kRecalibrationNeededExtrinsic 0x06 Recalibration of sensor's extrinsic parameters required. kRecalibrationNeededFull 0x07 Recalibration of the complete sensor's parameters required.

kCalibrated 0x00 Sensor calibration was successful and within nominal tolerance range.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-102-3"></span>InSingalStatus [SensorInputSignalStatus](#page-98-2)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

103 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

**[SWS\_ADI\_00540]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-102-1"></span>**9.1.195 InputSignalInfo**

*Derived from* -

**[SWS\_ADI\_00541]**{DRAFT} d

*Name* InputSignalInfo *Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-102-2"></span>**9.1.196 InputSignalInfoVector**

**[SWS\_ADI\_00542]**{DRAFT} d

*Subelements* InSignalType [SensorInputSignalType](#page-97-3)

*Description* Represents the input signal information.

<span id="page-103-2"></span>*Name* InputSignalInfoVector

*Subelements* [InputSignalInfo](#page-102-3)

*Description* Represents a list of input singal information.

*Subelements* OperationState [SensorOperationState](#page-94-3)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-103-3"></span>OperationMode [SensorOperationMode](#page-94-4) DefectDetected [SensorDefectDetected](#page-95-2) DefectReason [SensorDefectReason](#page-95-3) DiagMode [SensorDiagnosticMode](#page-96-2) SupplyVoltage [StatusSupplyVoltage](#page-96-3) TempStatus [SensorTemperatureStatus](#page-97-4)

ValidSenorInputSignalList [InputSignalInfoVector](#page-103-2) ExternalDisturbed [SensorExternalDisturbed](#page-98-3) (optional) TPReduced [SensorTransmitPowerReduced](#page-99-2) (optional) HeatingStatus [StatusSensorHeating](#page-99-3) (optional) CleaningStatus [StatusSensorCleaning](#page-100-3) (optional)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

104 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

NoValidSensorInput uint8\_t

TSYStatus [StatusTimSync](#page-100-4) (optional) SensorTimeSynccOffset float (optional)

*Description* Represents the sensor health related information.

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-103-0"></span>**9.1.197 SensorHealthStatus**

**[SWS\_ADI\_00543]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-103-1"></span>**9.1.198 CaliComponentInfo**

**[SWS\_ADI\_00544]**{DRAFT} d

*Name* SensorHealthStatus *Kind* STRUCTURE

*Derived from* -

*Name* CaliComponentInfo *Kind* STRUCTURE

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00545]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Derived from* -

<span id="page-104-1"></span>**9.1.200 SensorCaliInfo**

*Derived from* -

**[SWS\_ADI\_00546]**{DRAFT} d

*Name* SensorCaliInfo *Kind* STRUCTURE

<span id="page-104-0"></span>**9.1.199 CaliComponentInfoVector**

*Name* CaliComponentInfoVector

*Subelements* [CaliComponentInfo](#page-104-2)

*Subelements* CaliComponent [SensorCalibratableComponent](#page-101-3)

*Description* Represents the caliberation component information.

*Description* Represents a list of caliberation component information.

*Subelements* NoValidSensorCalibratableComponents uint8\_t

<span id="page-104-3"></span><span id="page-104-2"></span>CaliStatus [SensorCalibrationStatus](#page-102-4)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-104-4"></span>SensorCaliCompList [CaliComponentInfoVector](#page-104-3)

CoorectionOriginPosError [Point3DError](#page-28-4) (optional)

CoorectionAngleLimitMin [Orientation3D](#page-29-3) (optional) CoorectionAngleLimitMax [Orientation3D](#page-29-3) (optional)

5

105 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

CoorectionOrientationError [Orientation3DError](#page-29-4) (optional)

CoorectionOriginPos [Point3D](#page-28-3) (optional)

CoorectionPosLimitMin [Point3D](#page-28-3) (optional) CoorectionPosLimitMax [Point3D](#page-28-3) (optional) CoorectionOrientation [Orientation3D](#page-29-3) (optional)

4

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-105-3"></span>SensorMountingPos [SensorMountingInfo](#page-30-4) SHStatus [SensorHealthStatus](#page-103-3) (optional) SensorCali [SensorCaliInfo](#page-104-4) (optional)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

*Description* Represents the sensor caliberation related information.

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-105-0"></span>**9.1.201 SensorHealthInfo**

*Derived from* -

<span id="page-105-1"></span>**9.1.202 ShapeType**

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

**[SWS\_ADI\_00601]**{DRAFT} d

<span id="page-105-2"></span>*Name* ShapeType

*Derived from* uint8\_t

*Kind* TYPE\_REFERENCE

*Description* Classification of the general landmark. *Range / Symbol Limit Description* kPoint 0x00 Shape is a point.

kBox 0x01 Shape is a box (2 or 3 points). kEllipse 0x02 Shape is an ellipse (2 or 3 points). kPolygon 0x03 Shape is a polygon (3 or more points). kPolyline 0x04 Shape is a polyline (2 or more points). kPointCloud 0x05 Shape is a point cloud (2 or more points).

kUnknown 0x06 Shape type is unknown.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

106 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

**[SWS\_ADI\_00547]**{DRAFT} d

*Name* SensorHealthInfo *Kind* STRUCTURE

*Subelements* SHHeader [GeneralHeader](#page-32-3)

*Description* Represents the sensor Health interface information.

<span id="page-106-0"></span>**9.1.203 ShapeClassType**

**[SWS\_ADI\_00602]**{DRAFT} d

*Derived from* uint8\_t

<span id="page-106-1"></span>**9.1.204 UltrasonicFeatureType**

*Name* UltrasonicFeatureType *Kind* TYPE\_REFERENCE

<span id="page-106-3"></span>feature.

kPoint 0x00 Defined by one point.

kLineSegment 0x01 Defined by two or more points.

kUnknown 0x02 The Ultrasonic feature type is unknown.

c*[\(RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Range / Symbol Limit Description*

**[SWS\_ADI\_00603]**{DRAFT} d

*Derived from* uint8\_t

<span id="page-106-2"></span>*Name* ShapeClassType *Kind* TYPE\_REFERENCE

*Description* The classification type for the shape. *Range / Symbol Limit Description*

kBackground 0x00 Shape is classified as background entity. kForeground 0x01 Shape is classified as foreground entity. kFlat 0x02 Shape is classified as flat entity. kUpright 0x03 Shape is classified as upright entity. kGround 0x04 Shape is classified as ground entity. kBuilding 0x05 Shape is classified as building entity. kVegetation 0x06 Shape is classified as vegetation entity. kRoad 0x07 Shape is classified as road entity. kNonRoad 0x08 Shape is classified as non-road entity. kSidewalk 0x09 Shape is classified as sidewalk entity. kPedestrian 0x0A Shape is classified as pedestrian entity. kVehicle 0x0B Shape is classified as vehicle entity. kTrafficSign 0x0C Shape is classified as traffic sign entity.

kPedestrianFront 0x0D Shape is classified as pedestrian front-view entity. kPedestrianSide 0x0E Shape is classified as pedestrian side-view entity. kPedestrianRear 0x0F Shape is classified as pedestrian rear-view entity.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Description* Ultrasonic feature type contains information about the current measurement of this

107 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kUnknown 0x10 Shape Class type is unknown.

<span id="page-107-0"></span>**9.1.205 Point2D**

**[SWS\_ADI\_00604]**{DRAFT} d

*Name* Point2D *Kind* STRUCTURE *Subelements* x float

*Derived from* -

<span id="page-107-1"></span>**9.1.206 Point2DError**

**[SWS\_ADI\_00605]**{DRAFT} d

*Derived from* -

<span id="page-107-2"></span>**9.1.207 TrilaterationStatus**

**[SWS\_ADI\_00606]**{DRAFT} d

*Derived from* uint8\_t

*Name* TrilaterationStatus *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

kUnknown 0x02 The trilateration status is unknown.

c*[\(RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Name* Point2DError *Kind* STRUCTURE *Subelements* x float

<span id="page-107-3"></span>y float

*Description* Position with respect to the vehicle origin.

<span id="page-107-5"></span><span id="page-107-4"></span>y float

*Description* Error values for feature's 2D position {x, y}.

c*[\(RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

c*[\(RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Description* Information if feature is trilaterated with multiple signal ways or is not trilaterated.

kNormal 0x00 The 2D position {x, y} measurement is based on at least three points. kNotTrilaterated 0x01 The 2D position {x, y} measurement is based on less than three points.

108 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-108-0"></span>**9.1.208 MeasurementStatusFeature**

<span id="page-108-3"></span>*Name* MeasurementStatusFeature *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Description* Information about the measurement status of the feature.

kBackground 0x00 Shape is classified as background entity. kForeground 0x01 Shape is classified as foreground entity. kFlat 0x02 Shape is classified as flat entity. kUpright 0x03 Shape is classified as upright entity. kGround 0x04 Shape is classified as ground entity. kBuilding 0x05 Shape is classified as building entity. kVegetation 0x06 Shape is classified as vegetation entity. kRoad 0x07 Shape is classified as road entity. kNonRoad 0x08 Shape is classified as non-road entity. kSidewalk 0x09 Shape is classified as sidewalk entity. kPedestrian 0x0A Shape is classified as pedestrian entity. kVehicle 0x0B Shape is classified as vehicle entity. kTrafficSign 0x0C Shape is classified as traffic sign entity.

kPedestrianFront 0x0D Shape is classified as pedestrian front-view entity. kPedestrianSide 0x0E Shape is classified as pedestrian side-view entity. kPedestrianRear 0x0F Shape is classified as pedestrian rear-view entity.

c*[\(RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-108-2"></span>ShapeClassProValue [ProPercentage](#page-55-3)

109 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

kUnknown 0x10 Shape Class type is unknown.

**[SWS\_ADI\_00607]**{DRAFT} d

*Derived from* uint8\_t

<span id="page-108-1"></span>**9.1.209 ShapeClassTypeInfo**

**[SWS\_ADI\_00608]**{DRAFT} d

*Derived from* -

*Name* ShapeClassTypeInfo *Kind* STRUCTURE

*Subelements* CShapeClassType [ShapeClassType](#page-106-2)

*Description* Represents the shape class type information.

<span id="page-109-0"></span>**9.1.210 ShapeClassTypeInfoVector**

<span id="page-109-3"></span>*Name* ShapeClassTypeInfoVector

*Subelements* [ShapeClassTypeInfo](#page-108-2)

*Description* Represents a list of shape class type information.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-109-5"></span>NoValidShapeClass uint8\_t

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-109-4"></span>Position3D [Point3D](#page-28-3)

Position3DError [Point3DError](#page-28-4)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

110 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

ColourValueList [ColourValueVector](#page-57-3) ColourPro [ProPercentage](#page-55-3) (optional)

CFShapeClassTypeList [ShapeClassTypeInfoVector](#page-109-3)

**[SWS\_ADI\_00609]**{DRAFT} d

*Kind* VECTOR

*Derived from* -

<span id="page-109-1"></span>**9.1.211 ShapeInfo**

**[SWS\_ADI\_00610]**{DRAFT} d

*Derived from* -

<span id="page-109-2"></span>**9.1.212 ShapePointInfo**

*Derived from* -

**[SWS\_ADI\_00611]**{DRAFT} d

*Name* ShapePointInfo *Kind* STRUCTURE

*Subelements* PointExistPro [ProPercentage](#page-55-3)

*Description* Represents the Shape points information.

*Name* ShapeInfo *Kind* STRUCTURE

*Subelements* CFShapeType [ShapeType](#page-105-2)

*Description* Represents the shape related information.

<span id="page-110-0"></span>**9.1.213 ShapePointInfoVector**

<span id="page-110-3"></span>*Name* ShapePointInfoVector

*Subelements* [ShapePointInfo](#page-109-4)

*Description* Represents a list of shape point information.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-110-5"></span>ShapePointsList [ShapePointInfoVector](#page-110-3)

**[SWS\_ADI\_00612]**{DRAFT} d

*Kind* VECTOR

*Derived from* -

<span id="page-110-1"></span>**9.1.214 ShapePoints**

**[SWS\_ADI\_00613]**{DRAFT} d

*Derived from* -

<span id="page-110-2"></span>**9.1.215 ShapeReferPointInfo**

**[SWS\_ADI\_00614]**{DRAFT} d

*Name* ShapeReferPointInfo *Kind* STRUCTURE

*Subelements* PointExistPro [ProPercentage](#page-55-3)

*Name* ShapePoints *Kind* STRUCTURE

*Subelements* NoValidShapePoints uint16\_t

*Description* Represents the Shape points related information.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-110-4"></span>Position3D [Point3D](#page-28-3)

Position3DError [Point3DError](#page-28-4) OrientationNormal [Point3D](#page-28-3) (optional)

TranslationRate [Point3D](#page-28-3) (optional)

OrientationNormalError [Point3DError](#page-28-4) (optional)

TranslationRateError [Point3DError](#page-28-4) (optional) RotationRate [Orientation3D](#page-29-3) (optional)

5

111 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

5

4

RotationRateError [Orientation3DError](#page-29-4) (optional)

<span id="page-111-3"></span>ScaleChange float (optional) ScaleChangeError float (optional)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Description* Represents the Shape reference points information.

*Description* Represents a list of shape Reference point information.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Description* Represents the Shape Reference points related information.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-111-4"></span>ShapeReferPointsList [ShapeReferPointInfoVector](#page-111-3)

112 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Derived from* -

<span id="page-111-0"></span>**9.1.216 ShapeReferPointInfoVector**

*Name* ShapeReferPointInfoVector

*Subelements* [ShapeReferPointInfo](#page-110-4)

**[SWS\_ADI\_00615]**{DRAFT} d

*Kind* VECTOR

*Derived from* -

<span id="page-111-1"></span>**9.1.217 ShapeReferPoints**

**[SWS\_ADI\_00616]**{DRAFT} d

*Derived from* -

<span id="page-111-2"></span>**9.1.218 FeatureStatus**

**[SWS\_ADI\_00617]**{DRAFT} d

*Name* ShapeReferPoints *Kind* STRUCTURE

*Subelements* NoValidShapeRPs uint8\_t

4

*Name* FeatureStatus *Kind* STRUCTURE

*Derived from* -

<span id="page-112-0"></span>**9.1.219 CameraFeature**

*Derived from* -

<span id="page-112-1"></span>**9.1.220 CameraGeneralHeader**

*Kind* STRUCTURE *Subelements* Basic [HeaderBasic](#page-31-2)

*Name* CameraGeneralHeader

**[SWS\_ADI\_00619]**{DRAFT} d

*Derived from* -

**[SWS\_ADI\_00618]**{DRAFT} d

*Name* CameraFeature *Kind* STRUCTURE

*Subelements* CFStatus [FeatureStatus](#page-112-2)

*[00014\)](#page-0-0)*

*Subelements* FeatureExistPro [ProPercentage](#page-55-3)

*Description* Represents the dynamics of the features.

<span id="page-112-2"></span>FeatureID uint\_16 (optional) ObjectID uint\_16 (optional) TimestampDiff uint\_64 Observation uint\_32 (optional)

<span id="page-112-3"></span>CFShapeInfo [ShapeInfo](#page-109-5) CFShapePoints [ShapePoints](#page-110-5)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Description* Represents the Camera feature information.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_-](#page-0-0)*

CFShapeReferPoints [ShapeReferPoints](#page-111-4) (optional)

<span id="page-112-4"></span>VehicleCoordinateST [VehicleCoordinateSystemType](#page-28-5)

113 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

ColourModelType [ColourModelType](#page-25-4)

*Description* Represents the Genreal header infomation for Camera.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-113-0"></span>**9.1.221 CameraFeatureVector**

<span id="page-113-3"></span>*Name* CameraFeatureVector

*Description* Represents a list of camerqa feature information.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-113-5"></span>RecognizedFeaturesCap uint\_32 (optional)

CFeatueList [CameraFeatureVector](#page-113-3)

NoValidFeatures uint\_32

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-113-4"></span>UltrasonicProValue [ProPercentage](#page-55-3)

114 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

c*[\(RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Description* Represents the camera feature interface information.

RecognizedFeaturesStatus [RecognizedStatus](#page-24-2) (optional)

**[SWS\_ADI\_00620]**{DRAFT} d

*Kind* VECTOR *Subelements* [CameraFeature](#page-112-3)

*Derived from* -

<span id="page-113-1"></span>**9.1.222 CameraFeatures**

*Derived from* -

<span id="page-113-2"></span>**9.1.223 UltrasonicSegmentInfo**

*Kind* STRUCTURE

*Name* UltrasonicSegmentInfo

*Subelements* UltrasonicFType [UltrasonicFeatureType](#page-106-3)

*Description* Represents the Ultrasonic segmengt type information.

**[SWS\_ADI\_00622]**{DRAFT} d

*Derived from* -

**[SWS\_ADI\_00621]**{DRAFT} d

*Name* CameraFeatures *Kind* STRUCTURE

*Subelements* CFHeader [CameraGeneralHeader](#page-112-4)

<span id="page-114-0"></span>**9.1.224 ValidPointInfo**

*Derived from* -

<span id="page-114-1"></span>**9.1.225 ValidPointInfoVector**

**[SWS\_ADI\_00624]**{DRAFT} d

*Kind* VECTOR

<span id="page-114-2"></span>**9.1.226 SegmentPointsInfo**

**[SWS\_ADI\_00625]**{DRAFT} d

*Name* SegmentPointsInfo *Kind* STRUCTURE

*Subelements* NoValidPointsUltrasonic uint16\_t

*Derived from* -

*Name* ValidPointInfoVector

*Subelements* [ValidPointInfo](#page-114-3)

**[SWS\_ADI\_00623]**{DRAFT} d

*Name* ValidPointInfo *Kind* STRUCTURE *Subelements* Position2D [Point2D](#page-107-3)

> <span id="page-114-3"></span>Position2DError [Point2DError](#page-107-4) OrientationUltrasonic float (optional) OrientationUltrasonicError float (optional)

HeightUltrasonic float (optional) HeightUltrasonicError float (optional) VelocityUltrasonic [Point2D](#page-107-3) (optional)

TriStatus [TrilaterationStatus](#page-107-5)

c*[\(RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

c*[\(RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

ValidPointsList [ValidPointInfoVector](#page-114-4)

<span id="page-114-5"></span>5

115 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Description* Represents the valid points information.

*Description* Represents a list of shape points information.

VelocityUltrasonicError [Point2DError](#page-107-4) (optional)

<span id="page-114-4"></span>FeatureMStatus [MeasurementStatusFeature](#page-108-3) (optional)

4

*Derived from* -

<span id="page-115-0"></span>**9.1.227 UltrasonicFeature**

**[SWS\_ADI\_00626]**{DRAFT} d

*Derived from* -

*Name* UltrasonicFeature *Kind* STRUCTURE

<span id="page-115-1"></span>**9.1.228 UltrasonicFeatureVector**

*Name* UltrasonicFeatureVector

*Subelements* [UltrasonicFeature](#page-115-3)

**[SWS\_ADI\_00627]**{DRAFT} d

*Kind* VECTOR

<span id="page-115-2"></span>**9.1.229 UltrasonicFeatures**

**[SWS\_ADI\_00628]**{DRAFT} d

*Name* UltrasonicFeatures *Kind* STRUCTURE

*Derived from* -

*Subelements* UltrasonicFStatus [FeatureStatus](#page-112-2)

*Description* Represents the Ultrasonic feature information.

*Description* Represents a list of Ultrasonic feature information.

c*[\(RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-115-5"></span>5

116 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Description* Represents the segment points information.

c*[\(RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-115-4"></span><span id="page-115-3"></span>SegInfo [UltrasonicSegmentInfo](#page-113-4) SegmentPointsList [SegmentPointsInfo](#page-114-5)

c*[\(RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

4

RecognizedFeaturesStatus [RecognizedStatus](#page-24-2) (optional)

UltrasonicFeatueList [UltrasonicFeatureVector](#page-115-4)

*Description* Represents a 3 dimension vector, the unit will be vary according to the refering data type.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

RecognizedFeaturesCap uint\_32 (optional)

NoValidFeatures uint\_32

c*[\(RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Description* Represents the Ultrasonic feature interface information.

<span id="page-116-2"></span>azimuth float

<span id="page-116-3"></span>azimuth float

Distance}.

distance float (optional)

*Description* Error values of the {Azimuth, Elevation, Distance} to the Position {Azimuth, Elevation,

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

117 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

distance float (optional)

*Subelements* UltrasonicFHeader [GeneralHeader](#page-32-3)

*Derived from* -

<span id="page-116-0"></span>**9.1.230 Position3DSpheric**

**[SWS\_ADI\_00701]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-116-1"></span>**9.1.231 Position3DSphericError**

*Kind* STRUCTURE *Subelements* elevation float

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Name* Position3DSphericError

**[SWS\_ADI\_00702]**{DRAFT} d

*Derived from* -

*Name* Position3DSpheric *Kind* STRUCTURE *Subelements* elevation float

<span id="page-117-0"></span>**9.1.232 DetectionClassType**

**[SWS\_ADI\_00703]**{DRAFT} d

*Derived from* uint8\_t

<span id="page-117-1"></span>**9.1.233 ShapeClassVariant**

**[SWS\_ADI\_00704]**{DRAFT} d

*Derived from* uint8\_t

<span id="page-117-2"></span>**9.1.234 EllipseAxesError**

**[SWS\_ADI\_00705]**{DRAFT} d

*Name* ShapeClassVariant *Kind* TYPE\_REFERENCE

True").

kTrue 0x00 Shape is shape classification type. kFalse 0x01 Shape is not shape classification type. kUnknown 0x02 ShapeClassVariant is unknown.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Range / Symbol Limit Description*

*[00014\)](#page-0-0)*

<span id="page-117-3"></span>*Name* DetectionClassType *Kind* TYPE\_REFERENCE

*Description* The classification type for the shape. *Range / Symbol Limit Description*

kNoClassification 0x00 Detection entity is not classified. kNoise 0x01 Detection entity is noise.

kUnknown 0x07 The detection type is unknown.

kObstacle 0x02 Detection entity is an obstacle for vehicle. kUnderdriveable 0x03 Detection entity is underdrivable for vehicle. kOverdrivable 0x04 Detection entity is overdrivable for vehicle.

kNearest 0x05 Detection entity is the nearest detection of a measurement. kStrongest 0x06 Detection entity has the strongest signal of a measurement.

c*[\(RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_-](#page-0-0)*

*Description* Description of the segment's possible content for Shape classification type (Shape

118 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-117-4"></span>Classification\_False means confidence less tahn 50 % otherwise "ShapeClassification\_

*Name* EllipseAxesError *Kind* STRUCTURE *Subelements* SemiMinor float

*Derived from* -

<span id="page-118-0"></span>**9.1.235 DetectionStatus**

*Derived from* -

*[RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-118-1"></span>**9.1.236 DetectionClassTypeInfo**

*Kind* STRUCTURE

*Name* DetectionClassTypeInfo

<span id="page-118-2"></span>**9.1.237 DetectionClassTypeInfoVector**

**[SWS\_ADI\_00707]**{DRAFT} d

*Derived from* -

**[SWS\_ADI\_00708]**{DRAFT} d

**[SWS\_ADI\_00706]**{DRAFT} d

*Name* DetectionStatus *Kind* STRUCTURE

*Subelements* DetectionExistPro [ProPercentage](#page-55-3)

*Description* Represents the dynamics of the detections.

*Subelements* DClassType [DetectionClassType](#page-117-3) (optional)

*Description* Represents the detection class type information.

c*[\(RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-118-5"></span>SemiMajor float (optional)

c*[\(RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-118-4"></span>FeatureID uint\_16 (optional) ObjectID uint\_16 (optional) TimestampDiff uint\_64

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0)*

<span id="page-118-3"></span>DetectionClassPro [ProPercentage](#page-55-3) (optional)

119 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

radius of the detection.

*Description* EDistributed sender/receiver sensor (virtual sensor) the distance is the ellipse's

semi-major axis of the detection. Single sensor (real sensor) the semi-major axis is the

<span id="page-119-2"></span>*Name* DetectionClassTypeInfoVector

*Subelements* [DetectionClassTypeInfo](#page-118-3)

*Description* Represents a list of detection class type information.

c*[\(RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

RadialRelVelocity float

RCSError float (optional)

SNRError float (optional)

AmbiguityID uint\_16 (optional)

c*[\(RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

RDetetionInfo [RadarDetectionInfo](#page-119-3)

<span id="page-119-4"></span>5

120 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-119-3"></span>PositionSphericError [Position3DSphericError](#page-116-3)

RadialRelVelocityError float (optional)

MultiTargetPro [ProPercentage](#page-55-3) (optional)

FreeSpacePro [ProPercentage](#page-55-3) (optional) NoValidDetectionClass uint\_32 (optional)

DetectionAmbiguityPro [ProPercentage](#page-55-3) (optional)

RDetectionClassTypeList [DetectionClassTypeInfoVector](#page-119-2) (optional)

*Kind* VECTOR

<span id="page-119-0"></span>**9.1.238 RadarDetectionInfo**

**[SWS\_ADI\_00709]**{DRAFT} d

*Derived from* -

<span id="page-119-1"></span>**9.1.239 RadarDetection**

**[SWS\_ADI\_00710]**{DRAFT} d

*Name* RadarDetection *Kind* STRUCTURE

*Name* RadarDetectionInfo *Kind* STRUCTURE

*Subelements* PositionSpheric [Position3DSpheric](#page-116-2)

RCS float

SNR float

*Description* Represents the radar detection information.

*Subelements* RDetectionStatus [DetectionStatus](#page-118-4)

*Derived from* -

<span id="page-120-3"></span>4

*Derived from* -

<span id="page-120-0"></span>**9.1.240 RadarDetectionVector**

*Name* RadarDetectionVector

*Subelements* [RadarDetection](#page-119-4)

**[SWS\_ADI\_00711]**{DRAFT} d

*Kind* VECTOR

<span id="page-120-1"></span>**9.1.241 RadarDetectionsInfo**

**[SWS\_ADI\_00712]**{DRAFT} d

*Derived from* -

<span id="page-120-2"></span>**9.1.242 AmbiguityDomainInfo**

**[SWS\_ADI\_00713]**{DRAFT} d

*Name* RadarDetectionsInfo *Kind* STRUCTURE

*Derived from* -

*Description* Represents the Radar detection information.

*Description* Represents a list of radar detection information.

*Subelements* RecognizedDetectionsCap uint\_32 (optional)

*Description* Represents the radar detections information.

c*[\(RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

c*[\(RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

NoValidDetections uint\_32

c*[\(RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-120-4"></span>RecognizedDetectionsStatus [RecognizedStatus](#page-24-2) (optional)

RadarDetectionList [RadarDetectionVector](#page-120-3)

121 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Name* AmbiguityDomainInfo *Kind* STRUCTURE

*Derived from* -

<span id="page-121-0"></span>**9.1.243 RadarDetections**

*Derived from* -

<span id="page-121-1"></span>**9.1.244 LidarDetectionInfo**

**[SWS\_ADI\_00715]**{DRAFT} d

*Name* LidarDetectionInfo *Kind* STRUCTURE

*Subelements* PositionSpheric [Position3DSpheric](#page-116-2)

**[SWS\_ADI\_00714]**{DRAFT} d

*Name* RadarDetections *Kind* STRUCTURE

*Subelements* Header [GeneralHeader](#page-32-3)

*Subelements* VelocityAmbiguity [RadialVelocityAmbiguityDomain](#page-26-3) (optional)

c*[\(RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-121-2"></span>RangeAmbiguity [RangeAmbiguityDomain](#page-26-4) (optional)

*Description* Radar Sensor Ambiguity Domain informaiton if the sensor has related capability.

<span id="page-121-4"></span>SensorMountingPos [SensorMountingInfo](#page-30-4) HeaderAmbiguityInfo [AmbiguityDomainInfo](#page-121-2) RDetectionsInfo [RadarDetectionsInfo](#page-120-4)

<span id="page-121-3"></span>PositionSphericError [Position3DSphericError](#page-116-3)

5

122 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

5

*Description* Represents the radar detection interface information.

c*[\(RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

HeightLidar float (optional) HeightLidarError float (optional) RadialRelVelocity float (optional) RadialRelVelocityError float (optional)

Reflectivity float

AzimuthAmbiguity [AngleAzimuthAmbiguityDomain](#page-27-3) (optional) ElevationAmbiguity [AngleElevationAmbiguityDomain](#page-27-4) (optional)

4

ReflectivityError float (optional)

c*[\(RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-122-4"></span><span id="page-122-3"></span>LDetetionInfo [LidarDetectionInfo](#page-121-3)

c*[\(RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

c*[\(RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

123 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Description* Represents the lidar detection information.

*Subelements* LDetectionStatus [DetectionStatus](#page-118-4)

*Description* Represents the lidar detection information.

*Description* Represents a list of lidar detection information.

*Derived from* -

<span id="page-122-0"></span>**9.1.245 LidarDetection**

*Derived from* -

<span id="page-122-1"></span>**9.1.246 LidarDetectionVector**

**[SWS\_ADI\_00717]**{DRAFT} d

*Kind* VECTOR

<span id="page-122-2"></span>**9.1.247 LidarDetectionsInfo**

**[SWS\_ADI\_00718]**{DRAFT} d

*Derived from* -

*Name* LidarDetectionVector

*Subelements* [LidarDetection](#page-122-3)

**[SWS\_ADI\_00716]**{DRAFT} d

*Name* LidarDetection *Kind* STRUCTURE

FreeSpacePro [ProPercentage](#page-55-3) (optional) LidarClassType [DetectionClassType](#page-117-3) (optional)

4

*Name* LidarDetectionsInfo *Kind* STRUCTURE

*Derived from* -

<span id="page-123-0"></span>**9.1.248 LidarDetections**

*Derived from* -

**[SWS\_ADI\_00719]**{DRAFT} d

*Name* LidarDetections *Kind* STRUCTURE

<span id="page-123-1"></span>**9.1.249 CDShapeClassTypeInfo**

*Kind* STRUCTURE

*Name* CDShapeClassTypeInfo

<span id="page-123-2"></span>**9.1.250 CDShapeClassTypeInfoVector**

**[SWS\_ADI\_00721]**{DRAFT} d

*Subelements* DetectionShapClassType [ShapeClassType](#page-106-2)

*Description* Represents the shape class type information.

**[SWS\_ADI\_00720]**{DRAFT} d

*Derived from* -

*Subelements* Header [GeneralHeader](#page-32-3)

*Description* Represents the lidar detection interface information.

c*[\(RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Subelements* RecognizedDetectionsCap uint\_32 (optional)

*Description* Represents the lidar detections information.

NoValidDetections uint\_32

c*[\(RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-123-3"></span>RecognizedDetectionsStatus [RecognizedStatus](#page-24-2) (optional)

LidarDetectionList [LidarDetectionVector](#page-122-4)

<span id="page-123-5"></span>SensorMountingPos [SensorMountingInfo](#page-30-4) LDetectionsInfo [LidarDetectionsInfo](#page-123-3)

<span id="page-123-4"></span>DetectionShapeClassVariant [ShapeClassVariant](#page-117-4)

124 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-124-2"></span>*Name* CDShapeClassTypeInfoVector

*Description* Represents a list of shape class type information.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-124-4"></span>FreeSpacePro [ProPercentage](#page-55-3) (optional)

ShapeAmbiguityID uint16\_t (optional) ColourValueList [ColourValueVector](#page-57-3) ColourConfidence [ProPercentage](#page-55-3) (optional)

ShapeClassTypeList [CDShapeClassTypeInfoVector](#page-124-2)

NoValidShapeClass uint8\_t

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-124-3"></span>PositionSpheric [Position3DSpheric](#page-116-2)

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

PositionSphericError [Position3DSphericError](#page-116-3)

125 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Description* Represents the Camera detection related information.

*Subelements* [CDShapeClassTypeInfo](#page-123-4)

*Kind* VECTOR

<span id="page-124-0"></span>**9.1.251 CameraDetectionInfo**

**[SWS\_ADI\_00722]**{DRAFT} d

*Derived from* -

<span id="page-124-1"></span>**9.1.252 CDShapePoint**

*Derived from* -

**[SWS\_ADI\_00723]**{DRAFT} d

*Name* CDShapePoint *Kind* STRUCTURE

*Subelements* PointProValue [ProPercentage](#page-55-3)

*Description* Represents the Shape point information.

*Name* CameraDetectionInfo *Kind* STRUCTURE

*Subelements* DetectionShapeType [ShapeType](#page-105-2)

*Derived from* -

<span id="page-125-0"></span>**9.1.253 CDShapePointVectorType**

<span id="page-125-4"></span>*Name* CDShapePointVector

*Description* Represents a list of shape point information.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-125-5"></span>CDShapePointsList [CDShapePointVector](#page-125-4)

**[SWS\_ADI\_00724]**{DRAFT} d

*Kind* VECTOR *Subelements* [CDShapePoint](#page-124-3)

<span id="page-125-1"></span>**9.1.254 CDShapePointsInfo**

**[SWS\_ADI\_00725]**{DRAFT} d

*Derived from* -

<span id="page-125-2"></span>**9.1.255 CameraDetection**

*Derived from* -

**[SWS\_ADI\_00726]**{DRAFT} d

*Name* CameraDetection *Kind* STRUCTURE

<span id="page-125-3"></span>**9.1.256 CameraDetectionVector**

**[SWS\_ADI\_00727]**{DRAFT} d

*Subelements* CDetectionStatus [DetectionStatus](#page-118-4)

*Description* Represents the Camera detection information.

*Name* CDShapePointsInfo *Kind* STRUCTURE

*Subelements* NoValidShapePoints uint16\_t

*Description* Represents the Shape points related information.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-125-6"></span>CDetetionInfo [CameraDetectionInfo](#page-124-4) CDShapePoints [CDShapePointsInfo](#page-125-5)

126 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Derived from* -

<span id="page-126-3"></span>*Name* CameraDetectionVector

*Description* Represents a list of Camera detection information.

*Subelements* RecognizedDetectionsCap uint\_32 (optional)

*Description* Represents the Camera detections information.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

NoValidDetections uint\_32

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-126-4"></span>RecognizedDetectionsStatus [RecognizedStatus](#page-24-2) (optional)

CameraDetectionList [CameraDetectionVector](#page-126-3)

<span id="page-126-5"></span>SensorMountingPos [SensorMountingInfo](#page-30-4) CDetectionsInfo [CameraDetectionsInfo](#page-126-4)

127 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Description* Represents the Camera detection interface information.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Subelements* [CameraDetection](#page-125-6)

*Kind* VECTOR

<span id="page-126-0"></span>**9.1.257 CameraDetectionsInfo**

*Name* CameraDetectionsInfo *Kind* STRUCTURE

**[SWS\_ADI\_00728]**{DRAFT} d

*Derived from* -

<span id="page-126-1"></span>**9.1.258 CameraDetections**

**[SWS\_ADI\_00729]**{DRAFT} d

*Derived from* -

*Name* CameraDetections *Kind* STRUCTURE

<span id="page-126-2"></span>**9.1.259 UltrasonicDetectionInfo**

**[SWS\_ADI\_00730]**{DRAFT} d

*Subelements* CDHeader [GeneralHeader](#page-32-3)

*Derived from* -

*Name* UltrasonicDetectionInfo

*Subelements* Reflectivity float (optional)

<span id="page-127-3"></span>EllipseSemiMinorAxis float

*Description* Represents the Ultrasonic detection information.

*Subelements* UltrasonicDetectionStatus [DetectionStatus](#page-118-4)

*Description* Represents the Ultrasonic detection information.

*Description* Represents a list of Ultrasonic detection information.

c*[\(RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

128 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

c*[\(RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

EllipseSemiMajorAxis float (optional)

HeightUltrasonic float (optional) HeightUltrasonicError float (optional)

c*[\(RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

UltrasonicEllipseAxesError [EllipseAxesError](#page-118-5)

<span id="page-127-5"></span><span id="page-127-4"></span>UltrasonicDetetionInfo [UltrasonicDetectionInfo](#page-127-3)

*Kind* STRUCTURE

*Derived from* -

<span id="page-127-0"></span>**9.1.260 UltrasonicDetection**

**[SWS\_ADI\_00731]**{DRAFT} d

*Derived from* -

*Name* UltrasonicDetection *Kind* STRUCTURE

<span id="page-127-1"></span>**9.1.261 UltrasonicDetectionVector**

*Name* UltrasonicDetectionVector

*Subelements* [UltrasonicDetection](#page-127-4)

**[SWS\_ADI\_00732]**{DRAFT} d

*Kind* VECTOR

<span id="page-127-2"></span>**9.1.262 UltrasonicDetectionsInfo**

**[SWS\_ADI\_00733]**{DRAFT} d

*Derived from* -

*Name* UltrasonicDetectionsInfo

*Subelements* RecognizedDetectionsCap uint\_32 (optional)

*Description* Represents the Ultrasonic detections information.

NoValidDetections uint\_32

c*[\(RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

<span id="page-128-4"></span>SensorMountingPos [SensorMountingInfo](#page-30-4)

*Description* Represents the Ultrasonic detection interface information.

This chapter lists all provided service interfaces of the [ADI](#page-10-1).

c*[\(RS\\_ADI\\_00004,](#page-0-0) [RS\\_ADI\\_00012,](#page-0-0) [RS\\_ADI\\_00013,](#page-0-0) [RS\\_ADI\\_00014\)](#page-0-0)*

*Kind* ProvidedPort *Interface* SensorInterface

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004\)](#page-0-0)*

129 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

UltrasonicDetectionsInfo [UltrasonicDetectionsInfo](#page-128-3)

<span id="page-128-3"></span>RecognizedDetectionsStatus [RecognizedStatus](#page-24-2) (optional)

UltrasonicDetectionList [UltrasonicDetectionVector](#page-127-5)

*Kind* STRUCTURE

*Derived from* -

<span id="page-128-0"></span>**9.1.263 UltrasonicDetections**

**[SWS\_ADI\_00734]**{DRAFT} d

*Derived from* -

<span id="page-128-1"></span>**9.2 Service Interfaces**

<span id="page-128-2"></span>**9.2.1 Sensor Interfaces Port**

**[SWS\_ADI\_01000]**{DRAFT} d

*Name* SensorInterface

*Description Variation*

*Name* UltrasonicDetections *Kind* STRUCTURE

*Subelements* Header [GeneralHeader](#page-32-3)

*Description* The capability vector of the service indicates the presence of the optional signals of

*Description* The capability vector of the servie indicates the presence of the optional signals of

130 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-129-0"></span>**9.2.2 Object level Interfaces**

**[SWS\_ADI\_01001]**{DRAFT} d

*Description* Get the capability vector of the service.

*Direction* OUT

the event. *Type* [CapabilityVector](#page-22-6)

*Description* The potentially moving object list is reported by a sensor in a measurement cycle.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004\)](#page-0-0)*

the event. *Type* [CapabilityVector](#page-22-6)

capVector

*Variation*

*Name* PMObjectsService *NameSpace* ara::adi::sensoritf

*Method* Capability

*Events* PMObjects

*Type* [PMObjects](#page-46-3)

**[SWS\_ADI\_01002]**{DRAFT} d

*Description* Get the capability vector of the service.

*Direction* OUT

capVector

*Variation*

*Name* RObjectsService *NameSpace* ara::adi::sensoritf

*Method* Capability

*FireAndForget* false

*Parameter*

*FireAndForget* false

*Parameter*

*Events* RoadObject

*Type* [RObjects](#page-66-3)

**[SWS\_ADI\_01003]**{DRAFT} d

*Description* Get the capability vector of the service.

*Direction* OUT

capVector

*Variation*

*Name* SObjectsService *NameSpace* ara::adi::sensoritf

*Method* Capability

*Events* StaticObject

*Type* [StaticObjects](#page-86-4)

<span id="page-130-0"></span>**9.2.3 Feature level Interfaces**

**[SWS\_ADI\_01004]**{DRAFT} d

*Name* CameraFeaturesService *NameSpace* ara::adi::sensoritf

*Description* Get the capability vector of the service.

*Method* Capability

*FireAndForget* false *Parameter* capVector

*FireAndForget* false

*Parameter*

*Description* The road object list is reported by a sensor in a measurement cycle.

the event. *Type* [CapabilityVector](#page-22-6)

*Description* The static object list is reported by a sensor in a measurement cycle.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004\)](#page-0-0)*

5

131 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004\)](#page-0-0)*

*Description* The capability vector of the servie indicates the presence of the optional signals of

4

the event. *Type* [CapabilityVector](#page-22-6)

*Description* The camera feature list is reported by a sensor during one measurement cycle.

the event. *Type* [CapabilityVector](#page-22-6)

*Description* The Ultrasonic Feature list is reported by a sensor in a measurement cycle.

132 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Variation*

*Events* CameraFeatureEvent

*Type* [CameraFeatures](#page-113-5)

**[SWS\_ADI\_01005]**{DRAFT} d

*NameSpace* ara::adi::sensoritf

*Method* Capability

*FireAndForget* false

c*[\(RS\\_ADI\\_00004\)](#page-0-0)*

*Parameter*

*Name* UltrasonicFeaturesService

*Description* Get the capability vector of the service.

*Direction* OUT

capVector

*Variation*

*Events* UltrasonicFeaturesEvent

*Type* [UltrasonicFeatures](#page-115-5)

<span id="page-131-0"></span>**9.2.4 Detection level Interfaces**

**[SWS\_ADI\_01006]**{DRAFT} d

c*[\(RS\\_ADI\\_00001\)](#page-0-0)*

*Direction* OUT

*Description* The capability vector of the servie indicates the presence of the optional signals of

*Description* The capability vector of the servie indicates the presence of the optional signals of

*Description* The capability vector of the servie indicates the presence of the optional signals of

*Description* The capability vector of the servie indicates the presence of the optional signals of

133 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Name* RadarDetectionsService *NameSpace* ara::adi::sensoritf

*Description* Get the capability vector of the service.

*Direction* OUT

the event. *Type* [CapabilityVector](#page-22-6)

*Description* The radar detection list is reported by a sensor in a measurement cycle.

the event. *Type* [CapabilityVector](#page-22-6)

*Description* The Lidar detection list is reported by a sensor in a measurement cycle.

capVector

*Variation*

*Events* RadarDetectionsEvent

*Type* [RadarDetections](#page-121-4)

**[SWS\_ADI\_01007]**{DRAFT} d

*Name* LidarDetectionsService *NameSpace* ara::adi::sensoritf

*Description* Get the capability vector of the service.

*Direction* OUT

capVector

*Variation*

*Events* LidarDetectionsEvent

*Type* [LidarDetections](#page-123-5)

**[SWS\_ADI\_01008]**{DRAFT} d

c*[\(RS\\_ADI\\_00002\)](#page-0-0)*

c*[\(RS\\_ADI\\_00003\)](#page-0-0)*

*Method* Capability

*FireAndForget* false

*Parameter*

*Method* Capability

*FireAndForget* false

*Parameter*

*Description* The capability vector of the servie indicates the presence of the optional signals of

*Description* The capability vector of the servie indicates the presence of the optional signals of

*Name* CameraDetectionsService

*Description* Get the capability vector of the service.

*Direction* OUT

the event. *Type* [CapabilityVector](#page-22-6)

*Description* The camera detection list is reported by a sensor in a measurement cycle.

the event. *Type* [CapabilityVector](#page-22-6)

*Description* The Ultrasonic Detection list is reported by a sensor in a measurement cycle.

134 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

capVector

*Variation*

*Events* CameraDetectionsEvent

*Type* [CameraDetections](#page-126-5)

**[SWS\_ADI\_01009]**{DRAFT} d

*NameSpace* ara::adi::sensoritf

*Method* Capability

*FireAndForget* false

c*[\(RS\\_ADI\\_00004\)](#page-0-0)*

*Parameter*

*Name* UltrasonicDetectionsService

*Description* Get the capability vector of the service.

*Direction* OUT

capVector

*Variation*

*Events* UltrasonicDetectionsEvent

*Type* [UltrasonicDetections](#page-128-4)

c*[\(RS\\_ADI\\_00001\)](#page-0-0)*

*NameSpace* ara::adi::sensoritf

*Method* Capability

*FireAndForget* false

*Parameter*

*Description* The capability vector of the servie indicates the presence of the optional signals of

*Description* The capability vector of the servie indicates the presence of the optional signals of

135 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-134-0"></span>**9.2.5 Supportive Interfaces**

**[SWS\_ADI\_01010]**{DRAFT} d

*NameSpace* ara::adi::sensoritf

*Method* Capability

*FireAndForget* false

*Parameter*

*Name* SensorPerformanceService

*Description* Get the capability vector of the service.

*Direction* OUT

*Description* The sensor performance information is reported by a sensor.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004\)](#page-0-0)*

the event. *Type* [CapabilityVector](#page-22-6)

the event. *Type* [CapabilityVector](#page-22-6)

capVector

*Variation*

*Events* SPerformance

*Type* [SensorPerformance](#page-101-4)

**[SWS\_ADI\_01011]**{DRAFT} d

*Name* SensorHealthService *NameSpace* ara::adi::sensoritf

*Description* Get the capability vector of the service.

*Direction* OUT

capVector

*Variation*

*Method* Capability

*FireAndForget* false

*Parameter*

*Events* SHealth

*Type* [SensorHealthInfo](#page-105-3)

*Description* The sensor health information is reported by a sensor.

c*[\(RS\\_ADI\\_00001,](#page-0-0) [RS\\_ADI\\_00002,](#page-0-0) [RS\\_ADI\\_00003,](#page-0-0) [RS\\_ADI\\_00004\)](#page-0-0)*

136 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-136-0"></span>**10 Capability Configuration**

<span id="page-136-2"></span>**10.1.1 PMObjectsService Capability Vector**

of the optional element, while 0 means absent.

0 Interface ID (A.1.3) [InterfaceID](#page-23-2)

6 Recognized potentially moving objects capability

7 Recognized potentially moving objects status

21 Dimension (length, width, height) (A.2.22) Height

27 Angle to object edge to lane (left edge right lane,

right edge left lane)(A.2.38)

(A.1.9.1)

(A.1.10.1)

only

 Cycle counter (A.1.5.1) CycleCounter in [HeaderBasic](#page-31-2) Interface cycle time (A.1.6) ItfCycleTime in [HeaderBasic](#page-31-2) Interface cycle time variation (A.1.7) ItfCycleTimeV in [HeaderBasic](#page-31-2) Tracking motion model (A.1.12) [TrackingMotionModel](#page-25-2)

8 Object grouping ID (A.2.2) GroupingObjectID in [ObjectStatus](#page-41-2) 9 Observation object level (A.2.4) Observation in [ObjectStatus](#page-41-2) 10 Track quality (A.2.5) TrackQuality in [ObjectStatus](#page-41-2)

 Position (x, y, z) (A.2.8) z vector PMOPosition in [PMObjectDynamics](#page-40-3) Orientation (yaw, pitch, roll)(A.2.10) PMOrientation in [PMObjectDynamics](#page-40-3) Velocity (x, y, z) (A.2.12) PMOVelocity in [PMObjectDynamics](#page-40-3) Acceleration (x, y, z) (A.2.14) PMOAcceleration in [PMObjectDynamics](#page-40-3)

17 Orientation rate kinematic point yaw (A.2.18) KPOrientation in [PMObjectDynamics](#page-40-3)

18 Road level (A.2.20) PMORoadLevel in [PMObjectDynamics](#page-40-3) [\(](#page-35-2)

19 Movement status (A.2.21) PMOMovementStatus in [PMObjectDynamics](#page-40-3) [\(](#page-34-2)

11 Reference point (A.2.7) [ReferencePoints](#page-33-2)

The table below includes the capability bit setting for the optional elements for PMObjectsService, which also refers to ISO 23150.The Bit setting to 1 means the presence

5 Motion type (A.1.13) [MotionType](#page-25-3) Madatory except

16 Kinematic point (x, y, z) (A.2.16) KinematicPoint in [PMObjectDynamics](#page-40-3) depend on bit 17

[Roadlevel](#page-35-2))

20 Potentially moving object bounding box LSG [PMOBoundingBox](#page-41-3) Relevant:Camera

 Bounding box ground clearance (A.2.24) GroundClearance in [PMOBoundingBox](#page-41-3) subset of bit 20 Included geometric structures (A.2.25) [GeometricStructures](#page-36-2) in [PMOBoundingBox](#page-41-3) subset of bit 20 Potentially moving object lights LSG [PMOLights](#page-43-5) Relevant:Camera Potentially moving object type person LSG [PMOPersonPose](#page-44-5) Relevant:Camera

5

137 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

26 Lane related information LSG [LaneInfo](#page-45-2) LSG

[MovementStatus](#page-34-2))

[DimensionBox](#page-35-3) in [PMOBoundingBox](#page-41-3) subset of bit 20

[Angle2ObjectEdge2Line](#page-39-3) in [LaneInfo](#page-45-2) subset of bit 26

PMOCap in [PMObjects](#page-46-3)

[RecognizedStatus](#page-24-2)

**Bit Reference Singal in ISO23150 Reference Element in PMObjectService Option**

<span id="page-136-1"></span>**10.1 Object Level Service**

AUTOSAR AP R20-11

USS

(A.2.18)

4

30 Scale change object level (A.2.43) ScaleChange in [PMObject](#page-45-4) Relevant: camera 31 Entity radar cross section (A.2.44) EntityRCS in [PMObject](#page-45-4) Relevant: radar 32 Entity lidar reflectivity (A.2.45) EntityLidarReflectivity in [PMObject](#page-45-4) Relevant: lidar

39 Dimension error (length, width, height) (A.2.23) [PMOBoundingBox](#page-41-3) in [PMOBoundingBox](#page-41-3) subset of bit 20 40 Person pose error (yaw, pitch, roll) (A.2.36) PoseError in [Pose](#page-44-3) subset of bit 25

[Info](#page-45-2)

**Table 10.1: Capability Vector of PMObjectService**

The table below includes the capability bit setting for the optional elements for RObjectService, which also refers to ISO 23150.The Bit setting to 1 means the presence of

5 Colour model type (A.1.14) [ColourModelType](#page-25-4) Relevant for Cam-

6 Road surface list [RoadSurface](#page-56-4) optional list

8 Road surface roughness (A.2.53) SurfaceRoughness in [RoadSurface](#page-56-4) subset of bit 6 9 Road markings list [Roadmarkings](#page-63-4) optional list

[ings](#page-63-4)

11 Recognized road markings status (A.1.10.2) [RecognizedStatus](#page-24-2) in [Roadmarkings](#page-63-4) subset of bit 9

[marking](#page-62-5)

5

138 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

10 Recognized road markings capability (A.1.9.2) RecognizedRoadMarkingCap in [Roadmark-](#page-63-4)

12 Object grouping ID (A.2.2) GroupingObjectID in [ObjectStatus](#page-41-2) in [Road-](#page-62-5)

**Bit Reference Singal in ISO23150 Reference Element in RObjectsService Option**

KPOrentationError in [PMObjectDynamics](#page-40-3)

[Angle2ObjectEdge2LineError](#page-39-4) in [Lane-](#page-45-2)

**Bit Reference Singal in ISO23150 Reference Element in PMObjectService Option** 28 Percentage side lane (left, right)(A.2.40) [PercentageSideLane](#page-40-2) in [LaneInfo](#page-45-2) subset of bit 26

29 Motion related information LSG [MotionInfo](#page-45-3) LSG

 Position error (x, y, z) (A.2.9) PMOPositionError in [PMObjectDynamics](#page-40-3) Orientation error (yaw, pitch, roll) (A.2.11) PMOrientationError in [PMObjectDynamics](#page-40-3) Velocity error (x, y, z) (A.2.13) PMOVelocityError in [PMObjectDynamics](#page-40-3) Acceleration error (x, y, z) (A.2.15) PMOAccelerationError in [PMObjectDynamics](#page-40-3)

37 Kinematic point error (x, y, z) (A.2.17) KPError in [PMObjectDynamics](#page-40-3)

38 Orientation rate kinematic point error yaw

41 Angle to object edge to lane error (left edge right lane, right edge left lane) (A.2.39)

<span id="page-137-0"></span>**10.1.2 RObjectsService Capability Vector**

the optional element, while 0 means absent.

7 Number of valid road surface condition classifi-

cations (A.2.50)

0 Interface ID (A.1.3) [InterfaceID](#page-23-2)

 Cycle counter (A.1.5.1) CycleCounter in [HeaderBasic](#page-31-2) Interface cycle time (A.1.6) ItfCycleTime in [HeaderBasic](#page-31-2) Interface cycle time variation (A.1.7) ItfCycleTimeV in [HeaderBasic](#page-31-2) Tracking motion model (A.1.12) [TrackingMotionModel](#page-25-2)

(A.2.19)

AUTOSAR AP R20-11

subset of bit 26

era

subset of bit 9

subset of bit 9

NoConditionClass in [RoadSurface](#page-56-4) subset of bit 6

4

**Bit Reference Singal in ISO23150 Reference Element in RObjectsService Option**

[ing](#page-62-5)

[ing](#page-62-5)

 Arrow orientation (A.2.57) ArrowOrientation in [ROMarkingT](#page-57-4) subset of bit 9 Sign type (A.2.59) [SignType](#page-50-2) in [ROMarkingT](#page-57-4) subset of bit 9 Sign type confidence (A.2.60) SignTypeConfidence in [ROMarkingT](#page-57-4) subset of bit 9 Sign value (A.2.61) SignValue in [ROMarkingT](#page-57-4) subset of bit 9 Sign value unit (A.2.62) SignUnit in [ROMarkingT](#page-57-4) ([SignValueUnit](#page-50-3)) subset of bit 9 Colour classification confidence (A.2.64) ColourConfidence in [ROMarkingT](#page-57-4) subset of bit 9

[alsInfo](#page-59-3))

22 Width polynomial (A.2.72) WidthPolynomials in [PolynomialsInfo](#page-59-3) subset of bit 21

[alsInfo](#page-59-3)

24 Height polynomial (A.2.75) HeightPolynomials in [PolynomialsInfo](#page-59-3) subset of bit 21

[alsInfo](#page-59-3)

26 Number of valid data ranges (A.2.78) NoDataRanges in [PolynomialsInfo](#page-59-3) subset of bit 21 27 Road marking polyline ROPolylines in [Roadmarking](#page-62-5) ( [Polylines](#page-62-4)) LSG Relevant cam-

 Vertex point confidence (x,y,z) (A.2.85) Confidence in [VertexPointInfo](#page-61-2) subset of bit 27 Width vertex confidence (A.2.88) WidthVertexConfidence in [VertexPointInfo](#page-61-2) subset of bit 27 Height vertex (A.2.89) HeightVertex in [VertexPointInfo](#page-61-2) subset of bit 27 Height vertex confidence (A.2.91) HeightVertexConfidence in [VertexPointInfo](#page-61-2) subset of bit 27 Road boundaries [RoadBoundaries](#page-65-5) Optional list

[aries](#page-65-5)

[Role](#page-54-2))

[Role](#page-54-2))

[ties](#page-52-5)

[ROBoundaryType](#page-64-2)

[PolynomialsInfo](#page-59-3))

5

139 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

34 Recognized road boundaries status (A.1.10.2) [RecognizedStatus](#page-24-2) in [RoadBoundaries](#page-65-5) subset of bit 32

[jectStatus](#page-41-2)) in [RoadBoundaries](#page-65-5)

[Status](#page-41-2)) in [RoadBoundaries](#page-65-5)

[Status](#page-41-2)) in [RoadBoundaries](#page-65-5)

13 Observation object level (A.2.4) Observation in [ObjectStatus](#page-41-2) in [Roadmark-](#page-62-5)

14 Track quality (A.2.5) TrackQuality in [ObjectStatus](#page-41-2) in [Roadmark-](#page-62-5)

21 Road marking polynomials LSG ROPolylines in [Roadmarking](#page-62-5) ([Polynomi-](#page-59-3)

23 Width polynomial confidence (A.2.74) WidthPolynomialsConfidence in [Polynomi-](#page-59-3)

25 Height polynomial confidence (A.2.77) HeightPolynomialsConfidence in [Polynomi-](#page-59-3)

33 Recognized road boundaries capability (A.1.9.3) RecognizedRoadMarkingCap in [RoadBound-](#page-65-5)

35 Object grouping ID (A.2.2) GroupingObjectID in ROBoundaryStatus([Ob-](#page-41-2)

36 Observation object level (A.2.4) Observation in ROBoundaryStatus([Object-](#page-41-2)

37 Track quality (A.2.5) TrackQuality in ROBoundaryStatus([Object-](#page-41-2)

38 Lane boundary role (A.2.95) Role in [ROBoundaryType](#page-64-2)( [LaneBoundary-](#page-54-2)

39 Lane boundary role confidence (A.2.96) Role in [ROBoundaryType](#page-64-2)( [LaneBoundary-](#page-54-2)

40 Road boundary properties RBProperties ([RoadBoundaryProperties](#page-52-5)) in

41 Colour classification confidence (A.2.64) ColourConfidence in [RoadBoundaryProper-](#page-52-5)

42 Road boundary polynomials RBPolynomialsInfor in [RoadBoundaryInfo](#page-65-3) [\(](#page-59-3)

AUTOSAR AP R20-11

subset of bit 9

subset of bit 9

LSG Relevant camera, lidars; subset of

subset of bit 21

subset of bit 21

era, lidars; subset of

subset of bit 32

subset of bit 32

subset of bit 32

subset of bit 32

subset of bit 32

subset of bit 32

subset of bit 41

bit 32

32

LSG Relevant: camera, subset of

LSG Relevant: camera, lidar, radar,subset of bit

bit 9

bit 9

[alsInfo](#page-59-3)

Height polynomial (A.2.75) HeightPolynomials in [PolynomialsInfo](#page-59-3) subset of bit 42

[alsInfo](#page-59-3)

 Number of valid data ranges (A.2.78) NoDataRanges in [PolynomialsInfo](#page-59-3) subset of bit 42 Road boundary polyline RBPolylines in [RoadBoundaryInfo](#page-65-3) LSG Relevant:

 Vertex point confidence (x,y,z) (A.2.85) Confidence in [VertexPointInfo](#page-61-2) subset of bit 48 Width vertex (A.2.86) WidthVertex in [VertexPointInfo](#page-61-2) subset of bit 48 Width vertex confidence (A.2.88) WidthVertexConfidence in [VertexPointInfo](#page-61-2) subset of bit 48 Height vertex (A.2.89) HeightVertex in [VertexPointInfo](#page-61-2) subset of bit 48 Height vertex confidence (A.2.91) HeightVertexConfidence in [VertexPointInfo](#page-61-2) subset of bit 48 Polynomial error (A.2.70) PolynomialError in [PolynomialsInfo](#page-59-3) subset of bit 21 Width polynomial error (A.2.73) WidthPolynomialsError in [PolynomialsInfo](#page-59-3) subset of bit 21 Height polynomial error (A.2.76) HeightPolynomialsError in [PolynomialsInfo](#page-59-3) subset of bit 21 Width vertex error (A.2.87) WidthVertexError in [VertexPointInfo](#page-61-2) subset of bit 27 Height vertex error (A.2.90) HeightVertexError in [VertexPointInfo](#page-61-2) subset of bit 27 Polynomial error (A.2.70) PolynomialError in [PolynomialsInfo](#page-59-3) subset of bit 42 Width polynomial error (A.2.73) WidthPolynomialsError in [PolynomialsInfo](#page-59-3) subset of bit 42 Height polynomial error (A.2.76) HeightPolynomialsError in [PolynomialsInfo](#page-59-3) subset of bit 42 Width vertex error (A.2.87) WidthVertexError in [VertexPointInfo](#page-61-2) subset of bit 48 Height vertex error (A.2.90) HeightVertexError in [VertexPointInfo](#page-61-2) subset of bit 48 **Table 10.2: Capability Vector of RObjectsService**

The table below includes the capability bit setting for the optional elements for SObjectsService, which also refers to ISO 23150.The Bit setting to 1 means the presence

**Bit Reference Singal in ISO23150 Reference Element in SObjectsService Option**

 General landmarks [GeneralLandmarks](#page-75-5) optional list Traffic signs [TrafficSigns](#page-79-5) optional list Traffic lights [TrafficLights](#page-85-4) optional list 

140 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

**Bit Reference Singal in ISO23150 Reference Element in RObjectsService Option** Width polynomial (A.2.72) WidthPolynomials in [PolynomialsInfo](#page-59-3) subset of bit 42

Width polynomial confidence (A.2.74) WidthPolynomialsConfidence in [Polynomi-](#page-59-3)

Height polynomial confidence (A.2.77) HeightPolynomialsConfidence in [Polynomi-](#page-59-3)

<span id="page-139-0"></span>**10.1.3 SObjectsService Capability Vector**

of the optional element, while 0 means absent.

Interface ID (A.1.3) [InterfaceID](#page-23-2)

 Cycle counter (A.1.5.1) CycleCounter in [HeaderBasic](#page-31-2) Interface cycle time (A.1.6) ItfCycleTime in [HeaderBasic](#page-31-2) Interface cycle time variation (A.1.7) ItfCycleTimeV in [HeaderBasic](#page-31-2) AUTOSAR AP R20-11

subset of bit 42

subset of bit 42

camera, lidar, radar subset of bit 32

4

[alLandmarks](#page-75-5)

[alLandmarks](#page-75-5)

[Landmarks](#page-75-5)

[Landmarks](#page-75-5)

[tion](#page-73-4)

[mark](#page-74-4)

13 Orientation object level-vertical (A.2.101) OrientationVertical in [Landmarkposition](#page-73-4) subset of bit 4

15 Dimension (length, width, height) (A.2.22) height BoxDimension in [BboxInfo](#page-74-3) subset of bit 14 16 Recognized traffic signs capability (A.1.9.1) RecognizedTrafficSignsCap in [TrafficSigns](#page-79-5) subset of bit 5

21 Recognized traffic lights capability (A.1.9.1) RecognizedTrafficLightsCap in [TrafficSigns](#page-79-5) subset of bit 6

[Status](#page-24-2)) in [TrafficSigns](#page-79-5)

[Status](#page-41-2)) of [TrafficSign](#page-79-3)

[tus](#page-41-2)) of [TrafficSign](#page-79-3)

[tus](#page-41-2)) of [TrafficSign](#page-79-3)

[Status](#page-24-2)) in [TrafficSigns](#page-79-5)

[Status](#page-41-2)) of [TrafficLight](#page-84-5)

NoTrafficLightSpotsConfidence in [Traffi-](#page-84-4)

[TrafficLight](#page-84-5)

of [TrafficLight](#page-84-5)

RecognizedGeneralLandmarksCap in [Gener-](#page-75-5)

[nizedStatus](#page-24-2)) in [GeneralLandmarks](#page-75-5)

**Bit Reference Singal in ISO23150 Reference Element in SObjectsService Option**

8 Recognized general landmarks status (A.1.10.1) RecognizedGeneralLandmarksStatus ([Recog-](#page-24-2)

9 Object grouping ID (A.2.2) GroupingObjectID in [ObjectStatus](#page-41-2) of [Gener-](#page-75-5)

10 Observation object level (A.2.4) Observation in [ObjectStatus](#page-41-2) of [General-](#page-75-5)

11 Track quality (A.2.5) TrackQuality in [ObjectStatus](#page-41-2) of [General-](#page-75-5)

12 Reference point (A.2.7) RPs ([ReferencePoints](#page-33-2)) in [Landmarkposi-](#page-73-4)

14 General landmark object bounding box LSG LandmarkBoundingbox ([BboxInfo](#page-74-3)) in [Land-](#page-74-4)

17 Recognized traffic signs status (A.1.10.1) RecognizedTrafficSignsStatus ([Recognized-](#page-24-2)

18 Object grouping ID (A.2.2) GroupingObjectID in MainSignstatus ([Object-](#page-41-2)

19 Observation object level (A.2.4) Observation in MainSignstatus ([ObjectSta-](#page-41-2)

20 Track quality (A.2.5) TrackQuality in MainSignstatus ([ObjectSta-](#page-41-2)

22 Recognized traffic lights status (A.1.10.1) RecognizedTrafficLightsStatus ([Recognized-](#page-24-2)

23 Object grouping ID (A.2.2) GroupingObjectID in TLightStatus ([Object-](#page-41-2)

24 Observation object level (A.2.4) Observation in TLightStatus ([ObjectStatus](#page-41-2)) of

25 Track quality (A.2.5) TrackQuality in TLightStatus ([ObjectStatus](#page-41-2))

26 Reference point (A.2.7) RPs ([ReferencePoints](#page-33-2)) in [TrafficLight-](#page-80-4)

32 Observation object level (A.2.4) Observation in TLightSpotStatus (Observa-

33 Track quality (A.2.5) TrackQuality in TLightSpotStatus (Observa-

34 Light shape value (A.2.129) LightShapeValue in [TrafficLightSpot-](#page-83-2)

[Pos](#page-80-4)

27 Orientation object level - vertical (A.2.101) OrientationVertical in [TrafficLightPos](#page-80-4) subset of bit 6 28 Traffic light bounding box LSG TLightBox ([BboxInfo](#page-74-3)) LSG subset of bit 6

29 Dimension (length, width, height) (A.2.22) length BoxDimension ([DimensionBox](#page-35-3)) in [BboxInfo](#page-74-3) subset of bit 28 30 Total number of traffic light spots (A.2.116) NoTrafficLightSpots in [TrafficLightSpots](#page-84-4) subset of bit 6

tion)

tion)

[Shape](#page-83-2)

5

141 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[cLightSpots](#page-84-4)

7 Recognized general landmarks capability

31 Total number of traffic light spots confidence

(A.2.117)

(A.1.9.1)

AUTOSAR AP R20-11

subset of bit 4

subset of bit 4

subset of bit 4

subset of bit 4

subset of bit 4

subset of bit 4

subset of bit 4

subset of bit 5

subset of bit 5

subset of bit 5

subset of bit 6

subset of bit 6

subset of bit 6

subset of bit 6

subset of bit 6

Relevant Camera

subset of bit 6

subset of bit 6

subset of bit 6

subset of bit 6

bit 4,

Relevant Camera,LSG,subset of

4

The table below includes the capability bit setting for the optional elements for CameraFeatureService, which also refers to ISO 23150.The Bit setting to 1 means the

[tus](#page-24-2)) in [CameraFeatures](#page-113-5)

**Bit Reference Singal in ISO23150 Reference Element in CameraFeatureService Option**

4 Recognized features capability (A.1.9.1) RecognizedFeaturesCap in [CameraFeatures](#page-113-5) 5 Recognized features status (A.1.10.1) RecognizedFeaturesStatus ([RecognizedSta-](#page-24-2)

6 Feature ID (A.3.2) FeatureID in [FeatureStatus](#page-112-2) of [CameraFea-](#page-112-3)

7 Observation feature level (A.3.5) Observation in [FeatureStatus](#page-112-2) of [Camer-](#page-112-3)

8 Object ID reference feature level (A.3.3) ObjectID in [FeatureStatus](#page-112-2) of [CameraFea-](#page-112-3)

10 Shape reference points LSG CFShapeReferPoints ([ShapeReferPoints](#page-111-4)) in

12 Orientation normal error (x,y,z) (A.3.18) OrientationNormalError in [ShapeRefer-](#page-110-4)

14 Scaled translation rate error (x,y,z) (A.3.20) TranslationRateError in [ShapeRefer-](#page-110-4)

[ture](#page-112-3)

[ture](#page-112-3)

[aFeature](#page-112-3)

[CameraFeature](#page-112-3) 11 Orientation normal (x,y,z) (A.3.17) OrientationNormal in [ShapeReferPointInfo](#page-110-4) subset of bit 10

[PointInfo](#page-110-4)

[PointInfo](#page-110-4)

142 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

13 Scaled translation rate (x,y,z) (A.3.19) TranslationRate in [ShapeReferPointInfo](#page-110-4) subset of bit 10

 Rotation rate (yaw,pitch,roll) (A.3.21) RotationRate in [ShapeReferPointInfo](#page-110-4) subset of bit 10 Rotation rate error (yaw,pitch,roll) (A.3.22) RotationRateError in [ShapeReferPointInfo](#page-110-4) subset of bit 10 Scale change feature level (A.3.23) ScaleChange in [ShapeReferPointInfo](#page-110-4) subset of bit 10 Scale change feature level error (A.3.24) ScaleChangeError in [ShapeReferPointInfo](#page-110-4) subset of bit 10 **Table 10.4: Capability Vector of CameraFeatureService**

**Bit Reference Singal in ISO23150 Reference Element in SObjectsService Option** Orientation object level error - vertical (A.2.102) OrientationVerticalError in [Landmarkposition](#page-73-4) subset of bit 4 Dimension error (length, width, height) (A.2.23) BoxDimension in [BboxInfo](#page-74-3) subset of bit 14 Orientation object level error - vertical (A.2.102) OrientationVerticalError in [TrafficLightPos](#page-80-4) subset of bit 6 Dimension error (length, width, height) (A.2.23) BoxError in [BboxInfo](#page-74-3) subset of bit 28 **Table 10.3: Capability Vector of SObjectsService**

<span id="page-141-0"></span>**10.2 Feature Level Service**

<span id="page-141-1"></span>**10.2.1 CameraFeatureService Capability Vector**

0 Interface ID (A.1.3) [InterfaceID](#page-23-2)

presence of the optional element, while 0 means absent.

1 Cycle counter (A.1.5.1) CycleCounter in [HeaderBasic](#page-31-2) 2 Interface cycle time (A.1.6) ItfCycleTime in [HeaderBasic](#page-31-2) 3 Interface cycle time variation (A.1.7) ItfCycleTimeV in [HeaderBasic](#page-31-2)

9 Colour probability feature level (A.3.11) ColourPro in [ShapeInfo](#page-109-5)

AUTOSAR AP R20-11

subset of bit 10

subset of bit 10

<span id="page-142-0"></span>**10.2.2 USSFeatureService Capability Vector**

of the optional element, while 0 means absent.

0 Interface ID (A.1.3) [InterfaceID](#page-23-2)

1 Cycle counter (A.1.5.1) CycleCounter in [HeaderBasic](#page-31-2) 2 Interface cycle time (A.1.6) ItfCycleTime in [HeaderBasic](#page-31-2) 3 Interface cycle time variation (A.1.7) ItfCycleTimeV in [HeaderBasic](#page-31-2)

4 Recognized features capability (A.1.9.1) RecognizedFeaturesCap in USSFeatures 5 Recognized features status (A.1.10.1) RecognizedFeaturesStatus ([RecognizedSta-](#page-24-2)

6 Feature ID (A.3.2) FeatureID in [FeatureStatus](#page-112-2) of USSFeature 7 Observation feature level (A.3.5) Observation in [FeatureStatus](#page-112-2) of USSFea-

 Object ID reference feature level (A.3.3) ObjectID in [FeatureStatus](#page-112-2) of USSFeature Number of valid points (A.3.27) NoValidPointsUSS in [SegmentPointsInfo](#page-114-5) Orientation feature level - vertical (A.3.30) OrientationUSS in [ValidPointInfo](#page-114-3) Orientation feature level error - vertical (A.3.31) OrientationUSSError in [ValidPointInfo](#page-114-3)

 Height feature level (A.3.32) HeightUSS in [ValidPointInfo](#page-114-3) Height feature level error (A.3.33) HeightUSSError in [ValidPointInfo](#page-114-3) Velocity (x, y) (A.3.34) VelocityUSS in [ValidPointInfo](#page-114-3) Velocity error (x, y) (A.3.35) VelocityUSSError in [ValidPointInfo](#page-114-3) Measurement status feature level (A.3.37) FeatureMStatus in [ValidPointInfo](#page-114-3)

<span id="page-142-1"></span>**10.3 Detection Level Service**

4 Radial velocity ambiguity domain (begin, end)

(A.1.15)

<span id="page-142-2"></span>**10.3.1 RadarDetectionService Capability Vector**

ence of the optional element, while 0 means absent.

1 Cycle counter (A.1.5.1) CycleCounter in [HeaderBasic](#page-31-2) 2 Interface cycle time (A.1.6) ItfCycleTime in [HeaderBasic](#page-31-2) 3 Interface cycle time variation (A.1.7) ItfCycleTimeV in [HeaderBasic](#page-31-2)

0 Interface ID (A.1.3) [InterfaceID](#page-23-2)

ture

**Table 10.5: Capability Vector of USSFeatureService**

The table below includes the capability bit setting for the optional elements for RadarDetectionService, which also refers to ISO 23150.The Bit setting to 1 means the pres-

5

143 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

VelocityAmbiguity ([RadialVelocityAmbigu](#page-26-3)[ityDomain](#page-26-3)) in [AmbiguityDomainInfo](#page-121-2)

**Bit Reference Singal in ISO23150 Reference Element in RadarDetectionService Option**

The table below includes the capability bit setting for the optional elements for USSFeatureService, which also refers to ISO 23150.The Bit setting to 1 means the presence

[tus](#page-24-2)) in USSFeatures

**Bit Reference Singal in ISO23150 Reference Element in USSFeatureService Option**

4

[tionsInfo](#page-120-4)

[Info](#page-119-3)

[Info](#page-119-3)

[Info](#page-119-3)

[Info](#page-118-3)

**Table 10.6: Capability Vector of RadarDetectionService**

The table below includes the capability bit setting for the optional elements for LidarDetectionService, which also refers to ISO 23150.The Bit setting to 1 means the presence

> [tionsInfo](#page-123-3) 5

144 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

**Bit Reference Singal in ISO23150 Reference Element in LidarDetectionService Option**

4 Recognized detections capability (A.1.9.8) RecognizedDetectionsCap in [LidarDetec-](#page-123-3)

[tectionClassTypeInfo](#page-118-3)

[AmbiguityDomainInfo](#page-121-2)

AzimuthAmbiguity ([AngleAzimuthAmbigui](#page-27-3)[tyDomain](#page-27-3)) in [AmbiguityDomainInfo](#page-121-2)

ElevationAmbiguity ([AngleElevationAmbi](#page-27-4)[guityDomain](#page-27-4)) in [AmbiguityDomainInfo](#page-121-2)

[Status](#page-24-2)) in [RadarDetectionsInfo](#page-120-4)

**Bit Reference Singal in ISO23150 Reference Element in RadarDetectionService Option**

5 Range ambiguity domain (begin, end) (A.1.16) RangeAmbiguity ([RangeAmbiguityDomain](#page-26-4)) in

8 Recognized detections capability (A.1.9.8) RecognizedDetectionsCap in [RadarDetec-](#page-120-4)

9 Recognized detections status (A.1.10.8) RecognizedDetectionsStatus ([Recognized-](#page-24-2)

11 Radial relative velocity error (A.4.8) RadialRelVelocityError in [RadarDetection-](#page-119-3)

16 Detection ambiguity probability (A.4.15) DetectionAmbiguityPro in [RadarDetection-](#page-119-3)

19 Detection classification type (A.4.18) DClassType ([DetectionClassType](#page-117-3))in [De-](#page-118-3)

20 Detection classification probability value (A.4.19) DetectionClassPro in [DetectionClassType-](#page-118-3)

21 Sensor origin position error (x,y,z) (A.1.22) OriginPositionError in MountingInfo 22 Sensor orientation error (yaw,pitch,roll) (A.1.24) OriginOrientationError in MountingInfo

<span id="page-143-0"></span>**10.3.2 LidarDetectionService Capability Vector**

of the optional element, while 0 means absent.

0 Interface ID (A.1.3) [InterfaceID](#page-23-2)

1 Cycle counter (A.1.5.1) CycleCounter in [HeaderBasic](#page-31-2) 2 Interface cycle time (A.1.6) ItfCycleTime in [HeaderBasic](#page-31-2) 3 Interface cycle time variation (A.1.7) ItfCycleTimeV in [HeaderBasic](#page-31-2)

17 Free space probability (A.4.16) FreeSpacePro in [RadarDetectionInfo](#page-119-3) 18 Number of valid detection classifications (A.4.17) NoValidDetectionClass in [RadarDetection-](#page-119-3)

10 Object ID reference detection level (A.4.2) ObjectID in [DetectionStatus](#page-118-4)

 Radar cross section error (A.4.10) RCSError in [RadarDetectionInfo](#page-119-3) Signal to noise ratio detection level error (A.4.12) SNRError in [RadarDetectionInfo](#page-119-3) Multi target probability (A.4.13) MultiTargetPro in [RadarDetectionInfo](#page-119-3) Ambiguity ID (A.4.14) AmbiguityID in [RadarDetectionInfo](#page-119-3)

6 Angle azimuth ambiguity domain (begin, end)

7 Angle elevation ambiguity domain (begin, end)

(A.1.17)

(A.1.18)

4

8 Height lidar error (A.4.21) HeightLidarError in [LidarDetectionInfo](#page-121-3) depends on bit7

**Table 10.7: Capability Vector of LidarDetectionService**

The table below includes the capability bit setting for the optional elements for CameraDetectionService, which also refers to ISO 23150.The Bit setting to 1 means the

[Info](#page-121-3)

[Status](#page-24-2)) in [LidarDetectionsInfo](#page-123-3)

**Bit Reference Singal in ISO23150 Reference Element in LidarDetectionService Option**

5 Recognized detections status (A.1.10.8) RecognizedDetectionsStatus ([Recognized-](#page-24-2)

9 Radial relative velocity (A.4.7) RadialRelVelocity in [LidarDetectionInfo](#page-121-3) 10 Radial relative velocity error (A.4.8) RadialRelVelocityError in [LidarDetection-](#page-121-3)

 Reflectivity error (A.4.23) ReflectivityError in [LidarDetectionInfo](#page-121-3) Free space probability (A.4.16) FreeSpacePro in [LidarDetectionInfo](#page-121-3) Detection classification type (A.4.18) LidarClassType in [LidarDetectionInfo](#page-121-3) Sensor origin position error (x,y,z) (A.1.22) OriginPositionError in MountingInfo Sensor orientation error (yaw,pitch,roll) (A.1.24) OriginOrientationError in MountingInfo

6 Object ID reference detection level (A.4.2) ObjectID in [DetectionStatus](#page-118-4) 7 Height lidar (A.4.20) HeightLidar in [LidarDetectionInfo](#page-121-3)

<span id="page-144-0"></span>**10.3.3 CameraDetectionService Capability Vector**

presence of the optional element, while 0 means absent.

1 Cycle counter (A.1.5.1) CycleCounter in [HeaderBasic](#page-31-2) 2 Interface cycle time (A.1.6) ItfCycleTime in [HeaderBasic](#page-31-2) 3 Interface cycle time variation (A.1.7) ItfCycleTimeV in [HeaderBasic](#page-31-2)

6 Object ID reference detection level (A.4.2) ObjectID in [DetectionStatus](#page-118-4) 7 Feature ID reference (A.4.3) FeatureID in [DetectionStatus](#page-118-4)

0 Interface ID (A.1.3) [InterfaceID](#page-23-2)

11 Distance in Position (Azimuth, Elevation, Distance) (A.4.5) Position error (Azimuth, Elevation,

Distance) (A.4.6)

**Bit Reference Singal in ISO23150 Reference Element in CameraDetectionSer-**

4 Recognized detections capability (A.1.9.8) RecognizedDetectionsCap in [CameraDetec-](#page-126-4)

5 Recognized detections status (A.1.10.8) RecognizedDetectionsStatus ([Recognized-](#page-24-2)

9 Shape ambiguity ID (A.4.28) ShapeAmbiguityID in [CameraDetectionInfo](#page-124-4) 10 Colour probability detection level (A.4.30) ColourConfidence in [CameraDetectionInfo](#page-124-4)

12 Sensor origin position error (x,y,z) (A.1.22) OriginPositionError in MountingInfo 13 Sensor orientation error (yaw,pitch,roll) (A.1.24) OriginOrientationError in MountingInfo

**vice**

[tionsInfo](#page-126-4)

8 Free space probability (A.4.16) FreeSpacePro in [CameraDetectionInfo](#page-124-4) depends on bit7

**Table 10.8: Capability Vector of CameraDetectionService**

145 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[Status](#page-24-2)) in [CameraDetectionsInfo](#page-126-4)

Distance vector of PositionSpheric and Position-

SphericError in [CDShapePoint](#page-124-3)

AUTOSAR AP R20-11

**Option**

<span id="page-145-0"></span>**10.3.4 USSDetectionService Capability Vector**

of the optional element, while 0 means absent.

0 Interface ID (A.1.3) [InterfaceID](#page-23-2)

1 Cycle counter (A.1.5.1) CycleCounter in [HeaderBasic](#page-31-2) 2 Interface cycle time (A.1.6) ItfCycleTime in [HeaderBasic](#page-31-2) 3 Interface cycle time variation (A.1.7) ItfCycleTimeV in [HeaderBasic](#page-31-2)

6 Object ID reference detection level (A.4.2) ObjectID in [DetectionStatus](#page-118-4) 7 Feature ID reference (A.4.3) FeatureID in [DetectionStatus](#page-118-4)

 Height ultrasonic (A.4.36) HeightUSS in USSDetectionInfo Height ultrasonic error (A.4.37) HeightUSSError in USSDetectionInfo Sensor origin position error (x,y,z) (A.1.22) OriginPositionError in MountingInfo Sensor orientation error (yaw,pitch,roll) (A.1.24) OriginOrientationError in MountingInfo

<span id="page-145-2"></span>**10.4.1 SensorPerformanceService Capability Vector**

presence of the optional element, while 0 means absent.

1 Cycle counter (A.1.5.1) CycleCounter in [HeaderBasic](#page-31-2) 2 Interface cycle time (A.1.6) ItfCycleTime in [HeaderBasic](#page-31-2) 3 Interface cycle time variation (A.1.7) ItfCycleTimeV in [HeaderBasic](#page-31-2)

0 Interface ID (A.1.3) [InterfaceID](#page-23-2)

**Bit Reference Singal in ISO23150 Reference Element in SensorPerformance-**

4 Scope of interface (A.1.19) SPScopeIntf ScopeofInterfaces in [Sen-](#page-101-4)

<span id="page-145-1"></span>**10.4 Supportive Service**

The table below includes the capability bit setting for the optional elements for USSDetectionService, which also refers to ISO 23150.The Bit setting to 1 means the presence

**Bit Reference Singal in ISO23150 Reference Element in USSDetectionService Option**

sInfo

8 Reflectivity (A.4.22) Reflectivity in USSDetectionInfo depends on bit7 9 Ellipse semimajor axis (A.4.34) EllipseSemiMajorAxis in USSDetectionInfo Relevant virtual

**Table 10.9: Capability Vector of USSDetectionService**

The table below includes the capability bit setting for the optional elements for Sensor-PerformanceService, which also refers to ISO 23150.The Bit setting to 1 means the

**Service**

[sorPerformance](#page-101-4) 5

146 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[Status](#page-24-2)) in USSDetectionsInfo

lipseAxesError) in USSDetectionInfo

4 Recognized detections capability (A.1.9.8) RecognizedDetectionsCap in USSDetection-

5 Recognized detections status (A.1.10.8) RecognizedDetectionsStatus ([Recognized-](#page-24-2)

10 Ellipse semiMajor axis error (A.4.35) SemiMajor of USSEllipseAxesError(USSEl-

AUTOSAR AP R20-11

sensor

**Option**

4

5 Real world object detection rates OriginPositionError in MountingInfo LSG Object level in-

6 Reference target detection rates OriginOrientationError in MountingInfo Detection and Fea-

[PointInfo](#page-31-3)

[RateInfo](#page-91-3)

[RateInfo](#page-91-3)

[RateInfo](#page-91-3)

[Info](#page-92-3)

15 Radar cross section reference target (A.5.17) RCSRefTarget in [ReferTargetRateInfo](#page-92-3) Relevant radar sub-

17 Delta E colour difference (A.5.19) DeltaEDiff in [ReferTargetRateInfo](#page-92-3) Relevant camera

**Table 10.10: Capability Vector of SensorPerformanceService**

The table below includes the capability bit setting for the optional elements for SensorHealthService, which also refers to ISO 23150.The Bit setting to 1 means the pres-

5

147 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

**Bit Reference Singal in ISO23150 Reference Element in SensorHealthService Option**

[ReferTargetRateInfo](#page-92-3)

[PerformanceStatus](#page-87-5)

[sorPerformanceStatus](#page-87-5)

VPError [VanishingPointDirec](#page-30-3)[tion2DSphericError](#page-30-3) in [Vanishing-](#page-31-3)

**Service**

**Bit Reference Singal in ISO23150 Reference Element in SensorPerformance-**

7 Header sensor environmental information LSG [VanishingPointInfo](#page-31-3) LSG

9 Resolution (horizontal, vertical) (A.5.3) SResolution [SensorResolution](#page-87-3) in [Sensor-](#page-87-5)

10 Beam divergence (horizontal, vertical) (A.5.4) BeamDivergence ([BeamDivergence](#page-87-4)) in [Sen-](#page-87-5)

11 Range gain (A.5.5) RangeGain in [SensorPerformanceStatus](#page-87-5) 12 Minimum classification rate (A.5.13) MinimunClassRate in [ObjectDetection-](#page-91-3)

13 Maximum false positive rate (A.5.14) MaxFalsePositiveRate in [ObjectDetection-](#page-91-3)

14 Positive predictive value (A.5.15) PositivePredictiveValue in [ObjectDetection-](#page-91-3)

16 Reflectivity reference target (A.5.18) ReflectivityRefTarget in [ReferTargetRate-](#page-92-3)

18 Relative speed range (min, max) (A.5.20) RTSpeedRange [RelativeSpeedRange](#page-93-3) in

19 Sensor origin position error (x,y,z) (A.1.22) OriginPositionError in MountingInfo 20 Sensor orientation error (yaw,pitch,roll) (A.1.24) OriginOrientationError in MountingInfo

<span id="page-146-0"></span>**10.4.2 SensorHealthService Capability Vector**

ence of the optional element, while 0 means absent.

 Cycle counter (A.1.5.1) CycleCounter in [HeaderBasic](#page-31-2) Interface cycle time (A.1.6) ItfCycleTime in [HeaderBasic](#page-31-2) Interface cycle time variation (A.1.7) ItfCycleTimeV in [HeaderBasic](#page-31-2) Sensor origin position error (x,y,z) (A.1.22) OriginPositionError in MountingInfo Sensor orientation error (yaw,pitch,roll) (A.1.24) OriginOrientationError in MountingInfo

0 Interface ID (A.1.3) [InterfaceID](#page-23-2)

8 Vanishing point error (azimuth, elevation)

(A.1.26)

AUTOSAR AP R20-11

**Option**

terface

LSG

ture Level interface

subset of bit 7

subset of bit 5

subset of bit 5

subset of bit 5

subset of bit 6

Relevant lidar, ultrasonic subset of bit 6

Relevant radar subset of bit 6

set of bit 6

4

[turbed](#page-98-3) in [SensorHealthStatus](#page-103-3)

DeltaEDiff in [SensorCaliInfo](#page-104-4) subset of bit 12

CoorectionOrientation in [SensorCaliInfo](#page-104-4) subset of bit 12

CoorectionAngleLimitMin in [SensorCaliInfo](#page-104-4) subset of bit 12

CoorectionOrientationError in [SensorCali-](#page-104-4)

in [SensorHealthStatus](#page-103-3)

[SensorHealthStatus](#page-103-3)

[SensorHealthStatus](#page-103-3)

[sorHealthStatus](#page-103-3)

[Status](#page-103-3)

13 Correction origin position (x,y,z) (A.5.41) CoorectionOriginPos in [SensorCaliInfo](#page-104-4) subset of bit 12 14 Correction origin position error (x,y,z) (A.5.42) CoorectionOriginPosError in [SensorCaliInfo](#page-104-4) subset of bit 12 15 Correction position limit minimum (x,y,z) (A.5.43) CoorectionPosLimitMin in [SensorCaliInfo](#page-104-4) subset of bit 12

17 Correction orientation (yaw,pitch,roll) (A.5.45) CoorectionPosLimitMax in [SensorCaliInfo](#page-104-4) subset of bit 12

[Info](#page-104-4)

21 Correction orientation (yaw,pitch,roll) (A.5.45) CoorectionAngleLimitMax in [SensorCaliInfo](#page-104-4) subset of bit 12 **Table 10.11: Capability Vector of SensorHealthService**

148 of 148 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

**Bit Reference Singal in ISO23150 Reference Element in SensorHealthService Option**

6 Sensor external disturbed (A.5.32) ExternalDisturbed [SensorExternalDis-](#page-98-3)

7 Sensor transmit power reduced (A.5.33) TPReduced [SensorTransmitPowerReduced](#page-99-2)

8 Status sensor heating (A.5.34) HeatingStatus [StatusSensorHeating](#page-99-3) in

9 Status sensor cleaning (A.5.35) CleaningStatus [StatusSensorCleaning](#page-100-3) in

10 Sensor time sync (A.5.36) TSYStatus [StatusTimSync](#page-100-4) in [Sen-](#page-103-3)

11 Sensor time sync offset value (A.5.37) SensorTimeSynccOffset in [SensorHealth-](#page-103-3)

16 Correction position limit maximum (x,y,z)

18 Correction orientation error (yaw,pitch,roll)

19 Correction angle limit minimum (yaw,pitch,roll)

20 Correction angle limit maximum (yaw,pitch,roll)

(A.5.44)

(A.5.46)

(A.5.47)

(A.5.48)

12 Calibration [SensorCaliInfo](#page-104-4) LSG

AUTOSAR AP R20-11

subset of bit 12