**Document Title** Specification of Sensor

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 912

Interfaces

**Document Change History**

1 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

:2021

• Initial release

• Update the service interface according to ISO 23150:2021; • Add the reference to ISO 23150

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-10-0) 11

[2 Acronyms and Abbreviations](#page-11-0) 12

[3 Related documentation](#page-12-0) 13

[4 Constraints and assumptions](#page-13-0) 14

[5 Dependencies to other modules](#page-14-0) 15

[6 Requirements Tracing](#page-15-0) 16

[7 Functional Specification](#page-35-0) 36

[8 API specification](#page-41-0) 42

[9 Service Interfaces](#page-42-0) 43

3 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[9.1 Type definitions](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [9.1.1 General Header Definition](#page-42-2) . . . . . . . . . . . . . . . . . . . 43 [9.1.1.1 CapabilityVector](#page-42-3) . . . . . . . . . . . . . . . . . . . . 43 [9.1.1.2 InterfaceVersionId](#page-42-4) . . . . . . . . . . . . . . . . . . . 43 [9.1.1.3 InterfaceCycleTimeVariation](#page-43-0) . . . . . . . . . . . . . . 44 [9.1.1.4 InterfaceId](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . 44 [9.1.1.5 DataQualifier](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . 44 [9.1.1.6 RecognizedStatus](#page-44-0) . . . . . . . . . . . . . . . . . . . 45 [9.1.1.7 TrackingMotionModel](#page-44-1) . . . . . . . . . . . . . . . . . . 45 [9.1.1.8 MotionType](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . 46 [9.1.1.9 ColourModelType](#page-45-1) . . . . . . . . . . . . . . . . . . . . 46 [9.1.1.10 RadialVelocityAmbiguityDomain](#page-46-0) . . . . . . . . . . . . 47

[7.1 Outline](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.1.1 Goals and scope](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.1.2 Relation to other standards](#page-37-0) . . . . . . . . . . . . . . . . . . . 38 [7.2 AD Sensor Service Design](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.2.1 ISO mapping to Sensor Services](#page-38-1) . . . . . . . . . . . . . . . 39 [7.2.1.1 Sensor Types](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . 39 [7.2.1.2 Sensor Data level](#page-38-3) . . . . . . . . . . . . . . . . . . . 39 [7.2.1.3 Supportive Sensor interfaces](#page-39-0) . . . . . . . . . . . . . 40 [7.2.2 Service Optional Elements](#page-39-1) . . . . . . . . . . . . . . . . . . . 40

[3.1 Input documents & related standards and norms](#page-12-1) . . . . . . . . . . . . 13 [3.2 Further applicable specification](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . 13

[4.1 Limitations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.1.1 ISO Optionals](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.1.2 Sensor Control Interfaces](#page-13-3) . . . . . . . . . . . . . . . . . . . . 14 [4.1.3 Sensor Capabilities](#page-13-4) . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Applicability to car domains](#page-13-5) . . . . . . . . . . . . . . . . . . . . . . . . 14

**Table of Contents**

[9.1.1.11 RangeAmbiguityDomain](#page-46-1) . . . . . . . . . . . . . . . . 47 [9.1.1.12 AngleAzimuthAmbiguityDomain](#page-46-2) . . . . . . . . . . . . 47 [9.1.1.13 AngleElevationAmbiguityDomain](#page-47-0) . . . . . . . . . . . 48 [9.1.1.14 InterfaceApplicability](#page-47-1) . . . . . . . . . . . . . . . . . . 48 [9.1.1.15 VehicleCoordinateSystemType](#page-48-0) . . . . . . . . . . . . 49 [9.1.1.16 Point3D](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . 49 [9.1.1.17 Point3DError](#page-48-2) . . . . . . . . . . . . . . . . . . . . . . 49 [9.1.1.18 Orientation3D](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . 50 [9.1.1.19 Orientation3DError](#page-49-1) . . . . . . . . . . . . . . . . . . . 50 [9.1.1.20 Point3DErrorVector](#page-49-2) . . . . . . . . . . . . . . . . . . . 50 [9.1.1.21 Orientation3DErrorVector](#page-50-0) . . . . . . . . . . . . . . . 51 [9.1.1.22 VanishingPoint](#page-50-1) . . . . . . . . . . . . . . . . . . . . . 51 [9.1.1.23 VanishingPointError](#page-51-0) . . . . . . . . . . . . . . . . . . 52 [9.1.1.24 InformationSensorPose](#page-51-1) . . . . . . . . . . . . . . . . 52 [9.1.1.25 InformationSensorSurrounding](#page-52-0) . . . . . . . . . . . . 53 [9.1.1.26 InterfaceHeader](#page-52-1) . . . . . . . . . . . . . . . . . . . . 53 [9.1.1.27 SensorId](#page-52-2) . . . . . . . . . . . . . . . . . . . . . . . . . 53 [9.1.1.28 SensorIdList](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . 54 [9.1.1.29 InformationInterface](#page-53-1) . . . . . . . . . . . . . . . . . . 54 [9.1.1.30 InformationInterfaceExtension](#page-53-2) . . . . . . . . . . . . . 54 [9.1.1.31 ProbabilityPercentage](#page-54-0) . . . . . . . . . . . . . . . . . 55 [9.1.1.32 SensorCalibratableComponent](#page-54-1) . . . . . . . . . . . . 55 [9.1.1.33 SensorCalibrationStatus](#page-55-0) . . . . . . . . . . . . . . . . 56 [9.1.1.34 CaliComponentInfo](#page-55-1) . . . . . . . . . . . . . . . . . . . 56 [9.1.1.35 CaliComponentInfoVector](#page-55-2) . . . . . . . . . . . . . . . 56 [9.1.1.36 Caliberation](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . 57 [9.1.1.37 CalibrationProcessState](#page-56-1) . . . . . . . . . . . . . . . . 57 [9.1.1.38 SensorOriginTranslationCorrectionLimit](#page-57-0) . . . . . . . 58 [9.1.1.39 SensorPoseAngleCorrectionLimit](#page-57-1) . . . . . . . . . . . 58 [9.1.1.40 SensorCluster](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . 59 [9.1.1.41 Point2D](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . . 59 [9.1.1.42 Point2DError](#page-58-2) . . . . . . . . . . . . . . . . . . . . . . 59 [9.1.1.43 InformationAmbiguityDomain](#page-59-0) . . . . . . . . . . . . . 60 [9.1.2 Potentially Moving Objects Interface Definition](#page-59-1) . . . . . . . . 60 [9.1.2.1 MeasurementStatus](#page-59-2) . . . . . . . . . . . . . . . . . . 60 [9.1.2.2 ReferencePoint](#page-60-0) . . . . . . . . . . . . . . . . . . . . . 61 [9.1.2.3 MovementStatus](#page-61-0) . . . . . . . . . . . . . . . . . . . . 62 [9.1.2.4 RoadLevel](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . 62 [9.1.2.5 DimensionBox](#page-61-2) . . . . . . . . . . . . . . . . . . . . . 62 [9.1.2.6 DimensionBoxError](#page-62-0) . . . . . . . . . . . . . . . . . . . 63 [9.1.2.7 IncludedGeometricStructures](#page-62-1) . . . . . . . . . . . . . 63 [9.1.2.8 PotentiallyMovingObjectClassificationType](#page-63-0) . . . . . . 64 [9.1.2.9 LightStatus](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . 64 [9.1.2.10 LightType](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . 65 [9.1.2.11 PersonPoseType](#page-64-1) . . . . . . . . . . . . . . . . . . . . 65 [9.1.2.12 ObjectLaneAssociation](#page-65-0) . . . . . . . . . . . . . . . . . 66

4 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[9.1.2.13 AngleBetweenObjectEdgeAndLaneRightEdgeLeft-](#page-65-1)

[9.1.2.14 AngleBetweenObjectEdgeAndLaneRightEdgeLeft-](#page-66-0)

[9.1.2.37 PotentiallyMovingObjectsCameraSensorTechnolo-](#page-74-2)

[9.1.2.38 PotentiallyMovingObjectsRadarSensorTechnology](#page-75-0)

[9.1.2.40 PotentiallyMovingObjectInterface](#page-75-2) . . . . . . . . . . . 76 [9.1.3 Road Objects Interface Definition](#page-76-0) . . . . . . . . . . . . . . . 77 [9.1.3.1 RoadType](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . . . 77 [9.1.3.2 RoadSurfaceClassificationType](#page-76-2) . . . . . . . . . . . . 77 [9.1.3.3 RoadConditionClassificationType](#page-77-0) . . . . . . . . . . . 78 [9.1.3.4 RoadMarkingType](#page-77-1) . . . . . . . . . . . . . . . . . . . 78 [9.1.3.5 ArrowDirection](#page-78-0) . . . . . . . . . . . . . . . . . . . . . 79 [9.1.3.6 SignClassificationType](#page-79-0) . . . . . . . . . . . . . . . . . 80 [9.1.3.7 SignValueUnit](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . 80 [9.1.3.8 ConnectionType](#page-80-0) . . . . . . . . . . . . . . . . . . . . 81 [9.1.3.9 PolynomialCoefficient](#page-80-1) . . . . . . . . . . . . . . . . . 81 [9.1.3.10 ColourTone](#page-80-2) . . . . . . . . . . . . . . . . . . . . . . . 81 [9.1.3.11 RoadObjectInterface](#page-81-0) . . . . . . . . . . . . . . . . . . 82 [9.1.3.12 PolynomialRangeX](#page-81-1) . . . . . . . . . . . . . . . . . . . 82

[9.1.2.39 PotentiallyMovingObjectsLidarSensorTechnolo-](#page-75-1)

5 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[gySpecific](#page-74-2) . . . . . . . . . . . . . . . . . . . . . . . . 75

[Specific](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . 76

[gySpecific](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . 76

[9.1.2.15 PercentageSideLane](#page-66-1) . . . . . . . . . . . . . . . . . . 67 [9.1.2.16 PotentiallyMovingObjectsDynamics](#page-66-2) . . . . . . . . . . 67 [9.1.2.17 ObjectStatus](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . 68 [9.1.2.18 PotentiallyMovingObjectsBoundingBox](#page-67-1) . . . . . . . . 68 [9.1.2.19 PotentiallyMovingObjectsInformation](#page-68-0) . . . . . . . . . 69 [9.1.2.20 ValidPotentiallyMovingObjectClassification](#page-68-1) . . . . . . 69 [9.1.2.21 ValidPotentiallyMovingObjectClassificationVector](#page-69-0) . . 70 [9.1.2.22 PotentiallyMovingObjectsLight](#page-69-1) . . . . . . . . . . . . . 70 [9.1.2.23 PotentiallyMovingObjectsLightVector](#page-69-2) . . . . . . . . . 70 [9.1.2.24 PotentiallyMovingObjectsLights](#page-69-3) . . . . . . . . . . . . 70 [9.1.2.25 ValidPersonPose](#page-70-0) . . . . . . . . . . . . . . . . . . . . 71 [9.1.2.26 PersonPoseVector](#page-70-1) . . . . . . . . . . . . . . . . . . . 71 [9.1.2.27 PotentiallyMovingObjectsPerson](#page-70-2) . . . . . . . . . . . 71 [9.1.2.28 PotentiallyMovingObjectsLaneRelatedInformation](#page-71-0) . . 72 [9.1.2.29 PotentiallyMovingObjectsMotionRelatedInformation](#page-71-1) . 72 [9.1.2.30 ValidPotentiallyMovingObject](#page-72-0) . . . . . . . . . . . . . 73 [9.1.2.31 ValidPotentiallyMovingObjectVector](#page-72-1) . . . . . . . . . . 73 [9.1.2.32 PotentiallyMovingObjects](#page-72-2) . . . . . . . . . . . . . . . 73 [9.1.2.33 ValidObservation](#page-73-0) . . . . . . . . . . . . . . . . . . . . 74 [9.1.2.34 ValidObservationVector](#page-73-1) . . . . . . . . . . . . . . . . 74 [9.1.2.35 ObservationStatus](#page-74-0) . . . . . . . . . . . . . . . . . . . 75 [9.1.2.36 PotentiallyMovingObjectsPosition](#page-74-1) . . . . . . . . . . . 75

[Lane](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 66

[LaneError](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . 67

[9.1.3.13 SupportedDataRangeX](#page-82-0) . . . . . . . . . . . . . . . . 83 [9.1.3.14 PolylineInterpolationMethod](#page-82-1) . . . . . . . . . . . . . . 83 [9.1.3.15 VertexPointConfidence](#page-82-2) . . . . . . . . . . . . . . . . . 83 [9.1.3.16 RoadBoundaryType](#page-83-0) . . . . . . . . . . . . . . . . . . 84 [9.1.3.17 RoadObjectLaneAssociation](#page-83-1) . . . . . . . . . . . . . 84 [9.1.3.18 RoadBoundaries](#page-84-0) . . . . . . . . . . . . . . . . . . . . 85 [9.1.3.19 RoadSurfaceClassification](#page-84-1) . . . . . . . . . . . . . . . 85 [9.1.3.20 SignState](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . 86 [9.1.3.21 RoadSurfaceClassificationsVector](#page-85-1) . . . . . . . . . . 86 [9.1.3.22 RoadSurfaceConditionClassification](#page-85-2) . . . . . . . . . 86 [9.1.3.23 RoadSurfaceConditionClassificationsVector](#page-86-0) . . . . . 87 [9.1.3.24 RoadSurface](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . 87 [9.1.3.25 ColourValueVector](#page-86-2) . . . . . . . . . . . . . . . . . . . 87 [9.1.3.26 RoadMarkingClassification](#page-87-0) . . . . . . . . . . . . . . 88 [9.1.3.27 RoadMarkingClassificationVector](#page-87-1) . . . . . . . . . . . 88 [9.1.3.28 RoadMarkingsInformation](#page-88-0) . . . . . . . . . . . . . . . 89 [9.1.3.29 ValidConnection](#page-88-1) . . . . . . . . . . . . . . . . . . . . 89 [9.1.3.30 ValidConnectionVector](#page-88-2) . . . . . . . . . . . . . . . . . 89 [9.1.3.31 ValidPolynomial](#page-89-0) . . . . . . . . . . . . . . . . . . . . . 90 [9.1.3.32 SupportedDataRangeVector](#page-89-1) . . . . . . . . . . . . . . 90 [9.1.3.33 ValidPolynomialVector](#page-89-2) . . . . . . . . . . . . . . . . . 90 [9.1.3.34 Polynomials](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . 91 [9.1.3.35 ValidVertice](#page-90-1) . . . . . . . . . . . . . . . . . . . . . . . 91 [9.1.3.36 ValidVerticeVector](#page-91-0) . . . . . . . . . . . . . . . . . . . 92 [9.1.3.37 ValidPolyline](#page-91-1) . . . . . . . . . . . . . . . . . . . . . . 92 [9.1.3.38 ValidPolylineVector](#page-91-2) . . . . . . . . . . . . . . . . . . . 92 [9.1.3.39 Polylines](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . . 93 [9.1.3.40 RoadMarking](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . 93 [9.1.3.41 RoadMarkingVector](#page-92-2) . . . . . . . . . . . . . . . . . . 93 [9.1.3.42 RoadMarkings](#page-93-0) . . . . . . . . . . . . . . . . . . . . . 94 [9.1.3.43 ValidRoadBoundaryClassification](#page-93-1) . . . . . . . . . . . 94 [9.1.3.44 ValidRoadBoundaryClassificationVector](#page-93-2) . . . . . . . 94 [9.1.3.45 RoadBoundariesInformation](#page-94-0) . . . . . . . . . . . . . . 95 [9.1.3.46 ValidRoadBoundary](#page-94-1) . . . . . . . . . . . . . . . . . . 95 [9.1.3.47 RoadBoundaryVector](#page-94-2) . . . . . . . . . . . . . . . . . 95 [9.1.3.48 SupportedAxis](#page-95-0) . . . . . . . . . . . . . . . . . . . . . 96 [9.1.3.49 SignClassification](#page-95-1) . . . . . . . . . . . . . . . . . . . . 96 [9.1.3.50 ValidSignClassificationVector](#page-96-0) . . . . . . . . . . . . . 97 [9.1.3.51 SupportedDataRange](#page-96-1) . . . . . . . . . . . . . . . . . 97 [9.1.4 Static Objects Interface Definition](#page-96-2) . . . . . . . . . . . . . . . 97 [9.1.4.1 GeneralLandmarkClassificationType](#page-96-3) . . . . . . . . . 97 [9.1.4.2 SignGeometry](#page-97-0) . . . . . . . . . . . . . . . . . . . . . 98 [9.1.4.3 TrafficSignsInformation](#page-98-0) . . . . . . . . . . . . . . . . . 99 [9.1.4.4 TrafficLightsInformation](#page-98-1) . . . . . . . . . . . . . . . . 99 [9.1.4.5 LaneRelevanceClassificationType](#page-98-2) . . . . . . . . . . . 99 [9.1.4.6 SupplementarySignClassificationType](#page-99-0) . . . . . . . . 100

6 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[9.1.4.7 RelativePosition](#page-99-1) . . . . . . . . . . . . . . . . . . . . . 100 [9.1.4.8 StructureLightClassificationType](#page-100-0) . . . . . . . . . . . 101 [9.1.4.9 ColourClassificationType](#page-100-1) . . . . . . . . . . . . . . . . 101 [9.1.4.10 GeneralLandmarksInformation](#page-101-0) . . . . . . . . . . . . 102 [9.1.4.11 LightShapeClassificationType](#page-101-1) . . . . . . . . . . . . . 102 [9.1.4.12 LightModeClassificationType](#page-102-0) . . . . . . . . . . . . . 103 [9.1.4.13 ValidGeneralLandmarkClassificationVector](#page-102-1) . . . . . 103 [9.1.4.14 GeneralLandmarkClassification](#page-103-0) . . . . . . . . . . . . 104 [9.1.4.15 GeneralLandmarksPosition](#page-103-1) . . . . . . . . . . . . . . 104 [9.1.4.16 BoundingBox](#page-103-2) . . . . . . . . . . . . . . . . . . . . . . 104 [9.1.4.17 GeneralLandmark](#page-104-0) . . . . . . . . . . . . . . . . . . . 105 [9.1.4.18 GeneralLandmarkVector](#page-104-1) . . . . . . . . . . . . . . . . 105 [9.1.4.19 GeneralLandmarks](#page-104-2) . . . . . . . . . . . . . . . . . . . 105 [9.1.4.20 LaneRelevanceClassification](#page-105-0) . . . . . . . . . . . . . 106 [9.1.4.21 MainSignClassification](#page-105-1) . . . . . . . . . . . . . . . . . 106 [9.1.4.22 TrafficSignsPosition](#page-106-0) . . . . . . . . . . . . . . . . . . . 107 [9.1.4.23 SubObjectStatus](#page-106-1) . . . . . . . . . . . . . . . . . . . . 107 [9.1.4.24 TrafficSignsSupplementarySignsInformation](#page-106-2) . . . . . 107 [9.1.4.25 SupplementarySignClassification](#page-107-0) . . . . . . . . . . . 108 [9.1.4.26 TrafficSignsSupplementarySignsPosition](#page-107-1) . . . . . . . 108 [9.1.4.27 TrafficSignsSupplementarySign](#page-107-2) . . . . . . . . . . . . 108 [9.1.4.28 TrafficSignsSupplementarySignVector](#page-108-0) . . . . . . . . 109 [9.1.4.29 TrafficSignsSupplementarySigns](#page-108-1) . . . . . . . . . . . 109 [9.1.4.30 TrafficSign](#page-108-2) . . . . . . . . . . . . . . . . . . . . . . . . 109 [9.1.4.31 ValidTrafficSignVector](#page-109-0) . . . . . . . . . . . . . . . . . 110 [9.1.4.32 TrafficSigns](#page-109-1) . . . . . . . . . . . . . . . . . . . . . . . 110 [9.1.4.33 StructureLightClassification](#page-110-0) . . . . . . . . . . . . . . 111 [9.1.4.34 TrafficLightsPosition](#page-110-1) . . . . . . . . . . . . . . . . . . 111 [9.1.4.35 ColourClassification](#page-110-2) . . . . . . . . . . . . . . . . . . 111 [9.1.4.36 ColourClassificationVector](#page-111-0) . . . . . . . . . . . . . . . 112 [9.1.4.37 TrafficLightsSpotsColour](#page-111-1) . . . . . . . . . . . . . . . . 112 [9.1.4.38 LightModeClassification](#page-111-2) . . . . . . . . . . . . . . . . 112 [9.1.4.39 LightModeClassificationVector](#page-112-0) . . . . . . . . . . . . . 113 [9.1.4.40 LightShapeClassification](#page-112-1) . . . . . . . . . . . . . . . . 113 [9.1.4.41 TrafficLightsSpotsInformation](#page-112-2) . . . . . . . . . . . . . 113 [9.1.4.42 TrafficLightsSpotsPosition](#page-113-0) . . . . . . . . . . . . . . . 114 [9.1.4.43 TrafficLightSpot](#page-113-1) . . . . . . . . . . . . . . . . . . . . . 114 [9.1.4.44 TrafficLightSpotVector](#page-113-2) . . . . . . . . . . . . . . . . . 114 [9.1.4.45 TrafficLightSpots](#page-114-0) . . . . . . . . . . . . . . . . . . . . 115 [9.1.4.46 TrafficLight](#page-114-1) . . . . . . . . . . . . . . . . . . . . . . . 115 [9.1.4.47 ValidTrafficLightVector](#page-114-2) . . . . . . . . . . . . . . . . . 115 [9.1.4.48 TrafficLights](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . 116 [9.1.4.49 StaticObjectInterface](#page-115-1) . . . . . . . . . . . . . . . . . . 116 [9.1.4.50 ValidSupplementarySignClassificationVector](#page-115-2) . . . . 116 [9.1.4.51 ValidMainSignClassificationVector](#page-116-0) . . . . . . . . . . 117 [9.1.4.52 ValidLaneRelevanceClassificationVector](#page-116-1) . . . . . . . 117

7 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[9.1.4.53 LightShapeClassificationVector](#page-116-2) . . . . . . . . . . . . 117 [9.1.4.54 ValidStructureLightClassificationsVector](#page-117-0) . . . . . . . 118 [9.1.5 Feature Level Interface Definition](#page-117-1) . . . . . . . . . . . . . . . 118 [9.1.5.1 ShapeType](#page-117-2) . . . . . . . . . . . . . . . . . . . . . . . 118 [9.1.5.2 ShapeClassificationType](#page-118-0) . . . . . . . . . . . . . . . . 119 [9.1.5.3 UltrasonicFeatureClassificationType](#page-118-1) . . . . . . . . . 119 [9.1.5.4 TrilaterationStatus](#page-119-0) . . . . . . . . . . . . . . . . . . . 120 [9.1.5.5 MeasurementStatusFeature](#page-119-1) . . . . . . . . . . . . . . 120 [9.1.5.6 ShapeClassification](#page-120-0) . . . . . . . . . . . . . . . . . . 121 [9.1.5.7 ValidShapeClassificationsVector](#page-120-1) . . . . . . . . . . . 121 [9.1.5.8 CameraFeaturesShapeInformation](#page-120-2) . . . . . . . . . . 121 [9.1.5.9 ShapePoint](#page-120-3) . . . . . . . . . . . . . . . . . . . . . . . 121 [9.1.5.10 ValidShapePointVector](#page-121-0) . . . . . . . . . . . . . . . . . 122 [9.1.5.11 ShapePoints](#page-121-1) . . . . . . . . . . . . . . . . . . . . . . 122 [9.1.5.12 ShapeReferencePoint](#page-121-2) . . . . . . . . . . . . . . . . . 122 [9.1.5.13 ValidShapeReferencePointVector](#page-122-0) . . . . . . . . . . . 123 [9.1.5.14 ShapeReferencePoints](#page-122-1) . . . . . . . . . . . . . . . . . 123 [9.1.5.15 FeatureStatus](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . 124 [9.1.5.16 CameraFeature](#page-123-1) . . . . . . . . . . . . . . . . . . . . . 124 [9.1.5.17 ValidCameraFeatureVector](#page-123-2) . . . . . . . . . . . . . . 124 [9.1.5.18 CameraFeatureInterface](#page-124-0) . . . . . . . . . . . . . . . . 125 [9.1.5.19 UltrasonicSegmentInformation](#page-124-1) . . . . . . . . . . . . 125 [9.1.5.20 UltrasonicFeatureClassification](#page-124-2) . . . . . . . . . . . . 125 [9.1.5.21 SegmentPoint](#page-125-0) . . . . . . . . . . . . . . . . . . . . . . 126 [9.1.5.22 ValidSegmentPointVector](#page-125-1) . . . . . . . . . . . . . . . 126 [9.1.5.23 UltrasonicSegmentPoints](#page-126-0) . . . . . . . . . . . . . . . 127 [9.1.5.24 UltrasonicFeature](#page-126-1) . . . . . . . . . . . . . . . . . . . . 127 [9.1.5.25 ValidUltrasonicFeatureVector](#page-126-2) . . . . . . . . . . . . . 127 [9.1.5.26 UltrasonicFeatureInterface](#page-126-3) . . . . . . . . . . . . . . . 127 [9.1.5.27 ValidUltrasonicFeatureClassificationVector](#page-127-0) . . . . . . 128 [9.1.6 Detection Level Interface Definition](#page-127-1) . . . . . . . . . . . . . . 128 [9.1.6.1 Position3DSpheric](#page-127-2) . . . . . . . . . . . . . . . . . . . 128 [9.1.6.2 Position3DSphericError](#page-128-0) . . . . . . . . . . . . . . . . 129 [9.1.6.3 DetectionClassificationType](#page-128-1) . . . . . . . . . . . . . . 129 [9.1.6.4 DetectionsPosition](#page-128-2) . . . . . . . . . . . . . . . . . . . 129 [9.1.6.5 UltrasonicDetectionsPosition](#page-129-0) . . . . . . . . . . . . . 130 [9.1.6.6 DetectionStatus](#page-129-1) . . . . . . . . . . . . . . . . . . . . . 130 [9.1.6.7 DetectionClassification](#page-130-0) . . . . . . . . . . . . . . . . . 131 [9.1.6.8 ValidDetectionClassificationVector](#page-130-1) . . . . . . . . . . 131 [9.1.6.9 RadarDetectionsInformation](#page-130-2) . . . . . . . . . . . . . . 131 [9.1.6.10 RadarDetection](#page-131-0) . . . . . . . . . . . . . . . . . . . . . 132 [9.1.6.11 ValidRadarDetectionVector](#page-131-1) . . . . . . . . . . . . . . 132 [9.1.6.12 DetectionsDynamics](#page-131-2) . . . . . . . . . . . . . . . . . . 132 [9.1.6.13 RadarDetectionsInterface](#page-132-0) . . . . . . . . . . . . . . . 133 [9.1.6.14 LidarDetectionsInformation](#page-132-1) . . . . . . . . . . . . . . 133 [9.1.6.15 LidarDetection](#page-132-2) . . . . . . . . . . . . . . . . . . . . . 133

8 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[9.1.6.16 ValidLidarDetectionVector](#page-133-0) . . . . . . . . . . . . . . . 134 [9.1.6.17 LidarDetectionsPosition](#page-133-1) . . . . . . . . . . . . . . . . 134 [9.1.6.18 LidarDetectionsInterface](#page-133-2) . . . . . . . . . . . . . . . . 134 [9.1.6.19 DetectionShapeClassification](#page-134-0) . . . . . . . . . . . . . 135 [9.1.6.20 ValidDetectionShapeClassificationVector](#page-134-1) . . . . . . . 135 [9.1.6.21 CameraShapesShapeInformation](#page-134-2) . . . . . . . . . . . 135 [9.1.6.22 ShapePointDetectionLevel](#page-134-3) . . . . . . . . . . . . . . . 135 [9.1.6.23 ValidShapePointDetectionLevelVector](#page-135-0) . . . . . . . . 136 [9.1.6.24 CameraShapesShapePoints](#page-135-1) . . . . . . . . . . . . . . 136 [9.1.6.25 CameraShape](#page-135-2) . . . . . . . . . . . . . . . . . . . . . 136 [9.1.6.26 ValidCameraShapeVector](#page-136-0) . . . . . . . . . . . . . . . 137 [9.1.6.27 ShapeReferencePointDetectionLevel](#page-136-1) . . . . . . . . . 137 [9.1.6.28 ValidShapeReferencePointDetectionLevelVector](#page-137-0) . . 138 [9.1.6.29 CameraShapesShapeReferencePoints](#page-137-1) . . . . . . . . 138 [9.1.6.30 CameraDetectionsInterface](#page-137-2) . . . . . . . . . . . . . . 138 [9.1.6.31 UltrasonicDetectionsInformation](#page-138-0) . . . . . . . . . . . 139 [9.1.6.32 UltrasonicDetection](#page-138-1) . . . . . . . . . . . . . . . . . . . 139 [9.1.6.33 ValidUltrasonicDetectionVector](#page-138-2) . . . . . . . . . . . . 139 [9.1.6.34 UltrasonicDetectionsInterface](#page-138-3) . . . . . . . . . . . . . 139 [9.1.7 Supportive Sensor Interfaces Definition](#page-139-0) . . . . . . . . . . . . 140 [9.1.7.1 SegmentAzimuth](#page-139-1) . . . . . . . . . . . . . . . . . . . . 140 [9.1.7.2 SegmentElevation](#page-139-2) . . . . . . . . . . . . . . . . . . . 140 [9.1.7.3 AnglePoint3D](#page-140-0) . . . . . . . . . . . . . . . . . . . . . . 141 [9.1.7.4 BeamDivergence](#page-140-1) . . . . . . . . . . . . . . . . . . . . 141 [9.1.7.5 SegmentsStatus](#page-140-2) . . . . . . . . . . . . . . . . . . . . 141 [9.1.7.6 BlockageStatus](#page-141-0) . . . . . . . . . . . . . . . . . . . . . 142 [9.1.7.7 FieldOfViewReduction](#page-141-1) . . . . . . . . . . . . . . . . . 142 [9.1.7.8 FieldOfViewReductionReasonType](#page-142-0) . . . . . . . . . . 143 [9.1.7.9 ValidFieldOfViewReductionReasonsVector](#page-142-1) . . . . . . 143 [9.1.7.10 FieldOfViewReductionReasons](#page-143-0) . . . . . . . . . . . . 144 [9.1.7.11 RecognizedObjectType](#page-143-1) . . . . . . . . . . . . . . . . . 144 [9.1.7.12 DetectionRange](#page-144-0) . . . . . . . . . . . . . . . . . . . . 145 [9.1.7.13 RecognisableObjectTypes](#page-144-1) . . . . . . . . . . . . . . . 145 [9.1.7.14 ValidRecognisableObjectTypesVector](#page-144-2) . . . . . . . . 145 [9.1.7.15 RealWorldObjectRecognitionCapabilities](#page-145-0) . . . . . . . 146 [9.1.7.16 ReferenceTargetType](#page-145-1) . . . . . . . . . . . . . . . . . 146 [9.1.7.17 ReferenceTargetTypes](#page-146-0) . . . . . . . . . . . . . . . . . 147 [9.1.7.18 ValidReferenceTargetTypesVector](#page-146-1) . . . . . . . . . . 147 [9.1.7.19 ReferenceTargetRecognitionCapabilities](#page-146-2) . . . . . . . 147 [9.1.7.20 RelativeRadialVelocityRange](#page-147-0) . . . . . . . . . . . . . 148 [9.1.7.21 PeformanceSegment](#page-147-1) . . . . . . . . . . . . . . . . . . 148 [9.1.7.22 SensorOperationMode](#page-147-2) . . . . . . . . . . . . . . . . . 148 [9.1.7.23 SensorDefectDetected](#page-148-0) . . . . . . . . . . . . . . . . . 149 [9.1.7.24 SensorDefectReason](#page-148-1) . . . . . . . . . . . . . . . . . 149 [9.1.7.25 ValidSensorOperationModeVector](#page-149-0) . . . . . . . . . . 150 [9.1.7.26 StatusSupplyVoltage](#page-149-1) . . . . . . . . . . . . . . . . . . 150

9 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[9.1.7.27 SensorTemperatureStatus](#page-150-0) . . . . . . . . . . . . . . . 151 [9.1.7.28 ValidPeformanceSegmentVector](#page-150-1) . . . . . . . . . . . 151 [9.1.7.29 SensorInputSignalType](#page-151-0) . . . . . . . . . . . . . . . . 152 [9.1.7.30 SensorInputSignalStatus](#page-151-1) . . . . . . . . . . . . . . . . 152 [9.1.7.31 SensorExternalDisturbed](#page-151-2) . . . . . . . . . . . . . . . 152 [9.1.7.32 SensorTransmitPowerReduced](#page-152-0) . . . . . . . . . . . . 153 [9.1.7.33 StatusSensorHeating](#page-152-1) . . . . . . . . . . . . . . . . . . 153 [9.1.7.34 StatusSensorCleaning](#page-153-0) . . . . . . . . . . . . . . . . . 154 [9.1.7.35 SensorTimeSync](#page-153-1) . . . . . . . . . . . . . . . . . . . . 154 [9.1.7.36 SensorPerformanceSegments](#page-154-0) . . . . . . . . . . . . . 155 [9.1.7.37 SensorPerformanceInterface](#page-154-1) . . . . . . . . . . . . . 155 [9.1.7.38 InputSignalStatus](#page-154-2) . . . . . . . . . . . . . . . . . . . . 155 [9.1.7.39 ValidInputSignalStatusVector](#page-155-0) . . . . . . . . . . . . . 156 [9.1.7.40 SensorHealthStatus](#page-155-1) . . . . . . . . . . . . . . . . . . 156 [9.1.7.41 SensorHealthInformationInterface](#page-155-2) . . . . . . . . . . 156

[9.2 Service Interfaces](#page-156-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 157 [9.2.1 Sensor Interfaces Port](#page-156-1) . . . . . . . . . . . . . . . . . . . . . . 157 [9.2.2 Object level Interfaces](#page-156-2) . . . . . . . . . . . . . . . . . . . . . . 157 [9.2.3 Feature level Interfaces](#page-158-0) . . . . . . . . . . . . . . . . . . . . . 159 [9.2.4 Detection level Interfaces](#page-159-0) . . . . . . . . . . . . . . . . . . . . 160 [9.2.5 Supportive Interfaces](#page-161-0) . . . . . . . . . . . . . . . . . . . . . . 162

[10 Capability Configuration](#page-163-0) 164

10 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[10.1 Object Level Service](#page-163-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 164 [10.1.1 PMObjectsService Capability Vector](#page-163-2) . . . . . . . . . . . . . . 164 [10.1.2 RObjectsService Capability Vector](#page-166-0) . . . . . . . . . . . . . . . 167 [10.1.3 SObjectsService Capability Vector](#page-171-0) . . . . . . . . . . . . . . . 172 [10.2 Feature Level Service](#page-175-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 176 [10.2.1 CameraFeatureService Capability Vector](#page-175-1) . . . . . . . . . . . 176 [10.2.2 USSFeatureService Capability Vector](#page-178-0) . . . . . . . . . . . . . 179 [10.3 Detection Level Service](#page-181-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 182 [10.3.1 RadarDetectionService Capability Vector](#page-181-1) . . . . . . . . . . . 182 [10.3.2 LidarDetectionService Capability Vector](#page-183-0) . . . . . . . . . . . . 184 [10.3.3 CameraDetectionService Capability Vector](#page-186-0) . . . . . . . . . . 187 [10.3.4 USSDetectionService Capability Vector](#page-188-0) . . . . . . . . . . . . 189 [10.4 Supportive Service](#page-191-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 192 [10.4.1 SensorPerformanceService Capability Vector](#page-191-1) . . . . . . . . . 192 [10.4.2 SensorHealthService Capability Vector](#page-193-0) . . . . . . . . . . . . 194

This specification describes the functional description and interfaces of the function cluster Sensor Interfaces which belongs to AUTOSAR Adaptive Platform Services.The Sensor Interfaces has the responsibility of connecting sensors to

The Sensor Interfaces are based on the logical interface defined in [\[1\]](#page-12-3). The sen-

Besides data reporting interfaces, the sensor supporing interfaces, i.e.sensor health

The sensors as the AUTOSAR service provider and the AUTOSAR Adaptive applications are located in different ECUs. To allow the flexiblity usage of the Sensor Interfaces, it will expose its functionality via ara::com service interfaces,

11 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

AUTOSAR Adaptive computing unit via a service interface.

sor types covered by the specification are the following:

There are three levels for the sensor data reporting:

<span id="page-10-0"></span>**1 Introduction**

• Camera Sensors

• Lidar Sensors

• Radar Sensors

• Detection level

• Feature level

• Object level

not direct APIs.

• Ultrasonic Sensors

and performance, are also defined.

Further functional details are described in [\[2\]](#page-12-4).

<span id="page-11-0"></span>**2 Acronyms and Abbreviations**

faces that are not included in AUTOSAR Glossary [\[3\]](#page-12-5).

<span id="page-11-1"></span>ADI Automated Driving Interfaces AEB Autonomous Emergency Braking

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

12 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

mobile networks.

communication technologies in automotive, including vehicle-tovehicle (V2V) and vehicle-to-infrastructure (V2I) communication. The information is either transmitted directly between vehicles, between vehicle and roadside infrastructure or by using existing

<span id="page-12-0"></span>**3 Related documentation**

<span id="page-12-4"></span>[2] Explanation of Sensor Interfaces

AUTOSAR\_TR\_Glossary

<span id="page-12-5"></span>[3] Glossary

AUTOSAR\_EXP\_SensorInterfaces

<span id="page-12-6"></span>[4] Specification of Adaptive Platform Core AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-12-7"></span>[5] Specification of Communication Management

AUTOSAR\_SWS\_CommunicationManagement

<span id="page-12-8"></span>[6] Specification of Identity and Access Management AUTOSAR\_SWS\_IdentityAndAccessManagement

<span id="page-12-9"></span>[7] Requirements on Automated Driving Interfaces AUTOSAR\_RS\_AutomatedDrivingInterfaces

for implementation of Automated Driving Interfaces.

<span id="page-12-2"></span>**3.2 Further applicable specification**

<span id="page-12-1"></span>**3.1 Input documents & related standards and norms**

unit for automated driving functions–Logical interface

<span id="page-12-3"></span>[1] ISO-23150 Road vehicles–Data communication between sensors and data fusion

AUTOSAR provides a core specification [\[4\]](#page-12-6) which is also applicable for Automated Driving Interfaces. The chapter "General requirements for all FunctionalClusters" of this specification shall be considered as an additional and required specification

13 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-13-0"></span>**4 Constraints and assumptions**

vided.

run time.

calibration.

<span id="page-13-1"></span>**4.1 Limitations**

<span id="page-13-2"></span>**4.1.1 ISO Optionals**

<span id="page-13-3"></span>**4.1.2 Sensor Control Interfaces**

<span id="page-13-4"></span>**4.1.3 Sensor Capabilities**

<span id="page-13-5"></span>**4.2 Applicability to car domains**

and detection range.

Dedicated interfaces for particular sensors like radar, lidar, USS and camera are pro-

All the ISO optionals are supported in the service defintiion, but the presence of an optional signal is decided during the design time. The optional signal presence is indicated by a capability vector. There is no change of optional presence during the

Sensor control interfaces are not supported, e.g. actions like reset, initialization, and

The configuration of sensor capabilities is not supported, e.g. sensor opening angle

AUTOSAR Sensor Interfaces are used as service interfaces between dedicated sen-

14 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

sors for enviroment precesion and the AUTOSAR Adaptive applications.

<span id="page-14-0"></span>**5 Dependencies to other modules**

consuming sensor data.

bandwidth requirements.

**tions.**

The Automated Driving Interfaces serve as common interfaces for the AUTOSAR Adaptive applications. The sensor information is provided by a non-platform service.The sensor interfaces are exposed to client applications via the ara::com middleware. Communication Management,[\[5\]](#page-12-7) uses Identity and Access Management [\[6\]](#page-12-8) to validate the authorization of requests made to the specific service interfaces, i.e. the Communication Management shall check if the invoker is allowed to access the requested service interface of a specific sensor. The following Figure shows a radar and camera sensor instance which provide sensor information to a Data Fusion instance

**Figure 5.1: Sensor Interfaces dependencies to other AUTOSAR Adaptive Applica-**

For each sensor type like radar, lidar, USS or camera, the ISO standard will contain lots of optional sensor data or signals in addition to the required signals, e.g. the classification of an object might be optional. During development of a driving function or data fusion system, a specific set of optional signals is selected by the function or data fusion developer according to the requirements of the driving function. To reduce development costs, especially in terms of functional safety, the set of optionals and thus the resulting logical sensor interface are required to be fixed during design-time, i.e. the specified sensor signals must not suddenly disappear from the interface of the sensor during runtime of the system so that a data fusion system can rely on the presence of the specified signals. Vice versa, a sensor interface must not add additional signals during runtime, e.g. not to risk an unintentional behavior change due to the increased

15 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[\[SWS\\_ADI\\_00001\]](#page-38-4) [\[SWS\\_ADI\\_00100\]](#page-42-5) [\[SWS\\_ADI\\_00101\]](#page-42-6) [\[SWS\\_ADI\\_00102\]](#page-43-3) [\[SWS\\_ADI\\_00103\]](#page-43-4) [\[SWS\\_ADI\\_00104\]](#page-43-5) [\[SWS\\_ADI\\_00105\]](#page-44-2) [\[SWS\\_ADI\\_00106\]](#page-44-3) [\[SWS\\_ADI\\_00107\]](#page-45-2) [\[SWS\\_ADI\\_00108\]](#page-45-3) [\[SWS\\_ADI\\_00113\]](#page-47-2) [\[SWS\\_ADI\\_00114\]](#page-48-3) [\[SWS\\_ADI\\_00115\]](#page-48-4) [\[SWS\\_ADI\\_00116\]](#page-48-5) [\[SWS\\_ADI\\_00117\]](#page-49-3) [\[SWS\\_ADI\\_00118\]](#page-49-4) [\[SWS\\_ADI\\_00119\]](#page-50-2) [\[SWS\\_ADI\\_00120\]](#page-51-2) [\[SWS\\_ADI\\_00121\]](#page-51-3) [\[SWS\\_ADI\\_00122\]](#page-52-3) [\[SWS\\_ADI\\_00123\]](#page-52-4) [\[SWS\\_ADI\\_00124\]](#page-52-5) [\[SWS\\_ADI\\_00125\]](#page-53-3) [\[SWS\\_ADI\\_00126\]](#page-53-4) [\[SWS\\_ADI\\_00127\]](#page-53-5) [\[SWS\\_ADI\\_00128\]](#page-54-2) [\[SWS\\_ADI\\_00129\]](#page-49-5) [\[SWS\\_ADI\\_00130\]](#page-50-3) [\[SWS\\_ADI\\_00200\]](#page-59-3) [\[SWS\\_ADI\\_00201\]](#page-60-1) [\[SWS\\_ADI\\_00202\]](#page-61-3) [\[SWS\\_ADI\\_00203\]](#page-61-4) [\[SWS\\_ADI\\_00204\]](#page-61-5) [\[SWS\\_ADI\\_00205\]](#page-62-2) [\[SWS\\_ADI\\_00206\]](#page-62-3) [\[SWS\\_ADI\\_00207\]](#page-63-2) [\[SWS\\_ADI\\_00208\]](#page-63-3) [\[SWS\\_ADI\\_00209\]](#page-64-2) [\[SWS\\_ADI\\_00210\]](#page-64-3) [\[SWS\\_ADI\\_00211\]](#page-65-2) [\[SWS\\_ADI\\_00212\]](#page-65-3) [\[SWS\\_ADI\\_00213\]](#page-66-3) [\[SWS\\_ADI\\_00214\]](#page-66-4) [\[SWS\\_ADI\\_00215\]](#page-66-5) [\[SWS\\_ADI\\_00216\]](#page-67-2) [\[SWS\\_ADI\\_00217\]](#page-67-3) [\[SWS\\_ADI\\_00218\]](#page-68-2) [\[SWS\\_ADI\\_00219\]](#page-68-3) [\[SWS\\_ADI\\_00220\]](#page-69-4) [\[SWS\\_ADI\\_00221\]](#page-69-5) [\[SWS\\_ADI\\_00222\]](#page-69-6) [\[SWS\\_ADI\\_00223\]](#page-69-7) [\[SWS\\_ADI\\_00224\]](#page-70-3) [\[SWS\\_ADI\\_00225\]](#page-70-4) [\[SWS\\_ADI\\_00226\]](#page-70-5) [\[SWS\\_ADI\\_00227\]](#page-71-2) [\[SWS\\_ADI\\_00228\]](#page-71-3) [\[SWS\\_ADI\\_00229\]](#page-72-3) [\[SWS\\_ADI\\_00230\]](#page-72-4) [\[SWS\\_ADI\\_00231\]](#page-72-5) [\[SWS\\_ADI\\_00232\]](#page-73-2) [\[SWS\\_ADI\\_00233\]](#page-73-3) [\[SWS\\_ADI\\_00234\]](#page-74-3) [\[SWS\\_ADI\\_00235\]](#page-74-4) [\[SWS\\_ADI\\_00236\]](#page-74-5) [\[SWS\\_ADI\\_00239\]](#page-75-3) [\[SWS\\_ADI\\_00300\]](#page-76-3) [\[SWS\\_ADI\\_00301\]](#page-76-4) [\[SWS\\_ADI\\_00302\]](#page-77-2) [\[SWS\\_ADI\\_00303\]](#page-77-3) [\[SWS\\_ADI\\_00304\]](#page-78-1) [\[SWS\\_ADI\\_00305\]](#page-79-2) [\[SWS\\_ADI\\_00306\]](#page-79-3) [\[SWS\\_ADI\\_00307\]](#page-80-3) [\[SWS\\_ADI\\_00308\]](#page-80-4) [\[SWS\\_ADI\\_00309\]](#page-80-5) [\[SWS\\_ADI\\_00310\]](#page-81-2) [\[SWS\\_ADI\\_00311\]](#page-81-3) [\[SWS\\_ADI\\_00312\]](#page-82-3) [\[SWS\\_ADI\\_00313\]](#page-82-4) [\[SWS\\_ADI\\_00314\]](#page-82-5) [\[SWS\\_ADI\\_00315\]](#page-83-2) [\[SWS\\_ADI\\_00316\]](#page-83-3) [\[SWS\\_ADI\\_00317\]](#page-84-2) [\[SWS\\_ADI\\_00318\]](#page-84-3) [\[SWS\\_ADI\\_00319\]](#page-85-3) [\[SWS\\_ADI\\_00320\]](#page-85-4) [\[SWS\\_ADI\\_00321\]](#page-85-5) [\[SWS\\_ADI\\_00322\]](#page-86-3) [\[SWS\\_ADI\\_00323\]](#page-86-4) [\[SWS\\_ADI\\_00324\]](#page-86-5) [\[SWS\\_ADI\\_00325\]](#page-87-2) [\[SWS\\_ADI\\_00326\]](#page-87-3) [\[SWS\\_ADI\\_00327\]](#page-88-3) [\[SWS\\_ADI\\_00328\]](#page-88-4) [\[SWS\\_ADI\\_00329\]](#page-88-5)

<span id="page-15-0"></span>**6 Requirements Tracing**

<span id="page-15-1"></span>**[RS\_ADI\_00001]** The ADI shall support the

The following tables reference the requirements specified in [\[7\]](#page-12-9) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

16 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

on-board sensors

camera sensor technology for

[\[SWS\\_ADI\\_00330\]](#page-89-3) [\[SWS\\_ADI\\_00331\]](#page-89-4) [\[SWS\\_ADI\\_00332\]](#page-89-5) [\[SWS\\_ADI\\_00333\]](#page-90-2) [\[SWS\\_ADI\\_00334\]](#page-90-3) [\[SWS\\_ADI\\_00335\]](#page-91-3) [\[SWS\\_ADI\\_00336\]](#page-91-4) [\[SWS\\_ADI\\_00337\]](#page-91-5) [\[SWS\\_ADI\\_00338\]](#page-92-3) [\[SWS\\_ADI\\_00339\]](#page-92-4) [\[SWS\\_ADI\\_00340\]](#page-92-5) [\[SWS\\_ADI\\_00341\]](#page-93-3) [\[SWS\\_ADI\\_00342\]](#page-93-4) [\[SWS\\_ADI\\_00343\]](#page-93-5) [\[SWS\\_ADI\\_00344\]](#page-94-3) [\[SWS\\_ADI\\_00345\]](#page-94-4) [\[SWS\\_ADI\\_00346\]](#page-94-5) [\[SWS\\_ADI\\_00347\]](#page-95-2) [\[SWS\\_ADI\\_00348\]](#page-95-3) [\[SWS\\_ADI\\_00349\]](#page-96-4) [\[SWS\\_ADI\\_00350\]](#page-96-5) [\[SWS\\_ADI\\_00401\]](#page-96-6) [\[SWS\\_ADI\\_00402\]](#page-97-1) [\[SWS\\_ADI\\_00403\]](#page-98-3) [\[SWS\\_ADI\\_00404\]](#page-98-4) [\[SWS\\_ADI\\_00405\]](#page-98-5) [\[SWS\\_ADI\\_00406\]](#page-99-2) [\[SWS\\_ADI\\_00407\]](#page-99-3) [\[SWS\\_ADI\\_00408\]](#page-100-2) [\[SWS\\_ADI\\_00409\]](#page-100-3) [\[SWS\\_ADI\\_00410\]](#page-102-2) [\[SWS\\_ADI\\_00411\]](#page-101-2) [\[SWS\\_ADI\\_00412\]](#page-103-3) [\[SWS\\_ADI\\_00413\]](#page-102-3) [\[SWS\\_ADI\\_00414\]](#page-101-3) [\[SWS\\_ADI\\_00415\]](#page-103-4) [\[SWS\\_ADI\\_00416\]](#page-103-5) [\[SWS\\_ADI\\_00417\]](#page-104-3) [\[SWS\\_ADI\\_00418\]](#page-104-4) [\[SWS\\_ADI\\_00419\]](#page-104-5) [\[SWS\\_ADI\\_00420\]](#page-105-2) [\[SWS\\_ADI\\_00421\]](#page-105-3) [\[SWS\\_ADI\\_00422\]](#page-106-3) [\[SWS\\_ADI\\_00423\]](#page-106-4) [\[SWS\\_ADI\\_00424\]](#page-106-5) [\[SWS\\_ADI\\_00425\]](#page-107-3) [\[SWS\\_ADI\\_00426\]](#page-107-4) [\[SWS\\_ADI\\_00427\]](#page-107-5) [\[SWS\\_ADI\\_00428\]](#page-108-3) [\[SWS\\_ADI\\_00429\]](#page-108-4) [\[SWS\\_ADI\\_00430\]](#page-108-5) [\[SWS\\_ADI\\_00431\]](#page-109-2) [\[SWS\\_ADI\\_00432\]](#page-109-3) [\[SWS\\_ADI\\_00433\]](#page-110-3) [\[SWS\\_ADI\\_00434\]](#page-110-4) [\[SWS\\_ADI\\_00435\]](#page-110-5) [\[SWS\\_ADI\\_00436\]](#page-111-3) [\[SWS\\_ADI\\_00437\]](#page-111-4) [\[SWS\\_ADI\\_00438\]](#page-111-5) [\[SWS\\_ADI\\_00439\]](#page-112-3) [\[SWS\\_ADI\\_00440\]](#page-112-4) [\[SWS\\_ADI\\_00441\]](#page-112-5) [\[SWS\\_ADI\\_00442\]](#page-113-3) [\[SWS\\_ADI\\_00443\]](#page-113-4) [\[SWS\\_ADI\\_00444\]](#page-113-5) [\[SWS\\_ADI\\_00445\]](#page-114-3) [\[SWS\\_ADI\\_00446\]](#page-114-4) [\[SWS\\_ADI\\_00447\]](#page-114-5) [\[SWS\\_ADI\\_00448\]](#page-115-3) [\[SWS\\_ADI\\_00449\]](#page-115-4) [\[SWS\\_ADI\\_00450\]](#page-115-5) [\[SWS\\_ADI\\_00451\]](#page-116-3) [\[SWS\\_ADI\\_00452\]](#page-116-4) [\[SWS\\_ADI\\_00453\]](#page-116-5) [\[SWS\\_ADI\\_00454\]](#page-117-3) [\[SWS\\_ADI\\_00501\]](#page-139-3) [\[SWS\\_ADI\\_00502\]](#page-139-4) [\[SWS\\_ADI\\_00503\]](#page-140-3) [\[SWS\\_ADI\\_00504\]](#page-140-4) [\[SWS\\_ADI\\_00506\]](#page-141-2) [\[SWS\\_ADI\\_00507\]](#page-141-3) [\[SWS\\_ADI\\_00508\]](#page-142-2) [\[SWS\\_ADI\\_00509\]](#page-142-3) [\[SWS\\_ADI\\_00510\]](#page-143-2) [\[SWS\\_ADI\\_00511\]](#page-143-3) [\[SWS\\_ADI\\_00512\]](#page-144-3) [\[SWS\\_ADI\\_00513\]](#page-144-4) [\[SWS\\_ADI\\_00514\]](#page-144-5) [\[SWS\\_ADI\\_00515\]](#page-145-2) [\[SWS\\_ADI\\_00516\]](#page-145-3) [\[SWS\\_ADI\\_00517\]](#page-146-3) [\[SWS\\_ADI\\_00518\]](#page-146-4) [\[SWS\\_ADI\\_00519\]](#page-146-5) [\[SWS\\_ADI\\_00520\]](#page-147-3) [\[SWS\\_ADI\\_00521\]](#page-147-4) [\[SWS\\_ADI\\_00523\]](#page-147-5)

**Requirement Description Satisfied by**

17 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[\[SWS\\_ADI\\_00524\]](#page-148-2) [\[SWS\\_ADI\\_00525\]](#page-148-3) [\[SWS\\_ADI\\_00526\]](#page-149-2) [\[SWS\\_ADI\\_00527\]](#page-149-3) [\[SWS\\_ADI\\_00528\]](#page-150-2) [\[SWS\\_ADI\\_00529\]](#page-150-3) [\[SWS\\_ADI\\_00530\]](#page-151-3) [\[SWS\\_ADI\\_00531\]](#page-151-4) [\[SWS\\_ADI\\_00532\]](#page-151-5) [\[SWS\\_ADI\\_00533\]](#page-152-2) [\[SWS\\_ADI\\_00534\]](#page-152-3) [\[SWS\\_ADI\\_00535\]](#page-153-2) [\[SWS\\_ADI\\_00536\]](#page-153-3) [\[SWS\\_ADI\\_00537\]](#page-154-3) [\[SWS\\_ADI\\_00538\]](#page-154-4) [\[SWS\\_ADI\\_00539\]](#page-54-3) [\[SWS\\_ADI\\_00540\]](#page-55-3) [\[SWS\\_ADI\\_00541\]](#page-154-5) [\[SWS\\_ADI\\_00542\]](#page-155-3) [\[SWS\\_ADI\\_00543\]](#page-155-4) [\[SWS\\_ADI\\_00544\]](#page-55-4) [\[SWS\\_ADI\\_00545\]](#page-55-5) [\[SWS\\_ADI\\_00546\]](#page-56-2) [\[SWS\\_ADI\\_00547\]](#page-155-5) [\[SWS\\_ADI\\_00548\]](#page-56-3) [\[SWS\\_ADI\\_00549\]](#page-57-2) [\[SWS\\_ADI\\_00550\]](#page-57-3) [\[SWS\\_ADI\\_00551\]](#page-58-3) [\[SWS\\_ADI\\_00601\]](#page-117-4) [\[SWS\\_ADI\\_00602\]](#page-118-2) [\[SWS\\_ADI\\_00608\]](#page-120-4) [\[SWS\\_ADI\\_00609\]](#page-120-5) [\[SWS\\_ADI\\_00610\]](#page-120-6) [\[SWS\\_ADI\\_00611\]](#page-120-7) [\[SWS\\_ADI\\_00612\]](#page-121-3) [\[SWS\\_ADI\\_00613\]](#page-121-4) [\[SWS\\_ADI\\_00614\]](#page-121-5) [\[SWS\\_ADI\\_00615\]](#page-122-2) [\[SWS\\_ADI\\_00616\]](#page-122-3) [\[SWS\\_ADI\\_00617\]](#page-123-3) [\[SWS\\_ADI\\_00618\]](#page-123-4) [\[SWS\\_ADI\\_00619\]](#page-123-5) [\[SWS\\_ADI\\_00620\]](#page-124-3) [\[SWS\\_ADI\\_00701\]](#page-127-3) [\[SWS\\_ADI\\_00702\]](#page-128-3) [\[SWS\\_ADI\\_00706\]](#page-129-2) [\[SWS\\_ADI\\_00720\]](#page-134-4) [\[SWS\\_ADI\\_00721\]](#page-134-5) [\[SWS\\_ADI\\_00722\]](#page-134-6) [\[SWS\\_ADI\\_00723\]](#page-134-7) [\[SWS\\_ADI\\_00724\]](#page-135-3) [\[SWS\\_ADI\\_00725\]](#page-135-4) [\[SWS\\_ADI\\_00726\]](#page-135-5) [\[SWS\\_ADI\\_00727\]](#page-136-2) [\[SWS\\_ADI\\_00728\]](#page-136-3) [\[SWS\\_ADI\\_00729\]](#page-137-3) [\[SWS\\_ADI\\_00730\]](#page-137-4) [\[SWS\\_ADI\\_00731\]](#page-137-5) [\[SWS\\_ADI\\_01000\]](#page-156-3) [\[SWS\\_ADI\\_01001\]](#page-156-4) [\[SWS\\_ADI\\_01002\]](#page-157-0) [\[SWS\\_ADI\\_01003\]](#page-157-1) [\[SWS\\_ADI\\_01004\]](#page-158-1) [\[SWS\\_ADI\\_01008\]](#page-160-0) [\[SWS\\_ADI\\_01010\]](#page-161-1) [\[SWS\\_ADI\\_01011\]](#page-161-2)

[\[SWS\\_ADI\\_00002\]](#page-38-5) [\[SWS\\_ADI\\_00100\]](#page-42-5) [\[SWS\\_ADI\\_00101\]](#page-42-6) [\[SWS\\_ADI\\_00102\]](#page-43-3) [\[SWS\\_ADI\\_00103\]](#page-43-4) [\[SWS\\_ADI\\_00104\]](#page-43-5) [\[SWS\\_ADI\\_00105\]](#page-44-2) [\[SWS\\_ADI\\_00106\]](#page-44-3) [\[SWS\\_ADI\\_00107\]](#page-45-2) [\[SWS\\_ADI\\_00108\]](#page-45-3) [\[SWS\\_ADI\\_00113\]](#page-47-2) [\[SWS\\_ADI\\_00114\]](#page-48-3) [\[SWS\\_ADI\\_00115\]](#page-48-4) [\[SWS\\_ADI\\_00116\]](#page-48-5) [\[SWS\\_ADI\\_00117\]](#page-49-3) [\[SWS\\_ADI\\_00118\]](#page-49-4) [\[SWS\\_ADI\\_00121\]](#page-51-3) [\[SWS\\_ADI\\_00123\]](#page-52-4) [\[SWS\\_ADI\\_00124\]](#page-52-5) [\[SWS\\_ADI\\_00125\]](#page-53-3) [\[SWS\\_ADI\\_00126\]](#page-53-4) [\[SWS\\_ADI\\_00127\]](#page-53-5) [\[SWS\\_ADI\\_00128\]](#page-54-2) [\[SWS\\_ADI\\_00129\]](#page-49-5)

**Requirement Description Satisfied by**

<span id="page-17-0"></span>**[RS\_ADI\_00002]** The ADI shall support the lidar

sensors

sensor technology for on-board

18 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[\[SWS\\_ADI\\_00130\]](#page-50-3) [\[SWS\\_ADI\\_00200\]](#page-59-3) [\[SWS\\_ADI\\_00201\]](#page-60-1) [\[SWS\\_ADI\\_00202\]](#page-61-3) [\[SWS\\_ADI\\_00203\]](#page-61-4) [\[SWS\\_ADI\\_00204\]](#page-61-5) [\[SWS\\_ADI\\_00205\]](#page-62-2) [\[SWS\\_ADI\\_00206\]](#page-62-3) [\[SWS\\_ADI\\_00207\]](#page-63-2) [\[SWS\\_ADI\\_00208\]](#page-63-3) [\[SWS\\_ADI\\_00209\]](#page-64-2) [\[SWS\\_ADI\\_00210\]](#page-64-3) [\[SWS\\_ADI\\_00211\]](#page-65-2) [\[SWS\\_ADI\\_00212\]](#page-65-3) [\[SWS\\_ADI\\_00213\]](#page-66-3) [\[SWS\\_ADI\\_00214\]](#page-66-4) [\[SWS\\_ADI\\_00215\]](#page-66-5) [\[SWS\\_ADI\\_00216\]](#page-67-2) [\[SWS\\_ADI\\_00218\]](#page-68-2) [\[SWS\\_ADI\\_00219\]](#page-68-3) [\[SWS\\_ADI\\_00220\]](#page-69-4) [\[SWS\\_ADI\\_00227\]](#page-71-2) [\[SWS\\_ADI\\_00228\]](#page-71-3) [\[SWS\\_ADI\\_00229\]](#page-72-3) [\[SWS\\_ADI\\_00230\]](#page-72-4) [\[SWS\\_ADI\\_00231\]](#page-72-5) [\[SWS\\_ADI\\_00232\]](#page-73-2) [\[SWS\\_ADI\\_00233\]](#page-73-3) [\[SWS\\_ADI\\_00234\]](#page-74-3) [\[SWS\\_ADI\\_00235\]](#page-74-4) [\[SWS\\_ADI\\_00238\]](#page-75-4) [\[SWS\\_ADI\\_00239\]](#page-75-3) [\[SWS\\_ADI\\_00300\]](#page-76-3) [\[SWS\\_ADI\\_00301\]](#page-76-4) [\[SWS\\_ADI\\_00302\]](#page-77-2) [\[SWS\\_ADI\\_00303\]](#page-77-3) [\[SWS\\_ADI\\_00304\]](#page-78-1) [\[SWS\\_ADI\\_00305\]](#page-79-2) [\[SWS\\_ADI\\_00306\]](#page-79-3) [\[SWS\\_ADI\\_00307\]](#page-80-3) [\[SWS\\_ADI\\_00308\]](#page-80-4) [\[SWS\\_ADI\\_00310\]](#page-81-2) [\[SWS\\_ADI\\_00311\]](#page-81-3) [\[SWS\\_ADI\\_00312\]](#page-82-3) [\[SWS\\_ADI\\_00313\]](#page-82-4) [\[SWS\\_ADI\\_00314\]](#page-82-5) [\[SWS\\_ADI\\_00315\]](#page-83-2) [\[SWS\\_ADI\\_00316\]](#page-83-3) [\[SWS\\_ADI\\_00317\]](#page-84-2) [\[SWS\\_ADI\\_00318\]](#page-84-3) [\[SWS\\_ADI\\_00319\]](#page-85-3) [\[SWS\\_ADI\\_00320\]](#page-85-4) [\[SWS\\_ADI\\_00321\]](#page-85-5) [\[SWS\\_ADI\\_00322\]](#page-86-3) [\[SWS\\_ADI\\_00323\]](#page-86-4) [\[SWS\\_ADI\\_00325\]](#page-87-2) [\[SWS\\_ADI\\_00326\]](#page-87-3) [\[SWS\\_ADI\\_00327\]](#page-88-3) [\[SWS\\_ADI\\_00328\]](#page-88-4) [\[SWS\\_ADI\\_00329\]](#page-88-5) [\[SWS\\_ADI\\_00330\]](#page-89-3) [\[SWS\\_ADI\\_00331\]](#page-89-4) [\[SWS\\_ADI\\_00332\]](#page-89-5) [\[SWS\\_ADI\\_00333\]](#page-90-2) [\[SWS\\_ADI\\_00334\]](#page-90-3) [\[SWS\\_ADI\\_00335\]](#page-91-3) [\[SWS\\_ADI\\_00336\]](#page-91-4) [\[SWS\\_ADI\\_00337\]](#page-91-5) [\[SWS\\_ADI\\_00338\]](#page-92-3) [\[SWS\\_ADI\\_00339\]](#page-92-4) [\[SWS\\_ADI\\_00340\]](#page-92-5) [\[SWS\\_ADI\\_00341\]](#page-93-3) [\[SWS\\_ADI\\_00342\]](#page-93-4) [\[SWS\\_ADI\\_00343\]](#page-93-5) [\[SWS\\_ADI\\_00344\]](#page-94-3) [\[SWS\\_ADI\\_00345\]](#page-94-4) [\[SWS\\_ADI\\_00346\]](#page-94-5) [\[SWS\\_ADI\\_00347\]](#page-95-2) [\[SWS\\_ADI\\_00348\]](#page-95-3) [\[SWS\\_ADI\\_00349\]](#page-96-4) [\[SWS\\_ADI\\_00350\]](#page-96-5) [\[SWS\\_ADI\\_00401\]](#page-96-6) [\[SWS\\_ADI\\_00402\]](#page-97-1) [\[SWS\\_ADI\\_00403\]](#page-98-3) [\[SWS\\_ADI\\_00404\]](#page-98-4) [\[SWS\\_ADI\\_00405\]](#page-98-5) [\[SWS\\_ADI\\_00406\]](#page-99-2) [\[SWS\\_ADI\\_00407\]](#page-99-3) [\[SWS\\_ADI\\_00408\]](#page-100-2) [\[SWS\\_ADI\\_00410\]](#page-102-2) [\[SWS\\_ADI\\_00411\]](#page-101-2) [\[SWS\\_ADI\\_00412\]](#page-103-3) [\[SWS\\_ADI\\_00413\]](#page-102-3) [\[SWS\\_ADI\\_00414\]](#page-101-3) [\[SWS\\_ADI\\_00415\]](#page-103-4) [\[SWS\\_ADI\\_00417\]](#page-104-3)

**Requirement Description Satisfied by**

19 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[\[SWS\\_ADI\\_00418\]](#page-104-4) [\[SWS\\_ADI\\_00419\]](#page-104-5) [\[SWS\\_ADI\\_00420\]](#page-105-2) [\[SWS\\_ADI\\_00421\]](#page-105-3) [\[SWS\\_ADI\\_00422\]](#page-106-3) [\[SWS\\_ADI\\_00423\]](#page-106-4) [\[SWS\\_ADI\\_00424\]](#page-106-5) [\[SWS\\_ADI\\_00425\]](#page-107-3) [\[SWS\\_ADI\\_00426\]](#page-107-4) [\[SWS\\_ADI\\_00427\]](#page-107-5) [\[SWS\\_ADI\\_00428\]](#page-108-3) [\[SWS\\_ADI\\_00429\]](#page-108-4) [\[SWS\\_ADI\\_00430\]](#page-108-5) [\[SWS\\_ADI\\_00431\]](#page-109-2) [\[SWS\\_ADI\\_00432\]](#page-109-3) [\[SWS\\_ADI\\_00433\]](#page-110-3) [\[SWS\\_ADI\\_00434\]](#page-110-4) [\[SWS\\_ADI\\_00438\]](#page-111-5) [\[SWS\\_ADI\\_00439\]](#page-112-3) [\[SWS\\_ADI\\_00440\]](#page-112-4) [\[SWS\\_ADI\\_00441\]](#page-112-5) [\[SWS\\_ADI\\_00442\]](#page-113-3) [\[SWS\\_ADI\\_00443\]](#page-113-4) [\[SWS\\_ADI\\_00444\]](#page-113-5) [\[SWS\\_ADI\\_00445\]](#page-114-3) [\[SWS\\_ADI\\_00446\]](#page-114-4) [\[SWS\\_ADI\\_00447\]](#page-114-5) [\[SWS\\_ADI\\_00448\]](#page-115-3) [\[SWS\\_ADI\\_00449\]](#page-115-4) [\[SWS\\_ADI\\_00450\]](#page-115-5) [\[SWS\\_ADI\\_00451\]](#page-116-3) [\[SWS\\_ADI\\_00452\]](#page-116-4) [\[SWS\\_ADI\\_00453\]](#page-116-5) [\[SWS\\_ADI\\_00454\]](#page-117-3) [\[SWS\\_ADI\\_00501\]](#page-139-3) [\[SWS\\_ADI\\_00502\]](#page-139-4) [\[SWS\\_ADI\\_00503\]](#page-140-3) [\[SWS\\_ADI\\_00504\]](#page-140-4) [\[SWS\\_ADI\\_00506\]](#page-141-2) [\[SWS\\_ADI\\_00507\]](#page-141-3) [\[SWS\\_ADI\\_00508\]](#page-142-2) [\[SWS\\_ADI\\_00509\]](#page-142-3) [\[SWS\\_ADI\\_00510\]](#page-143-2) [\[SWS\\_ADI\\_00511\]](#page-143-3) [\[SWS\\_ADI\\_00512\]](#page-144-3) [\[SWS\\_ADI\\_00513\]](#page-144-4) [\[SWS\\_ADI\\_00514\]](#page-144-5) [\[SWS\\_ADI\\_00515\]](#page-145-2) [\[SWS\\_ADI\\_00516\]](#page-145-3) [\[SWS\\_ADI\\_00517\]](#page-146-3) [\[SWS\\_ADI\\_00518\]](#page-146-4) [\[SWS\\_ADI\\_00519\]](#page-146-5) [\[SWS\\_ADI\\_00520\]](#page-147-3) [\[SWS\\_ADI\\_00521\]](#page-147-4) [\[SWS\\_ADI\\_00523\]](#page-147-5) [\[SWS\\_ADI\\_00524\]](#page-148-2) [\[SWS\\_ADI\\_00525\]](#page-148-3) [\[SWS\\_ADI\\_00526\]](#page-149-2) [\[SWS\\_ADI\\_00527\]](#page-149-3) [\[SWS\\_ADI\\_00528\]](#page-150-2) [\[SWS\\_ADI\\_00529\]](#page-150-3) [\[SWS\\_ADI\\_00530\]](#page-151-3) [\[SWS\\_ADI\\_00531\]](#page-151-4) [\[SWS\\_ADI\\_00532\]](#page-151-5) [\[SWS\\_ADI\\_00533\]](#page-152-2) [\[SWS\\_ADI\\_00534\]](#page-152-3) [\[SWS\\_ADI\\_00535\]](#page-153-2) [\[SWS\\_ADI\\_00536\]](#page-153-3) [\[SWS\\_ADI\\_00537\]](#page-154-3) [\[SWS\\_ADI\\_00538\]](#page-154-4) [\[SWS\\_ADI\\_00539\]](#page-54-3) [\[SWS\\_ADI\\_00540\]](#page-55-3) [\[SWS\\_ADI\\_00541\]](#page-154-5) [\[SWS\\_ADI\\_00542\]](#page-155-3) [\[SWS\\_ADI\\_00543\]](#page-155-4) [\[SWS\\_ADI\\_00544\]](#page-55-4) [\[SWS\\_ADI\\_00545\]](#page-55-5) [\[SWS\\_ADI\\_00546\]](#page-56-2) [\[SWS\\_ADI\\_00547\]](#page-155-5) [\[SWS\\_ADI\\_00548\]](#page-56-3) [\[SWS\\_ADI\\_00549\]](#page-57-2) [\[SWS\\_ADI\\_00550\]](#page-57-3) [\[SWS\\_ADI\\_00551\]](#page-58-3) [\[SWS\\_ADI\\_00701\]](#page-127-3) [\[SWS\\_ADI\\_00702\]](#page-128-3) [\[SWS\\_ADI\\_00703\]](#page-128-4) [\[SWS\\_ADI\\_00706\]](#page-129-2) [\[SWS\\_ADI\\_00712\]](#page-131-3) [\[SWS\\_ADI\\_00715\]](#page-132-3) [\[SWS\\_ADI\\_00716\]](#page-132-4) [\[SWS\\_ADI\\_00717\]](#page-133-3) [\[SWS\\_ADI\\_00718\]](#page-133-4) [\[SWS\\_ADI\\_00719\]](#page-133-5) [\[SWS\\_ADI\\_01000\]](#page-156-3) [\[SWS\\_ADI\\_01001\]](#page-156-4) [\[SWS\\_ADI\\_01002\]](#page-157-0) [\[SWS\\_ADI\\_01003\]](#page-157-1) [\[SWS\\_ADI\\_01007\]](#page-159-1) [\[SWS\\_ADI\\_01010\]](#page-161-1) [\[SWS\\_ADI\\_01011\]](#page-161-2)

**Requirement Description Satisfied by**

20 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[\[SWS\\_ADI\\_00003\]](#page-38-6) [\[SWS\\_ADI\\_00100\]](#page-42-5) [\[SWS\\_ADI\\_00101\]](#page-42-6) [\[SWS\\_ADI\\_00102\]](#page-43-3) [\[SWS\\_ADI\\_00103\]](#page-43-4) [\[SWS\\_ADI\\_00104\]](#page-43-5) [\[SWS\\_ADI\\_00105\]](#page-44-2) [\[SWS\\_ADI\\_00106\]](#page-44-3) [\[SWS\\_ADI\\_00107\]](#page-45-2) [\[SWS\\_ADI\\_00108\]](#page-45-3) [\[SWS\\_ADI\\_00109\]](#page-46-3) [\[SWS\\_ADI\\_00110\]](#page-46-4) [\[SWS\\_ADI\\_00111\]](#page-46-5) [\[SWS\\_ADI\\_00112\]](#page-47-3) [\[SWS\\_ADI\\_00113\]](#page-47-2) [\[SWS\\_ADI\\_00114\]](#page-48-3) [\[SWS\\_ADI\\_00115\]](#page-48-4) [\[SWS\\_ADI\\_00116\]](#page-48-5) [\[SWS\\_ADI\\_00117\]](#page-49-3) [\[SWS\\_ADI\\_00118\]](#page-49-4) [\[SWS\\_ADI\\_00121\]](#page-51-3) [\[SWS\\_ADI\\_00123\]](#page-52-4) [\[SWS\\_ADI\\_00124\]](#page-52-5) [\[SWS\\_ADI\\_00125\]](#page-53-3) [\[SWS\\_ADI\\_00126\]](#page-53-4) [\[SWS\\_ADI\\_00127\]](#page-53-5) [\[SWS\\_ADI\\_00128\]](#page-54-2) [\[SWS\\_ADI\\_00129\]](#page-49-5) [\[SWS\\_ADI\\_00130\]](#page-50-3) [\[SWS\\_ADI\\_00200\]](#page-59-3) [\[SWS\\_ADI\\_00201\]](#page-60-1) [\[SWS\\_ADI\\_00202\]](#page-61-3) [\[SWS\\_ADI\\_00203\]](#page-61-4) [\[SWS\\_ADI\\_00204\]](#page-61-5) [\[SWS\\_ADI\\_00205\]](#page-62-2) [\[SWS\\_ADI\\_00206\]](#page-62-3) [\[SWS\\_ADI\\_00207\]](#page-63-2) [\[SWS\\_ADI\\_00208\]](#page-63-3) [\[SWS\\_ADI\\_00209\]](#page-64-2) [\[SWS\\_ADI\\_00210\]](#page-64-3) [\[SWS\\_ADI\\_00211\]](#page-65-2) [\[SWS\\_ADI\\_00212\]](#page-65-3) [\[SWS\\_ADI\\_00213\]](#page-66-3) [\[SWS\\_ADI\\_00214\]](#page-66-4) [\[SWS\\_ADI\\_00215\]](#page-66-5) [\[SWS\\_ADI\\_00216\]](#page-67-2) [\[SWS\\_ADI\\_00218\]](#page-68-2) [\[SWS\\_ADI\\_00219\]](#page-68-3) [\[SWS\\_ADI\\_00220\]](#page-69-4) [\[SWS\\_ADI\\_00227\]](#page-71-2) [\[SWS\\_ADI\\_00228\]](#page-71-3) [\[SWS\\_ADI\\_00229\]](#page-72-3) [\[SWS\\_ADI\\_00230\]](#page-72-4) [\[SWS\\_ADI\\_00231\]](#page-72-5) [\[SWS\\_ADI\\_00232\]](#page-73-2) [\[SWS\\_ADI\\_00233\]](#page-73-3) [\[SWS\\_ADI\\_00234\]](#page-74-3) [\[SWS\\_ADI\\_00235\]](#page-74-4) [\[SWS\\_ADI\\_00237\]](#page-75-5) [\[SWS\\_ADI\\_00239\]](#page-75-3) [\[SWS\\_ADI\\_00300\]](#page-76-3) [\[SWS\\_ADI\\_00301\]](#page-76-4) [\[SWS\\_ADI\\_00302\]](#page-77-2) [\[SWS\\_ADI\\_00303\]](#page-77-3) [\[SWS\\_ADI\\_00304\]](#page-78-1) [\[SWS\\_ADI\\_00305\]](#page-79-2) [\[SWS\\_ADI\\_00306\]](#page-79-3) [\[SWS\\_ADI\\_00308\]](#page-80-4) [\[SWS\\_ADI\\_00310\]](#page-81-2) [\[SWS\\_ADI\\_00311\]](#page-81-3) [\[SWS\\_ADI\\_00312\]](#page-82-3) [\[SWS\\_ADI\\_00313\]](#page-82-4) [\[SWS\\_ADI\\_00314\]](#page-82-5) [\[SWS\\_ADI\\_00315\]](#page-83-2) [\[SWS\\_ADI\\_00316\]](#page-83-3) [\[SWS\\_ADI\\_00317\]](#page-84-2) [\[SWS\\_ADI\\_00318\]](#page-84-3) [\[SWS\\_ADI\\_00319\]](#page-85-3) [\[SWS\\_ADI\\_00320\]](#page-85-4) [\[SWS\\_ADI\\_00321\]](#page-85-5) [\[SWS\\_ADI\\_00322\]](#page-86-3) [\[SWS\\_ADI\\_00323\]](#page-86-4) [\[SWS\\_ADI\\_00325\]](#page-87-2) [\[SWS\\_ADI\\_00326\]](#page-87-3) [\[SWS\\_ADI\\_00327\]](#page-88-3) [\[SWS\\_ADI\\_00336\]](#page-91-4) [\[SWS\\_ADI\\_00338\]](#page-92-3) [\[SWS\\_ADI\\_00339\]](#page-92-4) [\[SWS\\_ADI\\_00340\]](#page-92-5) [\[SWS\\_ADI\\_00341\]](#page-93-3) [\[SWS\\_ADI\\_00342\]](#page-93-4) [\[SWS\\_ADI\\_00343\]](#page-93-5) [\[SWS\\_ADI\\_00344\]](#page-94-3) [\[SWS\\_ADI\\_00345\]](#page-94-4) [\[SWS\\_ADI\\_00346\]](#page-94-5) [\[SWS\\_ADI\\_00347\]](#page-95-2)

**Requirement Description Satisfied by**

sensor technology for on-board

21 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-20-0"></span>**[RS\_ADI\_00003]** The ADI shall support the radar

sensors

[\[SWS\\_ADI\\_00348\]](#page-95-3) [\[SWS\\_ADI\\_00349\]](#page-96-4) [\[SWS\\_ADI\\_00350\]](#page-96-5) [\[SWS\\_ADI\\_00401\]](#page-96-6) [\[SWS\\_ADI\\_00402\]](#page-97-1) [\[SWS\\_ADI\\_00403\]](#page-98-3) [\[SWS\\_ADI\\_00404\]](#page-98-4) [\[SWS\\_ADI\\_00405\]](#page-98-5) [\[SWS\\_ADI\\_00406\]](#page-99-2) [\[SWS\\_ADI\\_00407\]](#page-99-3) [\[SWS\\_ADI\\_00408\]](#page-100-2) [\[SWS\\_ADI\\_00410\]](#page-102-2) [\[SWS\\_ADI\\_00411\]](#page-101-2) [\[SWS\\_ADI\\_00412\]](#page-103-3) [\[SWS\\_ADI\\_00413\]](#page-102-3) [\[SWS\\_ADI\\_00414\]](#page-101-3) [\[SWS\\_ADI\\_00415\]](#page-103-4) [\[SWS\\_ADI\\_00417\]](#page-104-3) [\[SWS\\_ADI\\_00418\]](#page-104-4) [\[SWS\\_ADI\\_00419\]](#page-104-5) [\[SWS\\_ADI\\_00420\]](#page-105-2) [\[SWS\\_ADI\\_00421\]](#page-105-3) [\[SWS\\_ADI\\_00422\]](#page-106-3) [\[SWS\\_ADI\\_00423\]](#page-106-4) [\[SWS\\_ADI\\_00424\]](#page-106-5) [\[SWS\\_ADI\\_00425\]](#page-107-3) [\[SWS\\_ADI\\_00426\]](#page-107-4) [\[SWS\\_ADI\\_00427\]](#page-107-5) [\[SWS\\_ADI\\_00428\]](#page-108-3) [\[SWS\\_ADI\\_00429\]](#page-108-4) [\[SWS\\_ADI\\_00430\]](#page-108-5) [\[SWS\\_ADI\\_00431\]](#page-109-2) [\[SWS\\_ADI\\_00432\]](#page-109-3) [\[SWS\\_ADI\\_00433\]](#page-110-3) [\[SWS\\_ADI\\_00434\]](#page-110-4) [\[SWS\\_ADI\\_00438\]](#page-111-5) [\[SWS\\_ADI\\_00439\]](#page-112-3) [\[SWS\\_ADI\\_00440\]](#page-112-4) [\[SWS\\_ADI\\_00441\]](#page-112-5) [\[SWS\\_ADI\\_00442\]](#page-113-3) [\[SWS\\_ADI\\_00443\]](#page-113-4) [\[SWS\\_ADI\\_00444\]](#page-113-5) [\[SWS\\_ADI\\_00445\]](#page-114-3) [\[SWS\\_ADI\\_00446\]](#page-114-4) [\[SWS\\_ADI\\_00447\]](#page-114-5) [\[SWS\\_ADI\\_00448\]](#page-115-3) [\[SWS\\_ADI\\_00449\]](#page-115-4) [\[SWS\\_ADI\\_00450\]](#page-115-5) [\[SWS\\_ADI\\_00451\]](#page-116-3) [\[SWS\\_ADI\\_00452\]](#page-116-4) [\[SWS\\_ADI\\_00453\]](#page-116-5) [\[SWS\\_ADI\\_00454\]](#page-117-3) [\[SWS\\_ADI\\_00501\]](#page-139-3) [\[SWS\\_ADI\\_00502\]](#page-139-4) [\[SWS\\_ADI\\_00503\]](#page-140-3) [\[SWS\\_ADI\\_00504\]](#page-140-4) [\[SWS\\_ADI\\_00506\]](#page-141-2) [\[SWS\\_ADI\\_00507\]](#page-141-3) [\[SWS\\_ADI\\_00508\]](#page-142-2) [\[SWS\\_ADI\\_00509\]](#page-142-3) [\[SWS\\_ADI\\_00510\]](#page-143-2) [\[SWS\\_ADI\\_00511\]](#page-143-3) [\[SWS\\_ADI\\_00512\]](#page-144-3) [\[SWS\\_ADI\\_00513\]](#page-144-4) [\[SWS\\_ADI\\_00514\]](#page-144-5) [\[SWS\\_ADI\\_00515\]](#page-145-2) [\[SWS\\_ADI\\_00516\]](#page-145-3) [\[SWS\\_ADI\\_00517\]](#page-146-3) [\[SWS\\_ADI\\_00518\]](#page-146-4) [\[SWS\\_ADI\\_00519\]](#page-146-5) [\[SWS\\_ADI\\_00520\]](#page-147-3) [\[SWS\\_ADI\\_00521\]](#page-147-4) [\[SWS\\_ADI\\_00523\]](#page-147-5) [\[SWS\\_ADI\\_00524\]](#page-148-2) [\[SWS\\_ADI\\_00525\]](#page-148-3) [\[SWS\\_ADI\\_00526\]](#page-149-2) [\[SWS\\_ADI\\_00527\]](#page-149-3) [\[SWS\\_ADI\\_00528\]](#page-150-2) [\[SWS\\_ADI\\_00529\]](#page-150-3) [\[SWS\\_ADI\\_00530\]](#page-151-3) [\[SWS\\_ADI\\_00531\]](#page-151-4) [\[SWS\\_ADI\\_00532\]](#page-151-5) [\[SWS\\_ADI\\_00533\]](#page-152-2) [\[SWS\\_ADI\\_00534\]](#page-152-3) [\[SWS\\_ADI\\_00535\]](#page-153-2) [\[SWS\\_ADI\\_00536\]](#page-153-3) [\[SWS\\_ADI\\_00537\]](#page-154-3) [\[SWS\\_ADI\\_00538\]](#page-154-4) [\[SWS\\_ADI\\_00539\]](#page-54-3) [\[SWS\\_ADI\\_00540\]](#page-55-3) [\[SWS\\_ADI\\_00541\]](#page-154-5) [\[SWS\\_ADI\\_00542\]](#page-155-3) [\[SWS\\_ADI\\_00543\]](#page-155-4) [\[SWS\\_ADI\\_00544\]](#page-55-4) [\[SWS\\_ADI\\_00545\]](#page-55-5) [\[SWS\\_ADI\\_00546\]](#page-56-2)

**Requirement Description Satisfied by**

22 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[\[SWS\\_ADI\\_00547\]](#page-155-5) [\[SWS\\_ADI\\_00548\]](#page-56-3) [\[SWS\\_ADI\\_00549\]](#page-57-2) [\[SWS\\_ADI\\_00550\]](#page-57-3) [\[SWS\\_ADI\\_00551\]](#page-58-3) [\[SWS\\_ADI\\_00701\]](#page-127-3) [\[SWS\\_ADI\\_00702\]](#page-128-3) [\[SWS\\_ADI\\_00703\]](#page-128-4) [\[SWS\\_ADI\\_00704\]](#page-128-5) [\[SWS\\_ADI\\_00706\]](#page-129-2) [\[SWS\\_ADI\\_00707\]](#page-130-3) [\[SWS\\_ADI\\_00708\]](#page-130-4) [\[SWS\\_ADI\\_00709\]](#page-130-5) [\[SWS\\_ADI\\_00710\]](#page-131-4) [\[SWS\\_ADI\\_00711\]](#page-131-5) [\[SWS\\_ADI\\_00712\]](#page-131-3) [\[SWS\\_ADI\\_00713\]](#page-59-4) [\[SWS\\_ADI\\_00714\]](#page-132-5) [\[SWS\\_ADI\\_01000\]](#page-156-3) [\[SWS\\_ADI\\_01001\]](#page-156-4) [\[SWS\\_ADI\\_01002\]](#page-157-0) [\[SWS\\_ADI\\_01003\]](#page-157-1) [\[SWS\\_ADI\\_01006\]](#page-159-2) [\[SWS\\_ADI\\_01010\]](#page-161-1)

[\[SWS\\_ADI\\_00004\]](#page-38-7) [\[SWS\\_ADI\\_00100\]](#page-42-5) [\[SWS\\_ADI\\_00101\]](#page-42-6) [\[SWS\\_ADI\\_00102\]](#page-43-3) [\[SWS\\_ADI\\_00103\]](#page-43-4) [\[SWS\\_ADI\\_00104\]](#page-43-5) [\[SWS\\_ADI\\_00105\]](#page-44-2) [\[SWS\\_ADI\\_00106\]](#page-44-3) [\[SWS\\_ADI\\_00107\]](#page-45-2) [\[SWS\\_ADI\\_00108\]](#page-45-3) [\[SWS\\_ADI\\_00113\]](#page-47-2) [\[SWS\\_ADI\\_00114\]](#page-48-3) [\[SWS\\_ADI\\_00115\]](#page-48-4) [\[SWS\\_ADI\\_00116\]](#page-48-5) [\[SWS\\_ADI\\_00117\]](#page-49-3) [\[SWS\\_ADI\\_00118\]](#page-49-4) [\[SWS\\_ADI\\_00121\]](#page-51-3) [\[SWS\\_ADI\\_00123\]](#page-52-4) [\[SWS\\_ADI\\_00124\]](#page-52-5) [\[SWS\\_ADI\\_00125\]](#page-53-3) [\[SWS\\_ADI\\_00126\]](#page-53-4) [\[SWS\\_ADI\\_00127\]](#page-53-5) [\[SWS\\_ADI\\_00128\]](#page-54-2) [\[SWS\\_ADI\\_00129\]](#page-49-5) [\[SWS\\_ADI\\_00130\]](#page-50-3) [\[SWS\\_ADI\\_00200\]](#page-59-3) [\[SWS\\_ADI\\_00201\]](#page-60-1) [\[SWS\\_ADI\\_00202\]](#page-61-3) [\[SWS\\_ADI\\_00203\]](#page-61-4) [\[SWS\\_ADI\\_00204\]](#page-61-5) [\[SWS\\_ADI\\_00205\]](#page-62-2) [\[SWS\\_ADI\\_00206\]](#page-62-3) [\[SWS\\_ADI\\_00207\]](#page-63-2) [\[SWS\\_ADI\\_00208\]](#page-63-3) [\[SWS\\_ADI\\_00209\]](#page-64-2) [\[SWS\\_ADI\\_00210\]](#page-64-3) [\[SWS\\_ADI\\_00211\]](#page-65-2) [\[SWS\\_ADI\\_00212\]](#page-65-3) [\[SWS\\_ADI\\_00213\]](#page-66-3) [\[SWS\\_ADI\\_00214\]](#page-66-4) [\[SWS\\_ADI\\_00215\]](#page-66-5) [\[SWS\\_ADI\\_00216\]](#page-67-2) [\[SWS\\_ADI\\_00218\]](#page-68-2) [\[SWS\\_ADI\\_00219\]](#page-68-3) [\[SWS\\_ADI\\_00220\]](#page-69-4) [\[SWS\\_ADI\\_00227\]](#page-71-2) [\[SWS\\_ADI\\_00228\]](#page-71-3) [\[SWS\\_ADI\\_00229\]](#page-72-3) [\[SWS\\_ADI\\_00230\]](#page-72-4) [\[SWS\\_ADI\\_00231\]](#page-72-5) [\[SWS\\_ADI\\_00232\]](#page-73-2) [\[SWS\\_ADI\\_00233\]](#page-73-3) [\[SWS\\_ADI\\_00234\]](#page-74-3) [\[SWS\\_ADI\\_00235\]](#page-74-4) [\[SWS\\_ADI\\_00239\]](#page-75-3) [\[SWS\\_ADI\\_00300\]](#page-76-3) [\[SWS\\_ADI\\_00301\]](#page-76-4) [\[SWS\\_ADI\\_00302\]](#page-77-2) [\[SWS\\_ADI\\_00303\]](#page-77-3) [\[SWS\\_ADI\\_00304\]](#page-78-1) [\[SWS\\_ADI\\_00305\]](#page-79-2) [\[SWS\\_ADI\\_00306\]](#page-79-3) [\[SWS\\_ADI\\_00308\]](#page-80-4) [\[SWS\\_ADI\\_00310\]](#page-81-2) [\[SWS\\_ADI\\_00311\]](#page-81-3) [\[SWS\\_ADI\\_00312\]](#page-82-3) [\[SWS\\_ADI\\_00313\]](#page-82-4) [\[SWS\\_ADI\\_00314\]](#page-82-5) [\[SWS\\_ADI\\_00315\]](#page-83-2) [\[SWS\\_ADI\\_00316\]](#page-83-3) [\[SWS\\_ADI\\_00317\]](#page-84-2) [\[SWS\\_ADI\\_00318\]](#page-84-3)

[\[SWS\\_ADI\\_01011\]](#page-161-2)

**Requirement Description Satisfied by**

ultrasonic sensor technology for

23 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

on-board sensors

<span id="page-22-0"></span>**[RS\_ADI\_00004]** The ADI shall support the

[\[SWS\\_ADI\\_00319\]](#page-85-3) [\[SWS\\_ADI\\_00320\]](#page-85-4) [\[SWS\\_ADI\\_00321\]](#page-85-5) [\[SWS\\_ADI\\_00322\]](#page-86-3) [\[SWS\\_ADI\\_00323\]](#page-86-4) [\[SWS\\_ADI\\_00325\]](#page-87-2) [\[SWS\\_ADI\\_00326\]](#page-87-3) [\[SWS\\_ADI\\_00327\]](#page-88-3) [\[SWS\\_ADI\\_00339\]](#page-92-4) [\[SWS\\_ADI\\_00340\]](#page-92-5) [\[SWS\\_ADI\\_00341\]](#page-93-3) [\[SWS\\_ADI\\_00342\]](#page-93-4) [\[SWS\\_ADI\\_00343\]](#page-93-5) [\[SWS\\_ADI\\_00344\]](#page-94-3) [\[SWS\\_ADI\\_00345\]](#page-94-4) [\[SWS\\_ADI\\_00346\]](#page-94-5) [\[SWS\\_ADI\\_00347\]](#page-95-2) [\[SWS\\_ADI\\_00348\]](#page-95-3) [\[SWS\\_ADI\\_00349\]](#page-96-4) [\[SWS\\_ADI\\_00350\]](#page-96-5) [\[SWS\\_ADI\\_00401\]](#page-96-6) [\[SWS\\_ADI\\_00402\]](#page-97-1) [\[SWS\\_ADI\\_00403\]](#page-98-3) [\[SWS\\_ADI\\_00404\]](#page-98-4) [\[SWS\\_ADI\\_00405\]](#page-98-5) [\[SWS\\_ADI\\_00406\]](#page-99-2) [\[SWS\\_ADI\\_00407\]](#page-99-3) [\[SWS\\_ADI\\_00408\]](#page-100-2) [\[SWS\\_ADI\\_00410\]](#page-102-2) [\[SWS\\_ADI\\_00411\]](#page-101-2) [\[SWS\\_ADI\\_00412\]](#page-103-3) [\[SWS\\_ADI\\_00413\]](#page-102-3) [\[SWS\\_ADI\\_00414\]](#page-101-3) [\[SWS\\_ADI\\_00415\]](#page-103-4) [\[SWS\\_ADI\\_00417\]](#page-104-3) [\[SWS\\_ADI\\_00418\]](#page-104-4) [\[SWS\\_ADI\\_00419\]](#page-104-5) [\[SWS\\_ADI\\_00420\]](#page-105-2) [\[SWS\\_ADI\\_00421\]](#page-105-3) [\[SWS\\_ADI\\_00422\]](#page-106-3) [\[SWS\\_ADI\\_00423\]](#page-106-4) [\[SWS\\_ADI\\_00424\]](#page-106-5) [\[SWS\\_ADI\\_00425\]](#page-107-3) [\[SWS\\_ADI\\_00426\]](#page-107-4) [\[SWS\\_ADI\\_00427\]](#page-107-5) [\[SWS\\_ADI\\_00428\]](#page-108-3) [\[SWS\\_ADI\\_00429\]](#page-108-4) [\[SWS\\_ADI\\_00430\]](#page-108-5) [\[SWS\\_ADI\\_00431\]](#page-109-2) [\[SWS\\_ADI\\_00432\]](#page-109-3) [\[SWS\\_ADI\\_00433\]](#page-110-3) [\[SWS\\_ADI\\_00434\]](#page-110-4) [\[SWS\\_ADI\\_00438\]](#page-111-5) [\[SWS\\_ADI\\_00439\]](#page-112-3) [\[SWS\\_ADI\\_00440\]](#page-112-4) [\[SWS\\_ADI\\_00441\]](#page-112-5) [\[SWS\\_ADI\\_00442\]](#page-113-3) [\[SWS\\_ADI\\_00443\]](#page-113-4) [\[SWS\\_ADI\\_00444\]](#page-113-5) [\[SWS\\_ADI\\_00445\]](#page-114-3) [\[SWS\\_ADI\\_00446\]](#page-114-4) [\[SWS\\_ADI\\_00447\]](#page-114-5) [\[SWS\\_ADI\\_00448\]](#page-115-3) [\[SWS\\_ADI\\_00449\]](#page-115-4) [\[SWS\\_ADI\\_00450\]](#page-115-5) [\[SWS\\_ADI\\_00451\]](#page-116-3) [\[SWS\\_ADI\\_00452\]](#page-116-4) [\[SWS\\_ADI\\_00453\]](#page-116-5) [\[SWS\\_ADI\\_00454\]](#page-117-3) [\[SWS\\_ADI\\_00501\]](#page-139-3) [\[SWS\\_ADI\\_00502\]](#page-139-4) [\[SWS\\_ADI\\_00503\]](#page-140-3) [\[SWS\\_ADI\\_00504\]](#page-140-4) [\[SWS\\_ADI\\_00505\]](#page-140-5) [\[SWS\\_ADI\\_00506\]](#page-141-2) [\[SWS\\_ADI\\_00507\]](#page-141-3) [\[SWS\\_ADI\\_00508\]](#page-142-2) [\[SWS\\_ADI\\_00509\]](#page-142-3) [\[SWS\\_ADI\\_00510\]](#page-143-2) [\[SWS\\_ADI\\_00511\]](#page-143-3) [\[SWS\\_ADI\\_00512\]](#page-144-3) [\[SWS\\_ADI\\_00513\]](#page-144-4) [\[SWS\\_ADI\\_00514\]](#page-144-5) [\[SWS\\_ADI\\_00515\]](#page-145-2) [\[SWS\\_ADI\\_00516\]](#page-145-3) [\[SWS\\_ADI\\_00517\]](#page-146-3) [\[SWS\\_ADI\\_00518\]](#page-146-4) [\[SWS\\_ADI\\_00519\]](#page-146-5) [\[SWS\\_ADI\\_00520\]](#page-147-3) [\[SWS\\_ADI\\_00521\]](#page-147-4) [\[SWS\\_ADI\\_00523\]](#page-147-5) [\[SWS\\_ADI\\_00524\]](#page-148-2) [\[SWS\\_ADI\\_00525\]](#page-148-3) [\[SWS\\_ADI\\_00526\]](#page-149-2) [\[SWS\\_ADI\\_00527\]](#page-149-3) [\[SWS\\_ADI\\_00528\]](#page-150-2)

**Requirement Description Satisfied by**

24 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[\[SWS\\_ADI\\_00529\]](#page-150-3) [\[SWS\\_ADI\\_00530\]](#page-151-3) [\[SWS\\_ADI\\_00531\]](#page-151-4) [\[SWS\\_ADI\\_00532\]](#page-151-5) [\[SWS\\_ADI\\_00533\]](#page-152-2) [\[SWS\\_ADI\\_00534\]](#page-152-3) [\[SWS\\_ADI\\_00535\]](#page-153-2) [\[SWS\\_ADI\\_00536\]](#page-153-3) [\[SWS\\_ADI\\_00537\]](#page-154-3) [\[SWS\\_ADI\\_00538\]](#page-154-4) [\[SWS\\_ADI\\_00539\]](#page-54-3) [\[SWS\\_ADI\\_00540\]](#page-55-3) [\[SWS\\_ADI\\_00541\]](#page-154-5) [\[SWS\\_ADI\\_00542\]](#page-155-3) [\[SWS\\_ADI\\_00543\]](#page-155-4) [\[SWS\\_ADI\\_00544\]](#page-55-4) [\[SWS\\_ADI\\_00545\]](#page-55-5) [\[SWS\\_ADI\\_00546\]](#page-56-2) [\[SWS\\_ADI\\_00547\]](#page-155-5) [\[SWS\\_ADI\\_00548\]](#page-56-3) [\[SWS\\_ADI\\_00549\]](#page-57-2) [\[SWS\\_ADI\\_00550\]](#page-57-3) [\[SWS\\_ADI\\_00551\]](#page-58-3) [\[SWS\\_ADI\\_00603\]](#page-118-3) [\[SWS\\_ADI\\_00604\]](#page-58-4) [\[SWS\\_ADI\\_00605\]](#page-58-5) [\[SWS\\_ADI\\_00606\]](#page-119-2) [\[SWS\\_ADI\\_00607\]](#page-119-3) [\[SWS\\_ADI\\_00617\]](#page-123-3) [\[SWS\\_ADI\\_00621\]](#page-124-4) [\[SWS\\_ADI\\_00622\]](#page-124-5) [\[SWS\\_ADI\\_00623\]](#page-125-2) [\[SWS\\_ADI\\_00624\]](#page-125-3) [\[SWS\\_ADI\\_00625\]](#page-126-4) [\[SWS\\_ADI\\_00626\]](#page-126-5) [\[SWS\\_ADI\\_00627\]](#page-126-6) [\[SWS\\_ADI\\_00628\]](#page-126-7) [\[SWS\\_ADI\\_00629\]](#page-127-4) [\[SWS\\_ADI\\_00701\]](#page-127-3) [\[SWS\\_ADI\\_00702\]](#page-128-3) [\[SWS\\_ADI\\_00705\]](#page-129-3) [\[SWS\\_ADI\\_00706\]](#page-129-2) [\[SWS\\_ADI\\_00732\]](#page-138-4) [\[SWS\\_ADI\\_00733\]](#page-138-5) [\[SWS\\_ADI\\_00734\]](#page-138-6) [\[SWS\\_ADI\\_00735\]](#page-138-7) [\[SWS\\_ADI\\_01000\]](#page-156-3) [\[SWS\\_ADI\\_01001\]](#page-156-4) [\[SWS\\_ADI\\_01002\]](#page-157-0) [\[SWS\\_ADI\\_01003\]](#page-157-1) [\[SWS\\_ADI\\_01005\]](#page-158-2) [\[SWS\\_ADI\\_01009\]](#page-160-1) [\[SWS\\_ADI\\_01010\]](#page-161-1) [\[SWS\\_ADI\\_01011\]](#page-161-2)

[\[SWS\\_ADI\\_00006\]](#page-38-8)

[\[SWS\\_ADI\\_00011\]](#page-40-1)

[\[SWS\\_ADI\\_00010\]](#page-39-2) [\[SWS\\_ADI\\_00012\]](#page-40-0)

[\[SWS\\_ADI\\_00006\]](#page-38-8) [\[SWS\\_ADI\\_00007\]](#page-39-3) [\[SWS\\_ADI\\_00100\]](#page-42-5) [\[SWS\\_ADI\\_00101\]](#page-42-6) [\[SWS\\_ADI\\_00102\]](#page-43-3) [\[SWS\\_ADI\\_00103\]](#page-43-4) [\[SWS\\_ADI\\_00104\]](#page-43-5) [\[SWS\\_ADI\\_00105\]](#page-44-2) [\[SWS\\_ADI\\_00106\]](#page-44-3) [\[SWS\\_ADI\\_00107\]](#page-45-2) [\[SWS\\_ADI\\_00108\]](#page-45-3) [\[SWS\\_ADI\\_00109\]](#page-46-3) [\[SWS\\_ADI\\_00110\]](#page-46-4) [\[SWS\\_ADI\\_00111\]](#page-46-5) [\[SWS\\_ADI\\_00112\]](#page-47-3) [\[SWS\\_ADI\\_00113\]](#page-47-2) [\[SWS\\_ADI\\_00114\]](#page-48-3) [\[SWS\\_ADI\\_00115\]](#page-48-4) [\[SWS\\_ADI\\_00116\]](#page-48-5) [\[SWS\\_ADI\\_00117\]](#page-49-3) [\[SWS\\_ADI\\_00118\]](#page-49-4) [\[SWS\\_ADI\\_00119\]](#page-50-2) [\[SWS\\_ADI\\_00120\]](#page-51-2) [\[SWS\\_ADI\\_00121\]](#page-51-3)

**Requirement Description Satisfied by**

<span id="page-24-1"></span>**[RS\_ADI\_00005]** The ADI shall be open for future

<span id="page-24-2"></span>**[RS\_ADI\_00006]** The ADI shall provide interfaces

<span id="page-24-3"></span>**[RS\_ADI\_00007]** The ADI shall enable use cases

<span id="page-24-0"></span>**[RS\_ADI\_00012]** The ADI shall support the

limitations.

with different resource

ISO-23150 [\[1\]](#page-12-3) interfaces and ISO-23150[\[1\]](#page-12-3) interface signals

25 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

technologies

extensions towards new sensor

which enable exchangeability of service compatible AUTOSAR Adaptive applications without changing the rest of the system.

[\[SWS\\_ADI\\_00122\]](#page-52-3) [\[SWS\\_ADI\\_00123\]](#page-52-4) [\[SWS\\_ADI\\_00124\]](#page-52-5) [\[SWS\\_ADI\\_00125\]](#page-53-3) [\[SWS\\_ADI\\_00126\]](#page-53-4) [\[SWS\\_ADI\\_00127\]](#page-53-5) [\[SWS\\_ADI\\_00128\]](#page-54-2) [\[SWS\\_ADI\\_00129\]](#page-49-5) [\[SWS\\_ADI\\_00130\]](#page-50-3) [\[SWS\\_ADI\\_00200\]](#page-59-3) [\[SWS\\_ADI\\_00201\]](#page-60-1) [\[SWS\\_ADI\\_00202\]](#page-61-3) [\[SWS\\_ADI\\_00203\]](#page-61-4) [\[SWS\\_ADI\\_00204\]](#page-61-5) [\[SWS\\_ADI\\_00205\]](#page-62-2) [\[SWS\\_ADI\\_00206\]](#page-62-3) [\[SWS\\_ADI\\_00207\]](#page-63-2) [\[SWS\\_ADI\\_00208\]](#page-63-3) [\[SWS\\_ADI\\_00209\]](#page-64-2) [\[SWS\\_ADI\\_00210\]](#page-64-3) [\[SWS\\_ADI\\_00211\]](#page-65-2) [\[SWS\\_ADI\\_00212\]](#page-65-3) [\[SWS\\_ADI\\_00213\]](#page-66-3) [\[SWS\\_ADI\\_00214\]](#page-66-4) [\[SWS\\_ADI\\_00215\]](#page-66-5) [\[SWS\\_ADI\\_00216\]](#page-67-2) [\[SWS\\_ADI\\_00217\]](#page-67-3) [\[SWS\\_ADI\\_00218\]](#page-68-2) [\[SWS\\_ADI\\_00219\]](#page-68-3) [\[SWS\\_ADI\\_00220\]](#page-69-4) [\[SWS\\_ADI\\_00221\]](#page-69-5) [\[SWS\\_ADI\\_00222\]](#page-69-6) [\[SWS\\_ADI\\_00223\]](#page-69-7) [\[SWS\\_ADI\\_00224\]](#page-70-3) [\[SWS\\_ADI\\_00225\]](#page-70-4) [\[SWS\\_ADI\\_00226\]](#page-70-5) [\[SWS\\_ADI\\_00227\]](#page-71-2) [\[SWS\\_ADI\\_00228\]](#page-71-3) [\[SWS\\_ADI\\_00229\]](#page-72-3) [\[SWS\\_ADI\\_00230\]](#page-72-4) [\[SWS\\_ADI\\_00231\]](#page-72-5) [\[SWS\\_ADI\\_00232\]](#page-73-2) [\[SWS\\_ADI\\_00233\]](#page-73-3) [\[SWS\\_ADI\\_00234\]](#page-74-3) [\[SWS\\_ADI\\_00235\]](#page-74-4) [\[SWS\\_ADI\\_00236\]](#page-74-5) [\[SWS\\_ADI\\_00237\]](#page-75-5) [\[SWS\\_ADI\\_00238\]](#page-75-4) [\[SWS\\_ADI\\_00239\]](#page-75-3) [\[SWS\\_ADI\\_00300\]](#page-76-3) [\[SWS\\_ADI\\_00301\]](#page-76-4) [\[SWS\\_ADI\\_00302\]](#page-77-2) [\[SWS\\_ADI\\_00303\]](#page-77-3) [\[SWS\\_ADI\\_00304\]](#page-78-1) [\[SWS\\_ADI\\_00305\]](#page-79-2) [\[SWS\\_ADI\\_00306\]](#page-79-3) [\[SWS\\_ADI\\_00307\]](#page-80-3) [\[SWS\\_ADI\\_00308\]](#page-80-4) [\[SWS\\_ADI\\_00309\]](#page-80-5) [\[SWS\\_ADI\\_00310\]](#page-81-2) [\[SWS\\_ADI\\_00311\]](#page-81-3) [\[SWS\\_ADI\\_00312\]](#page-82-3) [\[SWS\\_ADI\\_00313\]](#page-82-4) [\[SWS\\_ADI\\_00314\]](#page-82-5) [\[SWS\\_ADI\\_00315\]](#page-83-2) [\[SWS\\_ADI\\_00316\]](#page-83-3) [\[SWS\\_ADI\\_00317\]](#page-84-2) [\[SWS\\_ADI\\_00318\]](#page-84-3) [\[SWS\\_ADI\\_00319\]](#page-85-3) [\[SWS\\_ADI\\_00320\]](#page-85-4) [\[SWS\\_ADI\\_00321\]](#page-85-5) [\[SWS\\_ADI\\_00322\]](#page-86-3) [\[SWS\\_ADI\\_00323\]](#page-86-4) [\[SWS\\_ADI\\_00324\]](#page-86-5) [\[SWS\\_ADI\\_00325\]](#page-87-2) [\[SWS\\_ADI\\_00326\]](#page-87-3) [\[SWS\\_ADI\\_00327\]](#page-88-3) [\[SWS\\_ADI\\_00328\]](#page-88-4) [\[SWS\\_ADI\\_00329\]](#page-88-5) [\[SWS\\_ADI\\_00330\]](#page-89-3) [\[SWS\\_ADI\\_00331\]](#page-89-4) [\[SWS\\_ADI\\_00332\]](#page-89-5) [\[SWS\\_ADI\\_00333\]](#page-90-2) [\[SWS\\_ADI\\_00334\]](#page-90-3) [\[SWS\\_ADI\\_00335\]](#page-91-3) [\[SWS\\_ADI\\_00336\]](#page-91-4) [\[SWS\\_ADI\\_00337\]](#page-91-5) [\[SWS\\_ADI\\_00338\]](#page-92-3) [\[SWS\\_ADI\\_00339\]](#page-92-4) [\[SWS\\_ADI\\_00340\]](#page-92-5) [\[SWS\\_ADI\\_00341\]](#page-93-3) [\[SWS\\_ADI\\_00342\]](#page-93-4) [\[SWS\\_ADI\\_00343\]](#page-93-5) [\[SWS\\_ADI\\_00344\]](#page-94-3) [\[SWS\\_ADI\\_00345\]](#page-94-4) [\[SWS\\_ADI\\_00346\]](#page-94-5)

**Requirement Description Satisfied by**

26 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[\[SWS\\_ADI\\_00347\]](#page-95-2) [\[SWS\\_ADI\\_00348\]](#page-95-3) [\[SWS\\_ADI\\_00349\]](#page-96-4) [\[SWS\\_ADI\\_00350\]](#page-96-5) [\[SWS\\_ADI\\_00401\]](#page-96-6) [\[SWS\\_ADI\\_00402\]](#page-97-1) [\[SWS\\_ADI\\_00403\]](#page-98-3) [\[SWS\\_ADI\\_00404\]](#page-98-4) [\[SWS\\_ADI\\_00405\]](#page-98-5) [\[SWS\\_ADI\\_00406\]](#page-99-2) [\[SWS\\_ADI\\_00407\]](#page-99-3) [\[SWS\\_ADI\\_00408\]](#page-100-2) [\[SWS\\_ADI\\_00409\]](#page-100-3) [\[SWS\\_ADI\\_00410\]](#page-102-2) [\[SWS\\_ADI\\_00411\]](#page-101-2) [\[SWS\\_ADI\\_00412\]](#page-103-3) [\[SWS\\_ADI\\_00413\]](#page-102-3) [\[SWS\\_ADI\\_00414\]](#page-101-3) [\[SWS\\_ADI\\_00415\]](#page-103-4) [\[SWS\\_ADI\\_00416\]](#page-103-5) [\[SWS\\_ADI\\_00417\]](#page-104-3) [\[SWS\\_ADI\\_00418\]](#page-104-4) [\[SWS\\_ADI\\_00419\]](#page-104-5) [\[SWS\\_ADI\\_00420\]](#page-105-2) [\[SWS\\_ADI\\_00421\]](#page-105-3) [\[SWS\\_ADI\\_00422\]](#page-106-3) [\[SWS\\_ADI\\_00423\]](#page-106-4) [\[SWS\\_ADI\\_00424\]](#page-106-5) [\[SWS\\_ADI\\_00425\]](#page-107-3) [\[SWS\\_ADI\\_00426\]](#page-107-4) [\[SWS\\_ADI\\_00427\]](#page-107-5) [\[SWS\\_ADI\\_00428\]](#page-108-3) [\[SWS\\_ADI\\_00429\]](#page-108-4) [\[SWS\\_ADI\\_00430\]](#page-108-5) [\[SWS\\_ADI\\_00431\]](#page-109-2) [\[SWS\\_ADI\\_00432\]](#page-109-3) [\[SWS\\_ADI\\_00433\]](#page-110-3) [\[SWS\\_ADI\\_00434\]](#page-110-4) [\[SWS\\_ADI\\_00435\]](#page-110-5) [\[SWS\\_ADI\\_00436\]](#page-111-3) [\[SWS\\_ADI\\_00437\]](#page-111-4) [\[SWS\\_ADI\\_00438\]](#page-111-5) [\[SWS\\_ADI\\_00439\]](#page-112-3) [\[SWS\\_ADI\\_00440\]](#page-112-4) [\[SWS\\_ADI\\_00441\]](#page-112-5) [\[SWS\\_ADI\\_00442\]](#page-113-3) [\[SWS\\_ADI\\_00443\]](#page-113-4) [\[SWS\\_ADI\\_00444\]](#page-113-5) [\[SWS\\_ADI\\_00445\]](#page-114-3) [\[SWS\\_ADI\\_00446\]](#page-114-4) [\[SWS\\_ADI\\_00447\]](#page-114-5) [\[SWS\\_ADI\\_00448\]](#page-115-3) [\[SWS\\_ADI\\_00449\]](#page-115-4) [\[SWS\\_ADI\\_00450\]](#page-115-5) [\[SWS\\_ADI\\_00451\]](#page-116-3) [\[SWS\\_ADI\\_00452\]](#page-116-4) [\[SWS\\_ADI\\_00453\]](#page-116-5) [\[SWS\\_ADI\\_00454\]](#page-117-3) [\[SWS\\_ADI\\_00501\]](#page-139-3) [\[SWS\\_ADI\\_00502\]](#page-139-4) [\[SWS\\_ADI\\_00503\]](#page-140-3) [\[SWS\\_ADI\\_00504\]](#page-140-4) [\[SWS\\_ADI\\_00505\]](#page-140-5) [\[SWS\\_ADI\\_00506\]](#page-141-2) [\[SWS\\_ADI\\_00507\]](#page-141-3) [\[SWS\\_ADI\\_00508\]](#page-142-2) [\[SWS\\_ADI\\_00509\]](#page-142-3) [\[SWS\\_ADI\\_00510\]](#page-143-2) [\[SWS\\_ADI\\_00511\]](#page-143-3) [\[SWS\\_ADI\\_00512\]](#page-144-3) [\[SWS\\_ADI\\_00513\]](#page-144-4) [\[SWS\\_ADI\\_00514\]](#page-144-5) [\[SWS\\_ADI\\_00515\]](#page-145-2) [\[SWS\\_ADI\\_00516\]](#page-145-3) [\[SWS\\_ADI\\_00517\]](#page-146-3) [\[SWS\\_ADI\\_00518\]](#page-146-4) [\[SWS\\_ADI\\_00519\]](#page-146-5) [\[SWS\\_ADI\\_00520\]](#page-147-3) [\[SWS\\_ADI\\_00521\]](#page-147-4) [\[SWS\\_ADI\\_00523\]](#page-147-5) [\[SWS\\_ADI\\_00524\]](#page-148-2) [\[SWS\\_ADI\\_00525\]](#page-148-3) [\[SWS\\_ADI\\_00526\]](#page-149-2) [\[SWS\\_ADI\\_00527\]](#page-149-3) [\[SWS\\_ADI\\_00528\]](#page-150-2) [\[SWS\\_ADI\\_00529\]](#page-150-3) [\[SWS\\_ADI\\_00530\]](#page-151-3) [\[SWS\\_ADI\\_00531\]](#page-151-4) [\[SWS\\_ADI\\_00532\]](#page-151-5) [\[SWS\\_ADI\\_00533\]](#page-152-2) [\[SWS\\_ADI\\_00534\]](#page-152-3) [\[SWS\\_ADI\\_00535\]](#page-153-2) [\[SWS\\_ADI\\_00536\]](#page-153-3) [\[SWS\\_ADI\\_00537\]](#page-154-3) [\[SWS\\_ADI\\_00538\]](#page-154-4) [\[SWS\\_ADI\\_00539\]](#page-54-3)

**Requirement Description Satisfied by**

27 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[\[SWS\\_ADI\\_00540\]](#page-55-3) [\[SWS\\_ADI\\_00541\]](#page-154-5) [\[SWS\\_ADI\\_00542\]](#page-155-3) [\[SWS\\_ADI\\_00543\]](#page-155-4) [\[SWS\\_ADI\\_00544\]](#page-55-4) [\[SWS\\_ADI\\_00545\]](#page-55-5) [\[SWS\\_ADI\\_00546\]](#page-56-2) [\[SWS\\_ADI\\_00547\]](#page-155-5) [\[SWS\\_ADI\\_00548\]](#page-56-3) [\[SWS\\_ADI\\_00549\]](#page-57-2) [\[SWS\\_ADI\\_00550\]](#page-57-3) [\[SWS\\_ADI\\_00551\]](#page-58-3) [\[SWS\\_ADI\\_00601\]](#page-117-4) [\[SWS\\_ADI\\_00602\]](#page-118-2) [\[SWS\\_ADI\\_00603\]](#page-118-3) [\[SWS\\_ADI\\_00604\]](#page-58-4) [\[SWS\\_ADI\\_00605\]](#page-58-5) [\[SWS\\_ADI\\_00606\]](#page-119-2) [\[SWS\\_ADI\\_00607\]](#page-119-3) [\[SWS\\_ADI\\_00608\]](#page-120-4) [\[SWS\\_ADI\\_00609\]](#page-120-5) [\[SWS\\_ADI\\_00610\]](#page-120-6) [\[SWS\\_ADI\\_00611\]](#page-120-7) [\[SWS\\_ADI\\_00612\]](#page-121-3) [\[SWS\\_ADI\\_00613\]](#page-121-4) [\[SWS\\_ADI\\_00614\]](#page-121-5) [\[SWS\\_ADI\\_00615\]](#page-122-2) [\[SWS\\_ADI\\_00616\]](#page-122-3) [\[SWS\\_ADI\\_00617\]](#page-123-3) [\[SWS\\_ADI\\_00618\]](#page-123-4) [\[SWS\\_ADI\\_00619\]](#page-123-5) [\[SWS\\_ADI\\_00620\]](#page-124-3) [\[SWS\\_ADI\\_00621\]](#page-124-4) [\[SWS\\_ADI\\_00622\]](#page-124-5) [\[SWS\\_ADI\\_00623\]](#page-125-2) [\[SWS\\_ADI\\_00624\]](#page-125-3) [\[SWS\\_ADI\\_00625\]](#page-126-4) [\[SWS\\_ADI\\_00626\]](#page-126-5) [\[SWS\\_ADI\\_00627\]](#page-126-6) [\[SWS\\_ADI\\_00628\]](#page-126-7) [\[SWS\\_ADI\\_00629\]](#page-127-4) [\[SWS\\_ADI\\_00701\]](#page-127-3) [\[SWS\\_ADI\\_00702\]](#page-128-3) [\[SWS\\_ADI\\_00703\]](#page-128-4) [\[SWS\\_ADI\\_00704\]](#page-128-5) [\[SWS\\_ADI\\_00705\]](#page-129-3) [\[SWS\\_ADI\\_00706\]](#page-129-2) [\[SWS\\_ADI\\_00707\]](#page-130-3) [\[SWS\\_ADI\\_00708\]](#page-130-4) [\[SWS\\_ADI\\_00709\]](#page-130-5) [\[SWS\\_ADI\\_00710\]](#page-131-4) [\[SWS\\_ADI\\_00711\]](#page-131-5) [\[SWS\\_ADI\\_00712\]](#page-131-3) [\[SWS\\_ADI\\_00713\]](#page-59-4) [\[SWS\\_ADI\\_00714\]](#page-132-5) [\[SWS\\_ADI\\_00715\]](#page-132-3) [\[SWS\\_ADI\\_00716\]](#page-132-4) [\[SWS\\_ADI\\_00717\]](#page-133-3) [\[SWS\\_ADI\\_00718\]](#page-133-4) [\[SWS\\_ADI\\_00719\]](#page-133-5) [\[SWS\\_ADI\\_00720\]](#page-134-4) [\[SWS\\_ADI\\_00721\]](#page-134-5) [\[SWS\\_ADI\\_00722\]](#page-134-6) [\[SWS\\_ADI\\_00723\]](#page-134-7) [\[SWS\\_ADI\\_00724\]](#page-135-3) [\[SWS\\_ADI\\_00725\]](#page-135-4) [\[SWS\\_ADI\\_00726\]](#page-135-5) [\[SWS\\_ADI\\_00727\]](#page-136-2) [\[SWS\\_ADI\\_00728\]](#page-136-3) [\[SWS\\_ADI\\_00729\]](#page-137-3) [\[SWS\\_ADI\\_00730\]](#page-137-4) [\[SWS\\_ADI\\_00731\]](#page-137-5) [\[SWS\\_ADI\\_00732\]](#page-138-4) [\[SWS\\_ADI\\_00733\]](#page-138-5) [\[SWS\\_ADI\\_00734\]](#page-138-6) [\[SWS\\_ADI\\_00735\]](#page-138-7)

[\[SWS\\_ADI\\_00006\]](#page-38-8) [\[SWS\\_ADI\\_00007\]](#page-39-3) [\[SWS\\_ADI\\_00100\]](#page-42-5) [\[SWS\\_ADI\\_00101\]](#page-42-6) [\[SWS\\_ADI\\_00102\]](#page-43-3) [\[SWS\\_ADI\\_00103\]](#page-43-4) [\[SWS\\_ADI\\_00104\]](#page-43-5) [\[SWS\\_ADI\\_00105\]](#page-44-2) [\[SWS\\_ADI\\_00106\]](#page-44-3) [\[SWS\\_ADI\\_00107\]](#page-45-2) [\[SWS\\_ADI\\_00108\]](#page-45-3) [\[SWS\\_ADI\\_00109\]](#page-46-3) [\[SWS\\_ADI\\_00110\]](#page-46-4) [\[SWS\\_ADI\\_00111\]](#page-46-5) [\[SWS\\_ADI\\_00112\]](#page-47-3) [\[SWS\\_ADI\\_00113\]](#page-47-2) [\[SWS\\_ADI\\_00114\]](#page-48-3) [\[SWS\\_ADI\\_00115\]](#page-48-4) [\[SWS\\_ADI\\_00116\]](#page-48-5) [\[SWS\\_ADI\\_00117\]](#page-49-3) [\[SWS\\_ADI\\_00118\]](#page-49-4) [\[SWS\\_ADI\\_00119\]](#page-50-2) [\[SWS\\_ADI\\_00120\]](#page-51-2) [\[SWS\\_ADI\\_00121\]](#page-51-3)

**Requirement Description Satisfied by**

<span id="page-27-0"></span>**[RS\_ADI\_00013]** The ADI shall interpret the

AUTOSAR

ISO-23150 [\[1\]](#page-12-3) compliant to

28 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[\[SWS\\_ADI\\_00122\]](#page-52-3) [\[SWS\\_ADI\\_00123\]](#page-52-4) [\[SWS\\_ADI\\_00124\]](#page-52-5) [\[SWS\\_ADI\\_00125\]](#page-53-3) [\[SWS\\_ADI\\_00126\]](#page-53-4) [\[SWS\\_ADI\\_00127\]](#page-53-5) [\[SWS\\_ADI\\_00128\]](#page-54-2) [\[SWS\\_ADI\\_00129\]](#page-49-5) [\[SWS\\_ADI\\_00130\]](#page-50-3) [\[SWS\\_ADI\\_00200\]](#page-59-3) [\[SWS\\_ADI\\_00201\]](#page-60-1) [\[SWS\\_ADI\\_00202\]](#page-61-3) [\[SWS\\_ADI\\_00203\]](#page-61-4) [\[SWS\\_ADI\\_00204\]](#page-61-5) [\[SWS\\_ADI\\_00205\]](#page-62-2) [\[SWS\\_ADI\\_00206\]](#page-62-3) [\[SWS\\_ADI\\_00207\]](#page-63-2) [\[SWS\\_ADI\\_00208\]](#page-63-3) [\[SWS\\_ADI\\_00209\]](#page-64-2) [\[SWS\\_ADI\\_00210\]](#page-64-3) [\[SWS\\_ADI\\_00211\]](#page-65-2) [\[SWS\\_ADI\\_00212\]](#page-65-3) [\[SWS\\_ADI\\_00213\]](#page-66-3) [\[SWS\\_ADI\\_00214\]](#page-66-4) [\[SWS\\_ADI\\_00215\]](#page-66-5) [\[SWS\\_ADI\\_00216\]](#page-67-2) [\[SWS\\_ADI\\_00217\]](#page-67-3) [\[SWS\\_ADI\\_00218\]](#page-68-2) [\[SWS\\_ADI\\_00219\]](#page-68-3) [\[SWS\\_ADI\\_00220\]](#page-69-4) [\[SWS\\_ADI\\_00221\]](#page-69-5) [\[SWS\\_ADI\\_00222\]](#page-69-6) [\[SWS\\_ADI\\_00223\]](#page-69-7) [\[SWS\\_ADI\\_00224\]](#page-70-3) [\[SWS\\_ADI\\_00225\]](#page-70-4) [\[SWS\\_ADI\\_00226\]](#page-70-5) [\[SWS\\_ADI\\_00227\]](#page-71-2) [\[SWS\\_ADI\\_00228\]](#page-71-3) [\[SWS\\_ADI\\_00229\]](#page-72-3) [\[SWS\\_ADI\\_00230\]](#page-72-4) [\[SWS\\_ADI\\_00231\]](#page-72-5) [\[SWS\\_ADI\\_00232\]](#page-73-2) [\[SWS\\_ADI\\_00233\]](#page-73-3) [\[SWS\\_ADI\\_00234\]](#page-74-3) [\[SWS\\_ADI\\_00235\]](#page-74-4) [\[SWS\\_ADI\\_00236\]](#page-74-5) [\[SWS\\_ADI\\_00237\]](#page-75-5) [\[SWS\\_ADI\\_00238\]](#page-75-4) [\[SWS\\_ADI\\_00239\]](#page-75-3) [\[SWS\\_ADI\\_00300\]](#page-76-3) [\[SWS\\_ADI\\_00301\]](#page-76-4) [\[SWS\\_ADI\\_00302\]](#page-77-2) [\[SWS\\_ADI\\_00303\]](#page-77-3) [\[SWS\\_ADI\\_00304\]](#page-78-1) [\[SWS\\_ADI\\_00305\]](#page-79-2) [\[SWS\\_ADI\\_00306\]](#page-79-3) [\[SWS\\_ADI\\_00307\]](#page-80-3) [\[SWS\\_ADI\\_00308\]](#page-80-4) [\[SWS\\_ADI\\_00309\]](#page-80-5) [\[SWS\\_ADI\\_00310\]](#page-81-2) [\[SWS\\_ADI\\_00311\]](#page-81-3) [\[SWS\\_ADI\\_00312\]](#page-82-3) [\[SWS\\_ADI\\_00313\]](#page-82-4) [\[SWS\\_ADI\\_00314\]](#page-82-5) [\[SWS\\_ADI\\_00315\]](#page-83-2) [\[SWS\\_ADI\\_00316\]](#page-83-3) [\[SWS\\_ADI\\_00317\]](#page-84-2) [\[SWS\\_ADI\\_00318\]](#page-84-3) [\[SWS\\_ADI\\_00319\]](#page-85-3) [\[SWS\\_ADI\\_00320\]](#page-85-4) [\[SWS\\_ADI\\_00321\]](#page-85-5) [\[SWS\\_ADI\\_00322\]](#page-86-3) [\[SWS\\_ADI\\_00323\]](#page-86-4) [\[SWS\\_ADI\\_00324\]](#page-86-5) [\[SWS\\_ADI\\_00325\]](#page-87-2) [\[SWS\\_ADI\\_00326\]](#page-87-3) [\[SWS\\_ADI\\_00327\]](#page-88-3) [\[SWS\\_ADI\\_00328\]](#page-88-4) [\[SWS\\_ADI\\_00329\]](#page-88-5) [\[SWS\\_ADI\\_00330\]](#page-89-3) [\[SWS\\_ADI\\_00331\]](#page-89-4) [\[SWS\\_ADI\\_00332\]](#page-89-5) [\[SWS\\_ADI\\_00333\]](#page-90-2) [\[SWS\\_ADI\\_00334\]](#page-90-3) [\[SWS\\_ADI\\_00335\]](#page-91-3) [\[SWS\\_ADI\\_00336\]](#page-91-4) [\[SWS\\_ADI\\_00337\]](#page-91-5) [\[SWS\\_ADI\\_00338\]](#page-92-3) [\[SWS\\_ADI\\_00339\]](#page-92-4) [\[SWS\\_ADI\\_00340\]](#page-92-5) [\[SWS\\_ADI\\_00341\]](#page-93-3) [\[SWS\\_ADI\\_00342\]](#page-93-4) [\[SWS\\_ADI\\_00343\]](#page-93-5) [\[SWS\\_ADI\\_00344\]](#page-94-3) [\[SWS\\_ADI\\_00345\]](#page-94-4) [\[SWS\\_ADI\\_00346\]](#page-94-5)

**Requirement Description Satisfied by**

29 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[\[SWS\\_ADI\\_00347\]](#page-95-2) [\[SWS\\_ADI\\_00348\]](#page-95-3) [\[SWS\\_ADI\\_00349\]](#page-96-4) [\[SWS\\_ADI\\_00350\]](#page-96-5) [\[SWS\\_ADI\\_00401\]](#page-96-6) [\[SWS\\_ADI\\_00402\]](#page-97-1) [\[SWS\\_ADI\\_00403\]](#page-98-3) [\[SWS\\_ADI\\_00404\]](#page-98-4) [\[SWS\\_ADI\\_00405\]](#page-98-5) [\[SWS\\_ADI\\_00406\]](#page-99-2) [\[SWS\\_ADI\\_00407\]](#page-99-3) [\[SWS\\_ADI\\_00408\]](#page-100-2) [\[SWS\\_ADI\\_00409\]](#page-100-3) [\[SWS\\_ADI\\_00410\]](#page-102-2) [\[SWS\\_ADI\\_00411\]](#page-101-2) [\[SWS\\_ADI\\_00412\]](#page-103-3) [\[SWS\\_ADI\\_00413\]](#page-102-3) [\[SWS\\_ADI\\_00414\]](#page-101-3) [\[SWS\\_ADI\\_00415\]](#page-103-4) [\[SWS\\_ADI\\_00416\]](#page-103-5) [\[SWS\\_ADI\\_00417\]](#page-104-3) [\[SWS\\_ADI\\_00418\]](#page-104-4) [\[SWS\\_ADI\\_00419\]](#page-104-5) [\[SWS\\_ADI\\_00420\]](#page-105-2) [\[SWS\\_ADI\\_00421\]](#page-105-3) [\[SWS\\_ADI\\_00422\]](#page-106-3) [\[SWS\\_ADI\\_00423\]](#page-106-4) [\[SWS\\_ADI\\_00424\]](#page-106-5) [\[SWS\\_ADI\\_00425\]](#page-107-3) [\[SWS\\_ADI\\_00426\]](#page-107-4) [\[SWS\\_ADI\\_00427\]](#page-107-5) [\[SWS\\_ADI\\_00428\]](#page-108-3) [\[SWS\\_ADI\\_00429\]](#page-108-4) [\[SWS\\_ADI\\_00430\]](#page-108-5) [\[SWS\\_ADI\\_00431\]](#page-109-2) [\[SWS\\_ADI\\_00432\]](#page-109-3) [\[SWS\\_ADI\\_00433\]](#page-110-3) [\[SWS\\_ADI\\_00434\]](#page-110-4) [\[SWS\\_ADI\\_00435\]](#page-110-5) [\[SWS\\_ADI\\_00436\]](#page-111-3) [\[SWS\\_ADI\\_00437\]](#page-111-4) [\[SWS\\_ADI\\_00438\]](#page-111-5) [\[SWS\\_ADI\\_00439\]](#page-112-3) [\[SWS\\_ADI\\_00440\]](#page-112-4) [\[SWS\\_ADI\\_00441\]](#page-112-5) [\[SWS\\_ADI\\_00442\]](#page-113-3) [\[SWS\\_ADI\\_00443\]](#page-113-4) [\[SWS\\_ADI\\_00444\]](#page-113-5) [\[SWS\\_ADI\\_00445\]](#page-114-3) [\[SWS\\_ADI\\_00446\]](#page-114-4) [\[SWS\\_ADI\\_00447\]](#page-114-5) [\[SWS\\_ADI\\_00448\]](#page-115-3) [\[SWS\\_ADI\\_00449\]](#page-115-4) [\[SWS\\_ADI\\_00450\]](#page-115-5) [\[SWS\\_ADI\\_00451\]](#page-116-3) [\[SWS\\_ADI\\_00452\]](#page-116-4) [\[SWS\\_ADI\\_00453\]](#page-116-5) [\[SWS\\_ADI\\_00454\]](#page-117-3) [\[SWS\\_ADI\\_00501\]](#page-139-3) [\[SWS\\_ADI\\_00502\]](#page-139-4) [\[SWS\\_ADI\\_00503\]](#page-140-3) [\[SWS\\_ADI\\_00504\]](#page-140-4) [\[SWS\\_ADI\\_00505\]](#page-140-5) [\[SWS\\_ADI\\_00506\]](#page-141-2) [\[SWS\\_ADI\\_00507\]](#page-141-3) [\[SWS\\_ADI\\_00508\]](#page-142-2) [\[SWS\\_ADI\\_00509\]](#page-142-3) [\[SWS\\_ADI\\_00510\]](#page-143-2) [\[SWS\\_ADI\\_00511\]](#page-143-3) [\[SWS\\_ADI\\_00512\]](#page-144-3) [\[SWS\\_ADI\\_00513\]](#page-144-4) [\[SWS\\_ADI\\_00514\]](#page-144-5) [\[SWS\\_ADI\\_00515\]](#page-145-2) [\[SWS\\_ADI\\_00516\]](#page-145-3) [\[SWS\\_ADI\\_00517\]](#page-146-3) [\[SWS\\_ADI\\_00518\]](#page-146-4) [\[SWS\\_ADI\\_00519\]](#page-146-5) [\[SWS\\_ADI\\_00520\]](#page-147-3) [\[SWS\\_ADI\\_00521\]](#page-147-4) [\[SWS\\_ADI\\_00523\]](#page-147-5) [\[SWS\\_ADI\\_00524\]](#page-148-2) [\[SWS\\_ADI\\_00525\]](#page-148-3) [\[SWS\\_ADI\\_00526\]](#page-149-2) [\[SWS\\_ADI\\_00527\]](#page-149-3) [\[SWS\\_ADI\\_00528\]](#page-150-2) [\[SWS\\_ADI\\_00529\]](#page-150-3) [\[SWS\\_ADI\\_00530\]](#page-151-3) [\[SWS\\_ADI\\_00531\]](#page-151-4) [\[SWS\\_ADI\\_00532\]](#page-151-5) [\[SWS\\_ADI\\_00533\]](#page-152-2) [\[SWS\\_ADI\\_00534\]](#page-152-3) [\[SWS\\_ADI\\_00535\]](#page-153-2) [\[SWS\\_ADI\\_00536\]](#page-153-3) [\[SWS\\_ADI\\_00537\]](#page-154-3) [\[SWS\\_ADI\\_00538\]](#page-154-4) [\[SWS\\_ADI\\_00539\]](#page-54-3)

**Requirement Description Satisfied by**

30 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[\[SWS\\_ADI\\_00540\]](#page-55-3) [\[SWS\\_ADI\\_00541\]](#page-154-5) [\[SWS\\_ADI\\_00542\]](#page-155-3) [\[SWS\\_ADI\\_00543\]](#page-155-4) [\[SWS\\_ADI\\_00544\]](#page-55-4) [\[SWS\\_ADI\\_00545\]](#page-55-5) [\[SWS\\_ADI\\_00546\]](#page-56-2) [\[SWS\\_ADI\\_00547\]](#page-155-5) [\[SWS\\_ADI\\_00548\]](#page-56-3) [\[SWS\\_ADI\\_00549\]](#page-57-2) [\[SWS\\_ADI\\_00550\]](#page-57-3) [\[SWS\\_ADI\\_00551\]](#page-58-3) [\[SWS\\_ADI\\_00601\]](#page-117-4) [\[SWS\\_ADI\\_00602\]](#page-118-2) [\[SWS\\_ADI\\_00603\]](#page-118-3) [\[SWS\\_ADI\\_00604\]](#page-58-4) [\[SWS\\_ADI\\_00605\]](#page-58-5) [\[SWS\\_ADI\\_00606\]](#page-119-2) [\[SWS\\_ADI\\_00607\]](#page-119-3) [\[SWS\\_ADI\\_00608\]](#page-120-4) [\[SWS\\_ADI\\_00609\]](#page-120-5) [\[SWS\\_ADI\\_00610\]](#page-120-6) [\[SWS\\_ADI\\_00611\]](#page-120-7) [\[SWS\\_ADI\\_00612\]](#page-121-3) [\[SWS\\_ADI\\_00613\]](#page-121-4) [\[SWS\\_ADI\\_00614\]](#page-121-5) [\[SWS\\_ADI\\_00615\]](#page-122-2) [\[SWS\\_ADI\\_00616\]](#page-122-3) [\[SWS\\_ADI\\_00617\]](#page-123-3) [\[SWS\\_ADI\\_00618\]](#page-123-4) [\[SWS\\_ADI\\_00619\]](#page-123-5) [\[SWS\\_ADI\\_00620\]](#page-124-3) [\[SWS\\_ADI\\_00621\]](#page-124-4) [\[SWS\\_ADI\\_00622\]](#page-124-5) [\[SWS\\_ADI\\_00623\]](#page-125-2) [\[SWS\\_ADI\\_00624\]](#page-125-3) [\[SWS\\_ADI\\_00625\]](#page-126-4) [\[SWS\\_ADI\\_00626\]](#page-126-5) [\[SWS\\_ADI\\_00627\]](#page-126-6) [\[SWS\\_ADI\\_00628\]](#page-126-7) [\[SWS\\_ADI\\_00629\]](#page-127-4) [\[SWS\\_ADI\\_00701\]](#page-127-3) [\[SWS\\_ADI\\_00702\]](#page-128-3) [\[SWS\\_ADI\\_00703\]](#page-128-4) [\[SWS\\_ADI\\_00704\]](#page-128-5) [\[SWS\\_ADI\\_00705\]](#page-129-3) [\[SWS\\_ADI\\_00706\]](#page-129-2) [\[SWS\\_ADI\\_00707\]](#page-130-3) [\[SWS\\_ADI\\_00708\]](#page-130-4) [\[SWS\\_ADI\\_00709\]](#page-130-5) [\[SWS\\_ADI\\_00710\]](#page-131-4) [\[SWS\\_ADI\\_00711\]](#page-131-5) [\[SWS\\_ADI\\_00712\]](#page-131-3) [\[SWS\\_ADI\\_00713\]](#page-59-4) [\[SWS\\_ADI\\_00714\]](#page-132-5) [\[SWS\\_ADI\\_00715\]](#page-132-3) [\[SWS\\_ADI\\_00716\]](#page-132-4) [\[SWS\\_ADI\\_00717\]](#page-133-3) [\[SWS\\_ADI\\_00718\]](#page-133-4) [\[SWS\\_ADI\\_00719\]](#page-133-5) [\[SWS\\_ADI\\_00720\]](#page-134-4) [\[SWS\\_ADI\\_00721\]](#page-134-5) [\[SWS\\_ADI\\_00722\]](#page-134-6) [\[SWS\\_ADI\\_00723\]](#page-134-7) [\[SWS\\_ADI\\_00724\]](#page-135-3) [\[SWS\\_ADI\\_00725\]](#page-135-4) [\[SWS\\_ADI\\_00726\]](#page-135-5) [\[SWS\\_ADI\\_00727\]](#page-136-2) [\[SWS\\_ADI\\_00728\]](#page-136-3) [\[SWS\\_ADI\\_00729\]](#page-137-3) [\[SWS\\_ADI\\_00730\]](#page-137-4) [\[SWS\\_ADI\\_00731\]](#page-137-5) [\[SWS\\_ADI\\_00732\]](#page-138-4) [\[SWS\\_ADI\\_00733\]](#page-138-5) [\[SWS\\_ADI\\_00734\]](#page-138-6) [\[SWS\\_ADI\\_00735\]](#page-138-7)

[\[SWS\\_ADI\\_00006\]](#page-38-8) [\[SWS\\_ADI\\_00007\]](#page-39-3) [\[SWS\\_ADI\\_00100\]](#page-42-5) [\[SWS\\_ADI\\_00101\]](#page-42-6) [\[SWS\\_ADI\\_00102\]](#page-43-3) [\[SWS\\_ADI\\_00103\]](#page-43-4) [\[SWS\\_ADI\\_00104\]](#page-43-5) [\[SWS\\_ADI\\_00105\]](#page-44-2) [\[SWS\\_ADI\\_00106\]](#page-44-3) [\[SWS\\_ADI\\_00107\]](#page-45-2) [\[SWS\\_ADI\\_00108\]](#page-45-3) [\[SWS\\_ADI\\_00109\]](#page-46-3) [\[SWS\\_ADI\\_00110\]](#page-46-4) [\[SWS\\_ADI\\_00111\]](#page-46-5) [\[SWS\\_ADI\\_00112\]](#page-47-3) [\[SWS\\_ADI\\_00113\]](#page-47-2) [\[SWS\\_ADI\\_00114\]](#page-48-3) [\[SWS\\_ADI\\_00115\]](#page-48-4) [\[SWS\\_ADI\\_00116\]](#page-48-5) [\[SWS\\_ADI\\_00117\]](#page-49-3) [\[SWS\\_ADI\\_00118\]](#page-49-4) [\[SWS\\_ADI\\_00119\]](#page-50-2) [\[SWS\\_ADI\\_00120\]](#page-51-2) [\[SWS\\_ADI\\_00121\]](#page-51-3)

**Requirement Description Satisfied by**

<span id="page-30-0"></span>**[RS\_ADI\_00014]** The ADI shall be aligned with the

semantics of the corresponding elements in the ISO-23150 [\[1\]](#page-12-3).

31 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[\[SWS\\_ADI\\_00122\]](#page-52-3) [\[SWS\\_ADI\\_00123\]](#page-52-4) [\[SWS\\_ADI\\_00124\]](#page-52-5) [\[SWS\\_ADI\\_00125\]](#page-53-3) [\[SWS\\_ADI\\_00126\]](#page-53-4) [\[SWS\\_ADI\\_00127\]](#page-53-5) [\[SWS\\_ADI\\_00128\]](#page-54-2) [\[SWS\\_ADI\\_00129\]](#page-49-5) [\[SWS\\_ADI\\_00130\]](#page-50-3) [\[SWS\\_ADI\\_00200\]](#page-59-3) [\[SWS\\_ADI\\_00201\]](#page-60-1) [\[SWS\\_ADI\\_00202\]](#page-61-3) [\[SWS\\_ADI\\_00203\]](#page-61-4) [\[SWS\\_ADI\\_00204\]](#page-61-5) [\[SWS\\_ADI\\_00205\]](#page-62-2) [\[SWS\\_ADI\\_00206\]](#page-62-3) [\[SWS\\_ADI\\_00207\]](#page-63-2) [\[SWS\\_ADI\\_00208\]](#page-63-3) [\[SWS\\_ADI\\_00209\]](#page-64-2) [\[SWS\\_ADI\\_00210\]](#page-64-3) [\[SWS\\_ADI\\_00211\]](#page-65-2) [\[SWS\\_ADI\\_00212\]](#page-65-3) [\[SWS\\_ADI\\_00213\]](#page-66-3) [\[SWS\\_ADI\\_00214\]](#page-66-4) [\[SWS\\_ADI\\_00215\]](#page-66-5) [\[SWS\\_ADI\\_00216\]](#page-67-2) [\[SWS\\_ADI\\_00217\]](#page-67-3) [\[SWS\\_ADI\\_00218\]](#page-68-2) [\[SWS\\_ADI\\_00219\]](#page-68-3) [\[SWS\\_ADI\\_00220\]](#page-69-4) [\[SWS\\_ADI\\_00221\]](#page-69-5) [\[SWS\\_ADI\\_00222\]](#page-69-6) [\[SWS\\_ADI\\_00223\]](#page-69-7) [\[SWS\\_ADI\\_00224\]](#page-70-3) [\[SWS\\_ADI\\_00225\]](#page-70-4) [\[SWS\\_ADI\\_00226\]](#page-70-5) [\[SWS\\_ADI\\_00227\]](#page-71-2) [\[SWS\\_ADI\\_00228\]](#page-71-3) [\[SWS\\_ADI\\_00229\]](#page-72-3) [\[SWS\\_ADI\\_00230\]](#page-72-4) [\[SWS\\_ADI\\_00231\]](#page-72-5) [\[SWS\\_ADI\\_00232\]](#page-73-2) [\[SWS\\_ADI\\_00233\]](#page-73-3) [\[SWS\\_ADI\\_00234\]](#page-74-3) [\[SWS\\_ADI\\_00235\]](#page-74-4) [\[SWS\\_ADI\\_00236\]](#page-74-5) [\[SWS\\_ADI\\_00237\]](#page-75-5) [\[SWS\\_ADI\\_00238\]](#page-75-4) [\[SWS\\_ADI\\_00239\]](#page-75-3) [\[SWS\\_ADI\\_00300\]](#page-76-3) [\[SWS\\_ADI\\_00301\]](#page-76-4) [\[SWS\\_ADI\\_00302\]](#page-77-2) [\[SWS\\_ADI\\_00303\]](#page-77-3) [\[SWS\\_ADI\\_00304\]](#page-78-1) [\[SWS\\_ADI\\_00305\]](#page-79-2) [\[SWS\\_ADI\\_00306\]](#page-79-3) [\[SWS\\_ADI\\_00307\]](#page-80-3) [\[SWS\\_ADI\\_00308\]](#page-80-4) [\[SWS\\_ADI\\_00309\]](#page-80-5) [\[SWS\\_ADI\\_00310\]](#page-81-2) [\[SWS\\_ADI\\_00311\]](#page-81-3) [\[SWS\\_ADI\\_00312\]](#page-82-3) [\[SWS\\_ADI\\_00313\]](#page-82-4) [\[SWS\\_ADI\\_00314\]](#page-82-5) [\[SWS\\_ADI\\_00315\]](#page-83-2) [\[SWS\\_ADI\\_00316\]](#page-83-3) [\[SWS\\_ADI\\_00317\]](#page-84-2) [\[SWS\\_ADI\\_00318\]](#page-84-3) [\[SWS\\_ADI\\_00319\]](#page-85-3) [\[SWS\\_ADI\\_00320\]](#page-85-4) [\[SWS\\_ADI\\_00321\]](#page-85-5) [\[SWS\\_ADI\\_00322\]](#page-86-3) [\[SWS\\_ADI\\_00323\]](#page-86-4) [\[SWS\\_ADI\\_00324\]](#page-86-5) [\[SWS\\_ADI\\_00325\]](#page-87-2) [\[SWS\\_ADI\\_00326\]](#page-87-3) [\[SWS\\_ADI\\_00327\]](#page-88-3) [\[SWS\\_ADI\\_00328\]](#page-88-4) [\[SWS\\_ADI\\_00329\]](#page-88-5) [\[SWS\\_ADI\\_00330\]](#page-89-3) [\[SWS\\_ADI\\_00331\]](#page-89-4) [\[SWS\\_ADI\\_00332\]](#page-89-5) [\[SWS\\_ADI\\_00333\]](#page-90-2) [\[SWS\\_ADI\\_00334\]](#page-90-3) [\[SWS\\_ADI\\_00335\]](#page-91-3) [\[SWS\\_ADI\\_00336\]](#page-91-4) [\[SWS\\_ADI\\_00337\]](#page-91-5) [\[SWS\\_ADI\\_00338\]](#page-92-3) [\[SWS\\_ADI\\_00339\]](#page-92-4) [\[SWS\\_ADI\\_00340\]](#page-92-5) [\[SWS\\_ADI\\_00341\]](#page-93-3) [\[SWS\\_ADI\\_00342\]](#page-93-4) [\[SWS\\_ADI\\_00343\]](#page-93-5) [\[SWS\\_ADI\\_00344\]](#page-94-3) [\[SWS\\_ADI\\_00345\]](#page-94-4) [\[SWS\\_ADI\\_00346\]](#page-94-5)

**Requirement Description Satisfied by**

32 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[\[SWS\\_ADI\\_00347\]](#page-95-2) [\[SWS\\_ADI\\_00348\]](#page-95-3) [\[SWS\\_ADI\\_00349\]](#page-96-4) [\[SWS\\_ADI\\_00350\]](#page-96-5) [\[SWS\\_ADI\\_00401\]](#page-96-6) [\[SWS\\_ADI\\_00402\]](#page-97-1) [\[SWS\\_ADI\\_00403\]](#page-98-3) [\[SWS\\_ADI\\_00404\]](#page-98-4) [\[SWS\\_ADI\\_00405\]](#page-98-5) [\[SWS\\_ADI\\_00406\]](#page-99-2) [\[SWS\\_ADI\\_00407\]](#page-99-3) [\[SWS\\_ADI\\_00408\]](#page-100-2) [\[SWS\\_ADI\\_00409\]](#page-100-3) [\[SWS\\_ADI\\_00410\]](#page-102-2) [\[SWS\\_ADI\\_00411\]](#page-101-2) [\[SWS\\_ADI\\_00412\]](#page-103-3) [\[SWS\\_ADI\\_00413\]](#page-102-3) [\[SWS\\_ADI\\_00414\]](#page-101-3) [\[SWS\\_ADI\\_00415\]](#page-103-4) [\[SWS\\_ADI\\_00416\]](#page-103-5) [\[SWS\\_ADI\\_00417\]](#page-104-3) [\[SWS\\_ADI\\_00418\]](#page-104-4) [\[SWS\\_ADI\\_00419\]](#page-104-5) [\[SWS\\_ADI\\_00420\]](#page-105-2) [\[SWS\\_ADI\\_00421\]](#page-105-3) [\[SWS\\_ADI\\_00422\]](#page-106-3) [\[SWS\\_ADI\\_00423\]](#page-106-4) [\[SWS\\_ADI\\_00424\]](#page-106-5) [\[SWS\\_ADI\\_00425\]](#page-107-3) [\[SWS\\_ADI\\_00426\]](#page-107-4) [\[SWS\\_ADI\\_00427\]](#page-107-5) [\[SWS\\_ADI\\_00428\]](#page-108-3) [\[SWS\\_ADI\\_00429\]](#page-108-4) [\[SWS\\_ADI\\_00430\]](#page-108-5) [\[SWS\\_ADI\\_00431\]](#page-109-2) [\[SWS\\_ADI\\_00432\]](#page-109-3) [\[SWS\\_ADI\\_00433\]](#page-110-3) [\[SWS\\_ADI\\_00434\]](#page-110-4) [\[SWS\\_ADI\\_00435\]](#page-110-5) [\[SWS\\_ADI\\_00436\]](#page-111-3) [\[SWS\\_ADI\\_00437\]](#page-111-4) [\[SWS\\_ADI\\_00438\]](#page-111-5) [\[SWS\\_ADI\\_00439\]](#page-112-3) [\[SWS\\_ADI\\_00440\]](#page-112-4) [\[SWS\\_ADI\\_00441\]](#page-112-5) [\[SWS\\_ADI\\_00442\]](#page-113-3) [\[SWS\\_ADI\\_00443\]](#page-113-4) [\[SWS\\_ADI\\_00444\]](#page-113-5) [\[SWS\\_ADI\\_00445\]](#page-114-3) [\[SWS\\_ADI\\_00446\]](#page-114-4) [\[SWS\\_ADI\\_00447\]](#page-114-5) [\[SWS\\_ADI\\_00448\]](#page-115-3) [\[SWS\\_ADI\\_00449\]](#page-115-4) [\[SWS\\_ADI\\_00450\]](#page-115-5) [\[SWS\\_ADI\\_00451\]](#page-116-3) [\[SWS\\_ADI\\_00452\]](#page-116-4) [\[SWS\\_ADI\\_00453\]](#page-116-5) [\[SWS\\_ADI\\_00454\]](#page-117-3) [\[SWS\\_ADI\\_00501\]](#page-139-3) [\[SWS\\_ADI\\_00502\]](#page-139-4) [\[SWS\\_ADI\\_00503\]](#page-140-3) [\[SWS\\_ADI\\_00504\]](#page-140-4) [\[SWS\\_ADI\\_00505\]](#page-140-5) [\[SWS\\_ADI\\_00506\]](#page-141-2) [\[SWS\\_ADI\\_00507\]](#page-141-3) [\[SWS\\_ADI\\_00508\]](#page-142-2) [\[SWS\\_ADI\\_00509\]](#page-142-3) [\[SWS\\_ADI\\_00510\]](#page-143-2) [\[SWS\\_ADI\\_00511\]](#page-143-3) [\[SWS\\_ADI\\_00512\]](#page-144-3) [\[SWS\\_ADI\\_00513\]](#page-144-4) [\[SWS\\_ADI\\_00514\]](#page-144-5) [\[SWS\\_ADI\\_00515\]](#page-145-2) [\[SWS\\_ADI\\_00516\]](#page-145-3) [\[SWS\\_ADI\\_00517\]](#page-146-3) [\[SWS\\_ADI\\_00518\]](#page-146-4) [\[SWS\\_ADI\\_00519\]](#page-146-5) [\[SWS\\_ADI\\_00520\]](#page-147-3) [\[SWS\\_ADI\\_00521\]](#page-147-4) [\[SWS\\_ADI\\_00523\]](#page-147-5) [\[SWS\\_ADI\\_00524\]](#page-148-2) [\[SWS\\_ADI\\_00525\]](#page-148-3) [\[SWS\\_ADI\\_00526\]](#page-149-2) [\[SWS\\_ADI\\_00527\]](#page-149-3) [\[SWS\\_ADI\\_00528\]](#page-150-2) [\[SWS\\_ADI\\_00529\]](#page-150-3) [\[SWS\\_ADI\\_00530\]](#page-151-3) [\[SWS\\_ADI\\_00531\]](#page-151-4) [\[SWS\\_ADI\\_00532\]](#page-151-5) [\[SWS\\_ADI\\_00533\]](#page-152-2) [\[SWS\\_ADI\\_00534\]](#page-152-3) [\[SWS\\_ADI\\_00535\]](#page-153-2) [\[SWS\\_ADI\\_00536\]](#page-153-3) [\[SWS\\_ADI\\_00537\]](#page-154-3) [\[SWS\\_ADI\\_00538\]](#page-154-4) [\[SWS\\_ADI\\_00539\]](#page-54-3)

**Requirement Description Satisfied by**

33 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[\[SWS\\_ADI\\_00540\]](#page-55-3) [\[SWS\\_ADI\\_00541\]](#page-154-5) [\[SWS\\_ADI\\_00542\]](#page-155-3) [\[SWS\\_ADI\\_00543\]](#page-155-4) [\[SWS\\_ADI\\_00544\]](#page-55-4) [\[SWS\\_ADI\\_00545\]](#page-55-5) [\[SWS\\_ADI\\_00546\]](#page-56-2) [\[SWS\\_ADI\\_00547\]](#page-155-5) [\[SWS\\_ADI\\_00548\]](#page-56-3) [\[SWS\\_ADI\\_00549\]](#page-57-2) [\[SWS\\_ADI\\_00550\]](#page-57-3) [\[SWS\\_ADI\\_00551\]](#page-58-3) [\[SWS\\_ADI\\_00601\]](#page-117-4) [\[SWS\\_ADI\\_00602\]](#page-118-2) [\[SWS\\_ADI\\_00603\]](#page-118-3) [\[SWS\\_ADI\\_00604\]](#page-58-4) [\[SWS\\_ADI\\_00605\]](#page-58-5) [\[SWS\\_ADI\\_00606\]](#page-119-2) [\[SWS\\_ADI\\_00607\]](#page-119-3) [\[SWS\\_ADI\\_00608\]](#page-120-4) [\[SWS\\_ADI\\_00609\]](#page-120-5) [\[SWS\\_ADI\\_00610\]](#page-120-6) [\[SWS\\_ADI\\_00611\]](#page-120-7) [\[SWS\\_ADI\\_00612\]](#page-121-3) [\[SWS\\_ADI\\_00613\]](#page-121-4) [\[SWS\\_ADI\\_00614\]](#page-121-5) [\[SWS\\_ADI\\_00615\]](#page-122-2) [\[SWS\\_ADI\\_00616\]](#page-122-3) [\[SWS\\_ADI\\_00617\]](#page-123-3) [\[SWS\\_ADI\\_00618\]](#page-123-4) [\[SWS\\_ADI\\_00619\]](#page-123-5) [\[SWS\\_ADI\\_00620\]](#page-124-3) [\[SWS\\_ADI\\_00621\]](#page-124-4) [\[SWS\\_ADI\\_00622\]](#page-124-5) [\[SWS\\_ADI\\_00623\]](#page-125-2) [\[SWS\\_ADI\\_00624\]](#page-125-3) [\[SWS\\_ADI\\_00625\]](#page-126-4) [\[SWS\\_ADI\\_00626\]](#page-126-5) [\[SWS\\_ADI\\_00627\]](#page-126-6) [\[SWS\\_ADI\\_00628\]](#page-126-7) [\[SWS\\_ADI\\_00629\]](#page-127-4) [\[SWS\\_ADI\\_00701\]](#page-127-3) [\[SWS\\_ADI\\_00702\]](#page-128-3) [\[SWS\\_ADI\\_00703\]](#page-128-4) [\[SWS\\_ADI\\_00704\]](#page-128-5) [\[SWS\\_ADI\\_00705\]](#page-129-3) [\[SWS\\_ADI\\_00706\]](#page-129-2) [\[SWS\\_ADI\\_00707\]](#page-130-3) [\[SWS\\_ADI\\_00708\]](#page-130-4) [\[SWS\\_ADI\\_00709\]](#page-130-5) [\[SWS\\_ADI\\_00710\]](#page-131-4) [\[SWS\\_ADI\\_00711\]](#page-131-5) [\[SWS\\_ADI\\_00712\]](#page-131-3) [\[SWS\\_ADI\\_00713\]](#page-59-4) [\[SWS\\_ADI\\_00714\]](#page-132-5) [\[SWS\\_ADI\\_00715\]](#page-132-3) [\[SWS\\_ADI\\_00716\]](#page-132-4) [\[SWS\\_ADI\\_00717\]](#page-133-3) [\[SWS\\_ADI\\_00718\]](#page-133-4) [\[SWS\\_ADI\\_00719\]](#page-133-5) [\[SWS\\_ADI\\_00720\]](#page-134-4) [\[SWS\\_ADI\\_00721\]](#page-134-5) [\[SWS\\_ADI\\_00722\]](#page-134-6) [\[SWS\\_ADI\\_00723\]](#page-134-7) [\[SWS\\_ADI\\_00724\]](#page-135-3) [\[SWS\\_ADI\\_00725\]](#page-135-4) [\[SWS\\_ADI\\_00726\]](#page-135-5) [\[SWS\\_ADI\\_00727\]](#page-136-2) [\[SWS\\_ADI\\_00728\]](#page-136-3) [\[SWS\\_ADI\\_00729\]](#page-137-3) [\[SWS\\_ADI\\_00730\]](#page-137-4) [\[SWS\\_ADI\\_00731\]](#page-137-5) [\[SWS\\_ADI\\_00732\]](#page-138-4) [\[SWS\\_ADI\\_00733\]](#page-138-5) [\[SWS\\_ADI\\_00734\]](#page-138-6) [\[SWS\\_ADI\\_00735\]](#page-138-7)

[\[SWS\\_ADI\\_00010\]](#page-39-2) [\[SWS\\_ADI\\_00012\]](#page-40-0)

[\[SWS\\_ADI\\_00010\]](#page-39-2) [\[SWS\\_ADI\\_00012\]](#page-40-0)

[\[SWS\\_ADI\\_00010\]](#page-39-2) [\[SWS\\_ADI\\_00012\]](#page-40-0)

**Requirement Description Satisfied by**

<span id="page-33-0"></span>**[RS\_ADI\_00015]** The ADI shall limit the

<span id="page-33-1"></span>**[RS\_ADI\_00016]** The ADI specification shall

<span id="page-33-2"></span>**[RS\_ADI\_00017]** The ADI specification shall

software.

transmission of unused data.

support the replacement of a sensor by another one providing

support the replacement of a sensor by another one providing

34 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

more profiles without recompilation of the client

less profiles without recompilation of the client software if the removed profiles

are not used.

[\[SWS\\_ADI\\_00006\]](#page-38-8) [\[SWS\\_ADI\\_00007\]](#page-39-3)

[\[SWS\\_ADI\\_00005\]](#page-38-9)

**Requirement Description Satisfied by**

enable AUTOSAR Adaptive applications to discard sensor data when newer sensor data is

specifications that support an automatic translation of an interface specification to an implementable service interface.

35 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-34-0"></span>**[RS\_ADI\_00018]** The ADI specification shall

available.

<span id="page-34-1"></span>**[RS\_ADI\_00019]** The ADI shall provide interface

<span id="page-35-0"></span>**7 Functional Specification**

The specification is to provide well-defined sensor interfaces which is compliant to the sensor interface specification [\[1\]](#page-12-3). The ISO document covers just semantic definitions of interfaces whereas this specification aims to cover all aspects of the interfaces to

The specification shall enable the compatibility of sensors and data fusion algorithms independently of the supplier. To ensure the compatibility between sensors the inter-

The Automated Driving Interfaces serve as common interfaces for the AUTOSAR Adaptive applications. Consumers of the interfaces are AUTOSAR Adaptive applications containing functional elements as sensor data receivers, sensor data processors, data fusion applications, and automated driving functions. The sensor information is provided by a non-platform service.The non-platform service consumer is running in the apdative platfom as an AUTOSAR adaptive application, where the sensor could be deployed on different AUTOSAR platforms (Classic and Adaptive)

**Figure 7.1: Functional elements communicating via ADI**

Apart from the Automated Driving Interfaces (ADI), the other relevent elements are

36 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

make them fully compliant to the AUTOSAR Adaptive platform.

faces are provided on implementation data type level.

<span id="page-35-1"></span>**7.1 Outline**

<span id="page-35-2"></span>**7.1.1 Goals and scope**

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

37 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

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

38 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

The Open Simulation Interface and the Autosar ADI will support the ISO 23150.

faults.

**Standardization** 

**Level of detail**

**OSI (Open Simulation Interface)**  Simulation specific implementation of the standardized interface in github

<span id="page-37-0"></span>**7.1.2 Relation to other standards**

<span id="page-38-0"></span>**7.2 AD Sensor Service Design**

<span id="page-38-1"></span>**7.2.1 ISO mapping to Sensor Services**

To comply with the ISO 23150, the specific service is defined with different sensor types. Currently, Camera, Lidar, Radar, and Ultrasonic sercives are supported in the specification. The new service will be introduced along with the evolution of [\[1\]](#page-12-3). **[SWS\_ADI\_00001]**{DRAFT} **The Camera Sensor Data periodical Transmission** dA Camera senor with Automated Driving interfaces shall provide the camera sensor data

<span id="page-38-5"></span>**[SWS\_ADI\_00002]**{DRAFT} **The Lidar Sensor Data periodical Transmission** dA Lidar sensor with Automated Driving interfaces shall provide the lidar sensor data pe-

<span id="page-38-6"></span>**[SWS\_ADI\_00003]**{DRAFT} **The Radar Sensor Data periodical Transmission** dA radar sensor with Automated Driving interfaces shall be able to provide the radar sen-

<span id="page-38-7"></span>**[SWS\_ADI\_00004]**{DRAFT} **The Ultrasonic Sensor Data periodical Transmission** dA ultrasonic sensor with Automated Driving interfaces shall be able to provide the ultrasonic sensor data periodically to the Adaptive Applicationsc*[\(RS\\_ADI\\_00004\)](#page-22-0)*

<span id="page-38-9"></span>**[SWS\_ADI\_00005]**{DRAFT} **Receving periodical sensor data** dThe Adaptive Applications as the sevice consumer shall process the sensor data according to the timestamp in the package, not the package arrival time. The most recent data is

In ISO 23150, there are three ISO logic interface levels to support different levels of

• Feature level interface: Camera feature interface and USS feature interface;

A sensor could provide several ISO logical interfaces, and shall provide at least one

<span id="page-38-8"></span>**[SWS\_ADI\_00006]**{DRAFT} **Sensor specific services for different level ISO interfaces** dTo allow the flexibility of service providing by a sensor, each ISO interface shall be mapped to a propriate ara::com means like events. The service interface shall

39 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

Camera detection interface and USS detection interface.

ISO interface either on object, feature, or detection level.

• Object level interface: Potentially moving object interface, Road object interface

• Detection level interface: Radar detection interface,Lidar detection interface,

sor data periodically to the Adaptive Applicationsc*[\(RS\\_ADI\\_00003\)](#page-20-0)*

<span id="page-38-4"></span>periodically to the Adaptive Applicationsc*[\(RS\\_ADI\\_00001\)](#page-15-1)*

riodically to the Adaptive Applicationsc*[\(RS\\_ADI\\_00002\)](#page-17-0)*

always the highest priority for processing.c*[\(RS\\_ADI\\_00018\)](#page-34-0)*

fusion: object level, feature level and detection level:

<span id="page-38-2"></span>**7.2.1.1 Sensor Types**

<span id="page-38-3"></span>**7.2.1.2 Sensor Data level**

and Static object interface;

support the defintions of ISO signals.The services for new types of sensors shall be added along with the evolution of [\[1\]](#page-12-3). The follwing AP services are defined in this

• Camera,Lidar,Radar,Ultrasonic: Potentially moving object service, road object

• Camera: Camera features service, camera detections service;

• Ultrasonic: Ultrasonic features service, Ultrasonic detection service.

c*[\(RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014,](#page-30-0) [RS\\_ADI\\_00019,](#page-34-1) [RS\\_ADI\\_00005\)](#page-24-1)*

In ISO, there are two supportive senor interfaces for the Adaptive Applications process the reliability of the used measurement method or data, which are also used to the implementation of safety concept. The two supportive sensor interfaces are sensor technology indepedent, i.e. common to camera, lidar, radar and ultrasonic sensor, but

<span id="page-39-3"></span>**[SWS\_ADI\_00007]**{DRAFT} **Sensor independent supportive services** dThe supportive interfaces shall be mapped to two sensor indpendent AP services and support the defintions of ISO signals.The follwing services are defined in this specification:

An individual Sensor Service design faces the challenge that each ISO interface contains a lot of optional elements. The optional elements are known and fixed at design time by service providers and service users. The present of optional elements shall not

<span id="page-39-2"></span>**[SWS\_ADI\_00010]**{DRAFT} **Capability Vector** dA service capability vector indicates which optional element is provided by the Service provider. The optional elements indicated by the capability vector shall be always sent during the runtime of the service. The service consumer should check the vector at the initialization time and subcribe the service if it includes all the optional elements that the consumer requires.The consumer may ignore the optional elements, if these elements are not required.c*[\(RS\\_ADI\\_00006,](#page-24-2)*

40 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

c*[\(RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014,](#page-30-0) [RS\\_ADI\\_00019\)](#page-34-1)*

specification:

service, static object service

• Lidar: Lidar detections service;

• Radar: Radar detections service;

<span id="page-39-0"></span>**7.2.1.3 Supportive Sensor interfaces**

with sensor technology specific data.

• Sensor Performance service;

<span id="page-39-1"></span>**7.2.2 Service Optional Elements**

be changed during run time.

• Sensor Health information service.

*[RS\\_ADI\\_00015,](#page-33-0) [RS\\_ADI\\_00016,](#page-33-1) [RS\\_ADI\\_00017\)](#page-33-2)*

<span id="page-40-1"></span>**[SWS\_ADI\_00011]**{DRAFT} **Service Profiles** dIn different use cases, there are different requirements on the sensor data i.e.for different data Types, behavior, content, performance, resolution, etc. Different Service Profiles for a Sensor Type enables the flexiblity of the corresponding sensor service for different use cases. In this release, only one profile is supported and more profiles should be considered in future

<span id="page-40-0"></span>**[SWS\_ADI\_00012]**{DRAFT} **Service Versioning** dService Versioning covers different configurations, i.e. optionals, additional data representation, etc. The same services with different service versioning, but with the same profile, shall be backward compati-

41 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

ble.c*[\(RS\\_ADI\\_00006,](#page-24-2) [RS\\_ADI\\_00015,](#page-33-0) [RS\\_ADI\\_00016,](#page-33-1) [RS\\_ADI\\_00017\)](#page-33-2)*

releases.c*[\(RS\\_ADI\\_00007\)](#page-24-3)*

<span id="page-41-0"></span>**8 API specification**

There are no APIs defined in this release.

42 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-42-0"></span>**9 Service Interfaces**

<span id="page-42-2"></span>**9.1.1 General Header Definition**

This chapter lists all types provided by the [ADI](#page-11-1).

This section lists all the data types used in the header of the service interfaces.

*Description* To identify presence of optional signal. The exact bit reference is denfined in the

<span id="page-42-7"></span>InterfaceVersionIdMinor uint8\_t InterfaceVersionIdPatch uint8\_t

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

43 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

in chapter 10.

<span id="page-42-8"></span>specification. For each service, there is exact one capabilityVector table, which is deifined

<span id="page-42-1"></span>**9.1 Type definitions**

<span id="page-42-3"></span>**9.1.1.1 CapabilityVector**

<span id="page-42-5"></span>**[SWS\_ADI\_00100]**{DRAFT} d

*Name* CapabilityVector *Kind* VECTOR *Subelements* bool *Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-42-4"></span>**9.1.1.2 InterfaceVersionId**

<span id="page-42-6"></span>**[SWS\_ADI\_00101]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Name* InterfaceVersionId *Kind* STRUCTURE

*Subelements* InterfaceVersionIdMajor uint8\_t

*Description* Represents the version of the service.

<span id="page-43-0"></span>**9.1.1.3 InterfaceCycleTimeVariation**

<span id="page-43-7"></span>*Name* InterfaceCycleTimeVariation *Kind* TYPE\_REFERENCE

*Description* To indicate the cycle time variation. It represents a linear value between 0% and 100%.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-43-8"></span>5

44 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-43-3"></span>**[SWS\_ADI\_00102]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-43-4"></span>**[SWS\_ADI\_00103]**{DRAFT} d

<span id="page-43-6"></span>*Name* InterfaceId

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-43-5"></span>**[SWS\_ADI\_00104]**{DRAFT} d

*Name* DataQualifier *Kind* TYPE\_REFERENCE

<span id="page-43-2"></span>**9.1.1.5 DataQualifier**

*Kind* TYPE\_REFERENCE

*Description* Uniquely identify the interface. *Range / Symbol Limit Description*

kPotentialMovingObject 0x00 The Potential Moving Object interface.

kRoadObject 0x01 The Road Object interface. kStaticObject 0x02 The Static Object interface. kCameraFeature 0x03 The Camera Feature interface. kUltrasonicFeature 0x04 The Ultrasonic Feature interface. kRadarDetection 0x05 The Radar Detection interface. kLidarDetection 0x06 The Lidar Detection interface. kCameraDetection 0x07 The Camera Detection interface. kUltrasonicDetection 0x08 The Ultrasonic Detection interface. kSensorPerformance 0x09 The Sensor Performance interface. kSensorHealthInformation 0x0A The Sensor Health interface. kUnknown 0x0B The interface ID is unknown.

<span id="page-43-1"></span>**9.1.1.4 InterfaceId**

4

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-44-0"></span>**9.1.1.6 RecognizedStatus**

<span id="page-44-2"></span>**[SWS\_ADI\_00105]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-44-1"></span>**9.1.1.7 TrackingMotionModel**

<span id="page-44-3"></span>**[SWS\_ADI\_00106]**{DRAFT} d

*Name* RecognizedStatus *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

kReduceInViewAnd Performance

*Description* To identify the data quality of the transmitted data.

kUnknown 0x07 Data quality is unknown.

kNormal 0x00 Information can be used without restriction. kNotAvailable 0x01 Information from the senor is not available.

kReduceInCoverage 0x02 Reported data are from the sensor in a restricted view.

kTestMode 0x05 Reported data are from the sensor in a test mode.

kReduceInPerformance 0x03 Reported data are from the sensor in a restricted performance.

performance.

kInvalid 0x06 Mesaurement cycle was invalid and no valid objects will be reported.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Description* To indicate the recognition process status of the sensor due to resource limitations.

kNormal 0x00 The performance of the sensor is enough to process all recognized

kPreLimits 0x01 The performance of the sensor is close to the limits to process all recognized entities.

recognized entities.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

45 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kLimited 0x02 The performance of the sensor is not enough to process all

kUnknown 0x03 The performance status of the sensor is unknown.

<span id="page-44-4"></span>entities. If additional entities would have been in the environment the

sensor would have processed additional entities.

0x04 Reported data are from the sensor in a restricted view and

*Range / Symbol Limit Description*

<span id="page-45-4"></span>*Name* TrackingMotionModel *Kind* TYPE\_REFERENCE

*Description* The motion model for tracking moving objects.

kConstantVelocity 0x00 Motion model uses constant velocity. kConstantAcceleration 0x01 Motion model uses constant acceleration. kConstantTurnRate 0x02 Motion model uses constant turn rate.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Description* To identify the applied motion type in the message, i.e. absolute or relative motion values.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Range / Symbol Limit Description*

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-45-2"></span>**[SWS\_ADI\_00107]**{DRAFT} d

<span id="page-45-5"></span>*Name* MotionType

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-45-1"></span>**9.1.1.9 ColourModelType**

<span id="page-45-3"></span>**[SWS\_ADI\_00108]**{DRAFT} d

*Derived from* uint8\_t

*Name* ColourModelType *Kind* TYPE\_REFERENCE

*Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

kRelativeValues 0x00 Relative motion values are used. kAbsoluteValues 0x01 Absolute motion values are used.

*Description* To identify the applied colour model in the service.

kGrey 0x00 Grey scale - 1 colour value is used for grey value.

kRGB 0x01 Red, green, blue - 3 colour values are used for the values for red, green, blue. kHSV 0x02 Hue, saturation, value - 3 colour values are used for the values for

hue, saturation, value. kLUV 0x03 Luminance and colour coordinates U, V - 3 colour values are used for

5

46 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-45-6"></span>the values for hue, saturation, value.

*Range / Symbol Limit Description*

<span id="page-45-0"></span>**9.1.1.8 MotionType**

4

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

kColourList 0x04 Each value reference a pre-defined colour - 1 colour value.

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-46-3"></span>**[SWS\_ADI\_00109]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE *Subelements* Begin float

<span id="page-46-1"></span>**9.1.1.11 RangeAmbiguityDomain**

*Kind* STRUCTURE *Subelements* Begin float

*Name* RangeAmbiguityDomain

<span id="page-46-4"></span>**[SWS\_ADI\_00110]**{DRAFT} d

*Derived from* -

<span id="page-46-5"></span>**[SWS\_ADI\_00111]**{DRAFT} d

*Kind* STRUCTURE *Subelements* Begin float

<span id="page-46-0"></span>**9.1.1.10 RadialVelocityAmbiguityDomain**

*Name* RadialVelocityAmbiguityDomain

<span id="page-46-6"></span>End float

<span id="page-46-7"></span>End float

*Description* The range of the ambiguity domain. m

<span id="page-46-2"></span>**9.1.1.12 AngleAzimuthAmbiguityDomain**

*Name* AngleAzimuthAmbiguityDomain

End float

*Description* The Doppler ambiguity caused by under sampling. m/s

c*[\(RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

c*[\(RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-46-8"></span>5

47 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

4

*Description* The azimuth angle of the ambiguity domain is defined by {begin} and {end}. The unit is

*Description* The elevation angle of the ambiguity domain is defined by {begin} and {end}.The unit is

{rad,rad}

<span id="page-47-0"></span>**9.1.1.13 AngleElevationAmbiguityDomain**

*Name* AngleElevationAmbiguityDomain

<span id="page-47-5"></span>End float

<span id="page-47-4"></span>{rad,rad}.

*Description* To identify the related interface of the service.

kFLIandDLI 0x03 Feature level and detection level interfaces. kPMOI 0x04 Potential Moving Objects Interface.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

48 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kObjectLevelInterfaces 0x00 Object level interfaces. kFeatureLevelInterface 0x01 Feature level interface. kDetectionLevelInterface 0x02 Detection level interface.

kRDOI 0x05 Road Objects Interface. kSOI 0x06 Static Objects Interface.

*Range / Symbol Limit Description*

kAll 0x07 All interfaces.

c*[\(RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

c*[\(RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Derived from* -

<span id="page-47-3"></span>**[SWS\_ADI\_00112]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE *Subelements* Begin float

<span id="page-47-1"></span>**9.1.1.14 InterfaceApplicability**

*Name* InterfaceApplicability *Kind* TYPE\_REFERENCE

<span id="page-47-2"></span>**[SWS\_ADI\_00113]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-48-0"></span>**9.1.1.15 VehicleCoordinateSystemType**

*Name* VehicleCoordinateSystemType

*Range / Symbol Limit Description*

<span id="page-48-6"></span>y float

z float (optional)

<span id="page-48-7"></span>yError float

zError float (optional)

refering data type.

*Description* Represents Error value in 3 dimension vector, the unit will be vary according to the

49 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Description* Defines the reference vehicle coordinate system for the interfaces of the sensor.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Description* Represents a 3 dimension vector, the unit will be vary according to the refering data type.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

kRearAxle 0x00 Use vehicle rear axle coordinate system. kRoadLevel 0x01 Use vehicle road level coordinate system.

*Kind* TYPE\_REFERENCE

<span id="page-48-3"></span>**[SWS\_ADI\_00114]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-48-4"></span>**[SWS\_ADI\_00115]**{DRAFT} d

*Name* Point3D *Kind* STRUCTURE *Subelements* x float

*Derived from* -

<span id="page-48-2"></span>**9.1.1.17 Point3DError**

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-48-5"></span>**[SWS\_ADI\_00116]**{DRAFT} d

*Name* Point3DError *Kind* STRUCTURE *Subelements* xError float

<span id="page-48-1"></span>**9.1.1.16 Point3D**

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Description* Represents a 3 dimension vector {yaw, pitch,roll}, the unit will be vary according to the

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Description* Represents Error value in 3 dimension vector {yaw, pitch, roll}, the unit will be vary

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-49-6"></span>5

50 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

according to the refering data type.

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-49-0"></span>**9.1.1.18 Orientation3D**

*Derived from* -

<span id="page-49-3"></span>**[SWS\_ADI\_00117]**{DRAFT} d

*Name* Orientation3D *Kind* STRUCTURE *Subelements* Yaw float

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-49-1"></span>**9.1.1.19 Orientation3DError**

<span id="page-49-4"></span>**[SWS\_ADI\_00118]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-49-2"></span>**9.1.1.20 Point3DErrorVector**

<span id="page-49-5"></span>**[SWS\_ADI\_00129]**{DRAFT} d

*Name* Point3DErrorVector *Kind* STRUCTURE

*Name* Orientation3DError *Kind* STRUCTURE *Subelements* YawError float

<span id="page-49-7"></span>Pitch float Roll float

refering data type.

<span id="page-49-8"></span>PitchError float RollError float

4

*Description* Represents the Error value in 3 dimension vector, the unit will be vary according to the

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

xyError float (optional) xzError float (optional) yxError float (optional) yyError float (optional) yzError float (optional) zxError float (optional) zyError float (optional) zzError float (optional)

refering data type.

<span id="page-50-4"></span>yawpitchError float (optional) yawrollError float (optional) pitchyawError float (optional) pitchpitchError float (optional) pitchrollError float (optional) rollyawError float (optional) rollpitchError float (optional) rollrollError float (optional)

*Description* Represents the Error value in 3 dimension vector {yaw, pitch, roll}, the unit will be vary

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

51 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

according to the refering data type.

*Subelements* xxError float (optional)

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-50-3"></span>**[SWS\_ADI\_00130]**{DRAFT} d

*Derived from* -

<span id="page-50-1"></span>**9.1.1.22 VanishingPoint**

<span id="page-50-2"></span>**[SWS\_ADI\_00119]**{DRAFT} d

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Kind* STRUCTURE

<span id="page-50-0"></span>**9.1.1.21 Orientation3DErrorVector**

*Name* Orientation3DErrorVector

*Subelements* yawyawError float (optional)

*Name* VanishingPoint *Kind* STRUCTURE *Subelements* Azimuth float

*Derived from* -

<span id="page-51-0"></span>**9.1.1.23 VanishingPointError**

<span id="page-51-2"></span>**[SWS\_ADI\_00120]**{DRAFT} d

*Derived from* -

*Name* VanishingPointError *Kind* STRUCTURE *Subelements* Azimuth float

<span id="page-51-1"></span>**9.1.1.24 InformationSensorPose**

*Kind* STRUCTURE

*Name* InformationSensorPose

*Subelements* SensorOriginPoint [Point3D](#page-48-6)

*Description* Represents the Sensor Pos info.

<span id="page-51-3"></span>**[SWS\_ADI\_00121]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-51-4"></span>Elevation float

<span id="page-51-5"></span>Elevation float

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

{rad,rad}.

*Description* A set of lines in the image plane that corresponds to a set of parallel surface lines in the

point {azimuth, elevation}.The unit is {rad,rad}.

*Description* Uncertainty of the Vanishing point {azimuth, elevation},using Error value.The unit is

<span id="page-51-6"></span>SensorOriginPointError [Point3DError](#page-48-7) (optional)

SensorOrientation [Orientation3D](#page-49-7)

SensorOriginPointErrorVector [Point3DErrorVector](#page-49-6) (optional)

SensorOrientationErrorVector [Orientation3DErrorVector](#page-50-4) (optional)

SensorOrientationError [Orientation3DError](#page-49-8) (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

52 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

3D world space converges to a common point in the image space known as the Vanishing

<span id="page-52-0"></span>**9.1.1.25 InformationSensorSurrounding**

*Name* InformationSensorSurrounding

*Subelements* VanishingPoint [VanishingPoint](#page-51-4)

*Description* Represents the vanishing point info.

*Subelements* InformationInterface [InformationInterface](#page-53-6)

*Description* Represents the header of each message.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-52-6"></span>VanishingPointError [VanishingPointError](#page-51-5) (optional)

SensorPose [InformationSensorPose](#page-51-6) (optional) SensorCalibration Calibration (optional)

SensorClusterInformation [SensorCluster](#page-58-6) (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

53 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

InterfaceExtension [InformationInterfaceExtension](#page-53-7) (optional) SensorSurrounding [InformationSensorSurrounding](#page-52-6) (optional)

<span id="page-52-7"></span>VehicleCoordinateSystem InformationVehicleCoordinateSystem (optional)

<span id="page-52-3"></span>**[SWS\_ADI\_00122]**{DRAFT} d

*Derived from* -

<span id="page-52-1"></span>**9.1.1.26 InterfaceHeader**

*Derived from* -

<span id="page-52-2"></span>**9.1.1.27 SensorId**

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-52-5"></span>**[SWS\_ADI\_00124]**{DRAFT} d

*Name* SensorId

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Kind* TYPE\_REFERENCE

*Description* To represent the sensor logical identity.

<span id="page-52-4"></span>**[SWS\_ADI\_00123]**{DRAFT} d

*Name* InterfaceHeader *Kind* STRUCTURE

*Kind* STRUCTURE

<span id="page-53-0"></span>**9.1.1.28 SensorIdList**

<span id="page-53-3"></span>**[SWS\_ADI\_00125]**{DRAFT} d

*Derived from* -

<span id="page-53-8"></span>*Name* SensorIdList *Kind* VECTOR *Subelements* SensorID

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-53-1"></span>**9.1.1.29 InformationInterface**

<span id="page-53-4"></span>**[SWS\_ADI\_00126]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-53-5"></span>**[SWS\_ADI\_00127]**{DRAFT} d

*Kind* STRUCTURE

<span id="page-53-2"></span>**9.1.1.30 InformationInterfaceExtension**

*Name* InformationInterfaceExtension

*Name* InformationInterface *Kind* STRUCTURE

*Subelements* VersionId [InterfaceVersionId](#page-42-7)

*Description* Represents a list of Sensor ID.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-53-6"></span>NumberOfValidServingSensors uint8\_t ValidServingSensors [SensorIdList](#page-53-8) InterfaceID [InterfaceId](#page-43-6) (optional)

InterfaceCycleTimeVariation [InterfaceCycleTimeVariation](#page-43-7) (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-53-7"></span>5

54 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

TimeStamp uint64\_t

*Description* Represents the basic info of the sensor service.

CycleCounter uint8\_t (optional) InterfaceCycleTime uint32\_t (optional)

DataQualifier [DataQualifier](#page-43-8)

4

<span id="page-54-5"></span>InterfaceApplicability [InterfaceApplicability](#page-47-4) (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

InformationAmbiguityDomain [InformationAmbiguityDomain](#page-59-5) (optional)

ColourModelType [ColourModelType](#page-45-6) (optional)

*Subelements* TrackingMotionModel [TrackingMotionModel](#page-45-4) (optional) MotionType [MotionType](#page-45-5)

*Description* Represents the additional info of the sensor service.

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-54-0"></span>**9.1.1.31 ProbabilityPercentage**

*Name* ProbabilityPercentage *Kind* TYPE\_REFERENCE

*Description* Represet probability in percentage.

<span id="page-54-1"></span>**9.1.1.32 SensorCalibratableComponent**

<span id="page-54-4"></span>*Name* SensorCalibratableComponent

*Range / Symbol Limit Description*

*Description* Enumeration for the sensor component which may be calibrated.

kUnknown 0x03 The sensor calibratable component is unknown.

kIntrinsic 0x00 Calibration status for the intrinsic parameters of the sensor. kExtrinsic 0x01 Calibration status for the extrinsic parameters of the sensor. kOnline 0x02 Calibration status for the online parameters of the sensor.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

55 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Kind* TYPE\_REFERENCE

<span id="page-54-2"></span>**[SWS\_ADI\_00128]**{DRAFT} d

*Derived from* float

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-54-3"></span>**[SWS\_ADI\_00539]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-55-0"></span>**9.1.1.33 SensorCalibrationStatus**

<span id="page-55-6"></span>*Name* SensorCalibrationStatus *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Description* Enumeration for the current calibration status of the Sensor calibratable component.

kDegraded 0x02 Sensor calibrated, however performance degraded due to limited correction accuracy.

kNotCalibrated 0x01 Calibration not done or calibration failed.

kInitialCalibrationNotPerformed 0x03 Sensor initial calibration not performed yet. kInitialCalibrationFailed 0x04 Sensor initial calibration process failed.

kUnknown 0x08 The sensor Calibration status is unknown.

*Subelements* CaliComponent [SensorCalibratableComponent](#page-54-4)

*Description* Represents the caliberation component information.

<span id="page-55-7"></span>CaliStatus [SensorCalibrationStatus](#page-55-6)

CaliProcessStatus CalibrationProcessStatus (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

56 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kRecalibrationNeededIntrinsic 0x05 Recalibration of sensor's intrinsic parameters required. kRecalibrationNeededExtrinsic 0x06 Recalibration of sensor's extrinsic parameters required. kRecalibrationNeededFull 0x07 Recalibration of the complete sensor's parameters required.

kCalibrated 0x00 Sensor calibration was successful and within nominal tolerance range.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-55-3"></span>**[SWS\_ADI\_00540]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-55-1"></span>**9.1.1.34 CaliComponentInfo**

<span id="page-55-4"></span>**[SWS\_ADI\_00544]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-55-5"></span>**[SWS\_ADI\_00545]**{DRAFT} d

<span id="page-55-2"></span>**9.1.1.35 CaliComponentInfoVector**

*Name* CaliComponentInfo *Kind* STRUCTURE

<span id="page-56-4"></span>*Name* CaliComponentInfoVector

*Subelements* [CaliComponentInfo](#page-55-7)

*Description* Represents a list of caliberation component information.

*Subelements* NoValidSensorCalibratableComponents uint8\_t

(optional)

*Description* Represents the sensor caliberation related information.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-56-5"></span>ValidSensorCalibratableComponents [CaliComponentInfoVector](#page-56-4)

SensorOrientationCorrectionError [Orientation3DError](#page-49-8) (optional)

SensorPoseAngleCorrectionLimitRange [SensorPoseAngleCorrectionLimit](#page-57-5)

SensorOriginPointCorrectionError [Point3DError](#page-48-7) (optional)

[SensorOriginTranslationCorrectionLimit](#page-57-4) (optional)

SensorOrientationCorrection [Orientation3D](#page-49-7) (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Description* Provides an enumeration for the current state of the Sensor calibration component.

<span id="page-56-6"></span>5

57 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kInitialCalibrationPerformed 0x00 The sensor initial calibration has been performed.

SensorOriginPointCorrection [Point3D](#page-48-6) (optional)

SensorOriginTranslationCorrectionLimitRange

CoorectionPosLimitMax [Point3D](#page-48-6) (optional)

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-56-2"></span>**[SWS\_ADI\_00546]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-56-1"></span>**9.1.1.37 CalibrationProcessState**

*Name* CalibrationProcessState *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

<span id="page-56-3"></span>**[SWS\_ADI\_00548]**{DRAFT} d

*Derived from* uint8\_t

*Name* Caliberation *Kind* STRUCTURE

*Derived from* -

<span id="page-56-0"></span>**9.1.1.36 Caliberation**

4

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

kInitialCalibrationNotPerformed 0x01 The sensor initial calibration has not been performed yet.

kRecalibrationNeededIntrinsic 0x03 The recalibration of sensor's intrinsic parameters is required. kRecalibrationNeededExtrinsic 0x04 The recalibration of sensor's extrinsic parameters is required. kRecalibrationNeededFull 0x05 The recalibration of the complete sensor's parameters is required.

kInitialCalibrationFailed 0x02 The sensor initial calibration process failed.

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-57-2"></span>**[SWS\_ADI\_00549]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-57-3"></span>**[SWS\_ADI\_00550]**{DRAFT} d

*Kind* STRUCTURE *Subelements* Yawbegin float

<span id="page-57-1"></span>**9.1.1.39 SensorPoseAngleCorrectionLimit**

*Name* SensorPoseAngleCorrectionLimit

Yawend float Pitchbegin float Pitchend float Rollbegin float Rollend float

*Kind* STRUCTURE *Subelements* xbegin float

<span id="page-57-0"></span>**9.1.1.38 SensorOriginTranslationCorrectionLimit**

*Name* SensorOriginTranslationCorrectionLimit

<span id="page-57-4"></span>xend float ybegin float yend float

zbegin float (optional) zend float (optional)

*Description* Provides the limits of independent position corrections. Begin (minimum) and end

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-57-5"></span>5

58 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

(maximum) positions could be defined for each axis {x, y, z} separately.(m, m, m, m, m, m)

kUnknown 0x06 The sensor Calibration Process State is unknown.

4

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

(maximum) angles could be defined for each angle {yaw, pitch, roll} separately.(rad, rad,

*Description* Provides the limits of independent angle corrections. Begin (minimum) and end

<span id="page-58-6"></span>SensorIDReferenceList [SensorIdList](#page-53-8)

*Description* Group of sensors of the same technology serving a common logical interface.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

59 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

rad, rad, rad, rad)

*Derived from* -

<span id="page-58-0"></span>**9.1.1.40 SensorCluster**

*Derived from* -

<span id="page-58-1"></span>**9.1.1.41 Point2D**

<span id="page-58-3"></span>**[SWS\_ADI\_00551]**{DRAFT} d

*Name* SensorCluster *Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-58-4"></span>**[SWS\_ADI\_00604]**{DRAFT} d

*Name* Point2D *Kind* STRUCTURE *Subelements* x float

*Derived from* -

<span id="page-58-2"></span>**9.1.1.42 Point2DError**

<span id="page-58-5"></span>**[SWS\_ADI\_00605]**{DRAFT} d

*Subelements* NumberOfValidSensors uint8\_t

<span id="page-58-7"></span>y float

*Description* Position with respect to the vehicle origin.

c*[\(RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Name* Point2DError *Kind* STRUCTURE *Subelements* x float

*Derived from* -

<span id="page-59-6"></span>y float

*Description* Error values for feature's 2D position {x, y}.

<span id="page-59-0"></span>**9.1.1.43 InformationAmbiguityDomain**

*Name* InformationAmbiguityDomain

<span id="page-59-4"></span>**[SWS\_ADI\_00713]**{DRAFT} d

*Derived from* -

<span id="page-59-2"></span>**9.1.2.1 MeasurementStatus**

<span id="page-59-3"></span>**[SWS\_ADI\_00200]**{DRAFT} d

*Derived from* uint8\_t

*Name* MeasurementStatus *Kind* TYPE\_REFERENCE

*Description* Represent the measurement Status. *Range / Symbol Limit Description*

kMeasured 0x00 The tracked object is measured. kNew 0x01 The tracked object is new. kPredicted 0x02 The result is by predicted.

*Kind* STRUCTURE

c*[\(RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Subelements* VelocityAmbiguity [RadialVelocityAmbiguityDomain](#page-46-6) (optional)

c*[\(RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-59-1"></span>**9.1.2 Potentially Moving Objects Interface Definition**

<span id="page-59-5"></span>RangeAmbiguity [RangeAmbiguityDomain](#page-46-7) (optional)

*Description* Radar Sensor Ambiguity Domain informaiton if the sensor has related capability.

This section lists all the data types used in Potentially moving object interface.

<span id="page-59-7"></span>5

60 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

AzimuthAmbiguity [AngleAzimuthAmbiguityDomain](#page-46-8) (optional) ElevationAmbiguity [AngleElevationAmbiguityDomain](#page-47-5) (optional)

4

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

kPartiallyMeasured 0x03 The tracked object is partically measured. kInvalid 0x04 The measurement result is invalid.

*Description* Represent outer edges of the recognized object's bounding box.

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-60-0"></span>**9.1.2.2 ReferencePoint**

<span id="page-60-1"></span>**[SWS\_ADI\_00201]**{DRAFT} d

*Derived from* uint8\_t

<span id="page-60-2"></span>*Name* ReferencePoint *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description* kFrontLeftTop 0x00 Front Left Top. kFrontMidwidthTop 0x01 Front Midwidth Top. kFrontRightTop 0x02 Front Right Top. kMidsideLeftTop 0x03 Midside Left Top. kMidsideMidwidthTop 0x04 Midside Midwidth Top. kMidside Right Top. 0x05 Midside Right Top. kRearLeftTop 0x06 Rear Left Top. kRearMidwidthTop 0x07 Rear Midwidth Top. kRearRightTop 0x08 Rear Right Top. kFrontLeftMidheight 0x09 Front Left Midheight. kFrontMidwidthMidheight 0x0A Front Midwidth Midheight. kFrontRightMidheight 0x0B Front Right Midheight. kMidsideLeftMidheight 0x0C Midside Left Midheight. kMidsideMidwidthMidheight 0x0D Midside Midwidth Midheight. kMidsideRightMidheight 0x0E Midside Right Midheight. kRearLeftMidheight 0x0F Rear Left Midheight. kRearMidwidthMidheight 0x10 Rear Midwidth Midheight. kRearRightMidheight 0x11 Rear Right Midheight. kFrontLeftBottom 0x12 Front Left Bottom. kFrontMidwidthBottom 0x13 Front Midwidth Bottom. kFrontRightBottom 0x14 Front Right Bottom. kMidsideLeftBottom 0x15 Midside Left Bottom. kMidsideMidwidthBottom 0x16 Midside Midwidth Bottom. kMidsideRightBottom 0x17 Midside Right Bottom. kRearLeftBottom 0x18 Rear Left Bottom. kRearMidwidthBottom 0x19 Rear Midwidth Bottom. kRearRightBottom 0x1A Rear Right Bottom.

kUnknown 0x1B Unkonwn.

61 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kPredictedOccluded 0x05 Tracked object is temporarily occluded by another entity.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-61-0"></span>**9.1.2.3 MovementStatus**

<span id="page-61-3"></span>**[SWS\_ADI\_00202]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-61-4"></span>**[SWS\_ADI\_00203]**{DRAFT} d

<span id="page-61-7"></span>*Name* RoadLevel

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-61-2"></span>**9.1.2.5 DimensionBox**

<span id="page-61-5"></span>**[SWS\_ADI\_00204]**{DRAFT} d

*Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

<span id="page-61-1"></span>**9.1.2.4 RoadLevel**

<span id="page-61-6"></span>*Name* MovementStatus *Kind* TYPE\_REFERENCE

*Description* Represent the relevance to ego vehicle road level.

*Description* Represent the relevance to ego vehicle road level.

kEgoRoadLevel 0x01 The object is on the same road level of the ego vehicle. kRoadLevelAbove 0x02 The object is above the road level of the ego vehicle . kRoadLevelBelow 0x03 The object is below the road level of the ego vehicle .

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

62 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kUnknown 0x00 The road level is unknown.

*Range / Symbol Limit Description*

kUnknow 0x00 The status is unknow. kStoppedMoving 0x01 The object stopped moving. kStationary 0x02 The object is stationary. kMoving 0x03 The object is moving.

*Name* DimensionBox *Kind* STRUCTURE *Subelements* Length float

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-62-0"></span>**9.1.2.6 DimensionBoxError**

<span id="page-62-2"></span>**[SWS\_ADI\_00205]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-62-3"></span>**[SWS\_ADI\_00206]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-62-1"></span>**9.1.2.7 IncludedGeometricStructures**

*Name* IncludedGeometricStructures *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Name* DimensionBoxError *Kind* STRUCTURE *Subelements* Length float

<span id="page-62-4"></span>Width float

<span id="page-62-5"></span>Width float

<span id="page-62-6"></span>Height float (optional)

*Description* Represents the Error value of the bounding box, the unit is {m,m,m}.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Description* Represent the geometrical structures that are taken into account in the bounding boxes.

kUnknow 0x02 Geometrical structures including the mirrors or not is unknown.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

63 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kWithoutMirrors 0x00 Geometrical structures don't include the mirrors. kWithMirrors 0x01 Geometrical structures include the Mirrors.

Height float (optional)

*Description* Represents the dimension of the bounding box. The unit is {m,m,m}.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-63-0"></span>**9.1.2.8 PotentiallyMovingObjectClassificationType**

<span id="page-63-4"></span>*Name* PotentiallyMovingObjectClassificationType

kHeavyTruck 0x01 Probability type heavy truck. kVan 0x02 Probability type van. kBus 0x03 Probability type bus. kTrailer 0x04 Probability type trailer. kSemitrailer 0x05 Probability type semitrailer. kTram 0x06 Probability type tram. kTrain 0x07 Probability type train.

kOtherVehicle 0x08 Probability type unidentified vehicle.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

64 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kMotorbike 0x09 Probability type motorbike. kAnimal 0x0A Probability type animal. kBicycle 0x0B Probability type bicycle. kTricycle 0x0C Probability type tricycle. kPedestrian 0x0D Probability type pedestrian. kWheelchair 0x0E Probability type wheelchair. kUnknown 0x0F Probability type unknown.

*Description* Represents the potentially moving object classification probability type.

<span id="page-63-2"></span>**[SWS\_ADI\_00207]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-63-3"></span>**[SWS\_ADI\_00208]**{DRAFT} d

<span id="page-63-5"></span>*Name* LightStatus

*Derived from* uint8\_t

*Kind* TYPE\_REFERENCE

*Description* Represents the status of an object's light.

kFlash 0x02 Light status is cyclic flashing. kBrake 0x03 Light status indicates braking. kWarning 0x04 Light status indicates warning. kOther 0x06 Light status could not be determined.

*Range / Symbol Limit Description* kOff 0x00 Light status is off. kOn 0x01 Light status is on.

<span id="page-63-1"></span>**9.1.2.9 LightStatus**

*Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description* kCar 0x00 Probability type car.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-64-2"></span>**[SWS\_ADI\_00209]**{DRAFT} d

<span id="page-64-4"></span>*Name* LightType

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-64-1"></span>**9.1.2.11 PersonPoseType**

<span id="page-64-3"></span>**[SWS\_ADI\_00210]**{DRAFT} d

*Derived from* uint8\_t

*Name* PersonPoseType *Kind* TYPE\_REFERENCE

*Kind* TYPE\_REFERENCE

*Description* Represents the light classification. *Range / Symbol Limit Description*

kLeftFlashLight 0x00 Vehicle's left flash light. kRightFlashLight 0x01 Probability type heavy truck. kHazardFlashLight 0x02 Vehicle's hazard flash light. kLeftBrakeLight 0x03 Vehicle's left break light. kRightBrakeLight 0x04 Vehicle's right break light. kCentreBrakeLight 0x05 Vehicle's centre break light.

kUnknown 0x09 Light type unknown.

*Description* Represents the person pose possibility type.

kHead 0x00 The person head pose. kUpperBody 0x01 The person upper body pose.

*Range / Symbol Limit Description*

kLeftOtherLight 0x06 Vehicle's left light (no flash or break light). kRightOtherLight 0x07 Vehicle's right light (no flash or break light).

kCentreOtherLight 0x08 Vehicle's light not on the left or right site (no flash or break light).

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

kLeftHand 0x02 Described angles are measured between the normal to the hand palm

kRightHand 0x03 Described angles are measured between the normal to the hand palm

5

65 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kLeftLowerArm 0x04 Described angles are measured between long axis of the left lower

<span id="page-64-5"></span>relative to the ego-vehicle axis system.

relative to the ego-vehicle axis system.

arm relative to the ego-vehicle axis system.

<span id="page-64-0"></span>**9.1.2.10 LightType**

4 kRightLowerArm 0x05 Described angles are measured between long axis of the right lower

kRightUpperLeg 0x06 Described angles are measured between long axis of the right upper

kLeftLowerLeg 0x07 Described angles are measured between long axis of the left lower leg

kRightLowerLeg 0x08 Described angles are measured between long axis of the right lower

kLeftLowerLeg 0x09 Described angles are measured between long axis of the left lower leg

kLeftFoot 0x0A Described angles are measured between long axis of the left foot

kRightFoot 0x0B Described angles are measured between long axis of the right foot

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

kUnknown 0x0C The person pose is unknown.

*Description* Represents an association of the object to neighbouring lanes

kEgoRightLane 0x03 Object is located between ego and right neighbouring lane. kEgoLeftLane 0x04 Object is located between ego and left neighbouring lane.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

66 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kLeftNeighbouringLane 0x01 Object is in left neighbouring lane. kRightNeighbouringLane 0x02 Object is in right neighbouring lane.

kUnknown 0x05 Object's lane association is unknown.

<span id="page-65-1"></span>**9.1.2.13 AngleBetweenObjectEdgeAndLaneRightEdgeLeftLane**

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-65-0"></span>**9.1.2.12 ObjectLaneAssociation**

*Name* ObjectLaneAssociation *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

kEgoLine 0x00 Object is in ego lane.

<span id="page-65-2"></span>**[SWS\_ADI\_00211]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-65-3"></span>**[SWS\_ADI\_00212]**{DRAFT} d

arm relative to the ego-vehicle axis system.

leg relative to the ego-vehicle axis system.

leg relative to the ego-vehicle axis system.

relative to the ego-vehicle axis system.

relative to the ego-vehicle axis system.

relative to the ego-vehicle axis system.

<span id="page-65-4"></span>relative to the ego-vehicle axis system.

*Name* AngleBetweenObjectEdgeAndLaneRightEdgeLeftLane

<span id="page-66-6"></span>RightEdgeLeftLane float

*Description* Represents the Angles to object edge to lane. The unit is {rad,rad}.

<span id="page-66-0"></span>**9.1.2.14 AngleBetweenObjectEdgeAndLaneRightEdgeLeftLaneError**

*Description* Represents the Error value of the angles to object edge to lane. The unit is {rad,rad}.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Description* Represents the percentage value of the object width in the corresponding {left, right} lane.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

67 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Name* AngleBetweenObjectEdgeAndLaneRightEdgeLeftLaneError

<span id="page-66-7"></span>RightEdgeLeftLane float

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-66-3"></span>**[SWS\_ADI\_00213]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-66-1"></span>**9.1.2.15 PercentageSideLane**

<span id="page-66-4"></span>**[SWS\_ADI\_00214]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-66-5"></span>**[SWS\_ADI\_00215]**{DRAFT} d

<span id="page-66-2"></span>**9.1.2.16 PotentiallyMovingObjectsDynamics**

*Name* PercentageSideLane *Kind* STRUCTURE *Subelements* Left uint\_16

<span id="page-66-8"></span>Right uint\_16

*Subelements* LeftEdgeRightLane float

*Derived from* -

*Subelements* LeftEdgeRightLane float

*Name* PotentiallyMovingObjectsDynamics

<span id="page-67-5"></span>VelocityObjectLevelError [Point3DError](#page-48-7) (optional)

InstantaneousCentreOfRotationError [Point2DError](#page-59-6) (optional) RotationRateAtInstantaneousCentreOfRotationYaw float (optional) RotationRateAtInstantaneousCentreOfRotationYawError float (optional)

AccelerationError [Point3DError](#page-48-7) (optional) InstantaneousCentreOfRotation [Point2D](#page-58-7) (optional)

MovementStatus [MovementStatus](#page-61-6) (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

Acceleration [Point3D](#page-48-6) (optional)

*Description* Represents the dynamics of the possible moving objects.

*Subelements* ExistenceProbabilityObjectLevel [ProbabilityPercentage](#page-54-5) ObjectId uint\_16

Age uint\_64

*Description* Represents the dynamics of the objects.

<span id="page-67-1"></span>**9.1.2.18 PotentiallyMovingObjectsBoundingBox**

<span id="page-67-4"></span>GroupingObjectID uint\_8 (optional)

TrackQuality uint\_16 (optional)

NumberOfValidObservationsObjectLevel uint\_32 (optional) ValidObservations [ValidObservationVector](#page-73-4) (optional)

MeasurementStatusObjectLevel [MeasurementStatus](#page-59-7)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

68 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Subelements* VelocityObjectLevel [Point3D](#page-48-6)

*Kind* STRUCTURE

*Derived from* -

<span id="page-67-0"></span>**9.1.2.17 ObjectStatus**

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-67-3"></span>**[SWS\_ADI\_00217]**{DRAFT} d

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-67-2"></span>**[SWS\_ADI\_00216]**{DRAFT} d

*Name* ObjectStatus *Kind* STRUCTURE

*Name* PotentiallyMovingObjectsBoundingBox

*Subelements* BoundingBoxExtent [DimensionBox](#page-62-4)

<span id="page-68-0"></span>**9.1.2.19 PotentiallyMovingObjectsInformation**

*Name* PotentiallyMovingObjectsInformation

<span id="page-68-1"></span>**9.1.2.20 ValidPotentiallyMovingObjectClassification**

*Name* ValidPotentiallyMovingObjectClassification

*Subelements* PotentiallyMovingObjectClassificationType

<span id="page-68-6"></span>BoundingBoxExtentError [DimensionBoxError](#page-62-5) (optional)

IncludedGeometricStructures [IncludedGeometricStructures](#page-62-6) (optional)

BoundingBoxGroundClearance float (optional)

*Description* Represents the bounding box information of the possible moving objects.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Subelements* NumberOfValidPotentiallyMovingObjectClassifications uint\_8

<span id="page-68-5"></span>PotentiallyMovingObjectClassifications

*Description* Represents the certainty information regarding possible moving object types list.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-68-4"></span>[PotentiallyMovingObjectClassificationType](#page-63-4) PotentiallyMovingObjectClassificationTypeConfidence float

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

69 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Description* Represents the certainty information regarding a possible moving object type.

PotentiallyMovingObjectClassificationTypeVector

*Kind* STRUCTURE

*Derived from* -

<span id="page-68-2"></span>**[SWS\_ADI\_00218]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-68-3"></span>**[SWS\_ADI\_00219]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-69-0"></span>**9.1.2.21 ValidPotentiallyMovingObjectClassificationVector**

*Subelements* [ValidPotentiallyMovingObjectClassification](#page-68-4)

<span id="page-69-9"></span><span id="page-69-8"></span>PMOLightStatus [LightStatus](#page-63-5)

*Description* Represents the light information including light type and light status.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

70 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Name* ValidPotentiallyMovingObjectClassificationVector

*Description* Represents a list of PMOCertainty.

<span id="page-69-1"></span>**9.1.2.22 PotentiallyMovingObjectsLight**

*Name* PotentiallyMovingObjectsLight

*Subelements* PMOLightType [LightType](#page-64-4)

<span id="page-69-2"></span>**9.1.2.23 PotentiallyMovingObjectsLightVector**

*Name* PotentiallyMovingObjectsLightVector

*Subelements* [PotentiallyMovingObjectsLight](#page-69-8)

*Description* Represents a list of light.

<span id="page-69-3"></span>**9.1.2.24 PotentiallyMovingObjectsLights**

<span id="page-69-4"></span>**[SWS\_ADI\_00220]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-69-5"></span>**[SWS\_ADI\_00221]**{DRAFT} d

*Derived from* -

<span id="page-69-6"></span>**[SWS\_ADI\_00222]**{DRAFT} d

*Kind* VECTOR

<span id="page-69-7"></span>**[SWS\_ADI\_00223]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*Derived from* -

<span id="page-70-8"></span>PotentiallyMovingObjectsLightList [PotentiallyMovingObjectsLightVector](#page-69-9)

*Name* PotentiallyMovingObjectsLights

*Subelements* NumberOfValidLights uint\_8

*Description* Represents the lights information of the tracked object.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-70-6"></span>PersonPoseInfo [Orientation3D](#page-49-7)

*Description* Represents the Pose information including pose type and pose status.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

71 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-70-7"></span>PersonPoseError [Orientation3DError](#page-49-8) (optional)

*Kind* STRUCTURE

*Derived from* -

<span id="page-70-0"></span>**9.1.2.25 ValidPersonPose**

*Derived from* -

<span id="page-70-1"></span>**9.1.2.26 PersonPoseVector**

<span id="page-70-4"></span>**[SWS\_ADI\_00225]**{DRAFT} d

*Kind* VECTOR

<span id="page-70-5"></span>**[SWS\_ADI\_00226]**{DRAFT} d

*Derived from* -

*Name* PersonPoseVector

*Subelements* [ValidPersonPose](#page-70-6)

*Description* Represents a list of Pose.

<span id="page-70-2"></span>**9.1.2.27 PotentiallyMovingObjectsPerson**

<span id="page-70-3"></span>**[SWS\_ADI\_00224]**{DRAFT} d

*Name* ValidPersonPose *Kind* STRUCTURE

*Subelements* PoseType [PersonPoseType](#page-64-5)

*Name* PotentiallyMovingObjectsPerson

*Subelements* NumberOfValidPersonSPoses uint\_8

<span id="page-71-4"></span>PersonPoselist [PersonPoseVector](#page-70-7)

*Description* Represents the poses information of the tracked person.

<span id="page-71-0"></span>**9.1.2.28 PotentiallyMovingObjectsLaneRelatedInformation**

*Name* PotentiallyMovingObjectsLaneRelatedInformation

*Subelements* LaneAssociation [ObjectLaneAssociation](#page-65-4)

*Description* Represents the lane related information.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-71-5"></span>AngleBetweenObjectEdgeAndLane

<span id="page-71-1"></span>**9.1.2.29 PotentiallyMovingObjectsMotionRelatedInformation**

<span id="page-71-6"></span>AngularVelocityAzimuth float

*Name* PotentiallyMovingObjectsMotionRelatedInformation

*Description* Represents the motion related information.

AngleBetweenObjectEdgeAndLaneError

PercentageSideLane [PercentageSideLane](#page-66-8) (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

72 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

[AngleBetweenObjectEdgeAndLaneRightEdgeLeftLane](#page-66-6) (optional)

[AngleBetweenObjectEdgeAndLaneRightEdgeLeftLaneError](#page-66-7) (optional)

*Kind* STRUCTURE

*Derived from* -

<span id="page-71-2"></span>**[SWS\_ADI\_00227]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-71-3"></span>**[SWS\_ADI\_00228]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Subelements* AngularPositionAzimuth float

*Kind* STRUCTURE

<span id="page-72-6"></span>PotentiallyMovingObjectsInformation [PotentiallyMovingObjectsInformation](#page-68-5) PotentiallyMovingObjectsPosition [PotentiallyMovingObjectsPosition](#page-74-6)

PotentiallyMovingObjectsBoundingBox [PotentiallyMovingObjectsBoundingBox](#page-68-6)

PotentiallyMovingObjectsDynamics [PotentiallyMovingObjectsDynamics](#page-67-5) PotentiallyMovingObjectsLights [PotentiallyMovingObjectsLights](#page-70-8) (optional) PotentiallyMovingObjectsPerson [PotentiallyMovingObjectsPerson](#page-71-4) (optional)

[PotentiallyMovingObjectsLaneRelatedInformation](#page-71-5) (optional)

[PotentiallyMovingObjectsMotionRelatedInformation](#page-71-6) (optional)

[PotentiallyMovingObjectsCameraSensorTechnologySpecific](#page-74-7) (optional)

[PotentiallyMovingObjectsRadarSensorTechnologySpecific](#page-75-6) (optional)

<span id="page-72-7"></span>[PotentiallyMovingObjectsLidarSensorTechnologySpecific](#page-75-7) (optional)

PotentiallyMovingObjectsLaneRelatedInformation

*Description* Represents the possible moving objects tracked by a camera,radar, lidar or Ultrasonic.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

73 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

PotentiallyMovingObjectsMotionInformation

CameraSensorSpecific

RadarSensorSpecific

LidarSensorSpecific

<span id="page-72-0"></span>**9.1.2.30 ValidPotentiallyMovingObject**

*Name* ValidPotentiallyMovingObject

*Subelements* PotentiallyMovingObjectsStatus [ObjectStatus](#page-67-4)

(optional)

<span id="page-72-3"></span>**[SWS\_ADI\_00229]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-72-4"></span>**[SWS\_ADI\_00230]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-72-5"></span>**[SWS\_ADI\_00231]**{DRAFT} d

<span id="page-72-2"></span>**9.1.2.32 PotentiallyMovingObjects**

*Derived from* -

<span id="page-72-1"></span>**9.1.2.31 ValidPotentiallyMovingObjectVector**

*Name* ValidPotentiallyMovingObjectVector

*Subelements* [ValidPotentiallyMovingObject](#page-72-6)

*Description* Represents a list of PMO.

*Kind* STRUCTURE

*Name* PotentiallyMovingObjects

*Subelements* RecognisedPotentiallyMovingObjectsCapability uint\_16 (optional)

Ultrasonic sensor.

*Subelements* TimeStampReferenceObjectLevel uint\_64

*Description* Represents the Observation status.

NumberOfValidPotentiallyMovingObjects uint\_16

*Description* Represents the possible moving object informaiton provided by a camera,lidar, radar or

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-73-5"></span><span id="page-73-4"></span>ObservationStatusObjectLevel [ObservationStatus](#page-74-8)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

74 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-73-6"></span>RecognisedPotentiallyMovingObjectsStatus [RecognizedStatus](#page-44-4) (optional)

ValidPotentiallyMovingObjects [ValidPotentiallyMovingObjectVector](#page-72-7)

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-73-0"></span>**9.1.2.33 ValidObservation**

<span id="page-73-2"></span>**[SWS\_ADI\_00232]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-73-1"></span>**9.1.2.34 ValidObservationVector**

*Name* ValidObservationVector

*Subelements* [ValidObservation](#page-73-5)

*Description* Represents a list of Observation status..

<span id="page-73-3"></span>**[SWS\_ADI\_00233]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Derived from* -

*Name* ValidObservation *Kind* STRUCTURE

*Derived from* -

<span id="page-74-0"></span>**9.1.2.35 ObservationStatus**

<span id="page-74-3"></span>**[SWS\_ADI\_00234]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-74-4"></span>**[SWS\_ADI\_00235]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-74-5"></span>**[SWS\_ADI\_00236]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*Kind* STRUCTURE

<span id="page-74-8"></span>*Name* ObservationStatus *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

<span id="page-74-1"></span>**9.1.2.36 PotentiallyMovingObjectsPosition**

*Name* PotentiallyMovingObjectsPosition

*Subelements* PositionObjectLevel [Point3D](#page-48-6)

kUnknown 0x02 The status is unknown.

*Description* Represent the observation status of the object, which was recognized in a previous cycle.

kObservationFalse 0x01 The object was not observed in the current cycle. It may be predicted in the cycle.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-74-6"></span>PositionObjectLevelError [Point3DError](#page-48-7) Orientation [Orientation3D](#page-49-7) (optional)

RoadLevel [RoadLevel](#page-61-7) (optional)

*Description* Represents the position information fo a potentially moving object.

<span id="page-74-2"></span>**9.1.2.37 PotentiallyMovingObjectsCameraSensorTechnologySpecific**

*Name* PotentiallyMovingObjectsCameraSensorTechnologySpecific

*Subelements* ScaleChangeObjectLevel float (optional)

OrientationError [Orientation3DError](#page-49-8) (optional) ReferencePoint [ReferencePoint](#page-60-2) (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-74-7"></span>5

75 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kObservationTrue 0x00 The object was observed in the current cycle.

<span id="page-75-6"></span>4

*Description* Represents the Camera Sensor Sepcific information.

<span id="page-75-5"></span>**[SWS\_ADI\_00237]**{DRAFT} d

*Derived from* -

<span id="page-75-4"></span>**[SWS\_ADI\_00238]**{DRAFT} d

*Derived from* -

<span id="page-75-3"></span>**[SWS\_ADI\_00239]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*Kind* STRUCTURE

*Kind* STRUCTURE

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Name* PotentiallyMovingObjectsRadarSensorTechnologySpecific

c*[\(RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-75-1"></span>**9.1.2.39 PotentiallyMovingObjectsLidarSensorTechnologySpecific**

*Name* PotentiallyMovingObjectsLidarSensorTechnologySpecific

c*[\(RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Subelements* PotentiallyMovingObjectInterfaceHeader [InterfaceHeader](#page-52-7)

Ultrasonic sensor.

<span id="page-75-8"></span><span id="page-75-7"></span>PotentiallyMovingObjectList [PotentiallyMovingObjects](#page-73-6)

*Description* Represents the possible moving object informaiton provided by a camera,lidar, radar or

76 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Description* Represents the Lidar Sensor Sepcific information.

*Subelements* EntityLidarReflectivity float (optional)

<span id="page-75-2"></span>**9.1.2.40 PotentiallyMovingObjectInterface**

*Name* PotentiallyMovingObjectInterface

*Subelements* EntityRadarCrossSection float (optional)

*Description* Represents the Radar Sensor Sepcific information.

<span id="page-75-0"></span>**9.1.2.38 PotentiallyMovingObjectsRadarSensorTechnologySpecific**

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-76-1"></span>**9.1.3.1 RoadType**

<span id="page-76-3"></span>**[SWS\_ADI\_00300]**{DRAFT} d

<span id="page-76-5"></span>*Name* RoadType

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-76-4"></span>**[SWS\_ADI\_00301]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-76-2"></span>**9.1.3.2 RoadSurfaceClassificationType**

*Name* RoadSurfaceClassificationType

*Range / Symbol Limit Description* kRomanRoad 0x00 Roman Road. kOffRoad 0x01 Off the road. kFlat 0x02 Flat surface. kBumpy 0x03 Bumpy surface.

kUnknown 0x04 Surface type is unknown.

*Kind* TYPE\_REFERENCE

*Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

<span id="page-76-0"></span>**9.1.3 Road Objects Interface Definition**

This section lists all the data types used in road object interface.

*Description* To identify the ego-vehicle relevant type of the road.

kUnknown 0x04 Represents the road type unknown.

*Description* To identify the ego-vehicle relevant type of the road surface.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

77 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kHighway 0x00 Represents the highway. kRural 0x01 Represents the rural road. kCity 0x02 Represents the city road. kOffRoad 0x03 Represents off the road.

<span id="page-77-0"></span>**9.1.3.3 RoadConditionClassificationType**

<span id="page-77-4"></span>*Name* RoadConditionClassificationType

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

78 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kBottsDotsCatsEyes 0x09 The road marking consists of Botts' dots or cats' eyes.

kHatched 0x0B The edge line road marking is dashed. kBox 0x0C The road marking of a junction. kColouredArea 0x0D The road marking is a coloured area.

<span id="page-77-5"></span>ego-vehicle) is solid.

(w.r.t. the ego-vehicle) is dashed.

0x07 The centre line road marking has more than two lines and the most inner line (w.r.t. the ego-vehicle) is dashed.

inner line (w.r.t. the ego-vehicle) is dashed.

(w.r.t. the ego-vehicle) is solid.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

kUnknown 0x04 Road Condition is unknown.

*Kind* TYPE\_REFERENCE

<span id="page-77-2"></span>**[SWS\_ADI\_00302]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-77-1"></span>**9.1.3.4 RoadMarkingType**

<span id="page-77-3"></span>**[SWS\_ADI\_00303]**{DRAFT} d

*Derived from* uint8\_t

kCentreLineMultipleLine

Dashed

*Name* RoadMarkingType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

4

inner line (w.r.t. the ego-vehicle) is dashed.

kZebraCrossing 0x0F The road marking is a zebra crossing / continental / ladder. kGenericSymbol 0x10 The edge line road marking has more than two lines and the most

kTShapeMarkingBegin 0x14 The road marking is a parking T-shape beginning parking line. kTShapeMarkingEnd 0x15 The road marking is a parking T-shape ending parking line. kIShapeMarkingBegin 0x16 The road marking is a parking I-shape beginning parking line. kIShapeMarkingEnd 0x17 The road marking is a zebra crossing / continental / ladder. kLShapeMarkingBegin 0x18 The road marking is a parking L-shape beginning parking line. kLShapeMarkingEnd 0x19 The road marking is a parking L-shape ending parking line. kNets 0x1A The road marking is a net, i.e. a non-stopping area.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

kStraightLeft 0x03 Arrow is straight left and has an estimated direction of +pi/2 rad to +90. kStraightRight 0x04 Arrow is straight right and has an estimated direction of -pi/2 rad to -90.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

79 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kArrow 0x0E The road marking is an arrow.

kTrafficSignOnLane 0x11 The road marking is a traffic sign. kGenericLine 0x12 The road marking is a generic line. kParkingArea 0x13 The edge line road marking is dashed.

kUnknown 0x1B The road marking is unknown.

*Description* To identify estimated direction of the displayed arrow.

kForeward 0x00 Arrow has an estimated direction of 0 rad to 0. kLeft 0x01 Arrow has an estimated direction of +pi/2 rad to +90. kRight 0x02 Arrow has an estimated direction of -pi/2 rad to -90.

kTurningPointLeft 0x05 Arrow has an estimated direction of +pi/2 rad to +180. kTurningPointRight 0x06 Arrow has an estimated direction of -pi/2rad to -180. k45DegLeft 0x07 Arrow has an estimated direction of +pi/4 rad to +45. k45DegRight 0x08 Arrow has an estimated direction of -pi/4 rad to -45.

*Range / Symbol Limit Description*

kNoArrow 0x09 No arrow is present.

kUnknown 0x0A The arrow direction is unknown.

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-78-0"></span>**9.1.3.5 ArrowDirection**

<span id="page-78-1"></span>**[SWS\_ADI\_00304]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-78-2"></span>*Name* ArrowDirection *Kind* TYPE\_REFERENCE

<span id="page-79-0"></span>**9.1.3.6 SignClassificationType**

<span id="page-79-4"></span>*Name* SignClassificationType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description* kStopSign 0x00 Stop sign. kYieldSign 0x01 Yield sign. kSpeedLimitSign 0x02 Speed limit sign.

kGreenArrowSign 0x04 Green Arrow Sign. kHeightLimitSign 0x05 Height limit sign.

kUnknown 0x07 The Sign type is unknown.

*Description* To identify the value unit of the linked sign.

*Range / Symbol Limit Description* kKilometrePerHour 0x00 Kilometre per hour kMilePerHour 0x01 Mile per hour kMeter 0x02 Meter kKilometre 0x03 Kilometre kFeet 0x04 Feet kMile 0x05 Mile kMetricTon 0x06 Metric Ton kShortTon 0x07 Short Ton kLongTon 0x08 LongTon. kMinute 0x09 Minute kHour 0x0A Hour Day 0x0B Day kWeekday 0x0C Weekday kPercentage 0x0D Percentage kUnknown 0x0E Unknown.

*Description* To identify the type of the sign as main traffic sign or road marking.

kNoMainSign 0x03 No main sign, only supplementary signs.

kEmptySign 0x06 Sign may be a changeable traffic sign without displaying a traffic sign symbol.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

80 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-79-2"></span>**[SWS\_ADI\_00305]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-79-3"></span>**[SWS\_ADI\_00306]**{DRAFT} d

<span id="page-79-5"></span>*Name* SignValueUnit *Kind* TYPE\_REFERENCE

*Derived from* uint8\_t

<span id="page-79-1"></span>**9.1.3.7 SignValueUnit**

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Description* To identify the type of connection of at least two road markings, polylines or polynomials.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_-](#page-30-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

81 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kMerge 0x00 The connection of road markings is a merge of road markings. kSplit 0x01 The connection of road markings is a split of road markings. kInterconnection 0x02 The connection of road markings is an interconnection of road markings. kExtension 0x03 The connection of road markings is an extension of two road markings.

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-80-0"></span>**9.1.3.8 ConnectionType**

<span id="page-80-3"></span>**[SWS\_ADI\_00307]**{DRAFT} d

*Derived from* uint8\_t

<span id="page-80-1"></span>**9.1.3.9 PolynomialCoefficient**

<span id="page-80-4"></span>**[SWS\_ADI\_00308]**{DRAFT} d

*Derived from* -

<span id="page-80-2"></span>**9.1.3.10 ColourTone**

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-80-5"></span>**[SWS\_ADI\_00309]**{DRAFT} d

*Name* PolynomialCoefficient *Kind* STRUCTURE *Subelements* C0 float

> <span id="page-80-7"></span>C1 float C2 float C3 float

*Description* Calculated coefficient. (m, 1, 1/m, 1/m2)

*[00014\)](#page-30-0)*

<span id="page-80-6"></span>*Name* ConnectionType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

kUnknown 0x04 The connection type is unknown.

*Name* ColourTone *Kind* STRUCTURE

<span id="page-81-0"></span>**9.1.3.11 RoadObjectInterface**

<span id="page-81-2"></span>**[SWS\_ADI\_00310]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-81-1"></span>**9.1.3.12 PolynomialRangeX**

<span id="page-81-3"></span>**[SWS\_ADI\_00311]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Name* PolynomialRangeX *Kind* STRUCTURE *Subelements* Start float

*Name* RoadObjectInterface *Kind* STRUCTURE

*Derived from* -

*Subelements* ValidColourModel [ColourValueVector](#page-87-4)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-81-6"></span>RoadSurfaceObjectList [RoadSurface](#page-86-6) (optional) RoadMarkingObjectList [RoadMarkings](#page-93-6) (optional) RoadBoundariesObjectList [RoadBoundaries](#page-84-4) (optional)

*Description* Represents the road object informaiton provided by a camera,lidar, radar or Ultrasonic

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

82 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Subelements* RoadObjectInterfaceHeader [InterfaceHeader](#page-52-7)

sensor.

<span id="page-81-5"></span>End float

*Description* Valid range of the polynomial [x Start, x End].(m, m)

*Description* Represents the colour Information.

<span id="page-81-4"></span>ColourToneConfidenceObjectLevel [ProbabilityPercentage](#page-54-5) (optional)

<span id="page-82-0"></span>**9.1.3.13 SupportedDataRangeX**

*Kind* STRUCTURE *Subelements* Start float

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-82-4"></span>**[SWS\_ADI\_00313]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-82-2"></span>**9.1.3.15 VertexPointConfidence**

*Kind* STRUCTURE

*Name* VertexPointConfidence

*Subelements* Vpcx [ProbabilityPercentage](#page-54-5)

<span id="page-82-5"></span>**[SWS\_ADI\_00314]**{DRAFT} d

*Derived from* -

<span id="page-82-1"></span>**9.1.3.14 PolylineInterpolationMethod**

*Name* PolylineInterpolationMethod *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Name* SupportedDataRangeX

<span id="page-82-8"></span><span id="page-82-7"></span>End float

*Description* Supported range of the polynomial [x Start, x End] covered with measured points.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Description* To identify the type of connection of at least two road markings, polylines or polynomials.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

kLinear 0x00 Linear interpolation between two sequential points. kSpline 0x01 Spline interpolation between two sequential points. kCubic 0x02 Cubic interpolation between two sequential points.

> <span id="page-82-6"></span>Vpcy [ProbabilityPercentage](#page-54-5) Vpcz [ProbabilityPercentage](#page-54-5)

*Description* Measured longitudinal, lateral and vertical distance of the vertex confidence.

83 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kUnknown 0x03 Interpolation Method is unknown.

<span id="page-82-3"></span>**[SWS\_ADI\_00312]**{DRAFT} d

*Derived from* -

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-83-0"></span>**9.1.3.16 RoadBoundaryType**

<span id="page-83-2"></span>**[SWS\_ADI\_00315]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-83-3"></span>**[SWS\_ADI\_00316]**{DRAFT} d

*Derived from* uint8\_t

<span id="page-83-1"></span>**9.1.3.17 RoadObjectLaneAssociation**

*Name* RoadObjectLaneAssociation *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

<span id="page-83-5"></span>*Name* RoadBoundaryType *Kind* TYPE\_REFERENCE

*Description* Indicated the type of the road boundary. *Range / Symbol Limit Description*

kGuardrail 0x00 The road boundary is a guardrail. kFence 0x01 The road boundary is a fence.

kBarrier 0x03 The road boundary is a barrier.

kCurb 0x06 The road boundary is a curb stone.

kUnknown 0x08 The Road boundary type is unknown.

the ego-vehicle lane.

kEgoLane 0x00 The road marking is on the ego lane.

kWand 0x02 The road boundary is a wand, a wall, a building, etc.

kUnclassifiedElevated 0x07 The road boundary is an unclassified elevated structure.

kRoadEdge 0x05 The road boundary is a road edge e.g. grass, vegetation, sand, gravel, soil, etc.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Description* To provides the association of a road marking or a road boundary to a lane with respect to

kEgoLeft1Lane 0x01 The road boundary separates the ego lane from 1st left neighbouring

neighbouring lane. kEgoRight1Lane 0x02 The road boundary separates the ego lane from 1st right neighbouring

neighbouring lane.

5

84 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kLeft1Lane 0x03 The road marking is on the 1st left neighbouring lane. kRight1Lane 0x04 The road marking is on the 1st right neighbouring lane.

<span id="page-83-4"></span>lane.The road marking is associated to the ego lane and the 1st left

lane.The road marking is associated to the ego lane and the 1st right

kTensionCableSystem 0x04 The road boundary is a tension cable system.

neighbouring lane.The road marking is associated to the 1st lane and

neighbouring lane.The road marking is associated to the 1st lane and

4

the 2nd left neighbouring lane.

the 2nd right neighbouring lane.

kLeft1Left2Lane 0x05 The road boundary separates the 1st left lane from the 2nd left

kRight1Right2Lane 0x06 The road boundary separates the 1st right lane from the 2nd right

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-84-4"></span>RecognizedRoadBoundariesStatus [RecognizedStatus](#page-44-4) (optional)

<span id="page-84-5"></span>RoadSurfaceClassificationTypeConfidence [ProbabilityPercentage](#page-54-5)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

85 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kLeft2Lane 0x07 The road marking is on the 2nd left neighbouring lane. kRight2Lane 0x08 The road marking is on the 2nd right neighbouring lane. kLeftRoadEdge 0x09 The road boundary limits at the outer edge of the leftmost lane. kRightRoadEdge 0x0A The road boundary limits at the outer edge of the rightmost lane.

kUnknown 0x0B The road object lane association is unknown.

*Subelements* RecognisedRoadBoundariesCapability uint16\_t (optional)

*Description* Represents the road boundaries Information.

NumberOfValidRoadBoundaries uint16\_t RoadBoundaryList [RoadBoundaryVector](#page-95-4)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-84-0"></span>**9.1.3.18 RoadBoundaries**

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-84-3"></span>**[SWS\_ADI\_00318]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-84-1"></span>**9.1.3.19 RoadSurfaceClassification**

*Name* RoadSurfaceClassification

*Subelements* SurfaceType RoadSurfaceType

*Description* Represents the road suface type and probability.

<span id="page-84-2"></span>**[SWS\_ADI\_00317]**{DRAFT} d

*Name* RoadBoundaries *Kind* STRUCTURE

<span id="page-85-0"></span>**9.1.3.20 SignState**

<span id="page-85-3"></span>**[SWS\_ADI\_00319]**{DRAFT} d

<span id="page-85-8"></span>*Name* SignState

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-85-4"></span>**[SWS\_ADI\_00320]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-85-5"></span>**[SWS\_ADI\_00321]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*Derived from* -

*Kind* TYPE\_REFERENCE

*Description* To provides the state of the sign. *Range / Symbol Limit Description*

<span id="page-85-1"></span>**9.1.3.21 RoadSurfaceClassificationsVector**

<span id="page-85-7"></span>*Name* RoadSurfaceClassificationsVector

*Subelements* [RoadSurfaceClassification](#page-84-5)

*Description* Represents a list of Road Surface.

<span id="page-85-2"></span>**9.1.3.22 RoadSurfaceConditionClassification**

*Name* RoadSurfaceConditionClassification

*Subelements* RoadConditionType [RoadConditionClassificationType](#page-77-4)

*Description* Represents the road suface condition and probability.

kStatic 0x00 The message sign is not a variable message sign. kVariable 0x01 The message sign is a variable message sign.

kFullOutOfService 0x03 The message sign is full out of service. kPartlyOutOfService 0x04 Part of the message sign is out of service.

kOutOfView 0x05 The message sign has rotated. kUnknown 0x06 The sign state is unknown.

kSwitchedOff 0x02 The message sign is a variable message sign which is switched off.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

86 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-85-6"></span>RoadSurfaceConditionClassificationTypeConfidence [ProbabilityPercentage](#page-54-5)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-86-6"></span>NumberOfValidRoadSurfaceClassifications uint8\_t

[RoadSurfaceConditionClassificationsVector](#page-86-7)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

87 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

RoadSurfaceRoughness float (optional)

ValidRoadSurfaceConditionClassifications

TrackQuality uint\_16 (optional)

*Description* Represents the road suface Information.

ValidRoadSurfaceClassifications [RoadSurfaceClassificationsVector](#page-85-7)

NumberOfValidRoadSurfaceConditionClassifications uint8\_t (optional)

PMOMeasurementStatusObjectLevel [MeasurementStatus](#page-59-7) (optional)

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-86-3"></span>**[SWS\_ADI\_00322]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-86-4"></span>**[SWS\_ADI\_00323]**{DRAFT} d

*Name* RoadSurface *Kind* STRUCTURE *Subelements* RoadType [RoadType](#page-76-5)

*Derived from* -

<span id="page-86-1"></span>**9.1.3.24 RoadSurface**

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-86-2"></span>**9.1.3.25 ColourValueVector**

<span id="page-86-5"></span>**[SWS\_ADI\_00324]**{DRAFT} d

<span id="page-86-0"></span>**9.1.3.23 RoadSurfaceConditionClassificationsVector**

<span id="page-86-7"></span>*Name* RoadSurfaceConditionClassificationsVector

*Subelements* [RoadSurfaceConditionClassification](#page-85-6)

*Description* Represents a list of Road Surface condition.

<span id="page-87-4"></span>*Name* ColourValueVector

<span id="page-87-0"></span>**9.1.3.26 RoadMarkingClassification**

*Name* RoadMarkingClassification

*Subelements* ROMarkingType [RoadMarkingType](#page-77-5)

*Description* Represents the road marking type Information.

<span id="page-87-2"></span>**[SWS\_ADI\_00325]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-87-3"></span>**[SWS\_ADI\_00326]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Derived from* -

<span id="page-87-1"></span>**9.1.3.27 RoadMarkingClassificationVector**

*Name* RoadMarkingClassificationVector

*Subelements* [RoadMarkingClassification](#page-87-5)

*Description* Represents a list of Road Marking type.

*Kind* STRUCTURE

*Description* Represents a list of Colour Value.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

ArrowOrientation float (optional) ArrowDirect [ArrowDirection](#page-78-2) (optional)

<span id="page-87-6"></span>ColourTone [ColourTone](#page-81-4) (optional)

<span id="page-87-5"></span>RoadMarkingTypeConfidence [ProbabilityPercentage](#page-54-5)

NumberOfValidSignClassifications uint8\_t (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

88 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

RoadObjectLaneAssociation [RoadObjectLaneAssociation](#page-83-4) (optional) RoadObjectLaneAssociationConfidence [ProbabilityPercentage](#page-54-5) (optional)

ValidSignClassificationsList [ValidSignClassificationVector](#page-96-7) (optional)

*Kind* VECTOR *Subelements* float *Derived from* -

<span id="page-88-0"></span>**9.1.3.28 RoadMarkingsInformation**

*Name* RoadMarkingsInformation

*Subelements* NumberOfValidRoadMarkingClassifications uint8\_t

<span id="page-88-7"></span><span id="page-88-6"></span>ConnectionId uint8\_t

*Description* Represents a list of Road marking connection information.

*Description* Represents the road marking connection information.

*Description* Represents the road marking type Information.

<span id="page-88-8"></span>ValidRoadMarkingClassificationsList [RoadMarkingClassificationVector](#page-87-6)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_-](#page-30-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_-](#page-30-0)*

89 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-88-3"></span>**[SWS\_ADI\_00327]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-88-1"></span>**9.1.3.29 ValidConnection**

*Derived from* -

*[00014\)](#page-30-0)*

*[00014\)](#page-30-0)*

<span id="page-88-4"></span>**[SWS\_ADI\_00328]**{DRAFT} d

*Name* ValidConnection *Kind* STRUCTURE

<span id="page-88-2"></span>**9.1.3.30 ValidConnectionVector**

*Name* ValidConnectionVector

*Subelements* [ValidConnection](#page-88-6)

<span id="page-88-5"></span>**[SWS\_ADI\_00329]**{DRAFT} d

*Kind* VECTOR

*Derived from* -

*Subelements* Type [ConnectionType](#page-80-6)

<span id="page-89-0"></span>**9.1.3.31 ValidPolynomial**

*Derived from* -

*[00014\)](#page-30-0)*

*[00014\)](#page-30-0)*

<span id="page-89-3"></span>**[SWS\_ADI\_00330]**{DRAFT} d

*Name* ValidPolynomial *Kind* STRUCTURE

*Subelements* PolynomialCoefficientY [PolynomialCoefficient](#page-80-7)

*Description* Represents the Polynomial Information.

<span id="page-89-1"></span>**9.1.3.32 SupportedDataRangeVector**

*Name* SupportedDataRangeVector

*Description* Represents a list of supported data range information.

*Subelements* [SupportedDataRange](#page-96-8)

<span id="page-89-4"></span>**[SWS\_ADI\_00331]**{DRAFT} d

*Kind* VECTOR

<span id="page-89-2"></span>**9.1.3.33 ValidPolynomialVector**

<span id="page-89-5"></span>**[SWS\_ADI\_00332]**{DRAFT} d

*Derived from* -

<span id="page-89-7"></span>PolynomialCoefficientZ [PolynomialCoefficient](#page-80-7)

WidthPolynomialsConfidence [ProbabilityPercentage](#page-54-5) (optional)

HeightPolynomialConfidence [ProbabilityPercentage](#page-54-5) (optional)

PolynomialYError float (optional) PolynomialZError float (optional) PolynomialRange [PolynomialRangeX](#page-81-5) WidthPolynomial float (optional) WidthPolynomialError float (optional)

HeightPolynomial float (optional) HeightPolynomialError float (optional)

NumberOfValidDataRanges uint8\_t (optional)

<span id="page-89-6"></span>DataRangeList [SupportedDataRangeVector](#page-89-6) (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_-](#page-30-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_-](#page-30-0)*

90 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-90-4"></span>*Name* ValidPolynomialVector

*Subelements* [ValidPolynomial](#page-89-7)

*Description* Represents a list of polynomials information.

*Subelements* NumberOfValidConnections uint8\_t

*Description* Represents the Polynomials related Information.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_-](#page-30-0)*

<span id="page-90-6"></span>ValidConnectionList [ValidConnectionVector](#page-88-7)

ValidPolynomialsList [ValidPolynomialVector](#page-90-4)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_-](#page-30-0)*

VertexPointConfidence [VertexPointConfidence](#page-82-6) (optional)

WidthVertexConfidence [ProbabilityPercentage](#page-54-5) (optional)

HeightVertexConfidence [ProbabilityPercentage](#page-54-5) (optional)

91 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

NumberOfValidPolynomials uint8\_t

<span id="page-90-5"></span>VertexPointError [Point3DError](#page-48-7)

WidthVertex float (optional) WidthVertexError float (optional)

HeightVertex float (optional) HeightVertexError float (optional)

*Description* Represents the vertex point Information.

*Kind* VECTOR

*Derived from* -

<span id="page-90-0"></span>**9.1.3.34 Polynomials**

<span id="page-90-2"></span>**[SWS\_ADI\_00333]**{DRAFT} d

*Derived from* -

<span id="page-90-1"></span>**9.1.3.35 ValidVertice**

<span id="page-90-3"></span>**[SWS\_ADI\_00334]**{DRAFT} d

*Derived from* -

*Name* ValidVertice *Kind* STRUCTURE *Subelements* VertexPoint [Point3D](#page-48-6)

*Name* Polynomials *Kind* STRUCTURE

*[00014\)](#page-30-0)*

*[00014\)](#page-30-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_-](#page-30-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_-](#page-30-0)*

<span id="page-91-8"></span><span id="page-91-7"></span>ValidVerticesList [ValidVerticeVector](#page-91-6)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_-](#page-30-0)*

92 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*[00014\)](#page-30-0)*

*[00014\)](#page-30-0)*

<span id="page-91-0"></span>**9.1.3.36 ValidVerticeVector**

<span id="page-91-3"></span>**[SWS\_ADI\_00335]**{DRAFT} d

*Derived from* -

<span id="page-91-1"></span>**9.1.3.37 ValidPolyline**

*Derived from* -

<span id="page-91-2"></span>**9.1.3.38 ValidPolylineVector**

<span id="page-91-5"></span>**[SWS\_ADI\_00337]**{DRAFT} d

*Kind* VECTOR *Subelements* [ValidPolyline](#page-91-7)

*Derived from* -

*[00014\)](#page-30-0)*

*Name* ValidPolylineVector

*[RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-91-4"></span>**[SWS\_ADI\_00336]**{DRAFT} d

*Name* ValidPolyline *Kind* STRUCTURE

*Subelements* NumberOfValidVertices uint8\_t

*Description* Represents the Polyline related Information.

*Description* Represents a list of Polyline information.

<span id="page-91-6"></span>*Name* ValidVerticeVector *Kind* VECTOR *Subelements* [ValidVertice](#page-90-5)

*Description* Represents a list of vertex points information.

<span id="page-92-0"></span>**9.1.3.39 Polylines**

<span id="page-92-3"></span>**[SWS\_ADI\_00338]**{DRAFT} d

*Name* Polylines *Kind* STRUCTURE

*Derived from* -

<span id="page-92-1"></span>**9.1.3.40 RoadMarking**

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-92-2"></span>**9.1.3.41 RoadMarkingVector**

<span id="page-92-5"></span>**[SWS\_ADI\_00340]**{DRAFT} d

*Kind* VECTOR *Subelements* [RoadMarking](#page-92-7)

*Derived from* -

<span id="page-92-8"></span>*Name* RoadMarkingVector

<span id="page-92-4"></span>**[SWS\_ADI\_00339]**{DRAFT} d

*Name* RoadMarking *Kind* STRUCTURE

*[RS\\_ADI\\_00014\)](#page-30-0)*

*Subelements* NumberOfValidConnections uint8\_t

*Description* Represents the Polylines Information.

*Subelements* RoadMarkingsStatus [ObjectStatus](#page-67-4)

*Description* Represents the road marking Information.

*Description* Represents a list of road marking object information.

<span id="page-92-6"></span>ValidConnectionList [ValidConnectionVector](#page-88-7)

ValidPolylinesList [ValidPolylineVector](#page-91-8)

NumberOfValidPolylines uint8\_t

InterpolationMethod [PolylineInterpolationMethod](#page-82-7)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0)*

<span id="page-92-7"></span>RoadMarkingsInformation [RoadMarkingsInformation](#page-88-8) RoadMarkingsPolynomials [Polynomials](#page-90-6) (optional) RoadMarkingsPolylines [Polylines](#page-92-6) (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

93 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-93-6"></span>RecognizedRoadMarkingsStatus [RecognizedStatus](#page-44-4) (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-93-7"></span>RoadBoundaryTypeConfidence [ProbabilityPercentage](#page-54-5) RoadObjectLaneAssociation [RoadObjectLaneAssociation](#page-83-4) RoadObjectLaneAssociationConfidence [ProbabilityPercentage](#page-54-5)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

94 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

ColourTone [ColourTone](#page-81-4) (optional)

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-93-0"></span>**9.1.3.42 RoadMarkings**

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-93-4"></span>**[SWS\_ADI\_00342]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-93-5"></span>**[SWS\_ADI\_00343]**{DRAFT} d

*Kind* STRUCTURE

<span id="page-93-3"></span>**[SWS\_ADI\_00341]**{DRAFT} d

*Name* RoadMarkings *Kind* STRUCTURE

*Subelements* RecognizedRoadMarkingsCapability uint8\_t (optional)

*Description* Represents the road marking Information.

<span id="page-93-1"></span>**9.1.3.43 ValidRoadBoundaryClassification**

*Name* ValidRoadBoundaryClassification

*Subelements* RoadBoundaryType [RoadBoundaryType](#page-83-5)

*Description* Represents the road boundary type Information.

<span id="page-93-2"></span>**9.1.3.44 ValidRoadBoundaryClassificationVector**

NumberOfValidRoadMarkings uint16\_t ValidRoadMarkings [RoadMarkingVector](#page-92-8)

<span id="page-94-6"></span>*Name* ValidRoadBoundaryClassificationVector

*Subelements* [ValidRoadBoundaryClassification](#page-93-7)

*Description* Represents a list of road boundary type object information.

*Subelements* NumberOfValidRoadBoundaryClassifications uint8\_t

*Description* Represents the road boundary type Information.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-94-8"></span>RoadBoundariesInformation [RoadBoundariesInformation](#page-94-7)

RoadBoundariesPolynomials [Polynomials](#page-90-6) (optional) RoadBoundariesPolylines [Polylines](#page-92-6) (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

95 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-94-7"></span>ValidRoadBoundaryClassificationsList [ValidRoadBoundaryClassificationVector](#page-94-6)

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-94-3"></span>**[SWS\_ADI\_00344]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-94-1"></span>**9.1.3.46 ValidRoadBoundary**

<span id="page-94-4"></span>**[SWS\_ADI\_00345]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-94-2"></span>**9.1.3.47 RoadBoundaryVector**

<span id="page-94-5"></span>**[SWS\_ADI\_00346]**{DRAFT} d

*Name* ValidRoadBoundary *Kind* STRUCTURE

*Subelements* RoadBoundariesStatus [ObjectStatus](#page-67-4)

*Description* Represents the road boundary Information.

<span id="page-94-0"></span>**9.1.3.45 RoadBoundariesInformation**

*Name* RoadBoundariesInformation

*Derived from* -

<span id="page-95-4"></span>*Name* RoadBoundaryVector

*Subelements* [ValidRoadBoundary](#page-94-8)

*Description* Represents a list of road boundary object information.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Description* To provide the information of the polynomial axis for Supported data range x {begin, end}.

kY 0x00 The signal Supported data range x {begin, end} corresponds to Y-axis

kZ 0x01 The signal Supported data range x {begin, end} corresponds to Z-axis

kYAndZ 0x02 The signal Supported data range x {begin, end} corresponds to both

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-95-5"></span>SignClassificationTypeConfidence [ProbabilityPercentage](#page-54-5) (optional)

*Subelements* SignClassificationType [SignClassificationType](#page-79-4) (optional)

SignValue float (optional)

*Description* Represents the sign Classification Information.

SignState [SignState](#page-85-8) (optional)

SignValueUnit [SignValueUnit](#page-79-5) (optional)

96 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-95-6"></span>polynomial line of Polynomial coefficient y {c0, c1, c2, c3}.

polynomial line of Polynomial coefficient z {c0, c1, c2, c3}.

Y-axis polynomial line of Polynomial coefficient z {c0, c1, c2, c3} and Z-axis polynomial line of Polynomial coefficient z {c0, c1, c2, c3}.

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Derived from* -

<span id="page-95-0"></span>**9.1.3.48 SupportedAxis**

<span id="page-95-2"></span>**[SWS\_ADI\_00347]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-95-1"></span>**9.1.3.49 SignClassification**

<span id="page-95-3"></span>**[SWS\_ADI\_00348]**{DRAFT} d

*Derived from* -

*Name* SignClassification *Kind* STRUCTURE

*Name* SupportedAxis *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

kUnknown 0x03 Unknown.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

97 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-96-4"></span>**[SWS\_ADI\_00349]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-96-1"></span>**9.1.3.51 SupportedDataRange**

*Name* SupportedDataRange

*Description* Supported data range info.

<span id="page-96-2"></span>**9.1.4 Static Objects Interface Definition**

<span id="page-96-3"></span>**9.1.4.1 GeneralLandmarkClassificationType**

*Subelements* SupportedDataRangeX [SupportedDataRangeX](#page-82-8)

<span id="page-96-8"></span>SupportedAxis [SupportedAxis](#page-95-6)

This section lists all the data types used in Static object interface.

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-96-6"></span>**[SWS\_ADI\_00401]**{DRAFT} d

<span id="page-96-5"></span>**[SWS\_ADI\_00350]**{DRAFT} d

*Derived from* -

*Derived from* -

<span id="page-96-0"></span>**9.1.3.50 ValidSignClassificationVector**

<span id="page-96-7"></span>*Name* ValidSignClassificationVector

*Description* Represents a list of Sign Classification.

*Subelements* [SignClassification](#page-95-5)

<span id="page-97-2"></span>*Name* GeneralLandmarkClassificationType

*Description* Classification of the general landmark. *Range / Symbol Limit Description*

kBridge 0x00 Bridge as general landmark. kBeacon 0x01 Beacon as general landmark. kCone 0x02 Cone as general landmark. kBarrel 0x03 TBarrel as general landmark. kGuidePost 0x04 Guide post as general landmark. kLampPost 0x05 Lamp post as general landmark. kVerticalStructure 0x06 Vertical structure as general landmark. kOverheadObject 0x07 Overhead object as general landmark. kRectangularStructure 0x08 Rectangular structure as general landmark.

kTunnel 0x09 Tunnel as general landmark. kReflector 0x0A Reflector as general landmark. kUnknown 0x0B The landmark class is unknown.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Kind* TYPE\_REFERENCE

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-97-0"></span>**9.1.4.2 SignGeometry**

<span id="page-97-1"></span>**[SWS\_ADI\_00402]**{DRAFT} d

<span id="page-97-3"></span>*Name* SignGeometry *Kind* TYPE\_REFERENCE

*Description* The shape of the sign.

*Range / Symbol Limit Description*

kCircle 0x00 Circle shape as sign geometry.

kSquare 0x03 Square shape as sign geometry. kPole 0x04 Pole shape as sign geometry. kRectangle 0x05 Rectangle shape as sign geometry. kPlate 0x06 Plate with multiple traffic information. kDiamond 0x07 Diamond shape as sign geometry.

kOctagon 0x0A Octagon shape as sign geometry. kUnknown 0x0B The sign geometry is unknown.

kArrowLeft 0x08 Arrow left five edge shape as sign geometry. kArrowRight 0x09 Arrow right five edge shape as sign geometry.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

98 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kTriangleTop 0x01 Triangle with tip pointing downwards as sign geometry. kTriangleDown 0x02 Triangle with tip pointing upwards as sign geometry.

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-98-0"></span>**9.1.4.3 TrafficSignsInformation**

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-98-1"></span>**9.1.4.4 TrafficLightsInformation**

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-98-5"></span>**[SWS\_ADI\_00405]**{DRAFT} d

*Derived from* uint8\_t

*Name* TrafficLightsInformation

*Subelements* NumberOfValidStructureLightClassifications uint8\_t

*Description* Represents the traffic light Information.

<span id="page-98-2"></span>**9.1.4.5 LaneRelevanceClassificationType**

*Name* LaneRelevanceClassificationType

*Range / Symbol Limit Description*

*Kind* TYPE\_REFERENCE

<span id="page-98-8"></span>ValidStructureLightClassificationsList

[ValidStructureLightClassificationsVector](#page-117-5)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Description* Information if the sign is relevant for the ego-vehicle's lane, the nearest lane to the

kNextLaneLeft 0x01 Relevant for the next lane to the ego-vehicle on the left site.

<span id="page-98-6"></span>5

99 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

ego-vehicle or other relevant lanes.

kOnTrack 0x00 Relevant on track of ego-vehicle.

<span id="page-98-4"></span>**[SWS\_ADI\_00404]**{DRAFT} d

*Derived from* -

*Name* TrafficSignsInformation

*Subelements* NumberOfValidSignClassifications uint8\_t

*Description* Represents the traffic sign Information.

<span id="page-98-7"></span>ValidMainSignClassificationsList [ValidMainSignClassificationVector](#page-116-6)

ValidLaneRelevanceClassificationList [ValidLaneRelevanceClassificationVector](#page-116-7)

NumberOfValidLaneRelevanceClassifications uint8\_t

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-98-3"></span>**[SWS\_ADI\_00403]**{DRAFT} d

*Derived from* -

4

kNextLaneRight 0x02 Relevant for the next lane to the ego-vehicle on the right site. kNextNextLaneLeft 0x03 Relevant for the second next lane to the ego-vehicle on the left site. kNextNextLaneRight 0x04 Relevant for the second next lane to the ego-vehicle on the right site.

kAllLanes 0x09 Relevant for all lanes, lane to the right and left site and on track.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-99-5"></span>5

100 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kOnTrackAndNextLaneLeft 0x05 Relevant on track of ego-vehicle and the next left lane. kOnTrackAndNextLaneRight 0x06 Relevant on track of ego-vehicle and the next right lane.

kMostLeftLane 0x07 Relevant for the leftest lane. kMostRightLane 0x08 Relevant for the rightest lane.

kOtherLane 0x0A Relevant for another far lane. kUnknown 0x0B The lane relevance is unknown.

<span id="page-99-0"></span>**9.1.4.6 SupplementarySignClassificationType**

<span id="page-99-4"></span>*Name* SupplementarySignClassificationType

*Range / Symbol Limit Description* kValidInformationBegin 0x00 Begin of valid zone. kValidInformationEnd 0x01 End of valid zone. kFrost 0x02 Frost sign. kWetRoad 0x03 Wet road sign. kDistance 0x04 Distance information. kLimitation 0x05 Limitation information.

kUnknown 0x06 Supplementary Sign type is unknown.

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-99-2"></span>**[SWS\_ADI\_00406]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-99-1"></span>**9.1.4.7 RelativePosition**

<span id="page-99-3"></span>**[SWS\_ADI\_00407]**{DRAFT} d

*Derived from* uint8\_t

*Name* RelativePosition *Kind* TYPE\_REFERENCE

*Kind* TYPE\_REFERENCE

*Description* The type of the sign.

4

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-100-5"></span>5

101 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Description* The relative position of the supplemental sign w.r.t. its main sign.

kAbove 0x00 Supplementary sign is above the main sign.

kBelow 0x02 Supplementary sign is below the main sign. kRight 0x03 Supplementary sign is right of the main sign.

kLeft 0x01 Message sign is full out of service.

kUnknown 0x04 Relative position is unknown.

*Range / Symbol Limit Description*

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-100-2"></span>**[SWS\_ADI\_00408]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-100-1"></span>**9.1.4.9 ColourClassificationType**

*Name* ColourClassificationType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

kRed 0x00 The spot colour is red. kYellow 0x01 The spot colour is yellow. kGreen 0x02 The spot colour is green. kWhite 0x03 The spot colour is white.

*Description* Colour of light spot.

<span id="page-100-3"></span>**[SWS\_ADI\_00409]**{DRAFT} d

*Derived from* uint8\_t

<span id="page-100-0"></span>**9.1.4.8 StructureLightClassificationType**

<span id="page-100-4"></span>*Name* StructureLightClassificationType

*Range / Symbol Limit Description*

*Description* The traffic light can have different shapes.

kDogHouse 0x02 Multi light sources. kUnknown 0x03 Structure is unknown.

kVertical3 0x00 Three light sources vertical. kHorizontal3 0x01 Three light sources horizontal.

*Kind* TYPE\_REFERENCE

4

<span id="page-101-5"></span><span id="page-101-4"></span>LandmarkTypelist [ValidGeneralLandmarkClassificationVector](#page-102-4)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

kUnknown 0x04 The spot colour is unknown.

<span id="page-101-0"></span>**9.1.4.10 GeneralLandmarksInformation**

*Name* GeneralLandmarksInformation

<span id="page-101-3"></span>**[SWS\_ADI\_00414]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-101-2"></span>**[SWS\_ADI\_00411]**{DRAFT} d

*Derived from* uint8\_t *Description* The light's shape.

<span id="page-101-1"></span>**9.1.4.11 LightShapeClassificationType**

*Name* LightShapeClassificationType

*Range / Symbol Limit Description*

kNoShape 0x00 No additional shape. kArrowStraightAhead 0x01 Arrow straight ahead shape.

kArrowDiagLeft 0x03 Arrow diagonal left shape.

kArrowDiagRight 0x06 Arrow diagonal right shape.

kArrowLeftRight 0x08 Arrow left and arrow right shape.

kArrowStraightAheadLeft 0x04 Arrow straight ahead and arrow left shape.

kArrowStraightAheadRight 0x07 Arrow straight ahead and arrow right shape.

5

102 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kArrowLeft 0x02 Arrow left shape.

kArrowRight 0x05 Arrow right shape.

kArrowDown 0x09 Arrow down shape. kArrowDownLeft 0x0A Arrow U-turn left shape. kArrowDownRight 0x0B Arrow U-turn right shape.

kCross 0x0C Cross figure. kPedestrian 0x0D Pedestrian figure.

*Kind* TYPE\_REFERENCE

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Subelements* NumberOfValidGeneralLandmarkClassifications uint8\_t

*Description* Represents the ladmark type certainty Information.

4

kCountdownSecond 0x12 Countdown in seconds figure.Signal Light shape value contains the value in s. kCountdownPercent 0x13 Countdown in percent figure. Signal Light shape value contains the value in %.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-102-4"></span>5

103 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kWalk 0x0E Text walk figure. kDontWalk 0x0F Text don't walk figure. kBicycle 0x10 Bicycle figure.

kTram 0x14 Tram figure. kBus 0x15 Bus figure.

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-102-2"></span>**[SWS\_ADI\_00410]**{DRAFT} d

*Derived from* uint8\_t *Description* The light's mode.

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-102-3"></span>**[SWS\_ADI\_00413]**{DRAFT} d

*Kind* VECTOR

*Derived from* -

<span id="page-102-0"></span>**9.1.4.12 LightModeClassificationType**

<span id="page-102-5"></span>*Name* LightModeClassificationType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

kContinuous 0x00 Light source is continuous on. kBlinking 0x01 One light source is blinking kTurnedOff 0x02 Light source is turned off. kCounting 0x03 Light source with counting. kUnknown 0x04 Light Mode type is unknown.

<span id="page-102-1"></span>**9.1.4.13 ValidGeneralLandmarkClassificationVector**

*Name* ValidGeneralLandmarkClassificationVector

*Subelements* [GeneralLandmarkClassification](#page-103-6)

kBusAndTram 0x16 Bus and Tram figure. kUnknown 0x17 The light shape is unknown.

kPedestrianAndBicycle 0x11 Pedestrian and bicycle figure.

4

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-103-6"></span>LandmarkClassProbability [ProbabilityPercentage](#page-54-5)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Subelements* GeneralLandMarkType [GeneralLandmarkClassificationType](#page-97-2)

<span id="page-103-7"></span>PositionError [Point3DError](#page-48-7)

Orientation [Orientation3D](#page-49-7) (optional)

OrientationError [Orientation3DError](#page-49-8) (optional) ReferencePoint [ReferencePoint](#page-60-2) (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

104 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Description* Represents the general landmark type and probability.

*Description* Represents a list of Landmark type.

<span id="page-103-0"></span>**9.1.4.14 GeneralLandmarkClassification**

*Name* GeneralLandmarkClassification

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-103-3"></span>**[SWS\_ADI\_00412]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-103-4"></span>**[SWS\_ADI\_00415]**{DRAFT} d

*Derived from* -

<span id="page-103-2"></span>**9.1.4.16 BoundingBox**

<span id="page-103-5"></span>**[SWS\_ADI\_00416]**{DRAFT} d

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Kind* STRUCTURE *Subelements* Position [Point3D](#page-48-6)

<span id="page-103-1"></span>**9.1.4.15 GeneralLandmarksPosition**

*Name* GeneralLandmarksPosition

*Description* Represents the landmark position.

*Name* BoundingBox *Kind* STRUCTURE

*Derived from* -

<span id="page-104-0"></span>**9.1.4.17 GeneralLandmark**

<span id="page-104-3"></span>**[SWS\_ADI\_00417]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-104-1"></span>**9.1.4.18 GeneralLandmarkVector**

<span id="page-104-8"></span>*Name* GeneralLandmarkVector

*Description* Represents a list of Landmark.

*Subelements* [GeneralLandmark](#page-104-7)

<span id="page-104-4"></span>**[SWS\_ADI\_00418]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-104-2"></span>**9.1.4.19 GeneralLandmarks**

<span id="page-104-5"></span>**[SWS\_ADI\_00419]**{DRAFT} d

*Derived from* -

*Name* GeneralLandmark *Kind* STRUCTURE

*Subelements* GeneralLandmarksStatus [ObjectStatus](#page-67-4)

*Description* Represents the landmark Information.

*Subelements* BoxDimension [DimensionBox](#page-62-4)

<span id="page-104-6"></span>BoxError [DimensionBoxError](#page-62-5) (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Description* Represents the bounding box information of the static objects. This is only for camera

<span id="page-104-7"></span>LandmarksInformation [GeneralLandmarksInformation](#page-101-4) GeneralLandmarksPos [GeneralLandmarksPosition](#page-103-7) GeneralLandmarksBoundingBox [BoundingBox](#page-104-6) (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

105 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Name* GeneralLandmarks *Kind* STRUCTURE

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-105-2"></span>**[SWS\_ADI\_00420]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-105-1"></span>**9.1.4.21 MainSignClassification**

*Kind* STRUCTURE

*Name* MainSignClassification

<span id="page-105-3"></span>**[SWS\_ADI\_00421]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-105-0"></span>**9.1.4.20 LaneRelevanceClassification**

*Name* LaneRelevanceClassification

*Subelements* RecognisedGeneralLandmarksCapability uint16\_t (optional)

*Description* Represents the general landmarks Information.

NumberOfValidGeneralLandmarks uint16\_t GeneralLandmarksList [GeneralLandmarkVector](#page-104-8)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Subelements* LaneRelevanceClassificationType [LaneRelevanceClassificationType](#page-98-6)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-105-5"></span>SignClassificationTypeConfidence [ProbabilityPercentage](#page-54-5)

*Description* Represents the main sign lane relevance classification Information.

*Subelements* MainSignClassificationType [SignClassificationType](#page-79-4)

MSignUnit [SignValueUnit](#page-79-5) SignState [SignState](#page-85-8)

MSignGeometry [SignGeometry](#page-97-3) (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

106 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

SignValue float

*Description* Represents the main sign Information.

<span id="page-105-4"></span>RecognizedGeneralLandmarksStatus [RecognizedStatus](#page-44-4) (optional)

<span id="page-105-6"></span>LaneRelevanceClassificationTypeConfidence [ProbabilityPercentage](#page-54-5)

<span id="page-106-0"></span>**9.1.4.22 TrafficSignsPosition**

<span id="page-106-3"></span>**[SWS\_ADI\_00422]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-106-1"></span>**9.1.4.23 SubObjectStatus**

<span id="page-106-4"></span>**[SWS\_ADI\_00423]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-106-5"></span>**[SWS\_ADI\_00424]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*Name* SubObjectStatus *Kind* STRUCTURE

*Name* TrafficSignsPosition *Kind* STRUCTURE *Subelements* Position [Point3D](#page-48-6)

*Description* Represents the main sign position.

<span id="page-106-8"></span>PositionError [Point3DError](#page-48-7)

*Subelements* ExistenceProbabilityObjectLevel [ProbabilityPercentage](#page-54-5)

TrackQuality uint\_16 (optional)

<span id="page-106-6"></span>Age uint\_64

*Description* Represents the dynamics of the static object.

<span id="page-106-2"></span>**9.1.4.24 TrafficSignsSupplementarySignsInformation**

*Name* TrafficSignsSupplementarySignsInformation

*Subelements* NumberOfValidSupplementarySignClassifications uint8\_t

*Description* Represents the Supplementary sign type Information.

<span id="page-106-7"></span>ValidSupplementarySignClassifications

[ValidSupplementarySignClassificationVector](#page-116-8)

107 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

NumberOfValidObservationsObjectLevel uint\_32 (optional) ValidObservations [ValidObservationVector](#page-73-4) (optional)

MeasurementStatusObjectLevel [MeasurementStatus](#page-59-7)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Subelements* SupplementarySignClassificationType [SupplementarySignClassificationType](#page-99-4)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-107-7"></span>5

108 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-107-8"></span>SupplementarySignClassificationTypeConfidence [ProbabilityPercentage](#page-54-5)

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-107-3"></span>**[SWS\_ADI\_00425]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-107-4"></span>**[SWS\_ADI\_00426]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-107-5"></span>**[SWS\_ADI\_00427]**{DRAFT} d

*Kind* STRUCTURE

<span id="page-107-2"></span>**9.1.4.27 TrafficSignsSupplementarySign**

*Name* TrafficSignsSupplementarySign

*Kind* STRUCTURE

<span id="page-107-0"></span>**9.1.4.25 SupplementarySignClassification**

*Name* SupplementarySignClassification

SSignValue float

*Description* Represents the Supplementary sign Information.

<span id="page-107-1"></span>**9.1.4.26 TrafficSignsSupplementarySignsPosition**

*Name* TrafficSignsSupplementarySignsPosition

*Subelements* SSRelativePosition [RelativePosition](#page-99-5)

<span id="page-107-6"></span>RelativePosOrder uint\_8

*Description* Represents the Supplementary sign position Information.

SSignUnit [SignValueUnit](#page-79-5) SignState [SignState](#page-85-8)

4

[TrafficSignsSupplementarySignsInformation](#page-106-7) TrafficSignsSupplementarySignsColourTone [ColourTone](#page-81-4)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-108-7"></span>SSignList [TrafficSignsSupplementarySignVector](#page-108-6)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

109 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-108-6"></span>TrafficSignsSupplementarySignsPos [TrafficSignsSupplementarySignsPosition](#page-107-6)

TrafficSignsSupplementarySignsInformation

*Subelements* TrafficSignsSupplementarySignsStatus [SubObjectStatus](#page-106-6)

*Description* Represents the Supplementary sign Information.

<span id="page-108-0"></span>**9.1.4.28 TrafficSignsSupplementarySignVector**

*Name* TrafficSignsSupplementarySignVector

*Subelements* [TrafficSignsSupplementarySign](#page-107-7)

*Description* Represents a list of Supplementary sign.

<span id="page-108-1"></span>**9.1.4.29 TrafficSignsSupplementarySigns**

*Name* TrafficSignsSupplementarySigns

*Subelements* NumberOfValidTrafficSupplementarySigns uint8\_t

*Description* Represents the Supplementary signs Information.

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-108-3"></span>**[SWS\_ADI\_00428]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-108-4"></span>**[SWS\_ADI\_00429]**{DRAFT} d

*Derived from* -

<span id="page-108-2"></span>**9.1.4.30 TrafficSign**

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-108-5"></span>**[SWS\_ADI\_00430]**{DRAFT} d

*Derived from* -

*Name* TrafficSign *Kind* STRUCTURE

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-109-0"></span>**9.1.4.31 ValidTrafficSignVector**

*Name* ValidTrafficSignVector

*Description* Represents a list of traffic sign.

*Subelements* RecognisedTrafficSignsCapability uint16\_t (optional)

*Description* Represents the traffic sings Information.

NumberOfValidTrafficSigns uint16\_t TrafficSignsList [ValidTrafficSignVector](#page-109-5)

<span id="page-109-2"></span>**[SWS\_ADI\_00431]**{DRAFT} d

*Kind* VECTOR *Subelements* [TrafficSign](#page-109-4)

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-109-3"></span>**[SWS\_ADI\_00432]**{DRAFT} d

*Derived from* -

*Name* TrafficSigns *Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Derived from* -

<span id="page-109-1"></span>**9.1.4.32 TrafficSigns**

*Subelements* TrafficSignsStatus [ObjectStatus](#page-67-4)

*Description* Represents the traffic sign Information.

ColourTone [ColourTone](#page-81-4)

<span id="page-109-4"></span>TrafficSignsInformation [TrafficSignsInformation](#page-98-7)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-109-6"></span>RecognizedTrafficSignsStatus [RecognizedStatus](#page-44-4) (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

110 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-109-5"></span>TrafficSignsSupplementarySigns [TrafficSignsSupplementarySigns](#page-108-7)

TrafficSignsPosition [TrafficSignsPosition](#page-106-8)

<span id="page-110-0"></span>**9.1.4.33 StructureLightClassification**

*Name* StructureLightClassification

*Subelements* StructureLightClassificationType [StructureLightClassificationType](#page-100-4)

<span id="page-110-7"></span>PositionObjectLevelError [Point3DError](#page-48-7) Orientation [Orientation3D](#page-49-7) (optional)

OrientationError [Orientation3DError](#page-49-8) (optional) ReferencePoint [ReferencePoint](#page-60-2) (optional) MinimumVisibilityDistance uint16\_t

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-110-6"></span>ColourClassificationTypeConfidence [ProbabilityPercentage](#page-54-5)

111 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Description* Represents the traffic light type certainty Information.

<span id="page-110-8"></span>StructureLightClassificationTypeConfidence [ProbabilityPercentage](#page-54-5)

<span id="page-110-3"></span>**[SWS\_ADI\_00433]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-110-1"></span>**9.1.4.34 TrafficLightsPosition**

<span id="page-110-4"></span>**[SWS\_ADI\_00434]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-110-2"></span>**9.1.4.35 ColourClassification**

<span id="page-110-5"></span>**[SWS\_ADI\_00435]**{DRAFT} d

*Derived from* -

*Name* ColourClassification *Kind* STRUCTURE

*Subelements* ColourClassificationType [ColourClassificationType](#page-100-5)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Description* Represents the colour type and probability.

*Name* TrafficLightsPosition *Kind* STRUCTURE

*Subelements* PositionObjectLevel [Point3D](#page-48-6)

*Description* Represents the traffic light position.

<span id="page-111-0"></span>**9.1.4.36 ColourClassificationVector**

<span id="page-111-6"></span>*Name* ColourClassificationVector

*Subelements* [ColourClassification](#page-110-6)

*Description* Represents a list of colour type.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-111-8"></span>ValidColourClassificationVectorList [ColourClassificationVector](#page-111-6)

<span id="page-111-7"></span>LightModeClassificationTypeConfidence [ProbabilityPercentage](#page-54-5)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

112 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

ValidLightModeClassificationVectorList [LightModeClassificationVector](#page-112-6)

NumberOfValidLightModeClassifications uint8\_t

<span id="page-111-3"></span>**[SWS\_ADI\_00436]**{DRAFT} d

*Kind* VECTOR

<span id="page-111-1"></span>**9.1.4.37 TrafficLightsSpotsColour**

*Name* TrafficLightsSpotsColour

*Subelements* NumberOfValidColourClassifications uint8\_t

*Description* Represents the trafic light colour type certainty Information.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Subelements* LightModeClassificationType [LightModeClassificationType](#page-102-5)

*Description* Represents the traffic light mode type and probability.

<span id="page-111-4"></span>**[SWS\_ADI\_00437]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

<span id="page-111-2"></span>**9.1.4.38 LightModeClassification**

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Name* LightModeClassification

<span id="page-111-5"></span>**[SWS\_ADI\_00438]**{DRAFT} d

*Derived from* -

*Derived from* -

<span id="page-112-0"></span>**9.1.4.39 LightModeClassificationVector**

<span id="page-112-6"></span>*Name* LightModeClassificationVector

*Subelements* [LightModeClassification](#page-111-7)

*Description* Represents a list of traffic light mode type.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-112-8"></span>LightShapeClassificationTypeConfidence [ProbabilityPercentage](#page-54-5)

<span id="page-112-7"></span>ValidLightShapeClassificationList [LightShapeClassificationVector](#page-117-6)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

113 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Subelements* LightShapeClassificationType [LightShapeClassificationType](#page-101-5)

*Description* Represents the trafic light shape Information.

LightShapeValue uint8\_t (optional)

<span id="page-112-3"></span>**[SWS\_ADI\_00439]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-112-4"></span>**[SWS\_ADI\_00440]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-112-5"></span>**[SWS\_ADI\_00441]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-112-2"></span>**9.1.4.41 TrafficLightsSpotsInformation**

*Name* TrafficLightsSpotsInformation

*Subelements* NumberOfValidLightShapeClassifications uint8\_t

*Description* Represents the trafic light spot shape Information.

<span id="page-112-1"></span>**9.1.4.40 LightShapeClassification**

*Name* LightShapeClassification

*Derived from* -

<span id="page-113-0"></span>**9.1.4.42 TrafficLightsSpotsPosition**

*Name* TrafficLightsSpotsPosition

*Subelements* PositionObjectLevel [Point3D](#page-48-6)

*Description* Represents the Traffic Light Spot position.

*Subelements* TrafficLightsSpotsStatus [SubObjectStatus](#page-106-6)

*Description* Represents the traffic light sopt Information.

<span id="page-113-6"></span>PositionObjectLevelError [Point3DError](#page-48-7) (optional) NumberOfValidLaneRelevanceClassifications uint8\_t

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-113-7"></span>TrafficLightsSpotsInformation [TrafficLightsSpotsInformation](#page-112-7)

TrafficLightsSpotsColour [TrafficLightsSpotsColour](#page-111-8) TrafficLightsSpotsPosition [TrafficLightsSpotsPosition](#page-113-6)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

114 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

ValidLaneRelevanceClassificationList [ValidLaneRelevanceClassificationVector](#page-116-7)

<span id="page-113-3"></span>**[SWS\_ADI\_00442]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-113-1"></span>**9.1.4.43 TrafficLightSpot**

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-113-2"></span>**9.1.4.44 TrafficLightSpotVector**

<span id="page-113-8"></span>*Name* TrafficLightSpotVector

*Subelements* [TrafficLightSpot](#page-113-7)

*Description* Represents a list of traffic light spot.

<span id="page-113-5"></span>**[SWS\_ADI\_00444]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Derived from* -

<span id="page-113-4"></span>**[SWS\_ADI\_00443]**{DRAFT} d

*Name* TrafficLightSpot *Kind* STRUCTURE

<span id="page-114-6"></span>TotalNumberOfTrafficLightSpotsConfidence [ProbabilityPercentage](#page-54-5) (optional)

<span id="page-114-0"></span>**9.1.4.45 TrafficLightSpots**

<span id="page-114-3"></span>**[SWS\_ADI\_00445]**{DRAFT} d

*Derived from* -

<span id="page-114-1"></span>**9.1.4.46 TrafficLight**

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-114-4"></span>**[SWS\_ADI\_00446]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-114-2"></span>**9.1.4.47 ValidTrafficLightVector**

*Name* ValidTrafficLightVector

*Description* Represents a list of traffic light.

<span id="page-114-5"></span>**[SWS\_ADI\_00447]**{DRAFT} d

*Kind* VECTOR *Subelements* [TrafficLight](#page-114-7)

*Derived from* -

*Name* TrafficLight *Kind* STRUCTURE

*Subelements* TrafficLightsStatus [ObjectStatus](#page-67-4)

*Description* Represents the traffic light Information.

*Name* TrafficLightSpots *Kind* STRUCTURE

*Subelements* TotalNumberOfTrafficLightSpots uint8\_t (optional)

*Description* Represents the trafic light spots Information.

NumberOfValidTrafficLightSpots uint8\_t

ValidTrafficSLightSpotList [TrafficLightSpotVector](#page-113-8)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-114-7"></span>StructureLightsInformation [TrafficLightsInformation](#page-98-8)

TrafficLightsPosition [TrafficLightsPosition](#page-110-7) TrafficLightsBoundingBox [BoundingBox](#page-104-6) (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

115 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-114-8"></span>TrafficLightsSpots [TrafficLightSpots](#page-114-6)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-115-6"></span>RecognisedTrafficLightsStatus [RecognizedStatus](#page-44-4) (optional)

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-115-3"></span>**[SWS\_ADI\_00448]**{DRAFT} d

*Derived from* -

*Name* TrafficLights *Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-115-1"></span>**9.1.4.49 StaticObjectInterface**

*Name* StaticObjectInterface *Kind* STRUCTURE

<span id="page-115-4"></span>**[SWS\_ADI\_00449]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-115-5"></span>**[SWS\_ADI\_00450]**{DRAFT} d

*Subelements* RecognisedTrafficLightsCapability uint16\_t (optional)

*Description* Represents the traffic lights Information.

*Subelements* RoadObjectInterfaceHeader [InterfaceHeader](#page-52-7)

sensor.

<span id="page-115-2"></span>**9.1.4.50 ValidSupplementarySignClassificationVector**

NumberOfValidTrafficLights uint8\_t

TrafficLightList [ValidTrafficLightVector](#page-114-8)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-115-7"></span>StaticObjectGeneralLandmarks [GeneralLandmarks](#page-105-4) (optional)

StaticObjectTrafficSigns [TrafficSigns](#page-109-6) (optional) StaticObjectTrafficLights [TrafficLights](#page-115-6) (optional)

*Description* Represents the static object informaiton provided by a camera,lidar, radar or Ultrasonic

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

116 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-115-0"></span>**9.1.4.48 TrafficLights**

<span id="page-116-8"></span>*Name* ValidSupplementarySignClassificationVector

*Subelements* [SupplementarySignClassification](#page-107-8)

<span id="page-116-0"></span>**9.1.4.51 ValidMainSignClassificationVector**

<span id="page-116-6"></span>*Name* ValidMainSignClassificationVector

*Description* Represents a list of sign classification.

<span id="page-116-1"></span>**9.1.4.52 ValidLaneRelevanceClassificationVector**

<span id="page-116-7"></span>*Name* ValidLaneRelevanceClassificationVector

*Description* Represents a list of lane Revelance classification.

*Subelements* [LaneRelevanceClassification](#page-105-6)

*Subelements* [MainSignClassification](#page-105-5)

*Description* Represents a list of Supplementary sign classification.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

117 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-116-3"></span>**[SWS\_ADI\_00451]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-116-4"></span>**[SWS\_ADI\_00452]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-116-5"></span>**[SWS\_ADI\_00453]**{DRAFT} d

<span id="page-116-2"></span>**9.1.4.53 LightShapeClassificationVector**

*Derived from* -

*Derived from* -

*Derived from* -

<span id="page-117-6"></span>*Name* LightShapeClassificationVector

*Subelements* [LightShapeClassification](#page-112-8)

*Description* Represents the list of light shape classification

<span id="page-117-0"></span>**9.1.4.54 ValidStructureLightClassificationsVector**

<span id="page-117-5"></span>*Name* ValidStructureLightClassificationsVector

*Subelements* [StructureLightClassification](#page-110-8)

*Description* Represents the list of valid structure light classification

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

This section lists all the data types used in Camera feature and Ultrasonic feature

<span id="page-117-7"></span>5

118 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-117-3"></span>**[SWS\_ADI\_00454]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-117-1"></span>**9.1.5 Feature Level Interface Definition**

*Derived from* -

interfaces.

<span id="page-117-2"></span>**9.1.5.1 ShapeType**

<span id="page-117-4"></span>**[SWS\_ADI\_00601]**{DRAFT} d

*Name* ShapeType

*Derived from* uint8\_t

*Kind* TYPE\_REFERENCE

*Description* Classification of the general landmark. *Range / Symbol Limit Description* kPoint 0x00 Shape is a point.

kBox 0x01 Shape is a box (2 or 3 points). kEllipse 0x02 Shape is an ellipse (2 or 3 points). kPolygon 0x03 Shape is a polygon (3 or more points).

*Derived from* -

<span id="page-118-4"></span>4

kPolyline 0x04 Shape is a polyline (2 or more points). kPointCloud 0x05 Shape is a point cloud (2 or more points).

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

kBackground 0x00 Shape is classified as background entity. kForeground 0x01 Shape is classified as foreground entity. kFlat 0x02 Shape is classified as flat entity. kUpright 0x03 Shape is classified as upright entity. kGround 0x04 Shape is classified as ground entity. kBuilding 0x05 Shape is classified as building entity. kVegetation 0x06 Shape is classified as vegetation entity. kRoad 0x07 Shape is classified as road entity. kNonRoad 0x08 Shape is classified as non-road entity. kSidewalk 0x09 Shape is classified as sidewalk entity. kPedestrian 0x0A Shape is classified as pedestrian entity. kVehicle 0x0B Shape is classified as vehicle entity. kTrafficSign 0x0C Shape is classified as traffic sign entity.

kPedestrianFront 0x0D Shape is classified as pedestrian front-view entity. kPedestrianSide 0x0E Shape is classified as pedestrian side-view entity. kPedestrianRear 0x0F Shape is classified as pedestrian rear-view entity.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-118-5"></span>5

119 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kUnknown 0x10 Shape Class type is unknown.

<span id="page-118-1"></span>**9.1.5.3 UltrasonicFeatureClassificationType**

*Name* UltrasonicFeatureClassificationType

<span id="page-118-3"></span>**[SWS\_ADI\_00603]**{DRAFT} d

kUnknown 0x06 Shape type is unknown.

<span id="page-118-0"></span>**9.1.5.2 ShapeClassificationType**

*Name* ShapeClassificationType *Kind* TYPE\_REFERENCE

*Description* The classification type for the shape. *Range / Symbol Limit Description*

<span id="page-118-2"></span>**[SWS\_ADI\_00602]**{DRAFT} d

*Derived from* uint8\_t

4

*Description* Ultrasonic feature type contains information about the current measurement of this

*Description* Information if feature is trilaterated with multiple signal ways or is not trilaterated.

kNormal 0x00 The 2D position {x, y} measurement is based on at least three points. kNotTrilaterated 0x01 The 2D position {x, y} measurement is based on less than three points.

*Kind* TYPE\_REFERENCE

feature.

kPoint 0x00 Defined by one point.

kLineSegment 0x01 Defined by two or more points.

kUnknown 0x02 The Ultrasonic feature type is unknown.

c*[\(RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Range / Symbol Limit Description*

*Derived from* uint8\_t

<span id="page-119-0"></span>**9.1.5.4 TrilaterationStatus**

<span id="page-119-2"></span>**[SWS\_ADI\_00606]**{DRAFT} d

*Derived from* uint8\_t

<span id="page-119-4"></span>*Name* TrilaterationStatus *Kind* TYPE\_REFERENCE

<span id="page-119-1"></span>**9.1.5.5 MeasurementStatusFeature**

<span id="page-119-5"></span>*Name* MeasurementStatusFeature *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

kInitialization 0x00 No information available. kTracked 0x01 Not measured in this cycle.

<span id="page-119-3"></span>**[SWS\_ADI\_00607]**{DRAFT} d

*Derived from* uint8\_t

*Range / Symbol Limit Description*

kUnknown 0x02 The trilateration status is unknown.

*Description* Information about the measurement status of the feature.

kMeasured 0x02 Current position of this feature was measured. kDelete 0x03 Tracking will be deleted in the next cycle. kNew 0x04 Shape is a polyline (2 or more points). kUnknown 0x05 The measurement status is unknown.

c*[\(RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

120 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

c*[\(RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-120-0"></span>**9.1.5.6 ShapeClassification**

<span id="page-120-4"></span>**[SWS\_ADI\_00608]**{DRAFT} d

*Derived from* -

<span id="page-120-5"></span>**[SWS\_ADI\_00609]**{DRAFT} d

*Kind* VECTOR

<span id="page-120-6"></span>**[SWS\_ADI\_00610]**{DRAFT} d

*Derived from* -

<span id="page-120-3"></span>**9.1.5.9 ShapePoint**

<span id="page-120-7"></span>**[SWS\_ADI\_00611]**{DRAFT} d

*Kind* STRUCTURE

*Derived from* -

*Name* ShapeClassification *Kind* STRUCTURE

<span id="page-120-1"></span>**9.1.5.7 ValidShapeClassificationsVector**

*Name* ValidShapeClassificationsVector

*Description* Represents a list of shape class type information.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Subelements* NumberOfValidShapeClassificationsFeatureLevel uint8\_t

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

ValidShapeClassificationsList [ValidShapeClassificationsVector](#page-120-9)

121 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Subelements* [ShapeClassification](#page-120-8)

<span id="page-120-2"></span>**9.1.5.8 CameraFeaturesShapeInformation**

*Name* CameraFeaturesShapeInformation

*Description* Represents the shape related information.

*Subelements* ShapeClassificationType [ShapeClassificationType](#page-118-4)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Description* Represents the shape class type information.

<span id="page-120-9"></span><span id="page-120-8"></span>ShapeClassificationTypeConfidence [ProbabilityPercentage](#page-54-5)

*Name* ShapePoint *Kind* STRUCTURE

<span id="page-121-0"></span>**9.1.5.10 ValidShapePointVector**

*Name* ValidShapePointVector

<span id="page-121-3"></span>**[SWS\_ADI\_00612]**{DRAFT} d

*Kind* VECTOR *Subelements* [ShapePoint](#page-121-6)

*Derived from* -

<span id="page-121-1"></span>**9.1.5.11 ShapePoints**

<span id="page-121-4"></span>**[SWS\_ADI\_00613]**{DRAFT} d

*Derived from* -

*Name* ShapePoints *Kind* STRUCTURE

<span id="page-121-2"></span>**9.1.5.12 ShapeReferencePoint**

<span id="page-121-5"></span>**[SWS\_ADI\_00614]**{DRAFT} d

*Subelements* ShapeType [ShapeType](#page-117-7)

*Derived from* -

*Subelements* PointExistenceProbability [ProbabilityPercentage](#page-54-5) Position [Point3D](#page-48-6)

*Description* Represents the Shape points information.

*Description* Represents a list of shape point information.

*Description* Represents the Shape points related information.

<span id="page-121-7"></span><span id="page-121-6"></span>PositionError [Point3DError](#page-48-7)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-121-8"></span>NumberOfValidShapePoints uint16\_t

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

ValidShapePointsList [ValidShapePointVector](#page-121-7)

122 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Name* ShapeReferencePoint

*Subelements* PointExistenceProbability [ProbabilityPercentage](#page-54-5) Position [Point3D](#page-48-6)

<span id="page-122-4"></span>PositionError [Point3DError](#page-48-7)

ShapeSurfaceNormal [Point3D](#page-48-6) (optional)

TranslationRate [Point3D](#page-48-6) (optional)

<span id="page-122-5"></span>ScaleChange float (optional) ScaleChangeError float (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Description* Represents the Shape reference points information.

*Description* Represents a list of shape Reference point information.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Subelements* NumberOfValidShapeReferencePointsFeatureLevel uint8\_t

*Description* Represents the Shape Reference points related information.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-122-6"></span>ShapeReferencePointsList [ValidShapeReferencePointVector](#page-122-5)

123 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-122-0"></span>**9.1.5.13 ValidShapeReferencePointVector**

*Name* ValidShapeReferencePointVector

*Subelements* [ShapeReferencePoint](#page-122-4)

ShapeSurfaceNormalErroor [Point3DError](#page-48-7) (optional)

RotationRateError [Orientation3DError](#page-49-8) (optional)

TranslationRateError [Point3DError](#page-48-7) (optional) RotationRate [Orientation3D](#page-49-7) (optional)

*Kind* STRUCTURE

*Derived from* -

<span id="page-122-2"></span>**[SWS\_ADI\_00615]**{DRAFT} d

*Kind* VECTOR

<span id="page-122-1"></span>**9.1.5.14 ShapeReferencePoints**

*Kind* STRUCTURE

*Name* ShapeReferencePoints

<span id="page-122-3"></span>**[SWS\_ADI\_00616]**{DRAFT} d

*Derived from* -

*Derived from* -

<span id="page-123-0"></span>**9.1.5.15 FeatureStatus**

*Derived from* -

<span id="page-123-1"></span>**9.1.5.16 CameraFeature**

*Derived from* -

<span id="page-123-4"></span>**[SWS\_ADI\_00618]**{DRAFT} d

*Name* CameraFeature *Kind* STRUCTURE

<span id="page-123-2"></span>**9.1.5.17 ValidCameraFeatureVector**

*Name* ValidCameraFeatureVector

<span id="page-123-5"></span>**[SWS\_ADI\_00619]**{DRAFT} d

*Kind* VECTOR *Subelements* [CameraFeature](#page-123-7)

*Derived from* -

*[00014\)](#page-30-0)*

<span id="page-123-3"></span>**[SWS\_ADI\_00617]**{DRAFT} d

*Name* FeatureStatus *Kind* STRUCTURE

*Subelements* ExistenceProbabilityFeatureLevel [ProbabilityPercentage](#page-54-5) FeatureId uint\_16 (optional)

*Description* Represents the dynamics of the features.

*Subelements* CameraFeaturesStatus [FeatureStatus](#page-123-6)

*Description* Represents the Camera feature information.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-123-6"></span>FeatureGroupingId uint\_16 (optional)

ObjectIdReferenceFeatureLevel uint\_16 (optional) TimeStampDifferenceFeatureLevel uint\_64

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_-](#page-30-0)*

<span id="page-123-7"></span>CameraFeaturesShapeInformation ShapeInformation CameraFeaturesShapeColourTone [ColourTone](#page-81-4) CameraFeaturesShapePoints [ShapePoints](#page-121-8)

<span id="page-123-8"></span>5

124 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

CameraFeaturesShapeReferencePoints [ShapeReferencePoints](#page-122-6) (optional)

NumberOfValidObservationsFeatureLevel uint\_8 (optional) ValidObservations [ValidObservationVector](#page-73-4) (optional)

4

<span id="page-124-8"></span>RecognisedFeaturesCapability uint\_32 (optional)

NumberOfValidFeatures uint\_32

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Subelements* NumberOfValidUltrasonicFeatureClassifications uint8\_t

c*[\(RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-124-6"></span>ValidUltrasonicFeatureClassificationsList

[ValidUltrasonicFeatureClassificationVector](#page-127-5)

<span id="page-124-7"></span>5

125 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

RecognisedFeaturesStatus [RecognizedStatus](#page-44-4) (optional)

ValidCameraFeaturesList [ValidCameraFeatureVector](#page-123-8)

*Description* Represents a list of camerqa feature information.

*Subelements* CameraFeatureInterfaceHeader [InterfaceHeader](#page-52-7)

*Description* Represents the camera feature interface information.

<span id="page-124-0"></span>**9.1.5.18 CameraFeatureInterface**

*Kind* STRUCTURE

*Name* CameraFeatureInterface

<span id="page-124-1"></span>**9.1.5.19 UltrasonicSegmentInformation**

*Name* UltrasonicSegmentInformation

*Description* Represents the segment information.

<span id="page-124-2"></span>**9.1.5.20 UltrasonicFeatureClassification**

*Name* UltrasonicFeatureClassification

<span id="page-124-3"></span>**[SWS\_ADI\_00620]**{DRAFT} d

*Derived from* -

<span id="page-124-4"></span>**[SWS\_ADI\_00621]**{DRAFT} d

*Derived from* -

<span id="page-124-5"></span>**[SWS\_ADI\_00622]**{DRAFT} d

*Kind* STRUCTURE

*Kind* STRUCTURE

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

4 *Subelements* UltrasonicFeatureClassificationType [UltrasonicFeatureClassificationType](#page-118-5)

*Description* Represents the Ultrasonic segmengt type information.

c*[\(RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-125-4"></span>PositionError [Point3DError](#page-48-7) OrientationPitch float (optional) OrientationPitchError float (optional)

c*[\(RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

VelocityUltrasonic [Point2D](#page-58-7) (optional)

VelocityUltrasonicError [Point2DError](#page-59-6) (optional) TrilaterationStatus [TrilaterationStatus](#page-119-4)

<span id="page-125-5"></span>MeasurementStatusFeatureLevel [MeasurementStatusFeature](#page-119-5) (optional)

Height float (optional) HeightError float (optional)

*Description* Represents the valid segment point information.

*Description* Represents a list of segment points information.

c*[\(RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

126 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Derived from* -

<span id="page-125-0"></span>**9.1.5.21 SegmentPoint**

*Derived from* -

<span id="page-125-1"></span>**9.1.5.22 ValidSegmentPointVector**

*Name* ValidSegmentPointVector

<span id="page-125-3"></span>**[SWS\_ADI\_00624]**{DRAFT} d

*Kind* VECTOR *Subelements* [SegmentPoint](#page-125-4)

*Derived from* -

<span id="page-125-2"></span>**[SWS\_ADI\_00623]**{DRAFT} d

*Name* SegmentPoint *Kind* STRUCTURE *Subelements* Position [Point3D](#page-48-6)

UltrasonicFeatureClassificationTypeConfidence [ProbabilityPercentage](#page-54-5)

<span id="page-126-0"></span>**9.1.5.23 UltrasonicSegmentPoints**

*Name* UltrasonicSegmentPoints

*Subelements* NumberOfValidPoints uint16\_t

*Description* Represents the segment points information.

*Subelements* UltrasonicFeaturesStatus [FeatureStatus](#page-123-6)

*Description* Represents the Ultrasonic feature information.

*Description* Represents a list of Ultrasonic feature information.

c*[\(RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

127 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

c*[\(RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

c*[\(RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-126-8"></span>ValidSegmentPointsList [ValidSegmentPointVector](#page-125-5)

<span id="page-126-9"></span>UltrasonicFeaturesSegmentInformation [UltrasonicSegmentInformation](#page-124-6)

<span id="page-126-10"></span>UltrasonicFeaturesSegmentPoints [UltrasonicSegmentPoints](#page-126-8)

<span id="page-126-4"></span>**[SWS\_ADI\_00625]**{DRAFT} d

*Derived from* -

<span id="page-126-1"></span>**9.1.5.24 UltrasonicFeature**

<span id="page-126-5"></span>**[SWS\_ADI\_00626]**{DRAFT} d

*Derived from* -

*Name* UltrasonicFeature *Kind* STRUCTURE

<span id="page-126-2"></span>**9.1.5.25 ValidUltrasonicFeatureVector**

*Name* ValidUltrasonicFeatureVector

*Subelements* [UltrasonicFeature](#page-126-9)

<span id="page-126-3"></span>**9.1.5.26 UltrasonicFeatureInterface**

<span id="page-126-7"></span>**[SWS\_ADI\_00628]**{DRAFT} d

<span id="page-126-6"></span>**[SWS\_ADI\_00627]**{DRAFT} d

*Kind* VECTOR

*Derived from* -

*Kind* STRUCTURE

*Name* UltrasonicFeatureInterface

*Subelements* UltrasonicFeatureInterfaceHeader [InterfaceHeader](#page-52-7)

*Description* Represents the Ultrasonic feature interface information.

<span id="page-127-0"></span>**9.1.5.27 ValidUltrasonicFeatureClassificationVector**

*Name* ValidUltrasonicFeatureClassificationVector

*Subelements* [UltrasonicFeatureClassification](#page-124-7)

<span id="page-127-1"></span>**9.1.6 Detection Level Interface Definition**

NumberOfValidFeatures uint\_32

c*[\(RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Description* Represents a list of Ultrasonic feature classification information.

c*[\(RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

This section lists all the data types used in Lidar, Radar, Camera , and Ultrasonic

*Description* Represents a 3 dimension vector, the unit will be vary according to the refering data type.

128 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-127-7"></span>RecognisedFeaturesCapability uint\_32 (optional)

RecognisedFeaturesStatus [RecognizedStatus](#page-44-4) (optional)

<span id="page-127-5"></span>ValidUltrasonicFeaturesList [ValidUltrasonicFeatureVector](#page-126-10)

*Kind* STRUCTURE

*Derived from* -

<span id="page-127-4"></span>**[SWS\_ADI\_00629]**{DRAFT} d

*Kind* VECTOR

*Derived from* -

Detection interfaces.

<span id="page-127-2"></span>**9.1.6.1 Position3DSpheric**

<span id="page-127-3"></span>**[SWS\_ADI\_00701]**{DRAFT} d

*Derived from* -

*Name* Position3DSpheric *Kind* STRUCTURE *Subelements* elevation float

<span id="page-127-6"></span>azimuth float

distance float (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-128-0"></span>**9.1.6.2 Position3DSphericError**

*Kind* STRUCTURE *Subelements* elevation float

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-128-4"></span>**[SWS\_ADI\_00703]**{DRAFT} d

*Derived from* uint8\_t

<span id="page-128-2"></span>**9.1.6.4 DetectionsPosition**

<span id="page-128-5"></span>**[SWS\_ADI\_00704]**{DRAFT} d

*[00014\)](#page-30-0)*

<span id="page-128-1"></span>**9.1.6.3 DetectionClassificationType**

*Name* DetectionClassificationType *Kind* TYPE\_REFERENCE

*Description* The classification type for the shape. *Range / Symbol Limit Description*

kNoClassification 0x00 Detection entity is not classified. kNoise 0x01 Detection entity is noise.

kUnknown 0x07 The detection type is unknown.

kObstacle 0x02 Detection entity is an obstacle for vehicle. kUnderdriveable 0x03 Detection entity is underdrivable for vehicle. kOverdrivable 0x04 Detection entity is overdrivable for vehicle.

kNearest 0x05 Detection entity is the nearest detection of a measurement. kStrongest 0x06 Detection entity has the strongest signal of a measurement.

c*[\(RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_-](#page-30-0)*

129 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Name* Position3DSphericError

<span id="page-128-6"></span>azimuth float

<span id="page-128-7"></span>Distance}.

distance float (optional)

*Description* Error values of the {Azimuth, Elevation, Distance} to the Position {Azimuth, Elevation,

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-128-3"></span>**[SWS\_ADI\_00702]**{DRAFT} d

*Derived from* -

*Name* DetectionsPosition *Kind* STRUCTURE

<span id="page-129-0"></span>**9.1.6.5 UltrasonicDetectionsPosition**

*Name* UltrasonicDetectionsPosition

<span id="page-129-3"></span>**[SWS\_ADI\_00705]**{DRAFT} d

*Derived from* -

<span id="page-129-1"></span>**9.1.6.6 DetectionStatus**

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-129-2"></span>**[SWS\_ADI\_00706]**{DRAFT} d

*Name* DetectionStatus *Kind* STRUCTURE

*Kind* STRUCTURE *Subelements* Distance float

*Derived from* -

*Subelements* DetectionPosition [Position3DSpheric](#page-127-6)

*Description* Represents the position of the detections.

c*[\(RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

DistanceError float

*Description* Represents the position of the detections.

*Description* Represents the dynamics of the detections.

HeightUltrasonic float (optional) HeightUltrasonicError float (optional)

c*[\(RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Subelements* ExistenceProbabilityDetectionLevel [ProbabilityPercentage](#page-54-5) ObjectID uint\_16 (optional) FeatureID uint\_16 (optional)

<span id="page-129-4"></span>TimeStampDifferenceDetectionLevel uint\_64

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

130 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-129-5"></span>DetectionPositionError [Position3DSphericError](#page-128-6)

<span id="page-130-0"></span>**9.1.6.7 DetectionClassification**

*Kind* STRUCTURE

*Name* DetectionClassification

<span id="page-130-1"></span>**9.1.6.8 ValidDetectionClassificationVector**

*Name* ValidDetectionClassificationVector

*Description* Represents a list of detection class type information.

c*[\(RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-130-8"></span>RadarCrossSectionError float (optional) SignalToNoiseRatioDetectionLevel float

AmbiguityID uint\_16 (optional)

*Description* Represents the radar detection information.

SignalToNoiseRatioDetectionLevelError float (optional) MultiTargetProbability [ProbabilityPercentage](#page-54-5) (optional)

FreeSpaceProbability [ProbabilityPercentage](#page-54-5) (optional) NumberOfValidDetectionClassifications uint\_8 (optional)

131 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

DetectionAmbiguityProbability [ProbabilityPercentage](#page-54-5) (optional)

ValidDetectionClassificationList [ValidDetectionClassificationVector](#page-130-7) (optional)

*Subelements* [DetectionClassification](#page-130-6)

<span id="page-130-2"></span>**9.1.6.9 RadarDetectionsInformation**

*Name* RadarDetectionsInformation

*Subelements* RadarCrossSection float

<span id="page-130-5"></span>**[SWS\_ADI\_00709]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*Subelements* DetectionClassificationType [DetectionClassificationType](#page-128-7) (optional)

c*[\(RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Description* Represents the detection class type information.

<span id="page-130-7"></span><span id="page-130-6"></span>DetectionClassificationTypeConfidence [ProbabilityPercentage](#page-54-5) (optional)

<span id="page-130-3"></span>**[SWS\_ADI\_00707]**{DRAFT} d

*Derived from* -

<span id="page-130-4"></span>**[SWS\_ADI\_00708]**{DRAFT} d

*Kind* VECTOR

*Derived from* -

c*[\(RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

c*[\(RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

c*[\(RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

RelativeVelocityRadialDistanceError float (optional)

c*[\(RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_-](#page-30-0)*

132 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-131-6"></span>RadarDetectionsInformation [RadarDetectionsInformation](#page-130-8)

<span id="page-131-7"></span>RadarDetectionsPosition [DetectionsPosition](#page-129-5)

<span id="page-131-0"></span>**9.1.6.10 RadarDetection**

*Derived from* -

<span id="page-131-4"></span>**[SWS\_ADI\_00710]**{DRAFT} d

*Name* RadarDetection *Kind* STRUCTURE

<span id="page-131-1"></span>**9.1.6.11 ValidRadarDetectionVector**

*Subelements* [RadarDetection](#page-131-6)

*Name* ValidRadarDetectionVector

<span id="page-131-5"></span>**[SWS\_ADI\_00711]**{DRAFT} d

*Kind* VECTOR

<span id="page-131-2"></span>**9.1.6.12 DetectionsDynamics**

<span id="page-131-3"></span>**[SWS\_ADI\_00712]**{DRAFT} d

*Derived from* -

*[00014\)](#page-30-0)*

*Name* DetectionsDynamics *Kind* STRUCTURE

*Subelements* RelativeVelocityRadialDistance float

*Description* Represents the dynamics of the detections.

*Derived from* -

*Subelements* RadarDetectionsStatus [DetectionStatus](#page-129-4)

*Description* Represents the Radar detection information.

*Description* Represents a list of radar detection information.

<span id="page-132-0"></span>**9.1.6.13 RadarDetectionsInterface**

*Name* RadarDetectionsInterface

<span id="page-132-1"></span>**9.1.6.14 LidarDetectionsInformation**

*Name* LidarDetectionsInformation

*Description* Represents the lidar detection information.

*Subelements* LidarDetectionStatus [DetectionStatus](#page-129-4)

*Description* Represents the lidar detection information.

<span id="page-132-3"></span>**[SWS\_ADI\_00715]**{DRAFT} d

*Derived from* -

<span id="page-132-2"></span>**9.1.6.15 LidarDetection**

*Derived from* -

<span id="page-132-4"></span>**[SWS\_ADI\_00716]**{DRAFT} d

*Name* LidarDetection *Kind* STRUCTURE

*Kind* STRUCTURE *Subelements* Reflectivity float

*Subelements* RadarDetectionInterfaceHeader [InterfaceHeader](#page-52-7)

*Description* Represents the radar detection interface information.

RecognisedDetectionsCapability uint\_32 (optional)

NumberOfValidDetections uint\_32

c*[\(RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-132-6"></span>ReflectivityError float (optional)

c*[\(RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

c*[\(RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

RecognizedDetectionsStatus [RecognizedStatus](#page-44-4) (optional)

ValidRadarDetectionsList [ValidRadarDetectionVector](#page-131-7)

FreeSpaceProbability [ProbabilityPercentage](#page-54-5) (optional) NumberOfValidDetectionClassifications uint\_8 (optional)

<span id="page-132-7"></span>LidarDetectionsInformation [LidarDetectionsInformation](#page-132-6) LidarDetectionsPosition [LidarDetectionsPosition](#page-133-6)

133 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

ValidDetectionClassificationList [ValidDetectionClassificationVector](#page-130-7) (optional)

<span id="page-132-5"></span>**[SWS\_ADI\_00714]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

<span id="page-133-0"></span>**9.1.6.16 ValidLidarDetectionVector**

*Subelements* [LidarDetection](#page-132-7)

<span id="page-133-1"></span>**9.1.6.17 LidarDetectionsPosition**

*Kind* STRUCTURE

<span id="page-133-2"></span>**9.1.6.18 LidarDetectionsInterface**

*Kind* STRUCTURE

*Name* LidarDetectionsInterface

<span id="page-133-5"></span>**[SWS\_ADI\_00719]**{DRAFT} d

*Derived from* -

*Name* LidarDetectionsPosition

*Subelements* DetectionPosition [Position3DSpheric](#page-127-6)

*Description* Represents the position of the detections.

<span id="page-133-4"></span>**[SWS\_ADI\_00718]**{DRAFT} d

*Derived from* -

*Name* ValidLidarDetectionVector

*Description* Represents a list of lidar detection information.

c*[\(RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

HeightLidar float (optional) HeightLidarError float (optional)

c*[\(RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Subelements* LidarDetectionInterfaceHeader [InterfaceHeader](#page-52-7)

*Description* Represents the lidar detection interface information.

c*[\(RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-133-6"></span>DetectionPositionError [Position3DSphericError](#page-128-6)

RecognisedDetectionsCapability uint\_32 (optional)

134 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

NumberOfValidLidarDetections uint\_32

RecognizedDetectionsStatus [RecognizedStatus](#page-44-4) (optional)

<span id="page-133-3"></span>**[SWS\_ADI\_00717]**{DRAFT} d

*Kind* VECTOR

*Derived from* -

<span id="page-134-0"></span>**9.1.6.19 DetectionShapeClassification**

*Name* DetectionShapeClassification

*Subelements* ShapeClassificationTypeDetectionLevel [ShapeClassificationType](#page-118-4)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Description* Represents the shape classification type information.

<span id="page-134-1"></span>**9.1.6.20 ValidDetectionShapeClassificationVector**

*Name* ValidDetectionShapeClassificationVector

*Subelements* [DetectionShapeClassification](#page-134-8)

<span id="page-134-2"></span>**9.1.6.21 CameraShapesShapeInformation**

*Name* CameraShapesShapeInformation

*Description* Represents a list of shape class type information.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Subelements* FreeSpaceProbability [ProbabilityPercentage](#page-54-5) (optional)

*Description* Represents the Camera detection related information.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

ShapeAmbiguityID uint16\_t (optional)

<span id="page-134-10"></span>NumberOfValidShapeClassificationsDetectionLevel uint8\_t

135 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

ValidShapeClassificationsList [ValidDetectionShapeClassificationVector](#page-134-9)

<span id="page-134-9"></span><span id="page-134-8"></span>ShapeClassificationTypeConfidenceDetectionLevel [ProbabilityPercentage](#page-54-5)

<span id="page-134-4"></span>**[SWS\_ADI\_00720]**{DRAFT} d

*Derived from* -

<span id="page-134-5"></span>**[SWS\_ADI\_00721]**{DRAFT} d

*Kind* VECTOR

<span id="page-134-6"></span>**[SWS\_ADI\_00722]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

<span id="page-134-3"></span>**9.1.6.22 ShapePointDetectionLevel**

<span id="page-134-7"></span>**[SWS\_ADI\_00723]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*Name* ShapePointDetectionLevel

*Description* Represents the Shape point information.

<span id="page-135-0"></span>**9.1.6.23 ValidShapePointDetectionLevelVector**

*Name* ValidShapePointDetectionLevelVector

*Description* Represents a list of shape point information.

*Subelements* [ShapePointDetectionLevel](#page-135-6)

<span id="page-135-1"></span>**9.1.6.24 CameraShapesShapePoints**

*Name* CameraShapesShapePoints

*Subelements* ShapeTypeDetectionLevel [ShapeType](#page-117-7)

*Description* Represents the Shape points related information.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-135-4"></span>**[SWS\_ADI\_00725]**{DRAFT} d

*Derived from* -

<span id="page-135-2"></span>**9.1.6.25 CameraShape**

<span id="page-135-5"></span>**[SWS\_ADI\_00726]**{DRAFT} d

*Kind* STRUCTURE

*Subelements* PointExistenceProbabilityDetectionLevel [ProbabilityPercentage](#page-54-5) Position [Position3DSpheric](#page-127-6)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-135-8"></span>NumberOfValidShapePointsDetectionLevel uint16\_t

136 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

ValidShapePointsDetectionLevelList [ValidShapePointDetectionLevelVector](#page-135-7)

<span id="page-135-7"></span><span id="page-135-6"></span>PositionError [Position3DSphericError](#page-128-6)

*Kind* STRUCTURE

*Derived from* -

<span id="page-135-3"></span>**[SWS\_ADI\_00724]**{DRAFT} d

*Kind* VECTOR

*Derived from* -

*Name* CameraShape *Kind* STRUCTURE

<span id="page-136-0"></span>**9.1.6.26 ValidCameraShapeVector**

*Name* ValidCameraShapeVector

<span id="page-136-2"></span>**[SWS\_ADI\_00727]**{DRAFT} d

*Kind* VECTOR *Subelements* [CameraShape](#page-136-4)

<span id="page-136-3"></span>**[SWS\_ADI\_00728]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*Derived from* -

*Derived from* -

*Subelements* CameraShapesStatus [DetectionStatus](#page-129-4)

*Description* Represents the Camera detection information.

*Description* Represents a list of Camera detection information.

<span id="page-136-1"></span>**9.1.6.27 ShapeReferencePointDetectionLevel**

*Name* ShapeReferencePointDetectionLevel

*Description* Represents the Shape reference point information.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Subelements* PointExistenceProbabilityDetectionLevel [ProbabilityPercentage](#page-54-5) Position [Position3DSpheric](#page-127-6)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-136-5"></span>PositionError [Position3DSphericError](#page-128-6) TranslationRate [Point3D](#page-48-6) (optional)

TranslationRateError [Point3DError](#page-48-7) (optional)

137 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-136-4"></span>CameraShapeInformation [CameraShapesShapeInformation](#page-134-10)

<span id="page-136-6"></span>CameraShapeReferencePoints [CameraShapesShapeReferencePoints](#page-137-6) (optional)

CameraShapesShapeColourTone [ColourTone](#page-81-4) CameraShapePoints [CameraShapesShapePoints](#page-135-8)

<span id="page-137-0"></span>**9.1.6.28 ValidShapeReferencePointDetectionLevelVector**

*Name* ValidShapeReferencePointDetectionLevelVector

*Description* Represents a list of shape reference point information.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Subelements* NumberOfValidShapeReferencePointsDetectionLevel uint16\_t

*Description* Represents the Shape reference points related information.

*Subelements* CameraDetectionInterfaceHeader [InterfaceHeader](#page-52-7)

*Description* Represents the Camera detection interface information.

RecognizedDetectionsCap uint\_32 (optional)

NumberOfValidShapes uint\_32

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

RecognizedDetectionsStatus [RecognizedStatus](#page-44-4) (optional)

ValidCameraDetectionList [ValidCameraShapeVector](#page-136-6)

138 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-137-7"></span><span id="page-137-6"></span>ValidShapeReferencePointsPointsDetectionLevelList [ValidShapeReferencePointDetectionLevelVector](#page-137-7)

*Subelements* [ShapeReferencePointDetectionLevel](#page-136-5)

<span id="page-137-1"></span>**9.1.6.29 CameraShapesShapeReferencePoints**

*Name* CameraShapesShapeReferencePoints

<span id="page-137-3"></span>**[SWS\_ADI\_00729]**{DRAFT} d

*Kind* VECTOR

<span id="page-137-4"></span>**[SWS\_ADI\_00730]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

<span id="page-137-2"></span>**9.1.6.30 CameraDetectionsInterface**

*Name* CameraDetectionsInterface

<span id="page-137-5"></span>**[SWS\_ADI\_00731]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*Derived from* -

<span id="page-138-0"></span>**9.1.6.31 UltrasonicDetectionsInformation**

*Name* UltrasonicDetectionsInformation

*Subelements* SecondSensorIdReference float (optional)

*Description* Represents the Ultrasonic detection information.

*Subelements* UltrasonicDetectionStatus [DetectionStatus](#page-129-4)

*Description* Represents the Ultrasonic detection information.

*Description* Represents a list of Ultrasonic detection information.

c*[\(RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

139 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

c*[\(RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-138-8"></span>Reflectivity float (optional)

c*[\(RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-138-10"></span><span id="page-138-9"></span>UltrasonicDetectionsInformation [UltrasonicDetectionsInformation](#page-138-8)

<span id="page-138-4"></span>**[SWS\_ADI\_00732]**{DRAFT} d

*Derived from* -

<span id="page-138-1"></span>**9.1.6.32 UltrasonicDetection**

<span id="page-138-5"></span>**[SWS\_ADI\_00733]**{DRAFT} d

*Derived from* -

<span id="page-138-6"></span>**[SWS\_ADI\_00734]**{DRAFT} d

*Kind* VECTOR

<span id="page-138-7"></span>**[SWS\_ADI\_00735]**{DRAFT} d

*Derived from* -

*Name* UltrasonicDetection *Kind* STRUCTURE

<span id="page-138-2"></span>**9.1.6.33 ValidUltrasonicDetectionVector**

*Name* ValidUltrasonicDetectionVector

*Subelements* [UltrasonicDetection](#page-138-9)

<span id="page-138-3"></span>**9.1.6.34 UltrasonicDetectionsInterface**

*Kind* STRUCTURE

*Name* UltrasonicDetectionsInterface

<span id="page-139-0"></span>**9.1.7 Supportive Sensor Interfaces Definition**

<span id="page-139-5"></span>End float

<span id="page-139-6"></span>End float

*Description* FOV defined by opening angles in sensor XZ-plane. (rad, rad)

*Description* FOV defined by opening angles in sensor XY-plane. (rad, rad)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

140 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Subelements* UltrasonicDetectionsInterfaceHeader [InterfaceHeader](#page-52-7)

*Description* Represents the Ultrasonic detection interface information.

NoValidDetections uint\_32

c*[\(RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

This section lists all the data types used in Supportive Sensor interfaces.

RecognizedDetectionsCap uint\_8 (optional)

RecognizedDetectionsStatus [RecognizedStatus](#page-44-4) (optional)

ValidUltrasonicDetectionList [ValidUltrasonicDetectionVector](#page-138-10)

*Kind* STRUCTURE

*Derived from* -

<span id="page-139-1"></span>**9.1.7.1 SegmentAzimuth**

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-139-2"></span>**9.1.7.2 SegmentElevation**

<span id="page-139-4"></span>**[SWS\_ADI\_00502]**{DRAFT} d

*Derived from* -

*Name* SegmentElevation *Kind* STRUCTURE *Subelements* Begin float

<span id="page-139-3"></span>**[SWS\_ADI\_00501]**{DRAFT} d

*Name* SegmentAzimuth *Kind* STRUCTURE *Subelements* Begin float

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-140-3"></span>**[SWS\_ADI\_00503]**{DRAFT} d

*Derived from* -

*Name* AnglePoint3D *Kind* STRUCTURE *Subelements* RadialDistance float

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-140-1"></span>**9.1.7.4 BeamDivergence**

*Derived from* -

<span id="page-140-2"></span>**9.1.7.5 SegmentsStatus**

<span id="page-140-5"></span>**[SWS\_ADI\_00505]**{DRAFT} d

*Name* SegmentsStatus *Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-140-4"></span>**[SWS\_ADI\_00504]**{DRAFT} d

*Name* BeamDivergence *Kind* STRUCTURE *Subelements* Azimuth float

<span id="page-140-6"></span>Azimuth float Elevation float

<span id="page-140-7"></span>Elevation float

*Description* The angle point, and the units are depending on the specific use cases.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Description* The Beam divergence {azimuth, elevation} of the sensor within the specified segment is

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-140-8"></span>5

141 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

the full width at half maximum (FWHM) of the beam (given as the angle in rad).(rad, rad)

<span id="page-140-0"></span>**9.1.7.3 AnglePoint3D**

4

SegmentElevationInformation [SegmentElevation](#page-139-6)

kFullBlockage 0x00 The sensor is completely blocked, no more feature and functionality

kPartialBlockageHighImpact 0x01 The sensor has detected a blockage condition which has a significant

kPartialBlockageMediumImpact 0x02 The sensor has detected a blockage condition which already has

kDefect 0x04 The full specified range is blocked, due to e.g. a pixel defect. This

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-141-5"></span>5

142 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kPartialBlockageLowImpact 0x03 The sensor detects that a blockage condition is present or is

<span id="page-141-4"></span>working due to blockage condition.

impact on sensor performance (e.g. range).

impact on sensor performance (e.g. range).

segment may overlap with other segments.

impact on sensor performance and functionality.

increasing, but the degree of blockage has not yet had a significant

BeamDivergence [BeamDivergence](#page-140-7) (optional) RangeGain [ProbabilityPercentage](#page-54-5) (optional)

Blockage [BlockageStatus](#page-141-4)

c*[\(RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0) [RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

MeasurementGridResolutionInformation [AnglePoint3D](#page-140-6) (optional)

*Subelements* SegmentAzimuthInformation [SegmentAzimuth](#page-139-5)

*Description* Represents the sensor performance information.

*Description* Defines the overall blockage of the FOV segment.

*Range / Symbol Limit Description*

kNone 0x05 Normal mode.

kUnknown 0x06 The blockage Status is unknown.

*Derived from* -

<span id="page-141-0"></span>**9.1.7.6 BlockageStatus**

<span id="page-141-2"></span>**[SWS\_ADI\_00506]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-141-1"></span>**9.1.7.7 FieldOfViewReduction**

*Name* FieldOfViewReduction *Kind* STRUCTURE

<span id="page-141-3"></span>**[SWS\_ADI\_00507]**{DRAFT} d

*Name* BlockageStatus *Kind* TYPE\_REFERENCE

4

<span id="page-142-4"></span>[ValidFieldOfViewReductionReasonsVector](#page-143-4)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

ValidFieldOfViewReductionReasonsList

*Subelements* NumberOfValidFieldOfViewReductionReasons uint8\_t

*Description* Represents the FOV reduction related information.

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-142-2"></span>**[SWS\_ADI\_00508]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-142-3"></span>**[SWS\_ADI\_00509]**{DRAFT} d

<span id="page-142-0"></span>**9.1.7.8 FieldOfViewReductionReasonType**

*Name* FieldOfViewReductionReasonType

*Range / Symbol Limit Description*

*Description* Defines the overall blockage of the FOV segment.

kSnow 0x00 Range reduction due to snow. kRain 0x01 Range reduction due to rain. kClutter 0x02 Range reduction due to clutter. kFlyingLeaves 0x03 Range reduction due to flying leaves. kNightAndLights 0x04 Range reduction due to night and lights. kShades 0x05 Range reduction due to shades. kContrastIssues 0x06 Range reduction due to contrast issues.

kSand 0x09 Range reduction due to sand. kWetRoads 0x0A Range reduction due to wet roads. kGhosts 0x0B Range reduction due to ghosts.

kUnknown 0x10 FOV Reduction type is unknown.

<span id="page-142-1"></span>**9.1.7.9 ValidFieldOfViewReductionReasonsVector**

kJamming 0x07 Range reduction, e.g. electromagnetic compatibility. kDeviceInterference 0x08 Range reduction, e.g. electromagnetic compatibility.

kSnowOnSensorSurface 0x0C Near range blockage due to snow on the sensor surface. kWaterOnSensorSurface 0x0D Near range blockage due to water on the sensor surface. kSoilOnSensorSurface 0x0E Near range blockage due to soil on the sensor surface. kScratchesOnSensorSurface 0x0F Near range blockage due to scratches on the sensor surface.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

143 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Kind* TYPE\_REFERENCE

<span id="page-143-4"></span>*Name* ValidFieldOfViewReductionReasonsVector

*Description* Represents a list of FOV reduction reason type information.

*Subelements* FOVReductionReasonType [FieldOfViewReductionReasonType](#page-142-4)

*Description* Represents the FOV Reduction type information.

*Description* Defines the overall blockage of the FOV segment.

kMovingObject 0x05 Recognized entity is an unknown moving object.

5

144 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kRoadBoundary 0x06 Recognized entity is a road boundary. kRoadMarking 0x07 Recognized entity is a road marking. kStaticObject 0x08 Recognized entity is a static object. kTrafficSign 0x09 Recognized entity is a traffic sign.

kCar 0x00 Recognized entity is a car. kTruck 0x01 Recognized entity is a truck. kMotorBike 0x02 Recognized entity is a motor bike. kBicycle 0x03 Recognized entity is a bicycle. kPedestrian 0x04 Recognized entity is a pedestrian.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-143-6"></span><span id="page-143-5"></span>FieldOfViewReductionReasonTypeConfidence [ProbabilityPercentage](#page-54-5)

*Subelements* [FieldOfViewReductionReasons](#page-143-5)

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-143-2"></span>**[SWS\_ADI\_00510]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-143-1"></span>**9.1.7.11 RecognizedObjectType**

*Name* RecognizedObjectType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

<span id="page-143-3"></span>**[SWS\_ADI\_00511]**{DRAFT} d

*Derived from* uint8\_t

<span id="page-143-0"></span>**9.1.7.10 FieldOfViewReductionReasons**

*Name* FieldOfViewReductionReasons

*Derived from* -

4

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Description* Sensor detection range for one object type with Minimum classification rate this object

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-144-7"></span>DetectionRangeInformation [DetectionRange](#page-144-6)

TruePositiveRate [ProbabilityPercentage](#page-54-5) (optional) FalsePositiveRate [ProbabilityPercentage](#page-54-5) (optional) PositivePredictiveValue [ProbabilityPercentage](#page-54-5) (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

145 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

type and Maximum false positive rate for this object type. (m, m)

kTrafficLight 0x0A Recognized entity is a traffic light. kUnknown 0x0B The Recognized Object Type is unknown.

<span id="page-144-6"></span>Max float

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-144-0"></span>**9.1.7.12 DetectionRange**

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-144-4"></span>**[SWS\_ADI\_00513]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-144-5"></span>**[SWS\_ADI\_00514]**{DRAFT} d

*Kind* STRUCTURE

<span id="page-144-1"></span>**9.1.7.13 RecognisableObjectTypes**

*Name* RecognisableObjectTypes

*Subelements* RecognisedObjectType [RecognizedObjectType](#page-143-6)

*Description* Represents the Object Detection Rate information.

<span id="page-144-2"></span>**9.1.7.14 ValidRecognisableObjectTypesVector**

<span id="page-144-3"></span>**[SWS\_ADI\_00512]**{DRAFT} d

*Name* DetectionRange *Kind* STRUCTURE *Subelements* Min float

<span id="page-145-4"></span>*Name* ValidRecognisableObjectTypesVector

<span id="page-145-0"></span>**9.1.7.15 RealWorldObjectRecognitionCapabilities**

*Name* RealWorldObjectRecognitionCapabilities

*Subelements* NumberOfValidRecognisableObjectTypes uint8\_t

*Description* Represents the Object Detection Rate related information.

*Description* Represents a list of Object Detection Rate information.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Description* Provides the classification of the sensor's recognition capabilities for defined reference

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

146 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-145-6"></span>ValidRecognisableObjectTypesList [ValidRecognisableObjectTypesVector](#page-145-4)

*Subelements* [RecognisableObjectTypes](#page-144-7)

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-145-2"></span>**[SWS\_ADI\_00515]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-145-1"></span>**9.1.7.16 ReferenceTargetType**

*Name* ReferenceTargetType *Kind* TYPE\_REFERENCE

<span id="page-145-5"></span>targets.

kPatternA 0x00 The recognised entity is a defined pattern A. kPatternB 0x01 The recognised entity is a defined pattern B. kPatternC 0x02 The recognised entity is a defined pattern C. kUnknown 0x0B The Reference Target Type is unknown.

*Range / Symbol Limit Description*

<span id="page-145-3"></span>**[SWS\_ADI\_00516]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Derived from* -

<span id="page-146-0"></span>**9.1.7.17 ReferenceTargetTypes**

*Kind* STRUCTURE

*Name* ReferenceTargetTypes

*Subelements* ReferenceTargetType [ReferenceTargetType](#page-145-5) (optional)

*Description* Represents the Reference Target Rate information.

*Description* Represents a list of Reference Target Rate information.

<span id="page-146-2"></span>**9.1.7.19 ReferenceTargetRecognitionCapabilities**

*Name* ReferenceTargetRecognitionCapabilities

*Subelements* NumberOfValidReferenceTargetTypes uint8\_t

<span id="page-146-6"></span>RadarCrossSectionReferenceTarget float (optional)

TruePositiveRate [ProbabilityPercentage](#page-54-5) (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-146-8"></span>5

147 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

ValidReferenceTargetTypesList [ValidReferenceTargetTypesVector](#page-146-7)

RelativeRadialVelocityRange [RelativeRadialVelocityRange](#page-147-6) (optional)

ReflectivityReferenceTarget float (optional) DetectionRangeInformation [DetectionRange](#page-144-6)

<span id="page-146-7"></span>SignalToNoiseRatioSupportiveLevel float SpatialSeparability [AnglePoint3D](#page-140-6) (optional) VelocitySeparability [AnglePoint3D](#page-140-6) (optional)

<span id="page-146-3"></span>**[SWS\_ADI\_00517]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-146-4"></span>**[SWS\_ADI\_00518]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-146-5"></span>**[SWS\_ADI\_00519]**{DRAFT} d

*Kind* STRUCTURE

*Derived from* -

<span id="page-146-1"></span>**9.1.7.18 ValidReferenceTargetTypesVector**

*Name* ValidReferenceTargetTypesVector

*Subelements* [ReferenceTargetTypes](#page-146-6)

4

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Description* Represents the Reference Target Rate related information.

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-147-3"></span>**[SWS\_ADI\_00520]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE *Subelements* Begin float

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-147-1"></span>**9.1.7.21 PeformanceSegment**

<span id="page-147-4"></span>**[SWS\_ADI\_00521]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-147-2"></span>**9.1.7.22 SensorOperationMode**

<span id="page-147-5"></span>**[SWS\_ADI\_00523]**{DRAFT} d

*Name* PeformanceSegment *Kind* STRUCTURE

*Subelements* SegmentsStatus [SegmentsStatus](#page-140-8)

*Description* Represents the Performance sgement information.

<span id="page-147-0"></span>**9.1.7.20 RelativeRadialVelocityRange**

*Name* RelativeRadialVelocityRange

<span id="page-147-6"></span>End float

*Description* Describes the relative radial speed range in the sensor coordinate system.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-147-7"></span>FieldOfViewReductionInformation [FieldOfViewReduction](#page-141-5)

RealWorldObjectRecognitionCapabilitiesInformation [RealWorldObjectRecognitionCapabilities](#page-145-6) (optional)

ReferenceTargetRecognitionCapabilitiesInforamtion [ReferenceTargetRecognitionCapabilities](#page-146-8) (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

148 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-148-4"></span>*Name* SensorOperationMode *Kind* TYPE\_REFERENCE

*Description* Status information of the sensor. *Range / Symbol Limit Description*

kSensorMeasuringActive 0x00 Sensor is active and performs measurements.

kUnknown 0x03 The Sensor operation mode is unknown.

kSensorMeasuringDisabled 0x01 Sensor is disabled and performs no measurement at the moment. kSensorMeasuringTestmode 0x02 Sensor is in active measurement mode, however in test mode.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

performance. kOutOfOrder 0x02 Sensor has detected defects and cannot perform measurements anymore.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Description* Signal for detailed information why the signal Sensor defect detected is notifying a sensor

<span id="page-148-6"></span>5

149 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-148-5"></span>0x01 Sensor has detected defects. Sensor can measure with limited

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-148-0"></span>**9.1.7.23 SensorDefectDetected**

*Name* SensorDefectDetected *Kind* TYPE\_REFERENCE

*Description* Signal for a sensor defect is detected. *Range / Symbol Limit Description*

kSensorFullyFunctional 0x00 Sensor has no defects detected.

kUnknown 0x03 The sensor defect detected is unknown.

<span id="page-148-2"></span>**[SWS\_ADI\_00524]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-148-1"></span>**9.1.7.24 SensorDefectReason**

*Name* SensorDefectReason *Kind* TYPE\_REFERENCE

problem.

*Range / Symbol Limit Description*

<span id="page-148-3"></span>**[SWS\_ADI\_00525]**{DRAFT} d

*Derived from* uint8\_t

kNotFullyFunctionalDueTo

Defect

4

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

kLow 0x01 Supply voltage is out of valid range. Supply voltage is too low. 5

150 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

0x06 Sensor has detected an implausible parametrisation.

kNoDefectDetected 0x00 No defects detected by the sensor.

kSurgeDefect 0x04 Sensor has detected a surge defect. kCalibrationError 0x05 Sensor has detected a calibration error.

kElectronicDefect 0x02

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-149-2"></span>**[SWS\_ADI\_00526]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-149-1"></span>**9.1.7.26 StatusSupplyVoltage**

<span id="page-149-3"></span>**[SWS\_ADI\_00527]**{DRAFT} d

*Derived from* uint8\_t

<span id="page-149-5"></span>*Name* StatusSupplyVoltage *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Derived from* -

<span id="page-149-0"></span>**9.1.7.25 ValidSensorOperationModeVector**

<span id="page-149-4"></span>*Name* ValidSensorOperationModeVector

*Description* Represents a list of input singal information.

*Description* Signal for the current Status supply voltage status.

kWithinLimits 0x00 Supply voltage is optimal.

*Subelements* [SensorOperationMode](#page-148-4)

kImplausibleSensor Parametrisation

kInternalMemoryError 0x01 Sensor has detected an internal memory error.

kThermalDefect 0x03 Sensor has detected a thermal problem error.

kMechanicalDefect 0x07 Sensor has detected a mechanical defect. kSoftwareDefect 0x08 Sensor has detected a software defect. kComputingPowerNotSufficient 0x09 Sensor has detected a to low power supply.

kOutOfTimeSyncronisation 0x10 Sensor has detected an out of time synchronisation. kSensorExternalDisturbed 0x11 Sensor has detected an external disturbance. kUnknown 0x12 The sensor defect reason is unknown.

4

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

151 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

expected to leave the valid range soon.

<span id="page-150-5"></span>expected to leave the valid range soon.

kPreLow 0x02 Supply voltage still in the valid range, but close to the limit and

kPreHigh 0x03 Supply voltage still in the valid range, but close to the limit and

kHigh 0x04 Supply voltage is out of valid range. Supply voltage is too high.

kUnknown 0x05 The sensor supply voltage status is unknown.

*Description* Signal for the current Sensor temperature status status.

kUnderTemperature 0x00 No measurement updates available. kPreUnderTemperature 0x01 Close before under temperature.

kPreOverTemperature 0x03 Close before over temperature. kOverTemperature 0x04 No measurement updates available. kUnknown 0x05 The sensor temperature status is unknown.

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-150-2"></span>**[SWS\_ADI\_00528]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-150-3"></span>**[SWS\_ADI\_00529]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Derived from* -

<span id="page-150-0"></span>**9.1.7.27 SensorTemperatureStatus**

*Name* SensorTemperatureStatus *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

kTemperatureInLimits 0x02 Normal mode.

<span id="page-150-1"></span>**9.1.7.28 ValidPeformanceSegmentVector**

<span id="page-150-4"></span>*Name* ValidPeformanceSegmentVector

*Description* Represents a list of performance segment information.

*Subelements* [PeformanceSegment](#page-147-7)

<span id="page-151-0"></span>**9.1.7.29 SensorInputSignalType**

*Name* SensorInputSignalType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Description* Classification of the Sensor input signal - type , which defines a group of sensor input

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Description* Enumeration if valid input signals for Sensor input signal - type are received by the sensor.

<span id="page-151-7"></span>other signals or internal calculations.

kImplausible 0x01 Signal in context of sensor signals is not plausible compared with

kTimeout 0x04 Signal was received, however not in time period as expected.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-151-8"></span>5

152 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kUnknown 0x05 The sensor input signal status is unknown.

<span id="page-151-6"></span>signals received by the sensor.

kDynamicMotionControl 0x00 Dynamic motion control sensor input signals. kVehicleDynamic 0x01 Vehicle dynamic sensor input signals. kUnknown 0x02 Sensor input signal type is unknown.

<span id="page-151-3"></span>**[SWS\_ADI\_00530]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-151-4"></span>**[SWS\_ADI\_00531]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-151-5"></span>**[SWS\_ADI\_00532]**{DRAFT} d

<span id="page-151-2"></span>**9.1.7.31 SensorExternalDisturbed**

*Name* SensorExternalDisturbed *Kind* TYPE\_REFERENCE

<span id="page-151-1"></span>**9.1.7.30 SensorInputSignalStatus**

*Name* SensorInputSignalStatus *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description* kValid 0x00 Normal mode.

kMissing 0x02 Signal was never received. kOufOfRange 0x03 Signal violated the signal range.

4

kFullDisturbance 0x00 The sensor is completely disturbed, no more feature and functionality

kDisturbanceMediumImpact 0x02 The sensor has detected an external disturbance which already has

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-152-5"></span>5

153 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

kDisturbanceHighImpact 0x01 The sensor has detected an external disturbance which has a

kDisturbanceLowImpact 0x03 The sensor detects that an external disturbance is present or is

kUnknown 0x05 The sensor external disturbed status is unknown.

working due to external disturbance.

impact on sensor performance.

significant impact on sensor performance.

<span id="page-152-4"></span>impact on sensor performance and functionality.

increasing, but the degree of disturbance has not yet had a significant

*Description* Signal about the disturbance of the sensor by an external source.

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-152-2"></span>**[SWS\_ADI\_00533]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-152-1"></span>**9.1.7.33 StatusSensorHeating**

*Name* StatusSensorHeating *Kind* TYPE\_REFERENCE

*Description* Status of the sensor heating. *Range / Symbol Limit Description*

<span id="page-152-3"></span>**[SWS\_ADI\_00534]**{DRAFT} d

*Derived from* uint8\_t

*Range / Symbol Limit Description*

kNone 0x04 Normal mode.

<span id="page-152-0"></span>**9.1.7.32 SensorTransmitPowerReduced**

*Name* SensorTransmitPowerReduced

*Range / Symbol Limit Description*

*Description* Enumeration if the sensor works with full output power.

kUnknown 0x02 Sensor Transmit Power status is unknown.

kNormalOperation 0x00 Transmit output power normal. kOutputPowerLimited 0x01 Transmit output power reduced.

*Kind* TYPE\_REFERENCE

4

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

kHeatingOff 0x00 No heating active. kHeatingLevel 0x01 Sensor heating active. kHeatingError 0x02 Sensor heating is defect.

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-153-0"></span>**9.1.7.34 StatusSensorCleaning**

<span id="page-153-4"></span>*Name* StatusSensorCleaning *Kind* TYPE\_REFERENCE

*Description* Status of the sensor cleaning. *Range / Symbol Limit Description*

kCleaningIdle 0x00 Sensor cleaning is not active. kCleaningActive 0x01 Sensor cleaning is active

kCleaningNeeded 0x02 Sensor cleaning should be performed. kUnknown 0x03 The sensor cleaning status is unknown.

<span id="page-153-2"></span>**[SWS\_ADI\_00535]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-153-1"></span>**9.1.7.35 SensorTimeSync**

<span id="page-153-3"></span>**[SWS\_ADI\_00536]**{DRAFT} d

*Derived from* uint8\_t

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Name* SensorTimeSync *Kind* TYPE\_REFERENCE

*Description* Status of the sensor time synchronisation.

kWithinLimits 0x00 Time synchronization inside limits.

kOutOfLimits 0x01 Time synchronization time accuracy limits violated.

kUnknown 0x04 The time synchronization status is unknown.

kOffset 0x03 Time offset value. Requires: Sensor time sync offset value

kTimeout 0x02 Time synchronization timeout elapsed (no valid time synchronization

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

154 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-153-5"></span>cycle within timeout interval).

*Range / Symbol Limit Description*

kUnknown 0x03 The sensor heating status is unknown.

<span id="page-154-0"></span>**9.1.7.36 SensorPerformanceSegments**

*Name* SensorPerformanceSegments

*Subelements* NumberOfValidFieldOfViewSegments uint8\_t

*Description* Represents the performance segments related information.

*Subelements* SensorPerformanceInterfaceHeader [InterfaceHeader](#page-52-7)

*Description* Represents the sensor performance interface information.

<span id="page-154-6"></span>ValidPeformanceSegmentsList [ValidPeformanceSegmentVector](#page-150-4)

<span id="page-154-8"></span>SensorPerformanceSegmentsInformation [SensorPerformanceSegments](#page-154-6)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-154-7"></span>InputSingalStatus [SensorInputSignalStatus](#page-151-7)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

155 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-154-3"></span>**[SWS\_ADI\_00537]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-154-4"></span>**[SWS\_ADI\_00538]**{DRAFT} d

*Derived from* -

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-154-2"></span>**9.1.7.38 InputSignalStatus**

<span id="page-154-5"></span>**[SWS\_ADI\_00541]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

*Name* InputSignalStatus *Kind* STRUCTURE

*Subelements* InputSignalType [SensorInputSignalType](#page-151-6)

*Description* Represents the input signal information.

<span id="page-154-1"></span>**9.1.7.37 SensorPerformanceInterface**

*Name* SensorPerformanceInterface

<span id="page-155-0"></span>**9.1.7.39 ValidInputSignalStatusVector**

<span id="page-155-6"></span>*Name* ValidInputSignalStatusVector

*Description* Represents a list of input singal information.

*Subelements* NumberOfValidSensorOperationModes uint8\_t

*Description* Represents the sensor health related information.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

<span id="page-155-7"></span>ValidSensorOperationModesList [ValidSensorOperationModeVector](#page-149-4)

ValidSenorInputSignalStatusList [ValidInputSignalStatusVector](#page-155-6) SensorExternalDisturbed [SensorExternalDisturbed](#page-151-8) (optional)

SensorTransmitPowerReduced [SensorTransmitPowerReduced](#page-152-4) (optional)

SensorDefectDetectedInformation [SensorDefectDetected](#page-148-5) SensorDefectReasonInformation [SensorDefectReason](#page-148-6)

SensorTemperatureStatus [SensorTemperatureStatus](#page-150-5) NumberOfValidSensorInputSignalStatuses uint8\_t

SensorHeatingStatus [StatusSensorHeating](#page-152-5) (optional) SensorCleaningStatus [StatusSensorCleaning](#page-153-4) (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

156 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

SupplyVoltageStatus [StatusSupplyVoltage](#page-149-5)

SensorTimeSync [SensorTimeSync](#page-153-5) (optional) SensorTimeSyncOffsetValue float (optional)

*Subelements* [InputSignalStatus](#page-154-7)

<span id="page-155-3"></span>**[SWS\_ADI\_00542]**{DRAFT} d

*Kind* VECTOR

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-155-1"></span>**9.1.7.40 SensorHealthStatus**

<span id="page-155-4"></span>**[SWS\_ADI\_00543]**{DRAFT} d

*Derived from* -

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-155-5"></span>**[SWS\_ADI\_00547]**{DRAFT} d

<span id="page-155-2"></span>**9.1.7.41 SensorHealthInformationInterface**

*Name* SensorHealthStatus *Kind* STRUCTURE

*Derived from* -

*Name* SensorHealthInformationInterface

*Subelements* SensorHealthInformationInterfaceHeader [InterfaceHeader](#page-52-7)

*Description* Represents the sensor Health interface information.

This chapter lists all provided service interfaces of the [ADI](#page-11-1).

*Kind* ProvidedPort *Interface* SensorInterface

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004\)](#page-22-0)*

5

157 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-156-5"></span>SensorHealthStatusInformation [SensorHealthStatus](#page-155-7) (optional)

CaliberationInformation [Caliberation](#page-56-5) (optional) SensorCluster [SensorCluster](#page-58-6) (optional)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004,](#page-22-0) [RS\\_ADI\\_00012,](#page-24-0)*

*Kind* STRUCTURE

*[RS\\_ADI\\_00013,](#page-27-0) [RS\\_ADI\\_00014\)](#page-30-0)*

<span id="page-156-0"></span>**9.2 Service Interfaces**

<span id="page-156-1"></span>**9.2.1 Sensor Interfaces Port**

<span id="page-156-3"></span>**[SWS\_ADI\_01000]**{DRAFT} d

<span id="page-156-2"></span>**9.2.2 Object level Interfaces**

<span id="page-156-4"></span>**[SWS\_ADI\_01001]**{DRAFT} d

*NameSpace* ara::adi::sensoritf

*Method* Capability

*FireAndForget* false *Parameter* CapVector

*Name* PotentiallyMovingObjectsService

*Description* Get the capability vector of the service.

*Name* SensorInterface

*Description Variation*

*Derived from* -

4

the event. *Type* [CapabilityVector](#page-42-8)

*Description* The potentially moving object list is reported by a sensor in a measurement cycle.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004\)](#page-22-0)*

the event. *Type* [CapabilityVector](#page-42-8)

*Description* The road object list is reported by a sensor in a measurement cycle.

the event.

*Type* [CapabilityVector](#page-42-8)

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004\)](#page-22-0)*

*Variation*

<span id="page-157-0"></span>**[SWS\_ADI\_01002]**{DRAFT} d

*Name* RoadObjectsService *NameSpace* ara::adi::sensoritf

*Method* Capability

*FireAndForget* false

*Parameter*

*Direction* OUT

*Type* [PotentiallyMovingObjectInterface](#page-75-8)

*Events* PotentiallyMovingObjectInterfaceEvent

*Description* Get the capability vector of the service.

*Direction* OUT

capVector

*Variation*

*Events* RoadObjectInterfaceEvent

*Type* [RoadObjectInterface](#page-81-6)

<span id="page-157-1"></span>**[SWS\_ADI\_01003]**{DRAFT} d

*Name* StaticObjectsService *NameSpace* ara::adi::sensoritf

*Description* Get the capability vector of the service.

capVector

*Method* Capability

*FireAndForget* false

*Parameter*

*Description* The capability vector of the service indicates the presence of the optional signals of

*Description* The capability vector of the servie indicates the presence of the optional signals of

*Description* The capability vector of the servie indicates the presence of the optional signals of

5

158 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

4

*Description* The capability vector of the servie indicates the presence of the optional signals of

*Description* The capability vector of the servie indicates the presence of the optional signals of

5

159 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Variation*

*Events* StaticObjectInterfaceEvent

*Type* [StaticObjectInterface](#page-115-7)

<span id="page-158-0"></span>**9.2.3 Feature level Interfaces**

<span id="page-158-1"></span>**[SWS\_ADI\_01004]**{DRAFT} d

*Name* CameraFeaturesService *NameSpace* ara::adi::sensoritf

*Description* Get the capability vector of the service.

*Direction* OUT

capVector

*Variation*

*Events* CameraFeatureInterfaceEvent

*Type* [CameraFeatureInterface](#page-124-8)

<span id="page-158-2"></span>**[SWS\_ADI\_01005]**{DRAFT} d

*NameSpace* ara::adi::sensoritf

*Method* Capability

*FireAndForget* false *Parameter* capVector

*Name* UltrasonicFeaturesService

*Description* Get the capability vector of the service.

*Method* Capability

*FireAndForget* false

c*[\(RS\\_ADI\\_00001\)](#page-15-1)*

*Parameter*

*Direction* OUT

*Description* The static object list is reported by a sensor in a measurement cycle.

the event. *Type* [CapabilityVector](#page-42-8)

*Description* The camera feature list is reported by a sensor during one measurement cycle.

the event.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004\)](#page-22-0)*

4

*Description* The capability vector of the servie indicates the presence of the optional signals of

5

160 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Type* [CapabilityVector](#page-42-8)

*Description* The Ultrasonic Feature list is reported by a sensor in a measurement cycle.

the event. *Type* [CapabilityVector](#page-42-8)

*Description* The radar detection list is reported by a sensor in a measurement cycle.

*Variation*

*Events* UltrasonicFeatureInterfaceEvent

<span id="page-159-0"></span>**9.2.4 Detection level Interfaces**

<span id="page-159-2"></span>**[SWS\_ADI\_01006]**{DRAFT} d

*Name* RadarDetectionsService *NameSpace* ara::adi::sensoritf

*Description* Get the capability vector of the service.

*Direction* OUT

capVector

*Variation*

*Events* RadarDetectionsInterfaceEvent

<span id="page-159-1"></span>**[SWS\_ADI\_01007]**{DRAFT} d

*Name* LidarDetectionsService *NameSpace* ara::adi::sensoritf

*Description* Get the capability vector of the service.

*Method* Capability

*FireAndForget* false

c*[\(RS\\_ADI\\_00003\)](#page-20-0)*

*Method* Capability

*FireAndForget* false *Parameter* capVector

*Parameter*

*Type*

c*[\(RS\\_ADI\\_00004\)](#page-22-0)*

*Type* [UltrasonicFeatureInterface](#page-127-7)

*Direction* OUT

4

the event. *Type* [CapabilityVector](#page-42-8)

*Description* The Lidar detection list is reported by a sensor in a measurement cycle.

the event. *Type* [CapabilityVector](#page-42-8)

*Description* The camera detection list is reported by a sensor in a measurement cycle.

the event.

*Type* [CapabilityVector](#page-42-8)

*Variation*

*Events* LidarDetectionsInterfaceEvent

<span id="page-160-0"></span>**[SWS\_ADI\_01008]**{DRAFT} d

*NameSpace* ara::adi::sensoritf

*Method* Capability

*FireAndForget* false

c*[\(RS\\_ADI\\_00001\)](#page-15-1)*

*Parameter*

*Type*

*Name* CameraDetectionsService

*Description* Get the capability vector of the service.

*Direction* OUT

capVector

*Variation*

*Events* CameraDetectionsEvent

<span id="page-160-1"></span>**[SWS\_ADI\_01009]**{DRAFT} d

*NameSpace* ara::adi::sensoritf

*Method* Capability

*FireAndForget* false

*Parameter*

*Name* UltrasonicDetectionsService

capVector

*Description* Get the capability vector of the service.

*Type*

c*[\(RS\\_ADI\\_00002\)](#page-17-0)*

*Direction* OUT

*Description* The capability vector of the servie indicates the presence of the optional signals of

*Description* The capability vector of the servie indicates the presence of the optional signals of

*Description* The capability vector of the servie indicates the presence of the optional signals of

5

161 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

4

*Description* The capability vector of the servie indicates the presence of the optional signals of

*Description* The capability vector of the servie indicates the presence of the optional signals of

5

162 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Variation*

*Events* UltrasonicDetectionsInterfaceEvent

*Type*

c*[\(RS\\_ADI\\_00004\)](#page-22-0)*

<span id="page-161-0"></span>**9.2.5 Supportive Interfaces**

<span id="page-161-1"></span>**[SWS\_ADI\_01010]**{DRAFT} d

*NameSpace* ara::adi::sensoritf

*Method* Capability

*FireAndForget* false

*Parameter*

*Name* SensorPerformanceService

*Description* Get the capability vector of the service.

*Direction* OUT

*Description* The sensor performance information is reported by a sensor.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004\)](#page-22-0)*

the event.

capVector

*Variation*

*Events* SensorPerformanceInterfaceEvent

*Type* [SensorPerformanceInterface](#page-154-8)

*Name* SensorHealthInformationService

*Description* Get the capability vector of the service.

<span id="page-161-2"></span>**[SWS\_ADI\_01011]**{DRAFT} d

*NameSpace* ara::adi::sensoritf

*Method* Capability

*FireAndForget* false *Parameter* capVector

*Direction* OUT

*Description* The Ultrasonic Detection list is reported by a sensor in a measurement cycle.

the event. *Type* [CapabilityVector](#page-42-8)

4

163 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

*Type* [CapabilityVector](#page-42-8)

*Variation*

*Direction* OUT

*Description* The sensor health information is reported by a sensor.

c*[\(RS\\_ADI\\_00001,](#page-15-1) [RS\\_ADI\\_00002,](#page-17-0) [RS\\_ADI\\_00003,](#page-20-0) [RS\\_ADI\\_00004\)](#page-22-0)*

*Events* SensorHealthInformationInterfaceEvent

*Type* [SensorHealthInformationInterface](#page-156-5)

<span id="page-163-0"></span>**10 Capability Configuration**

<span id="page-163-2"></span>**10.1.1 PMObjectsService Capability Vector**

of the optional element, while 0 means absent.

The table below includes the capability bit setting for the optional elements for PMObjectsService, which also refers to ISO 23150.The Bit setting to 1 means the presence

**Bit Reference Singal in ISO23150 Reference Element in PMObjectService Option**

 Interface ID(A.1.4) [InterfaceId](#page-43-6) Autosar Service Cycle Counter(A.1.6.1) CycleCounter ara com Interface cycle time(A.1.7) InterfaceCycleTime ara com Interface cycle time variation(A.1.8) [InterfaceCycleTimeVariation](#page-43-7) ara com Information vehicle coordinate system(Table 46) InformationVehicleCoordinateSystem 0 Information sensor pose(Table 46) [InformationSensorPose](#page-51-6) 0 Sensor origin point x(A.1.22) SensorOriginPointX ara com Sensor origin point y(A.1.22) SensorOriginPointY ara com Sensor origin point z(A.1.22) SensorOriginPointZ ara com Sensor origin point x error(A.1.23) SensorOriginPointXError ara com Sensor origin point y error(A.1.23) SensorOriginPointYError ara com Sensor origin point z error(A.1.23) SensorOriginPointZError ara com Sensor origin point x x error (A.1.23) SensorOriginPointXXError ara com Sensor origin point x y error(A.1.23) SensorOriginPointXYError ara com Sensor origin point x z error(A.1.23) SensorOriginPointXZError ara com Sensor origin point y x error(A.1.23) SensorOriginPointYXError ara com Sensor origin point y y error A.1.23) SensorOriginPointYYError ara com Sensor origin point y z error (A.1.23) SensorOriginPointYZError ara com Sensor origin point z x error(A.1.23) SensorOriginPointZXError ara com Sensor origin point z y error (A.1.23) SensorOriginPointZYError ara com Sensor origin point z z error (A.1.23) SensorOriginPointZZError ara com Sensor orientation yaw(A.1.24) SensorOrientationYaw ara com Sensor orientation pitch(A.1.24) SensorOrientationPitch ara com Sensor orientation roll(A.1.24) SensorOrientationRoll ara com Sensor orientation yaw error(A.1.25) SensorOrientationYawError ara com Sensor orientation pitch error(A.1.25) SensorOrientationPitchError ara com Sensor orientation roll error(A.1.25) SensorOrientationRollError ara com Sensor orientation yaw yaw error (A.1.25) SensorOrientationYawYawError ara com Sensor orientation yaw pitch error (A.1.25) SensorOrientationYawPitchError ara com Sensor orientation yaw roll error (A.1.25) SensorOrientationYawRollError ara com Sensor orientation pitch yaw error (A.1.25) SensorOrientationPitchYawError ara com Sensor orientation pitch pitch error (A.1.25) SensorOrientationPitchPitchError ara com Sensor orientation pitch roll error (A.1.25) SensorOrientationPitchRollError ara com Sensor orientation roll yaw error (A.1.25) SensorOrientationRollYawError ara com

164 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-163-1"></span>**10.1 Object Level Service**

4

LimitXbegin

LimitYbegin

LimitZbegin

LimitXend

LimitYend

LimitZend

 Sensor orientation correction yaw(A.5.46) SensorOrientationCorrectionYaw ara com Sensor orientation correction pitch(A.5.46) SensorOrientationCorrectionPitch ara com Sensor orientation correction roll(A.5.46) SensorOrientationCorrectionRoll ara com Sensor orientation correction yaw error(A.5.47) SensorOrientationCorrectionYawError ara com

ror

ror

begin

itYawend

Pitchend

begin

lend

 Sensor cluster(Table 48) [SensorCluster](#page-58-6) 0 Tracking motion model(A.1.13) [TrackingMotionModel](#page-45-4) ara com Colour model type(A.1.15) [ColourModelType](#page-45-6) ara com Information ambiguity domain(Table 30) [InformationAmbiguityDomain](#page-59-5) 0 Radial velocity ambiguity domain begin(A.1.16) RadialVelocityAmbiguityDomainBegin ara com Radial velocity ambiguity domain end(A.1.16) RadialVelocityAmbiguityDomainEnd ara com

Pitchbegin

5

165 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

55 Sensor orientation correction pitch error(A.5.47) SensorOrientationCorrectionPitchEr-

56 Sensor orientation correction roll error(A.5.47) SensorOrientationCorrectionRollEr-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorPoseAngleCorrectionLimitYaw-

SensorPoseAngleCorrectionLim-

SensorPoseAngleCorrectionLimit-

SensorPoseAngleCorrectionLimit-

SensorPoseAngleCorrectionLimitRoll-

SensorPoseAngleCorrectionLimitRol-

**Bit Reference Singal in ISO23150 Reference Element in PMObjectService Option** Sensor orientation roll pitch error (A.1.25) SensorOrientationRollPitchError ara com Sensor orientation roll roll error (A.1.25) SensorOrientationRollRollError ara com Calibration(Table 48) Calibration 0 Calibration process state(A.5.42) [CalibrationProcessState](#page-56-6) ara com Sensor origin point correction x(A.5.43) SensorOriginPointCorrectionX ara com Sensor origin point correction y(A.5.43) SensorOriginPointCorrectionY ara com Sensor origin point correction z(A.5.43) SensorOriginPointCorrectionZ ara com Sensor origin point correction x error(A.5.44) SensorOriginPointCorrectionXError ara com Sensor origin point correction y error(A.5.44) SensorOriginPointCorrectionYError ara com Sensor origin point correction z error(A.5.44) SensorOriginPointCorrectionZError ara com

45 Sensor origin translation correction limit xbe-

46 Sensor origin translation correction limit

47 Sensor origin translation correction limit ybe-

48 Sensor origin translation correction limit

49 Sensor origin translation correction limit zbe-

50 Sensor origin translation correction limit

57 Sensor pose angle correction limit yawbe-

58 Sensor pose angle correction limit

59 Sensor pose angle correction limit pitchbe-

60 Sensor pose angle correction limit

61 Sensor pose angle correction limit rollbe-

62 Sensor pose angle correction limit rol-

gin(A.5.45)

xend(A.5.45)

gin(A.5.45)

yend(A.5.45)

gin(A.5.45)

zend(A.5.45)

gin(A.5.48)

gin(A.5.48)

gin(A.5.48)

lend(A.5.48)

yawend(A.5.48)

pitchend(A.5.48)

AUTOSAR AP R21-11

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

RecognisedPotentiallyMovingOb-

RecognisedPotentiallyMovingOb-

jectsCapability

jectsStatus

jectLevel

166 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

Object grouping ID(A.2.3) ObjectGroupingId ara com

 Time stamp reference object level(A.2.6) TimeStampReferenceObjectLevel ara com Observation status object level(A.2.7) ObservationStatusObjectLevel ara com Track quality(A.2.8) TrackQuality ara com Position object level z(A.2.13) PositionObjectLevelZ ara com Position object level z error(A.2.14) PositionObjectLevelZError ara com Orientation yaw(A.2.15) OrientationYaw ara com Orientation pitch(A.2.15) OrientationPitch ara com Orientation roll(A.2.15) OrientationRoll ara com Orientation yaw error(A.2.16) OrientationYawError ara com Orientation pitch error(A.2.16) OrientationPitchError ara com Orientation roll error(A.2.16) OrientationRollError ara com Reference point(A.2.17) [ReferencePoint](#page-60-2) ara com Road level(A.2.18) [RoadLevel](#page-61-7) ara com Bounding box(Table 9) [PotentiallyMovingObjectsBoundingBox](#page-68-6) 0 Bounding box extent height(A.2.19) BoundingBoxExtentHeight ara com Bounding box extent length error(A.2.20) BoundingBoxExtentLengthError ara com Bounding box extent width error(A.2.20) BoundingBoxExtentWidthError ara com Bounding box extent height error(A.2.20) BoundingBoxExtentHeightError ara com Bounding box ground clearance(A.2.21) BoundingBoxGroundClearance ara com Included geometric structures(A.2.22) [IncludedGeometricStructures](#page-62-6) ara com Velocity x object level(A.2.23) VelocityXObjectLevel ara com Velocity y object level(A.2.23) VelocityYObjectLevel ara com Velocity z object level(A.2.23) VelocityZObjectLevel ara com Velocity x object level error(A.2.24) VelocityXObjectLevelError ara com Velocity y object level error(A.2.24) VelocityYObjectLevelError ara com Velocity z object level error(A.2.24) VelocityZObjectLevelError ara com Acceleration x(A.2.25) AccelerationX ara com Acceleration y(A.2.25) AccelerationY ara com Acceleration z(A.2.25) AccelerationZ ara com Acceleration x error(A.2.26) AccelerationXError ara com Acceleration y error(A.2.26) AccelerationYError ara com

Number of valid observations object level(A.2.5) NumberOfValidObservationsOb-

**Bit Reference Singal in ISO23150 Reference Element in PMObjectService Option** Range ambiguity domain begin(A.1.17) RangeAmbiguityDomainBegin ara com Range ambiguity domain end(A.1.17) RangeAmbiguityDomainEnd ara com Angle azimuth ambiguity domain begin(A.1.18) AngleAzimuthAmbiguityDomainBegin ara com Angle azimuth ambiguity domain end(A.1.18) AngleAzimuthAmbiguityDomainEnd ara com Angle elevation ambiguity domain begin(A.1.19) AngleElevationAmbiguityDomainBegin ara com Angle elevation ambiguity domain end(A.1.19) AngleElevationAmbiguityDomainEnd ara com Interface applicability(A.1.20) [InterfaceApplicability](#page-47-4) ara com

Recognised potentially moving objects capabil-

Recognised potentially moving objects sta-

ity(A.1.10.1)

tus(A.1.11.1)

AUTOSAR AP R21-11

ara com

ara com

Autosar vector

4

OfRotationYaw

[dInformation](#page-71-5)

EdgeRightLane

[EdgeLeftLane](#page-66-6)

129 Percentage side lane left(A.2.42) PercentageSideLaneLeft ara com 130 Percentage side lane right(A.2.42) PercentageSideLaneRight ara com

131 Motion related information(Table 9) [PotentiallyMovingObjectsMotionRe-](#page-71-6)

132 Camera sensor technology specific(Table 9) [PotentiallyMovingObjectsCameraSen-](#page-74-7)

133 Radar sensor technology specific(Table 9) [PotentiallyMovingObjectsRadarSen-](#page-75-6)

134 Lidar sensor technology specific(Table 9) [PotentiallyMovingObjectsLidarSen-](#page-75-7)

EdgeRightLaneError

[EdgeLeftLaneError](#page-66-7)

[latedInformation](#page-71-6)

[sorTechnologySpecific](#page-74-7)

[sorTechnologySpecific](#page-75-6)

[sorTechnologySpecific](#page-75-7)

**Table 10.1: Capability Vector of PMObjectService**

The table below includes the capability bit setting for the optional elements for RObjectService, which also refers to ISO 23150.The Bit setting to 1 means the presence of

167 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

OfRotationYawError

RotationRateAtInstantaneousCentre-

RotationRateAtInstantaneousCentre-

AngleBetweenObjectEdgeAndLaneLeft-

[AngleBetweenObjectEdgeAndLaneRight-](#page-66-6)

AngleBetweenObjectEdgeAndLaneLeft-

[AngleBetweenObjectEdgeAndLaneRight-](#page-66-7)

**Bit Reference Singal in ISO23150 Reference Element in PMObjectService Option** Acceleration z error(A.2.26) AccelerationZError ara com Instantaneous centre of rotation x(A.2.27) InstantaneousCentreOfRotationX ara com Instantaneous centre of rotation y(A.2.27) InstantaneousCentreOfRotationY ara com Instantaneous centre of rotation x error(A.2.28) InstantaneousCentreOfRotationXError ara com Instantaneous centre of rotation y error(A.2.28) InstantaneousCentreOfRotationYError ara com

 Movement status(A.2.31) [MovementStatus](#page-61-6) ara com Lights(Table 9) [PotentiallyMovingObjectsLights](#page-70-8) 0 Person(Table 9) [PotentiallyMovingObjectsPerson](#page-71-4) 0 Person pose yaw error(A.2.38) PersonPoseYawError ara com Person pose pitch error(A.2.38) PersonPosePitchError ara com Person pose roll error(A.2.38) PersonPoseRollError ara com

124 Lane related information(Table 9) [PotentiallyMovingObjectsLaneRelate-](#page-71-5)

116 Rotation rate at instantaneous centre of rotation

117 Rotation rate at instantaneous centre of rotation

125 Angle between object edge and lane left edge

126 Angle between object edge and lane right edge

127 Angle between object edge and lane left edge

128 Angle between object edge and lane right edge

<span id="page-166-0"></span>**10.1.2 RObjectsService Capability Vector**

the optional element, while 0 means absent.

yaw(A.2.29)

yaw error(A.2.30)

right lane(A.2.40)

left lane(A.2.40)

right lane error(A.2.41)

left lane error(A.2.41)

AUTOSAR AP R21-11

ara com

ara com

0

ara com

ara com

ara com

ara com

0

0

0

0

**Bit Reference Singal in ISO23150 Reference Element in RObjectsService Option**

 Interface ID(A.1.4) [InterfaceId](#page-43-6) Autosar Service Cycle counter(A.1.6.1) CycleCounter ara com Interface cycle time(A.1.7) InterfaceCycleTime ara com Interface cycle time variation(A.1.8) [InterfaceCycleTimeVariation](#page-43-7) ara com Information vehicle coordinate system(Table 46) InformationVehicleCoordinateSystem 0 Information sensor pose(Table 46) [InformationSensorPose](#page-51-6) 0 Sensor origin point x(A.1.22) SensorOriginPointX ara com Sensor origin point y(A.1.22) SensorOriginPointY ara com Sensor origin point z(A.1.22) SensorOriginPointZ ara com Sensor origin point x error(A.1.23) SensorOriginPointXError ara com Sensor origin point y error(A.1.23) SensorOriginPointYError ara com Sensor origin point z error(A.1.23) SensorOriginPointZError ara com Sensor origin point x x error (A.1.23) SensorOriginPointXXError ara com Sensor origin point x y error (A.1.23) SensorOriginPointXYError ara com Sensor origin point x z error (A.1.23) SensorOriginPointXZError ara com Sensor origin point y x error (A.1.23) SensorOriginPointYXError ara com Sensor origin point y y error (A.1.23) SensorOriginPointYYError ara com Sensor origin point y z error (A.1.23) SensorOriginPointYZError ara com Sensor origin point z x error (A.1.23) SensorOriginPointZXError ara com Sensor origin point z y error (A.1.23) SensorOriginPointZYError ara com Sensor origin point z z error (A.1.23) SensorOriginPointZZError ara com Sensor orientation yaw(A.1.24) SensorOrientationYaw ara com Sensor orientation pitch(A.1.24) SensorOrientationPitch ara com Sensor orientation roll(A.1.24) SensorOrientationRoll ara com Sensor orientation yaw error(A.1.25) SensorOrientationYawError ara com Sensor orientation pitch error(A.1.25) SensorOrientationPitchError ara com Sensor orientation roll error(A.1.25) SensorOrientationRollError ara com Sensor orientation yaw yaw error (A.1.25) SensorOrientationYawYawError ara com Sensor orientation yaw pitch error (A.1.25) SensorOrientationYawPitchError ara com Sensor orientation yaw roll error (A.1.25) SensorOrientationYawRollError ara com Sensor orientation pitch yaw error (A.1.25) SensorOrientationPitchYawError ara com Sensor orientation pitch pitch error (A.1.25) SensorOrientationPitchPitchError ara com Sensor orientation pitch roll error (A.1.25) SensorOrientationPitchRollError ara com Sensor orientation roll yaw error (A.1.25) SensorOrientationRollYawError ara com Sensor orientation roll pitch error (A.1.25) SensorOrientationRollPitchError ara com Sensor orientation roll roll error (A.1.25) SensorOrientationRollRollError ara com Calibration(Table 48) Calibration 0 Calibration process state(A.5.42) [CalibrationProcessState](#page-56-6) ara com Sensor origin point correction x(A.5.43) SensorOriginPointCorrectionX ara com Sensor origin point correction y(A.5.43) SensorOriginPointCorrectionY ara com Sensor origin point correction z(A.5.43) SensorOriginPointCorrectionZ ara com Sensor origin point correction x error(A.5.44) SensorOriginPointCorrectionXError ara com Sensor origin point correction y error(A.5.44) SensorOriginPointCorrectionYError ara com Sensor origin point correction z error(A.5.44) SensorOriginPointCorrectionZError ara com

168 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

4

LimitXbegin

LimitYbegin

LimitZbegin

LimitXend

LimitYend

LimitZend

 Sensor orientation correction yaw(A.5.46) SensorOrientationCorrectionYaw ara com Sensor orientation correction pitch(A.5.46) SensorOrientationCorrectionPitch ara com Sensor orientation correction roll(A.5.46) SensorOrientationCorrectionRoll ara com Sensor orientation correction yaw error(A.5.47) SensorOrientationCorrectionYawError ara com

ror

ror

begin

itYawend

Pitchend

begin

lend

 Sensor cluster(Table 48) [SensorCluster](#page-58-6) 0 Tracking motion model(A.1.13) [TrackingMotionModel](#page-45-4) ara com Motion type(A.1.14) [MotionType](#page-45-5) ara com Colour model type(A.1.15) [ColourModelType](#page-45-6) ara com Information ambiguity domain(Table 30) [InformationAmbiguityDomain](#page-59-5) 0 Radial velocity ambiguity domain begin(A.1.16) RadialVelocityAmbiguityDomainBegin ara com Radial velocity ambiguity domain end(A.1.16) RadialVelocityAmbiguityDomainEnd ara com Range ambiguity domain begin(A.1.17) RangeAmbiguityDomainBegin ara com Range ambiguity domain end(A.1.17) RangeAmbiguityDomainEnd ara com Angle azimuth ambiguity domain begin(A.1.18) AngleAzimuthAmbiguityDomainBegin ara com Angle azimuth ambiguity domain end(A.1.18) AngleAzimuthAmbiguityDomainEnd ara com Angle elevation ambiguity domain begin(A.1.19) AngleElevationAmbiguityDomainBegin ara com Angle elevation ambiguity domain end(A.1.19) AngleElevationAmbiguityDomainEnd ara com Interface applicability(A.1.20) [InterfaceApplicability](#page-47-4) ara com Road surface(Table 12) [RoadSurface](#page-86-6) 0 Road surface roughness(A.2.52) RoadSurfaceRoughness ara com

Pitchbegin

5

169 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

55 Sensor orientation correction pitch error(A.5.47) SensorOrientationCorrectionPitchEr-

56 Sensor orientation correction roll error(A.5.47) SensorOrientationCorrectionRollEr-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorPoseAngleCorrectionLimitYaw-

SensorPoseAngleCorrectionLim-

SensorPoseAngleCorrectionLimit-

SensorPoseAngleCorrectionLimit-

SensorPoseAngleCorrectionLimitRoll-

SensorPoseAngleCorrectionLimitRol-

**Bit Reference Singal in ISO23150 Reference Element in RObjectsService Option**

45 Sensor origin translation correction limit xbe-

46 Sensor origin translation correction limit

47 Sensor origin translation correction limit ybe-

48 Sensor origin translation correction limit

49 Sensor origin translation correction limit zbe-

50 Sensor origin translation correction limit

57 Sensor pose angle correction limit yawbe-

58 Sensor pose angle correction limit

59 Sensor pose angle correction limit pitchbe-

60 Sensor pose angle correction limit

61 Sensor pose angle correction limit rollbe-

62 Sensor pose angle correction limit rol-

gin(A.5.45)

xend(A.5.45)

gin(A.5.45)

yend(A.5.45)

gin(A.5.45)

zend(A.5.45)

gin(A.5.48)

gin(A.5.48)

gin(A.5.48)

lend(A.5.48)

yawend(A.5.48)

pitchend(A.5.48)

AUTOSAR AP R21-11

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

Classifications

TypeConfidence

jectLevel

Polynomial z error(A.2.78) PolynomialZError V1 ara com (opti-

170 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

 Width polynomial(A.2.80) WidthPolynomial ara com Width polynomial error(A.2.81) WidthPolynomialError ara com Width polynomial confidence(A.2.82) WidthPolynomialConfidence ara com Height polynomial(A.2.83) HeightPolynomial ara com Height polynomial error(A.2.84) HeightPolynomialError ara com Height polynomial confidence(A.2.85) HeightPolynomialConfidence ara com Number of valid data ranges(A.2.86) NumberOfValidDataRanges Autosar vector Supported data range x begin(A.2.87) SupportedDataRangeXBegin ara com

 Time stamp reference object level(A.2.6) TimeStampReferenceObjectLevel ara com Observation status object level(A.2.7) ObservationStatusObjectLevel ara com Track quality(A.2.8) TrackQuality ara com Road object lane association(A.2.59) [RoadObjectLaneAssociation](#page-83-4) ara com Road object lane association confidence(A.2.60) RoadObjectLaneAssociationConfidence ara com Arrow orientation(A.2.61) ArrowOrientation ara com Arrow direction(A.2.62) [ArrowDirection](#page-78-2) ara com Number of valid sign classifications(A.2.63) NumberOfValidSignClassifications Autosar vector Sign classification type(A.2.64) [SignClassificationType](#page-79-4) ara com Sign classification type confidence(A.2.65) SignClassificationTypeConfidence ara com Sign value(A.2.66) SignValue ara com Sign value unit(A.2.67) [SignValueUnit](#page-79-5) ara com Sign state(A.2.68) [SignState](#page-85-8) ara com Colour tone(Table xxx) [ColourTone](#page-81-4) 0 Colour tone confidence object level(A.2.70) ColourToneConfidenceObjectLevel ara com Polynomials(Table 12) RoadMarkingsPolynomials 0 Polynomial coefficient z c0(A.2.76) PolynomialCoefficientZC0 ara com Polynomial coefficient z c1(A.2.76) PolynomialCoefficientZC1 ara com Polynomial coefficient z c2(A.2.76) PolynomialCoefficientZC2 ara com Polynomial coefficient z c3(A.2.76) PolynomialCoefficientZC3 ara com Polynomial y error(A.2.77) PolynomialYError ara com

NumberOfValidRoadSurfaceCondition-

RoadSurfaceConditionClassification-

RoadSurfaceConditionClassification-

**Bit Reference Singal in ISO23150 Reference Element in RObjectsService Option**

Type

 Track quality(A.2.8) TrackQuality ara com Measurement status object level(A.2.9) MeasurementStatusObjectLevel ara com Road markings(Table 12) [RoadMarkings](#page-93-6) 0 Recognized road markings capability(A.1.10.2) RecognizedRoadMarkingsCapability ara com Recognized road markings status(A.1.11.2) RecognizedRoadMarkingsStatus ara com Object grouping ID(A.2.3) ObjectGroupingId ara com

Number of valid observations object level(A.2.5) NumberOfValidObservationsOb-

Number of valid road surface condition classifi-

Road surface condition classification

Road surface condition classification type confi-

cations(A.2.53)

type(A.2.54)

dence(A.2.55)

AUTOSAR AP R21-11

Autosar vector

Autosar vector

mizeable API)

ara com

RecognisedRoadBoundariesCapability ara com

**Bit Reference Singal in ISO23150 Reference Element in RObjectsService Option** Supported data range x end(A.2.87) SupportedDataRangeXEnd ara com Supported axis(A.2.88) [SupportedAxis](#page-95-6) ara com Polylines(Table 12) RoadMarkingsPolylines 0 Vertex point z(A.2.92) VertexPointZ ara com Vertex point z error(A.2.93) VertexPointZError ara com Vertex point confidence x(A.2.94) VertexPointConfidenceX ara com Vertex point confidence y(A.2.94) VertexPointConfidenceY ara com Vertex point confidence z(A.2.94) VertexPointConfidenceZ ara com Width vertex(A.2.95) WidthVertex ara com Width vertex error(A.2.96) WidthVertexError ara com Width vertex confidence(A.2.97) WidthVertexConfidence ara com Height vertex(A.2.98) HeightVertex ara com Height vertex error(A.2.99) HeightVertexError ara com Height vertex confidence(A.2.100) HeightVertexConfidence ara com Road boundaries(Table 12) [RoadBoundaries](#page-84-4) 0

 Recognised road boundaries status(A.1.11.3) RecognisedRoadBoundariesStatus ara com Object grouping ID(A.2.3) ObjectGroupingId ara com

 Time stamp reference object level(A.2.6) TimeStampReferenceObjectLevel ara com Observation status object level(A.2.7) ObservationStatusObjectLevel ara com Track quality(A.2.8) TrackQuality ara com Road object lane association(A.2.59) [RoadObjectLaneAssociation](#page-83-4) ara com Road object lane association confidence(A.2.60) RoadObjectLaneAssociationConfidence ara com Colour tone(Table xxx) [ColourTone](#page-81-4) 0 Colour tone confidence object level(A.2.70) ColourToneConfidenceObjectLevel ara com Polynomials(Table 12) RoadBoundariesPolynomials 0 Polynomial coefficient z c0(A.2.76) PolynomialCoefficientZC0 ara com Polynomial coefficient z c1(A.2.76) PolynomialCoefficientZC1 ara com Polynomial coefficient z c2(A.2.76) PolynomialCoefficientZC2 ara com Polynomial coefficient z c3(A.2.76) PolynomialCoefficientZC3 ara com Polynomial y error(A.2.77) PolynomialYError ara com

jectLevel

Polynomial z error(A.2.78) PolynomialZError V1 ara com (opti-

171 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

 Width polynomial(A.2.80) WidthPolynomial ara com Width polynomial error(A.2.81) WidthPolynomialError ara com Width polynomial confidence(A.2.82) WidthPolynomialConfidence ara com Height polynomial(A.2.83) HeightPolynomial ara com Height polynomial error(A.2.84) HeightPolynomialError ara com Height polynomial confidence(A.2.85) HeightPolynomialConfidence ara com Number of valid data ranges(A.2.86) NumberOfValidDataRanges Autosar vector Supported data range x begin(A.2.87) SupportedDataRangeXBegin ara com Supported data range x end(A.2.87) SupportedDataRangeXEnd ara com

Number of valid observations object level(A.2.5) NumberOfValidObservationsOb-

Recognised road boundaries capability

(A.1.10.3)

AUTOSAR AP R21-11

Autosar vector

mizeable API)

**Table 10.2: Capability Vector of RObjectsService**

The table below includes the capability bit setting for the optional elements for SObjectsService, which also refers to ISO 23150.The Bit setting to 1 means the presence

**Bit Reference Singal in ISO23150 Reference Element in SObjectsService Option**

 Interface ID(A.1.4) [InterfaceId](#page-43-6) Autosar Service Cycle counter(A.1.6.1) CycleCounter ara com Interface cycle time(A.1.7) InterfaceCycleTime ara com Interface cycle time variation(A.1.8) [InterfaceCycleTimeVariation](#page-43-7) ara com Information vehicle coordinate system(Table 46) InformationVehicleCoordinateSystem 0 Information sensor pose(Table 46) [InformationSensorPose](#page-51-6) 0 Sensor origin point x(A.1.22) SensorOriginPointX ara com Sensor origin point y(A.1.22) SensorOriginPointY ara com Sensor origin point z(A.1.22) SensorOriginPointZ ara com Sensor origin point x error(A.1.23) SensorOriginPointXError ara com Sensor origin point y error(A.1.23) SensorOriginPointYError ara com Sensor origin point z error(A.1.23) SensorOriginPointZError ara com Sensor origin point x x error (A.1.23) SensorOriginPointXXError ara com Sensor origin point x y error (A.1.23) SensorOriginPointXYError ara com Sensor origin point x z error (A.1.23) SensorOriginPointXZError ara com Sensor origin point y x error (A.1.23) SensorOriginPointYXError ara com Sensor origin point y y error (A.1.23) SensorOriginPointYYError ara com Sensor origin point y z error (A.1.23) SensorOriginPointYZError ara com Sensor origin point z x error (A.1.23) SensorOriginPointZXError ara com

172 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-171-0"></span>**10.1.3 SObjectsService Capability Vector**

of the optional element, while 0 means absent.

**Bit Reference Singal in ISO23150 Reference Element in RObjectsService Option** Supported axis(A.2.88) [SupportedAxis](#page-95-6) ara com Polylines(Table 12) RoadBoundariesPolylines 0 Vertex point z(A.2.92) VertexPointZ ara com Vertex point z error(A.2.93) VertexPointZError ara com Vertex point confidence x(A.2.94) VertexPointConfidenceX ara com Vertex point confidence y(A.2.94) VertexPointConfidenceY ara com Vertex point confidence z(A.2.94) VertexPointConfidenceZ ara com Width vertex(A.2.95) WidthVertex ara com Width vertex error(A.2.96) WidthVertexError ara com Width vertex confidence(A.2.97) WidthVertexConfidence ara com Height vertex(A.2.98) HeightVertex ara com Height vertex error(A.2.99) HeightVertexError ara com Height vertex confidence(A.2.100) HeightVertexConfidence ara com

4

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorPoseAngleCorrectionLimitYaw-

LimitXbegin

LimitYbegin

LimitZbegin

LimitXend

LimitYend

LimitZend

 Sensor orientation correction yaw(A.5.46) SensorOrientationCorrectionYaw ara com Sensor orientation correction pitch(A.5.46) SensorOrientationCorrectionPitch ara com Sensor orientation correction roll(A.5.46) SensorOrientationCorrectionRoll ara com Sensor orientation correction yaw error(A.5.47) SensorOrientationCorrectionYawError ara com

ror

ror

begin

5

173 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

55 Sensor orientation correction pitch error(A.5.47) SensorOrientationCorrectionPitchEr-

56 Sensor orientation correction roll error(A.5.47) SensorOrientationCorrectionRollEr-

**Bit Reference Singal in ISO23150 Reference Element in SObjectsService Option** Sensor origin point z y error (A.1.23) SensorOriginPointZYError ara com Sensor origin point z z error (A.1.23) SensorOriginPointZZError ara com Sensor orientation yaw(A.1.24) SensorOrientationYaw ara com Sensor orientation pitch(A.1.24) SensorOrientationPitch ara com Sensor orientation roll(A.1.24) SensorOrientationRoll ara com Sensor orientation yaw error(A.1.25) SensorOrientationYawError ara com Sensor orientation pitch error(A.1.25) SensorOrientationPitchError ara com Sensor orientation roll error(A.1.25) SensorOrientationRollError ara com Sensor orientation yaw yaw error (A.1.25) SensorOrientationYawYawError ara com Sensor orientation yaw pitch error (A.1.25) SensorOrientationYawPitchError ara com Sensor orientation yaw roll error (A.1.25) SensorOrientationYawRollError ara com Sensor orientation pitch yaw error (A.1.25) SensorOrientationPitchYawError ara com Sensor orientation pitch pitch error (A.1.25) SensorOrientationPitchPitchError ara com Sensor orientation pitch roll error (A.1.25) SensorOrientationPitchRollError ara com Sensor orientation roll yaw error (A.1.25) SensorOrientationRollYawError ara com Sensor orientation roll pitch error (A.1.25) SensorOrientationRollPitchError ara com Sensor orientation roll roll error (A.1.25) SensorOrientationRollRollError ara com Calibration(Table 48) Calibration 0 Calibration process state(A.5.42) [CalibrationProcessState](#page-56-6) ara com Sensor origin point correction x(A.5.43) SensorOriginPointCorrectionX ara com Sensor origin point correction y(A.5.43) SensorOriginPointCorrectionY ara com Sensor origin point correction z(A.5.43) SensorOriginPointCorrectionZ ara com Sensor origin point correction x error(A.5.44) SensorOriginPointCorrectionXError ara com Sensor origin point correction y error(A.5.44) SensorOriginPointCorrectionYError ara com Sensor origin point correction z error(A.5.44) SensorOriginPointCorrectionZError ara com

45 Sensor origin translation correction limit xbe-

46 Sensor origin translation correction limit

47 Sensor origin translation correction limit ybe-

48 Sensor origin translation correction limit

49 Sensor origin translation correction limit zbe-

50 Sensor origin translation correction limit

57 Sensor pose angle correction limit yawbe-

gin(A.5.45)

xend(A.5.45)

gin(A.5.45)

yend(A.5.45)

gin(A.5.45)

zend(A.5.45)

gin(A.5.48)

AUTOSAR AP R21-11

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

4

itYawend

Pitchend

begin

lend

ity

jectLevel

5

174 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

79 Recognised general landmarks status(A.2.49) RecognisedGeneralLandmarksStatus ara com 80 Object grouping ID(A.2.53) ObjectGroupingId ara com

 Time stamp reference object level() TimeStampReferenceObjectLevel ara com Observation status object level(A.2.8) ObservationStatusObjectLevel ara com Track quality() TrackQuality ara com Position object level z(A.2.6) PositionObjectLevelZ ara com Position object level z error(A.2.8) PositionObjectLevelZError ara com Orientation yaw(A.2.9) OrientationYaw ara com Orientation pitch() OrientationPitch ara com Orientation roll(Table 12) OrientationRoll ara com Orientation yaw error(A.2.56) OrientationYawError ara com Orientation pitch error() OrientationPitchError ara com Orientation roll error(A.2.57) OrientationRollError ara com Reference point(A.2.58) [ReferencePoint](#page-60-2) ara com Bounding box(A.2.60) GeneralLandmarksBoundingBox 0 Bounding box extent height(A.2.63) BoundingBoxExtentHeight ara com Bounding box extent length error() BoundingBoxExtentLengthError ara com

 Sensor cluster(Table 48) [SensorCluster](#page-58-6) 0 Tracking motion model(A.1.13) [TrackingMotionModel](#page-45-4) ara com Motion type(A.1.14) [MotionType](#page-45-5) ara com Colour model type(A.1.15) [ColourModelType](#page-45-6) ara com Information ambiguity domain(Table 30) [InformationAmbiguityDomain](#page-59-5) 0 Radial velocity ambiguity domain begin(A.1.16) RadialVelocityAmbiguityDomainBegin ara com Radial velocity ambiguity domain end(A.1.16) RadialVelocityAmbiguityDomainEnd ara com Range ambiguity domain begin(A.1.17) RangeAmbiguityDomainBegin ara com Range ambiguity domain end(A.1.17) RangeAmbiguityDomainEnd ara com Angle azimuth ambiguity domain begin(A.1.18) AngleAzimuthAmbiguityDomainBegin ara com Angle azimuth ambiguity domain end(A.1.18) AngleAzimuthAmbiguityDomainEnd ara com Angle elevation ambiguity domain begin(A.1.19) AngleElevationAmbiguityDomainBegin ara com Angle elevation ambiguity domain end(A.1.19) AngleElevationAmbiguityDomainEnd ara com Interface applicability(A.1.20) [InterfaceApplicability](#page-47-4) ara com General landmarks(Table 12) [GeneralLandmarks](#page-105-4) 0

Pitchbegin

SensorPoseAngleCorrectionLim-

SensorPoseAngleCorrectionLimit-

SensorPoseAngleCorrectionLimit-

SensorPoseAngleCorrectionLimitRoll-

SensorPoseAngleCorrectionLimitRol-

RecognisedGeneralLandmarksCapabil-

NumberOfValidObservationsOb-

**Bit Reference Singal in ISO23150 Reference Element in SObjectsService Option**

58 Sensor pose angle correction limit

59 Sensor pose angle correction limit pitchbe-

60 Sensor pose angle correction limit

61 Sensor pose angle correction limit rollbe-

62 Sensor pose angle correction limit rol-

78 Recognised general landmarks capabil-

81 Number of valid observations object

yawend(A.5.48)

pitchend(A.5.48)

gin(A.5.48)

gin(A.5.48)

lend(A.5.48)

ity(A.2.48)

level(A.2.54)

AUTOSAR AP R21-11

ara com

ara com

ara com

ara com

ara com

ara com

Autosar vector

jectLevel

cations

fidence

jectLevel

ColourTone

jectLevel

175 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

Colour tone(A.2.85) TrafficSignsColourTone global struct

 Position object level z(Table 12) PositionObjectLevelZ ara com Position object level z error(A.2.72) PositionObjectLevelZError ara com

 Time stamp reference object level(A.2.92) TimeStampReferenceObjectLevel ara com Observation status object level(A.2.93) ObservationStatusObjectLevel ara com Track quality(A.2.93) TrackQuality ara com

 Colour tone confidence object level(A.1.11.3) ColourToneConfidenceObjectLevel ara com Traffic lights(A.2.6) [TrafficLights](#page-115-6) 0 Recognised traffic lights capability(A.2.7) RecognisedTrafficLightsCapability ara com Recognised traffic lights status() RecognisedTrafficLightsStatus ara com Object grouping ID() ObjectGroupingId ara com

 Time stamp reference object level(A.2.60) TimeStampReferenceObjectLevel ara com Observation status object level(Table xxx) ObservationStatusObjectLevel ara com Track quality(A.2.69) TrackQuality ara com Position object level z(A.2.76) PositionObjectLevelZ ara com Position object level z error(A.2.76) PositionObjectLevelZError ara com Orientation yaw(A.2.77) OrientationYaw ara com Orientation pitch(A.2.78) OrientationPitch ara com Orientation roll(A.2.79) OrientationRoll ara com Orientation yaw error(A.2.79) OrientationYawError ara com Orientation pitch error(A.2.80) OrientationPitchError ara com Orientation roll error(A.2.81) OrientationRollError ara com

Colour tone() TrafficSignsSupplementarySigns-

Lane relevance classification type(A.2.81) [LaneRelevanceClassificationType](#page-98-6) ara com

 Time stamp reference object level(A.2.72) TimeStampReferenceObjectLevel ara com Observation status object level(A.2.73) ObservationStatusObjectLevel ara com Track quality(A.2.74) TrackQuality ara com Sign geometry(A.2.78) [SignGeometry](#page-97-3) ara com

NumberOfValidObservationsOb-

NumberOfValidLaneRelevanceClassifi-

LaneRelevanceClassificationTypeCon-

NumberOfValidObservationsOb-

NumberOfValidObservationsOb-

**Bit Reference Singal in ISO23150 Reference Element in SObjectsService Option** Bounding box extent width error(A.2.64) BoundingBoxExtentWidthError ara com Bounding box extent height error(A.2.65) BoundingBoxExtentHeightError ara com Traffic signs() [TrafficSigns](#page-109-6) 0 Recognised traffic signs capability(Table xxx) RecognisedTrafficSignsCapability ara com Recognised traffic signs status() RecognisedTrafficSignsStatus ara com Object grouping ID() ObjectGroupingId ara com

Number of valid observations object

Number of valid lane relevance classifica-

Lane relevance classification type confi-

Number of valid observations object

Number of valid observations object

level(A.2.71)

tions(A.2.79)

dence(A.2.82)

level(A.2.92)

level(A.2.103)

(A.2.87)

AUTOSAR AP R21-11

Autosar vector

Autosar vector

Autosar vector

global struct

Autosar vector

4

fidence

cations

fidence

**Table 10.3: Capability Vector of SObjectsService**

The table below includes the capability bit setting for the optional elements for CameraFeatureService, which also refers to ISO 23150.The Bit setting to 1 means the

**Bit Reference Singal in ISO23150 Reference Element in CameraFeatureService Option**

 Interface ID(A.1.4) [InterfaceId](#page-43-6) Autosar Service Cycle counter(A.1.6.1) CycleCounter ara com Interface cycle time(A.1.7) InterfaceCycleTime ara com Interface cycle time variation(A.1.8) [InterfaceCycleTimeVariation](#page-43-7) ara com Information vehicle coordinate system(Table 46) InformationVehicleCoordinateSystem 0 Information sensor pose(Table 46) [InformationSensorPose](#page-51-6) 0 Sensor origin point x(A.1.22) SensorOriginPointX ara com Sensor origin point y(A.1.22) SensorOriginPointY ara com

5

176 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

154 Lane relevance classification type() [LaneRelevanceClassificationType](#page-98-6) ara com

 Time stamp reference object level(A.2.93) TimeStampReferenceObjectLevel ara com Observation status object level(A.2.93) ObservationStatusObjectLevel ara com Track quality(A.2.94) TrackQuality ara com Light shape value(A.2.100) LightShapeValue ara com Colour() [TrafficLightsSpotsColour](#page-111-8) 0 Position object level z() PositionObjectLevelZ ara com Position object level z error() PositionObjectLevelZError ara com

153 Number of valid lane relevance classifications() NumberOfValidLaneRelevanceClassifi-

155 Lane relevance classification type confidence() LaneRelevanceClassificationTypeCon-

jectLevel

TotalNumberOfTrafficLightSpotsCon-

NumberOfValidObservationsOb-

**Bit Reference Singal in ISO23150 Reference Element in SObjectsService Option** Reference point(A.2.82) [ReferencePoint](#page-60-2) ara com Bounding box(A.2.85) TrafficLightsBoundingBox 0 Bounding box extent length(A.2.86) BoundingBoxExtentLength ara com Bounding box extent length error(A.2.87) BoundingBoxExtentLengthError ara com Bounding box extent width error(A.2.88) BoundingBoxExtentWidthError ara com Bounding box extent height error() BoundingBoxExtentHeightError ara com Total number of traffic light spots(Table 12) TotalNumberOfTrafficLightSpots Autosar vector

144 Total number of traffic light spots confi-

145 Number of valid observations object

<span id="page-175-0"></span>**10.2 Feature Level Service**

<span id="page-175-1"></span>**10.2.1 CameraFeatureService Capability Vector**

presence of the optional element, while 0 means absent.

dence(A.2.89)

level(A.2.92)

AUTOSAR AP R21-11

Autosar vector

Autosar vector

Autosar vector

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

ara com

ara com

ara com

ara com

ara com

LimitXbegin

LimitYbegin

LimitZbegin

177 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

LimitXend

LimitYend

**Bit Reference Singal in ISO23150 Reference Element in CameraFeatureService Option** Sensor origin point z(A.1.22) SensorOriginPointZ ara com Sensor origin point x error(A.1.23) SensorOriginPointXError ara com Sensor origin point y error(A.1.23) SensorOriginPointYError ara com Sensor origin point z error(A.1.23) SensorOriginPointZError ara com Sensor origin point x x error (A.1.23) SensorOriginPointXXError ara com Sensor origin point x y error (A.1.23) SensorOriginPointXYError ara com Sensor origin point x z error (A.1.23) SensorOriginPointXZError ara com Sensor origin point y x error (A.1.23) SensorOriginPointYXError ara com Sensor origin point y y error (A.1.23) SensorOriginPointYYError ara com Sensor origin point y z error (A.1.23) SensorOriginPointYZError ara com Sensor origin point z x error (A.1.23) SensorOriginPointZXError ara com Sensor origin point z y error (A.1.23) SensorOriginPointZYError ara com Sensor origin point z z error (A.1.23) SensorOriginPointZZError ara com Sensor orientation yaw(A.1.24) SensorOrientationYaw ara com Sensor orientation pitch(A.1.24) SensorOrientationPitch ara com Sensor orientation roll(A.1.24) SensorOrientationRoll ara com Sensor orientation yaw error(A.1.25) SensorOrientationYawError ara com Sensor orientation pitch error(A.1.25) SensorOrientationPitchError ara com Sensor orientation roll error(A.1.25) SensorOrientationRollError ara com Sensor orientation yaw yaw error (A.1.25) SensorOrientationYawYawError ara com Sensor orientation yaw pitch error (A.1.25) SensorOrientationYawPitchError ara com Sensor orientation yaw roll error (A.1.25) SensorOrientationYawRollError ara com Sensor orientation pitch yaw error (A.1.25) SensorOrientationPitchYawError ara com Sensor orientation pitch pitch error (A.1.25) SensorOrientationPitchPitchError ara com Sensor orientation pitch roll error (A.1.25) SensorOrientationPitchRollError ara com Sensor orientation roll yaw error (A.1.25) SensorOrientationRollYawError ara com Sensor orientation roll pitch error (A.1.25) SensorOrientationRollPitchError ara com Sensor orientation roll roll error (A.1.25) SensorOrientationRollRollError ara com Calibration(Table 48) Calibration 0 Calibration process state(A.5.42) [CalibrationProcessState](#page-56-6) ara com Sensor origin point correction x(A.5.43) SensorOriginPointCorrectionX ara com Sensor origin point correction y(A.5.43) SensorOriginPointCorrectionY ara com Sensor origin point correction z(A.5.43) SensorOriginPointCorrectionZ ara com Sensor origin point correction x error(A.5.44) SensorOriginPointCorrectionXError ara com Sensor origin point correction y error(A.5.44) SensorOriginPointCorrectionYError ara com Sensor origin point correction z error(A.5.44) SensorOriginPointCorrectionZError ara com

Sensor origin translation correction limit xbe-

Sensor origin translation correction limit

Sensor origin translation correction limit ybe-

Sensor origin translation correction limit

Sensor origin translation correction limit zbe-

gin(A.5.45)

xend(A.5.45)

gin(A.5.45)

yend(A.5.45)

gin(A.5.45)

4

LimitZend

SensorOriginTranslationCorrection-

SensorPoseAngleCorrectionLimitYaw-

SensorPoseAngleCorrectionLim-

SensorPoseAngleCorrectionLimit-

SensorPoseAngleCorrectionLimit-

SensorPoseAngleCorrectionLimitRoll-

SensorPoseAngleCorrectionLimitRol-

NumberOfValidObservationsFea-

tureLevel

5

178 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

 Time stamp reference feature level(A.2.8) TimeStampReferenceFeatureLevel ara com Observation status feature level(A.2.9) ObservationStatusFeatureLevel ara com Colour tone confidence feature level(A.2.6) ColourToneConfidenceFeatureLevel ara com Shape reference points(A.2.63) CameraFeaturesShapeReferencePoints 0

**Bit Reference Singal in ISO23150 Reference Element in CameraFeatureService Option**

 Sensor orientation correction yaw(A.5.46) SensorOrientationCorrectionYaw ara com Sensor orientation correction pitch(A.5.46) SensorOrientationCorrectionPitch ara com Sensor orientation correction roll(A.5.46) SensorOrientationCorrectionRoll ara com Sensor orientation correction yaw error(A.5.47) SensorOrientationCorrectionYawError ara com

ror

ror

begin

itYawend

Pitchend

begin

lend

 Sensor cluster(Table 48) [SensorCluster](#page-58-6) 0 Tracking motion model(A.1.13) [TrackingMotionModel](#page-45-4) ara com Motion type(A.1.14) [MotionType](#page-45-5) ara com Information ambiguity domain(Table 30) [InformationAmbiguityDomain](#page-59-5) 0 Radial velocity ambiguity domain begin(A.1.16) RadialVelocityAmbiguityDomainBegin ara com Radial velocity ambiguity domain end(A.1.16) RadialVelocityAmbiguityDomainEnd ara com Range ambiguity domain begin(A.1.17) RangeAmbiguityDomainBegin ara com Range ambiguity domain end(A.1.17) RangeAmbiguityDomainEnd ara com Angle azimuth ambiguity domain begin(A.1.18) AngleAzimuthAmbiguityDomainBegin ara com Angle azimuth ambiguity domain end(A.1.18) AngleAzimuthAmbiguityDomainEnd ara com Angle elevation ambiguity domain begin(A.1.19) AngleElevationAmbiguityDomainBegin ara com Angle elevation ambiguity domain end(A.1.19) AngleElevationAmbiguityDomainEnd ara com Interface applicability(A.1.20) [InterfaceApplicability](#page-47-4) ara com Camera features(Table 12) CameraFeatures 0 Recognised features capability(A.2.48) RecognisedFeaturesCapability ara com Recognised features status(A.2.49) RecognisedFeaturesStatus ara com Feature ID(A.2.52) FeatureId ara com Feature grouping ID(A.2.53) FeatureGroupingId ara com Object ID reference feature level() ObjectIdReferenceFeatureLevel ara com

Pitchbegin

55 Sensor orientation correction pitch error(A.5.47) SensorOrientationCorrectionPitchEr-

56 Sensor orientation correction roll error(A.5.47) SensorOrientationCorrectionRollEr-

50 Sensor origin translation correction limit

57 Sensor pose angle correction limit yawbe-

58 Sensor pose angle correction limit

59 Sensor pose angle correction limit pitchbe-

60 Sensor pose angle correction limit

61 Sensor pose angle correction limit rollbe-

62 Sensor pose angle correction limit rol-

82 Number of valid observations feature

level(A.2.55)

zend(A.5.45)

gin(A.5.48)

gin(A.5.48)

gin(A.5.48)

lend(A.5.48)

yawend(A.5.48)

pitchend(A.5.48)

AUTOSAR AP R21-11

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

Autosar vector

**Table 10.4: Capability Vector of CameraFeatureService**

The table below includes the capability bit setting for the optional elements for USSFeatureService, which also refers to ISO 23150.The Bit setting to 1 means the presence

**Bit Reference Singal in ISO23150 Reference Element in USSFeatureService Option**

 Interface ID(A.1.4) [InterfaceId](#page-43-6) Autosar Service Cycle counter(A.1.6.1) CycleCounter ara com Interface cycle time(A.1.7) InterfaceCycleTime ara com Interface cycle time variation(A.1.8) [InterfaceCycleTimeVariation](#page-43-7) ara com Information vehicle coordinate system(Table 46) InformationVehicleCoordinateSystem 0 Information sensor pose(Table 46) [InformationSensorPose](#page-51-6) 0 Sensor origin point x(A.1.22) SensorOriginPointX ara com Sensor origin point y(A.1.22) SensorOriginPointY ara com Sensor origin point z(A.1.22) SensorOriginPointZ ara com Sensor origin point x error(A.1.23) SensorOriginPointXError ara com Sensor origin point y error(A.1.23) SensorOriginPointYError ara com Sensor origin point z error(A.1.23) SensorOriginPointZError ara com

179 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-178-0"></span>**10.2.2 USSFeatureService Capability Vector**

of the optional element, while 0 means absent.

**Bit Reference Singal in ISO23150 Reference Element in CameraFeatureService Option** Shape surface normal x(A.2.69) ShapeSurfaceNormalX ara com Shape surface normal y() ShapeSurfaceNormalY ara com Shape surface normal z(A.2.70) ShapeSurfaceNormalZ ara com Shape surface normal x error() ShapeSurfaceNormalXError ara com Shape surface normal y error() ShapeSurfaceNormalYError ara com Shape surface normal z error() ShapeSurfaceNormalZError ara com Translation rate x feature level(Table 12) TranslationRateXFeatureLevel ara com Translation rate y feature level(A.2.71) TranslationRateYFeatureLevel ara com Translation rate z feature level() TranslationRateZFeatureLevel ara com Translation rate x feature level error(A.2.72) TranslationRateXFeatureLevelError ara com Translation rate y feature level error(A.2.73) TranslationRateYFeatureLevelError ara com Translation rate z feature level error() TranslationRateZFeatureLevelError ara com Rotation rate yaw(A.2.74) RotationRateYaw ara com Rotation rate pitch() RotationRatePitch ara com Rotation rate roll(A.2.75) RotationRateRoll ara com Rotation rate yaw error(A.2.75) RotationRateYawError ara com Rotation rate pitch error(A.2.75) RotationRatePitchError ara com Rotation rate roll error(A.2.75) RotationRateRollError ara com Scale change feature level(A.2.76) ScaleChangeFeatureLevel ara com Scale change feature level error(A.2.76) ScaleChangeFeatureLevelError ara com

4

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

LimitXbegin

LimitYbegin

LimitZbegin

LimitXend

LimitYend

LimitZend

5

180 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

51 Sensor orientation correction yaw(A.5.46) SensorOrientationCorrectionYaw ara com 52 Sensor orientation correction pitch(A.5.46) SensorOrientationCorrectionPitch ara com

**Bit Reference Singal in ISO23150 Reference Element in USSFeatureService Option** Sensor origin point x x error (A.1.23) SensorOriginPointXXError ara com Sensor origin point x y error (A.1.23) SensorOriginPointXYError ara com Sensor origin point x z error (A.1.23) SensorOriginPointXZError ara com Sensor origin point y x error (A.1.23) SensorOriginPointYXError ara com Sensor origin point y y error (A.1.23) SensorOriginPointYYError ara com Sensor origin point y z error (A.1.23) SensorOriginPointYZError ara com Sensor origin point z x error (A.1.23) SensorOriginPointZXError ara com Sensor origin point z y error (A.1.23) SensorOriginPointZYError ara com Sensor origin point z z error (A.1.23) SensorOriginPointZZError ara com Sensor orientation yaw(A.1.24) SensorOrientationYaw ara com Sensor orientation pitch(A.1.24) SensorOrientationPitch ara com Sensor orientation roll(A.1.24) SensorOrientationRoll ara com Sensor orientation yaw error(A.1.25) SensorOrientationYawError ara com Sensor orientation pitch error(A.1.25) SensorOrientationPitchError ara com Sensor orientation roll error(A.1.25) SensorOrientationRollError ara com Sensor orientation yaw yaw error (A.1.25) SensorOrientationYawYawError ara com Sensor orientation yaw pitch error (A.1.25) SensorOrientationYawPitchError ara com Sensor orientation yaw roll error (A.1.25) SensorOrientationYawRollError ara com Sensor orientation pitch yaw error (A.1.25) SensorOrientationPitchYawError ara com Sensor orientation pitch pitch error (A.1.25) SensorOrientationPitchPitchError ara com Sensor orientation pitch roll error (A.1.25) SensorOrientationPitchRollError ara com Sensor orientation roll yaw error (A.1.25) SensorOrientationRollYawError ara com Sensor orientation roll pitch error (A.1.25) SensorOrientationRollPitchError ara com Sensor orientation roll roll error (A.1.25) SensorOrientationRollRollError ara com Calibration(Table 48) Calibration 0 Calibration process state(A.5.42) [CalibrationProcessState](#page-56-6) ara com Sensor origin point correction x(A.5.43) SensorOriginPointCorrectionX ara com Sensor origin point correction y(A.5.43) SensorOriginPointCorrectionY ara com Sensor origin point correction z(A.5.43) SensorOriginPointCorrectionZ ara com Sensor origin point correction x error(A.5.44) SensorOriginPointCorrectionXError ara com Sensor origin point correction y error(A.5.44) SensorOriginPointCorrectionYError ara com Sensor origin point correction z error(A.5.44) SensorOriginPointCorrectionZError ara com

45 Sensor origin translation correction limit xbe-

46 Sensor origin translation correction limit

47 Sensor origin translation correction limit ybe-

48 Sensor origin translation correction limit

49 Sensor origin translation correction limit zbe-

50 Sensor origin translation correction limit

gin(A.5.45)

xend(A.5.45)

gin(A.5.45)

yend(A.5.45)

gin(A.5.45)

zend(A.5.45)

AUTOSAR AP R21-11

ara com

ara com

ara com

ara com

ara com

4

SensorPoseAngleCorrectionLimitYaw-

SensorPoseAngleCorrectionLim-

SensorPoseAngleCorrectionLimit-

SensorPoseAngleCorrectionLimit-

SensorPoseAngleCorrectionLimitRoll-

SensorPoseAngleCorrectionLimitRol-

NumberOfValidObservationsFea-

tureLevel

5

181 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

 Time stamp reference feature level() TimeStampReferenceFeatureLevel ara com Observation status feature level(A.2.8) ObservationStatusFeatureLevel ara com Position feature level z(A.2.6) PositionFeatureLevelZ ara com Position feature level z error(A.2.8) PositionFeatureLevelZError ara com Orientation feature level pitch(A.2.9) OrientationFeatureLevelPitch ara com Orientation feature level pitch error() OrientationFeatureLevelPitchError ara com Height feature level(Table 12) HeightFeatureLevel ara com Height feature level error(A.2.56) HeightFeatureLevelError ara com

**Bit Reference Singal in ISO23150 Reference Element in USSFeatureService Option** 53 Sensor orientation correction roll(A.5.46) SensorOrientationCorrectionRoll ara com 54 Sensor orientation correction yaw error(A.5.47) SensorOrientationCorrectionYawError ara com

ror

ror

begin

itYawend

Pitchend

begin

lend

 Sensor cluster(Table 48) [SensorCluster](#page-58-6) 0 Information Interface extension(Table 30) [InformationInterfaceExtension](#page-53-7) 0 Tracking motion model(A.1.13) [TrackingMotionModel](#page-45-4) ara com Motion type(A.1.14) [MotionType](#page-45-5) ara com Colour model type(A.1.15) [ColourModelType](#page-45-6) ara com Information ambiguity domain(Table 30) [InformationAmbiguityDomain](#page-59-5) 0 Radial velocity ambiguity domain begin(A.1.16) RadialVelocityAmbiguityDomainBegin ara com Radial velocity ambiguity domain end(A.1.16) RadialVelocityAmbiguityDomainEnd ara com Range ambiguity domain begin(A.1.17) RangeAmbiguityDomainBegin ara com Range ambiguity domain end(A.1.17) RangeAmbiguityDomainEnd ara com Angle azimuth ambiguity domain begin(A.1.18) AngleAzimuthAmbiguityDomainBegin ara com Angle azimuth ambiguity domain end(A.1.18) AngleAzimuthAmbiguityDomainEnd ara com Angle elevation ambiguity domain begin(A.1.19) AngleElevationAmbiguityDomainBegin ara com Angle elevation ambiguity domain end(A.1.19) AngleElevationAmbiguityDomainEnd ara com Interface applicability(A.1.20) [InterfaceApplicability](#page-47-4) ara com Recognised features capability(A.2.48) RecognisedFeaturesCapability ara com Recognised features status(A.2.49) RecognisedFeaturesStatus ara com Feature ID(A.2.52) FeatureId ara com Object ID reference feature level(A.2.53) ObjectIdReferenceFeatureLevel ara com

Pitchbegin

55 Sensor orientation correction pitch error(A.5.47) SensorOrientationCorrectionPitchEr-

56 Sensor orientation correction roll error(A.5.47) SensorOrientationCorrectionRollEr-

57 Sensor pose angle correction limit yawbe-

58 Sensor pose angle correction limit

59 Sensor pose angle correction limit pitchbe-

60 Sensor pose angle correction limit

61 Sensor pose angle correction limit rollbe-

62 Sensor pose angle correction limit rol-

82 Number of valid observations feature

level(A.2.54)

gin(A.5.48)

gin(A.5.48)

gin(A.5.48)

lend(A.5.48)

yawend(A.5.48)

pitchend(A.5.48)

AUTOSAR AP R21-11

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

Autosar vector

**Table 10.5: Capability Vector of USSFeatureService**

The table below includes the capability bit setting for the optional elements for RadarDetectionService, which also refers to ISO 23150.The Bit setting to 1 means the pres-

**Bit Reference Singal in ISO23150 Reference Element in RadarDetectionService Option**

 Interface ID(A.1.4) [InterfaceId](#page-43-6) Autosar Service Cycle counter(A.1.6.1) CycleCounter ara com Interface cycle time(A.1.7) InterfaceCycleTime ara com Interface cycle time variation(A.1.8) [InterfaceCycleTimeVariation](#page-43-7) ara com Information vehicle coordinate system(Table 46) InformationVehicleCoordinateSystem 0 Information sensor pose(Table 46) [InformationSensorPose](#page-51-6) 0 Sensor origin point x error(A.1.23) SensorOriginPointXError ara com Sensor origin point y error(A.1.23) SensorOriginPointYError ara com Sensor origin point z error(A.1.23) SensorOriginPointZError ara com Sensor origin point x x error (A.1.23) SensorOriginPointXXError ara com Sensor origin point x y error (A.1.23) SensorOriginPointXYError ara com Sensor origin point x z error (A.1.23) SensorOriginPointXZError ara com Sensor origin point y x error (A.1.23) SensorOriginPointYXError ara com Sensor origin point y y error (A.1.23) SensorOriginPointYYError ara com Sensor origin point y z error (A.1.23) SensorOriginPointYZError ara com Sensor origin point z x error (A.1.23) SensorOriginPointZXError ara com Sensor origin point z y error (A.1.23) SensorOriginPointZYError ara com Sensor origin point z z error (A.1.23) SensorOriginPointZZError ara com Sensor orientation yaw error(A.1.25) SensorOrientationYawError ara com Sensor orientation pitch error(A.1.25) SensorOrientationPitchError ara com Sensor orientation roll error(A.1.25) SensorOrientationRollError ara com Sensor orientation yaw yaw error (A.1.25) SensorOrientationYawYawError ara com Sensor orientation yaw pitch error (A.1.25) SensorOrientationYawPitchError ara com Sensor orientation yaw roll error (A.1.25) SensorOrientationYawRollError ara com Sensor orientation pitch yaw error (A.1.25) SensorOrientationPitchYawError ara com Sensor orientation pitch pitch error (A.1.25) SensorOrientationPitchPitchError ara com Sensor orientation pitch roll error (A.1.25) SensorOrientationPitchRollError ara com

182 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

**Bit Reference Singal in ISO23150 Reference Element in USSFeatureService Option** Velocity x feature level() VelocityXFeatureLevel ara com Velocity x feature level error(A.2.58) VelocityYObjectLevelError ara com Measurement status feature level(A.2.61) MeasurementStatusFeatureLevel ara com

<span id="page-181-0"></span>**10.3 Detection Level Service**

<span id="page-181-1"></span>**10.3.1 RadarDetectionService Capability Vector**

ence of the optional element, while 0 means absent.

4

LimitXbegin

LimitYbegin

LimitZbegin

LimitXend

LimitYend

LimitZend

 Sensor orientation correction yaw(A.5.46) SensorOrientationCorrectionYaw ara com Sensor orientation correction pitch(A.5.46) SensorOrientationCorrectionPitch ara com Sensor orientation correction roll(A.5.46) SensorOrientationCorrectionRoll ara com Sensor orientation correction yaw error(A.5.47) SensorOrientationCorrectionYawError ara com

ror

ror

begin

itYawend

Pitchend

begin

lend

 Sensor cluster(Table 48) [SensorCluster](#page-58-6) 0 Tracking motion model(A.1.13) [TrackingMotionModel](#page-45-4) ara com Motion type(A.1.14) [MotionType](#page-45-5) ara com Colour model type(A.1.15) [ColourModelType](#page-45-6) ara com Radial velocity ambiguity domain begin(A.1.16) RadialVelocityAmbiguityDomainBegin ara com

Pitchbegin

5

183 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

49 Sensor orientation correction pitch error(A.5.47) SensorOrientationCorrectionPitchEr-

50 Sensor orientation correction roll error(A.5.47) SensorOrientationCorrectionRollEr-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorPoseAngleCorrectionLimitYaw-

SensorPoseAngleCorrectionLim-

SensorPoseAngleCorrectionLimit-

SensorPoseAngleCorrectionLimit-

SensorPoseAngleCorrectionLimitRoll-

SensorPoseAngleCorrectionLimitRol-

**Bit Reference Singal in ISO23150 Reference Element in RadarDetectionService Option** Sensor orientation roll yaw error (A.1.25) SensorOrientationRollYawError ara com Sensor orientation roll pitch error (A.1.25) SensorOrientationRollPitchError ara com Sensor orientation roll roll error (A.1.25) SensorOrientationRollRollError ara com Calibration(Table 48) Calibration 0 Calibration process state(A.5.42) [CalibrationProcessState](#page-56-6) ara com Sensor origin point correction x(A.5.43) SensorOriginPointCorrectionX ara com Sensor origin point correction y(A.5.43) SensorOriginPointCorrectionY ara com Sensor origin point correction z(A.5.43) SensorOriginPointCorrectionZ ara com Sensor origin point correction x error(A.5.44) SensorOriginPointCorrectionXError ara com Sensor origin point correction y error(A.5.44) SensorOriginPointCorrectionYError ara com Sensor origin point correction z error(A.5.44) SensorOriginPointCorrectionZError ara com

39 Sensor origin translation correction limit xbe-

40 Sensor origin translation correction limit

41 Sensor origin translation correction limit ybe-

42 Sensor origin translation correction limit

43 Sensor origin translation correction limit zbe-

44 Sensor origin translation correction limit

51 Sensor pose angle correction limit yawbe-

52 Sensor pose angle correction limit

53 Sensor pose angle correction limit pitchbe-

54 Sensor pose angle correction limit

55 Sensor pose angle correction limit rollbe-

56 Sensor pose angle correction limit rol-

gin(A.5.45)

xend(A.5.45)

gin(A.5.45)

yend(A.5.45)

gin(A.5.45)

zend(A.5.45)

gin(A.5.48)

gin(A.5.48)

gin(A.5.48)

lend(A.5.48)

yawend(A.5.48)

pitchend(A.5.48)

AUTOSAR AP R21-11

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

**Bit Reference Singal in ISO23150 Reference Element in RadarDetectionService Option** Radial velocity ambiguity domain end(A.1.16) RadialVelocityAmbiguityDomainEnd ara com Range ambiguity domain begin(A.1.17) RangeAmbiguityDomainBegin ara com Range ambiguity domain end(A.1.17) RangeAmbiguityDomainEnd ara com Angle azimuth ambiguity domain begin(A.1.18) AngleAzimuthAmbiguityDomainBegin ara com Angle azimuth ambiguity domain end(A.1.18) AngleAzimuthAmbiguityDomainEnd ara com Angle elevation ambiguity domain begin(A.1.19) AngleElevationAmbiguityDomainBegin ara com Angle elevation ambiguity domain end(A.1.19) AngleElevationAmbiguityDomainEnd ara com Interface applicability(A.1.20) [InterfaceApplicability](#page-47-4) ara com Recognised detections capability(A.2.48) RecognisedDetectionsCapability ara com Recognised detections status(A.2.49) RecognisedDetectionsStatus ara com Object ID reference detection level(A.2.52) ObjectIdReferenceDetectionLevel ara com Feature ID reference(A.2.53) FeatureIdReference ara com Radar cross section error(A.2.8) RadarCrossSectionError ara com

Signal to noise ratio detection level error() SignalToNoiseRatioDetectionLevelEr-

Number of valid detection classifications() NumberOfValidDetectionClassifica-

Detection classification type confidence(A.2.2) DetectionClassificationTypeConfi-

<span id="page-183-0"></span>**10.3.2 LidarDetectionService Capability Vector**

of the optional element, while 0 means absent.

ror

tions

dence

**Table 10.6: Capability Vector of RadarDetectionService**

The table below includes the capability bit setting for the optional elements for LidarDetectionService, which also refers to ISO 23150.The Bit setting to 1 means the presence

**Bit Reference Singal in ISO23150 Reference Element in LidarDetectionService Option**

 Interface ID(A.1.4) [InterfaceId](#page-43-6) Autosar Service Cycle counter(A.1.6.1) CycleCounter ara com Interface cycle time(A.1.7) InterfaceCycleTime ara com Interface cycle time variation(A.1.8) [InterfaceCycleTimeVariation](#page-43-7) ara com Information vehicle coordinate system(Table 46) InformationVehicleCoordinateSystem 0 Information sensor pose(Table 46) [InformationSensorPose](#page-51-6) 0

184 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

Detection classification type(A.2.1) [DetectionClassificationType](#page-128-7) ara com

 Position elevation(A.2.7) PositionElevation ara com Position elevation error(A.2.9) PositionElevationError ara com Relative velocity radial distance error() RelativeVelocityRadialDistanceError ara com

 Multi target probability(Table 12) MultiTargetProbability ara com Ambiguity ID(A.1.10.2) AmbiguityId ara com Detection ambiguity probability(A.1.11.2) DetectionAmbiguityProbability ara com Free space probability(A.1.12.2) FreeSpaceProbability ara com

AUTOSAR AP R21-11

ara com

Autosar vector

4

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

LimitXbegin

LimitYbegin

LimitZbegin

LimitXend

LimitYend

LimitZend

5

185 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

45 Sensor orientation correction yaw(A.5.46) SensorOrientationCorrectionYaw ara com 46 Sensor orientation correction pitch(A.5.46) SensorOrientationCorrectionPitch ara com

**Bit Reference Singal in ISO23150 Reference Element in LidarDetectionService Option** Sensor origin point x error(A.1.23) SensorOriginPointXError ara com Sensor origin point y error(A.1.23) SensorOriginPointYError ara com Sensor origin point z error(A.1.23) SensorOriginPointZError ara com Sensor origin point x x error (A.1.23) SensorOriginPointXXError ara com Sensor origin point x y error (A.1.23) SensorOriginPointXYError ara com Sensor origin point x z error (A.1.23) SensorOriginPointXZError ara com Sensor origin point y x error (A.1.23) SensorOriginPointYXError ara com Sensor origin point y y error (A.1.23) SensorOriginPointYYError ara com Sensor origin point y z error (A.1.23) SensorOriginPointYZError ara com Sensor origin point z x error (A.1.23) SensorOriginPointZXError ara com Sensor origin point z y error (A.1.23) SensorOriginPointZYError ara com Sensor origin point z z error (A.1.23) SensorOriginPointZZError ara com Sensor orientation yaw error(A.1.25) SensorOrientationYawError ara com Sensor orientation pitch error(A.1.25) SensorOrientationPitchError ara com Sensor orientation roll error(A.1.25) SensorOrientationRollError ara com Sensor orientation yaw yaw error (A.1.25) SensorOrientationYawYawError ara com Sensor orientation yaw pitch error (A.1.25) SensorOrientationYawPitchError ara com Sensor orientation yaw roll error (A.1.25) SensorOrientationYawRollError ara com Sensor orientation pitch yaw error (A.1.25) SensorOrientationPitchYawError ara com Sensor orientation pitch pitch error (A.1.25) SensorOrientationPitchPitchError ara com Sensor orientation pitch roll error (A.1.25) SensorOrientationPitchRollError ara com Sensor orientation roll yaw error (A.1.25) SensorOrientationRollYawError ara com Sensor orientation roll pitch error (A.1.25) SensorOrientationRollPitchError ara com Sensor orientation roll roll error (A.1.25) SensorOrientationRollRollError ara com Calibration(Table 48) Calibration 0 Calibration process state(A.5.42) [CalibrationProcessState](#page-56-6) ara com Sensor origin point correction x(A.5.43) SensorOriginPointCorrectionX ara com Sensor origin point correction y(A.5.43) SensorOriginPointCorrectionY ara com Sensor origin point correction z(A.5.43) SensorOriginPointCorrectionZ ara com Sensor origin point correction x error(A.5.44) SensorOriginPointCorrectionXError ara com Sensor origin point correction y error(A.5.44) SensorOriginPointCorrectionYError ara com Sensor origin point correction z error(A.5.44) SensorOriginPointCorrectionZError ara com

39 Sensor origin translation correction limit xbe-

40 Sensor origin translation correction limit

41 Sensor origin translation correction limit ybe-

42 Sensor origin translation correction limit

43 Sensor origin translation correction limit zbe-

44 Sensor origin translation correction limit

gin(A.5.45)

xend(A.5.45)

gin(A.5.45)

yend(A.5.45)

gin(A.5.45)

zend(A.5.45)

AUTOSAR AP R21-11

ara com

ara com

ara com

ara com

ara com

4

SensorPoseAngleCorrectionLimitYaw-

SensorPoseAngleCorrectionLim-

SensorPoseAngleCorrectionLimit-

SensorPoseAngleCorrectionLimit-

SensorPoseAngleCorrectionLimitRoll-

SensorPoseAngleCorrectionLimitRol-

**Bit Reference Singal in ISO23150 Reference Element in LidarDetectionService Option** 47 Sensor orientation correction roll(A.5.46) SensorOrientationCorrectionRoll ara com 48 Sensor orientation correction yaw error(A.5.47) SensorOrientationCorrectionYawError ara com

ror

ror

begin

itYawend

Pitchend

begin

lend

 Sensor cluster(Table 48) [SensorCluster](#page-58-6) 0 Information Interface extension(Table 30) [InformationInterfaceExtension](#page-53-7) 0 Tracking motion model(A.1.13) [TrackingMotionModel](#page-45-4) ara com Motion type(A.1.14) [MotionType](#page-45-5) ara com Colour model type(A.1.15) [ColourModelType](#page-45-6) ara com Information ambiguity domain(Table 30) [InformationAmbiguityDomain](#page-59-5) 0 Radial velocity ambiguity domain begin(A.1.16) RadialVelocityAmbiguityDomainBegin ara com Radial velocity ambiguity domain end(A.1.16) RadialVelocityAmbiguityDomainEnd ara com Range ambiguity domain begin(A.1.17) RangeAmbiguityDomainBegin ara com Range ambiguity domain end(A.1.17) RangeAmbiguityDomainEnd ara com Angle azimuth ambiguity domain begin(A.1.18) AngleAzimuthAmbiguityDomainBegin ara com Angle azimuth ambiguity domain end(A.1.18) AngleAzimuthAmbiguityDomainEnd ara com Angle elevation ambiguity domain begin(A.1.19) AngleElevationAmbiguityDomainBegin ara com Angle elevation ambiguity domain end(A.1.19) AngleElevationAmbiguityDomainEnd ara com Interface applicability(A.1.20) [InterfaceApplicability](#page-47-4) ara com Recognised detections capability(A.1.10.8) RecognisedDetectionsCapability ara com Recognised detections status(A.1.11.8) RecognisedDetectionsStatus ara com Object ID reference detection level(A.4.2) ObjectIdReferenceDetectionLevel ara com Feature ID reference(A.4.3) FeatureIdReference ara com Reflectivity error(A.4.23) ReflectivityError ara com Free space probability(A.4.12) FreeSpaceProbability ara com

78 Number of valid detection classifications(A.4.13) NumberOfValidDetectionClassifica-

80 Detection classification type confidence(A.4.15) DetectionClassificationTypeConfi-

tions

dence

5

186 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

79 Detection classification type(A.4.14) [DetectionClassificationType](#page-128-7) ara com

81 Height lidar(A.4.20) HeightLidar ara com 82 Height lidar error(A.4.21) HeightLidarError ara com 83 Dynamics(Table 33) LidarDetectionsDynamics was in 715

Pitchbegin

49 Sensor orientation correction pitch error(A.5.47) SensorOrientationCorrectionPitchEr-

50 Sensor orientation correction roll error(A.5.47) SensorOrientationCorrectionRollEr-

51 Sensor pose angle correction limit yawbe-

52 Sensor pose angle correction limit

53 Sensor pose angle correction limit pitchbe-

54 Sensor pose angle correction limit

55 Sensor pose angle correction limit rollbe-

56 Sensor pose angle correction limit rol-

gin(A.5.48)

gin(A.5.48)

gin(A.5.48)

lend(A.5.48)

yawend(A.5.48)

pitchend(A.5.48)

AUTOSAR AP R21-11

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

Autosar vector

**Table 10.7: Capability Vector of LidarDetectionService**

The table below includes the capability bit setting for the optional elements for CameraDetectionService, which also refers to ISO 23150.The Bit setting to 1 means the

**Bit Reference Singal in ISO23150 Reference Element in LidarDetectionService Option** Relative velocity radial distance error(A.4.19) RelativeVelocityRadialDistanceError ara com

<span id="page-186-0"></span>**10.3.3 CameraDetectionService Capability Vector**

presence of the optional element, while 0 means absent.

**Bit Reference Singal in ISO23150 Reference Element in CameraDetectionSer-**

**vice**

 Interface ID(A.1.4) [InterfaceId](#page-43-6) Autosar Service Cycle counter(A.1.6.1) CycleCounter ara com Interface cycle time(A.1.7) InterfaceCycleTime ara com Interface cycle time variation(A.1.8) [InterfaceCycleTimeVariation](#page-43-7) ara com Information vehicle coordinate system(Table 46) InformationVehicleCoordinateSystem 0 Information sensor pose(Table 46) [InformationSensorPose](#page-51-6) 0 Sensor origin point x error(A.1.23) SensorOriginPointXError ara com Sensor origin point y error(A.1.23) SensorOriginPointYError ara com Sensor origin point z error(A.1.23) SensorOriginPointZError ara com Sensor origin point x x error (A.1.23) SensorOriginPointXXError ara com Sensor origin point x y error (A.1.23) SensorOriginPointXYError ara com Sensor origin point x z error (A.1.23) SensorOriginPointXZError ara com Sensor origin point y x error (A.1.23) SensorOriginPointYXError ara com Sensor origin point y y error (A.1.23) SensorOriginPointYYError ara com Sensor origin point y z error (A.1.23) SensorOriginPointYZError ara com Sensor origin point z x error (A.1.23) SensorOriginPointZXError ara com Sensor origin point z y error (A.1.23) SensorOriginPointZYError ara com Sensor origin point z z error (A.1.23) SensorOriginPointZZError ara com Sensor orientation yaw error(A.1.25) SensorOrientationYawError ara com Sensor orientation pitch error(A.1.25) SensorOrientationPitchError ara com Sensor orientation roll error(A.1.25) SensorOrientationRollError ara com Sensor orientation yaw yaw error (A.1.25) SensorOrientationYawYawError ara com Sensor orientation yaw pitch error (A.1.25) SensorOrientationYawPitchError ara com Sensor orientation yaw roll error (A.1.25) SensorOrientationYawRollError ara com Sensor orientation pitch yaw error (A.1.25) SensorOrientationPitchYawError ara com Sensor orientation pitch pitch error (A.1.25) SensorOrientationPitchPitchError ara com Sensor orientation pitch roll error (A.1.25) SensorOrientationPitchRollError ara com Sensor orientation roll yaw error (A.1.25) SensorOrientationRollYawError ara com Sensor orientation roll pitch error (A.1.25) SensorOrientationRollPitchError ara com Sensor orientation roll roll error (A.1.25) SensorOrientationRollRollError ara com Calibration(Table 48) Calibration 0

187 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

AUTOSAR AP R21-11

**Option**

4

LimitXbegin

LimitYbegin

LimitZbegin

LimitXend

LimitYend

LimitZend

 Sensor orientation correction yaw(A.5.46) SensorOrientationCorrectionYaw ara com Sensor orientation correction pitch(A.5.46) SensorOrientationCorrectionPitch ara com Sensor orientation correction roll(A.5.46) SensorOrientationCorrectionRoll ara com Sensor orientation correction yaw error(A.5.47) SensorOrientationCorrectionYawError ara com

ror

ror

begin

itYawend

Pitchend

begin

lend

 Sensor cluster(Table 48) [SensorCluster](#page-58-6) 0 Tracking motion model(A.1.13) [TrackingMotionModel](#page-45-4) ara com Motion type(A.1.14) [MotionType](#page-45-5) ara com Information ambiguity domain(Table 30) [InformationAmbiguityDomain](#page-59-5) 0 Radial velocity ambiguity domain begin(A.1.16) RadialVelocityAmbiguityDomainBegin ara com Radial velocity ambiguity domain end(A.1.16) RadialVelocityAmbiguityDomainEnd ara com Range ambiguity domain begin(A.1.17) RangeAmbiguityDomainBegin ara com Range ambiguity domain end(A.1.17) RangeAmbiguityDomainEnd ara com Angle azimuth ambiguity domain begin(A.1.18) AngleAzimuthAmbiguityDomainBegin ara com

Pitchbegin

5

188 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

49 Sensor orientation correction pitch error(A.5.47) SensorOrientationCorrectionPitchEr-

50 Sensor orientation correction roll error(A.5.47) SensorOrientationCorrectionRollEr-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorPoseAngleCorrectionLimitYaw-

SensorPoseAngleCorrectionLim-

SensorPoseAngleCorrectionLimit-

SensorPoseAngleCorrectionLimit-

SensorPoseAngleCorrectionLimitRoll-

SensorPoseAngleCorrectionLimitRol-

**vice**

 Calibration process state(A.5.42) [CalibrationProcessState](#page-56-6) ara com Sensor origin point correction x(A.5.43) SensorOriginPointCorrectionX ara com Sensor origin point correction y(A.5.43) SensorOriginPointCorrectionY ara com Sensor origin point correction z(A.5.43) SensorOriginPointCorrectionZ ara com Sensor origin point correction x error(A.5.44) SensorOriginPointCorrectionXError ara com Sensor origin point correction y error(A.5.44) SensorOriginPointCorrectionYError ara com Sensor origin point correction z error(A.5.44) SensorOriginPointCorrectionZError ara com

**Bit Reference Singal in ISO23150 Reference Element in CameraDetectionSer-**

39 Sensor origin translation correction limit xbe-

40 Sensor origin translation correction limit

41 Sensor origin translation correction limit ybe-

42 Sensor origin translation correction limit

43 Sensor origin translation correction limit zbe-

44 Sensor origin translation correction limit

51 Sensor pose angle correction limit yawbe-

52 Sensor pose angle correction limit

53 Sensor pose angle correction limit pitchbe-

54 Sensor pose angle correction limit

55 Sensor pose angle correction limit rollbe-

56 Sensor pose angle correction limit rol-

gin(A.5.45)

xend(A.5.45)

gin(A.5.45)

yend(A.5.45)

gin(A.5.45)

zend(A.5.45)

gin(A.5.48)

gin(A.5.48)

gin(A.5.48)

lend(A.5.48)

yawend(A.5.48)

pitchend(A.5.48)

AUTOSAR AP R21-11

**Option**

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

**Table 10.8: Capability Vector of CameraDetectionService**

The table below includes the capability bit setting for the optional elements for USSDetectionService, which also refers to ISO 23150.The Bit setting to 1 means the presence

**Bit Reference Singal in ISO23150 Reference Element in USSDetectionService Option**

 Interface ID(A.1.4) [InterfaceId](#page-43-6) Autosar Service Cycle counter(A.1.6.1) CycleCounter ara com Interface cycle time(A.1.7) InterfaceCycleTime ara com Interface cycle time variation(A.1.8) [InterfaceCycleTimeVariation](#page-43-7) ara com Information vehicle coordinate system(Table 46) InformationVehicleCoordinateSystem 0 Information sensor pose(Table 46) [InformationSensorPose](#page-51-6) 0 Sensor origin point x error(A.1.23) SensorOriginPointXError ara com Sensor origin point y error(A.1.23) SensorOriginPointYError ara com Sensor origin point z error(A.1.23) SensorOriginPointZError ara com

189 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

<span id="page-188-0"></span>**10.3.4 USSDetectionService Capability Vector**

of the optional element, while 0 means absent.

**vice**

 Angle azimuth ambiguity domain end(A.1.18) AngleAzimuthAmbiguityDomainEnd ara com Angle elevation ambiguity domain begin(A.1.19) AngleElevationAmbiguityDomainBegin ara com Angle elevation ambiguity domain end(A.1.19) AngleElevationAmbiguityDomainEnd ara com Interface applicability(A.1.20) [InterfaceApplicability](#page-47-4) ara com Recognised detections capability(A.1.10.8) RecognisedDetectionsCapability ara com Recognised detections status(A.1.11.8) RecognisedDetectionsStatus ara com Object ID reference detection level(A.4.2) ObjectIdReferenceDetectionLevel ara com Feature ID reference(A.4.3) FeatureIdReference ara com Free space probability(A.4.12) FreeSpaceProbability ara com Shape ambiguity ID(A.4.27) ShapeAmbiguityId ara com Colour tone confidence detection level(A.4.29) ColourToneConfidenceDetectionLevel ara com Position radial distance(A.4.16) PositionRadialDistance ara com Position radial distance error(A.4.17) PositionRadialDistanceError ara com Shape reference points(Table 36) [CameraShapesShapeReferencePoints](#page-137-6) 0 Position radial distance(A.4.16) PositionRadialDistance ara com Position radial distance error(A.4.17) PositionRadialDistanceError ara com Translation rate x detection level(A.4.34) TranslationRateXDetectionLevel ara com Translation rate y detection level(A.4.34) TranslationRateYDetectionLevel ara com Translation rate z detection level(A.4.34) TranslationRateZDetectionLevel ara com Translation rate x detection level error(A.4.35) TranslationRateXDetectionLevelError ara com Translation rate y detection level error(A.4.35) TranslationRateYDetectionLevelError ara com Translation rate z detection level error(A.4.35) TranslationRateZDetectionLevelError ara com

**Bit Reference Singal in ISO23150 Reference Element in CameraDetectionSer-**

AUTOSAR AP R21-11

**Option**

4

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

LimitXbegin

LimitYbegin

LimitZbegin

LimitXend

LimitYend

LimitZend

5

190 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

 Sensor orientation correction yaw(A.5.46) SensorOrientationCorrectionYaw ara com Sensor orientation correction pitch(A.5.46) SensorOrientationCorrectionPitch ara com Sensor orientation correction roll(A.5.46) SensorOrientationCorrectionRoll ara com Sensor orientation correction yaw error(A.5.47) SensorOrientationCorrectionYawError ara com

**Bit Reference Singal in ISO23150 Reference Element in USSDetectionService Option** Sensor origin point x x error (A.1.23) SensorOriginPointXXError ara com Sensor origin point x y error (A.1.23) SensorOriginPointXYError ara com Sensor origin point x z error (A.1.23) SensorOriginPointXZError ara com Sensor origin point y x error (A.1.23) SensorOriginPointYXError ara com Sensor origin point y y error (A.1.23) SensorOriginPointYYError ara com Sensor origin point y z error (A.1.23) SensorOriginPointYZError ara com Sensor origin point z x error (A.1.23) SensorOriginPointZXError ara com Sensor origin point z y error (A.1.23) SensorOriginPointZYError ara com Sensor origin point z z error (A.1.23) SensorOriginPointZZError ara com Sensor orientation yaw error(A.1.25) SensorOrientationYawError ara com Sensor orientation pitch error(A.1.25) SensorOrientationPitchError ara com Sensor orientation roll error(A.1.25) SensorOrientationRollError ara com Sensor orientation yaw yaw error (A.1.25) SensorOrientationYawYawError ara com Sensor orientation yaw pitch error (A.1.25) SensorOrientationYawPitchError ara com Sensor orientation yaw roll error (A.1.25) SensorOrientationYawRollError ara com Sensor orientation pitch yaw error (A.1.25) SensorOrientationPitchYawError ara com Sensor orientation pitch pitch error (A.1.25) SensorOrientationPitchPitchError ara com Sensor orientation pitch roll error (A.1.25) SensorOrientationPitchRollError ara com Sensor orientation roll yaw error (A.1.25) SensorOrientationRollYawError ara com Sensor orientation roll pitch error (A.1.25) SensorOrientationRollPitchError ara com Sensor orientation roll roll error (A.1.25) SensorOrientationRollRollError ara com Calibration(Table 48) Calibration 0 Calibration process state(A.5.42) [CalibrationProcessState](#page-56-6) ara com Sensor origin point correction x(A.5.43) SensorOriginPointCorrectionX ara com Sensor origin point correction y(A.5.43) SensorOriginPointCorrectionY ara com Sensor origin point correction z(A.5.43) SensorOriginPointCorrectionZ ara com Sensor origin point correction x error(A.5.44) SensorOriginPointCorrectionXError ara com Sensor origin point correction y error(A.5.44) SensorOriginPointCorrectionYError ara com Sensor origin point correction z error(A.5.44) SensorOriginPointCorrectionZError ara com

39 Sensor origin translation correction limit xbe-

40 Sensor origin translation correction limit

41 Sensor origin translation correction limit ybe-

42 Sensor origin translation correction limit

43 Sensor origin translation correction limit zbe-

44 Sensor origin translation correction limit

gin(A.5.45)

xend(A.5.45)

gin(A.5.45)

yend(A.5.45)

gin(A.5.45)

zend(A.5.45)

AUTOSAR AP R21-11

ara com

ara com

ara com

ara com

ara com

4

SensorPoseAngleCorrectionLimitYaw-

SensorPoseAngleCorrectionLim-

SensorPoseAngleCorrectionLimit-

SensorPoseAngleCorrectionLimit-

SensorPoseAngleCorrectionLimitRoll-

SensorPoseAngleCorrectionLimitRol-

**Bit Reference Singal in ISO23150 Reference Element in USSDetectionService Option**

ror

ror

begin

itYawend

Pitchend

begin

lend

 Sensor cluster(Table 48) [SensorCluster](#page-58-6) 0 Information Interface extension(Table 30) [InformationInterfaceExtension](#page-53-7) 0 Tracking motion model(A.1.13) [TrackingMotionModel](#page-45-4) ara com Motion type(A.1.14) [MotionType](#page-45-5) ara com Colour model type(A.1.15) [ColourModelType](#page-45-6) ara com Information ambiguity domain(Table 30) [InformationAmbiguityDomain](#page-59-5) 0 Radial velocity ambiguity domain begin(A.1.16) RadialVelocityAmbiguityDomainBegin ara com Radial velocity ambiguity domain end(A.1.16) RadialVelocityAmbiguityDomainEnd ara com Range ambiguity domain begin(A.1.17) RangeAmbiguityDomainBegin ara com Range ambiguity domain end(A.1.17) RangeAmbiguityDomainEnd ara com Angle azimuth ambiguity domain begin(A.1.18) AngleAzimuthAmbiguityDomainBegin ara com Angle azimuth ambiguity domain end(A.1.18) AngleAzimuthAmbiguityDomainEnd ara com Angle elevation ambiguity domain begin(A.1.19) AngleElevationAmbiguityDomainBegin ara com Angle elevation ambiguity domain end(A.1.19) AngleElevationAmbiguityDomainEnd ara com Interface applicability(A.1.20) [InterfaceApplicability](#page-47-4) ara com Recognised detections capability(A.1.10.8) RecognisedDetectionsCapability ara com Recognised detections status(A.1.11.8) RecognisedDetectionsStatus ara com Object ID reference detection level(A.4.2) ObjectIdReferenceDetectionLevel ara com Feature ID reference(A.4.3) FeatureIdReference ara com Second sensor ID reference(A.4.36) SecondSensorIdReference ara com Reflectivity(A.4.22) Reflectivity ara com Height ultrasonic(A.4.39) HeightUltrasonic ara com Height ultrasonic error(A.4.40) HeightUltrasonicError ara com

Pitchbegin

**Table 10.9: Capability Vector of USSDetectionService**

191 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

49 Sensor orientation correction pitch error(A.5.47) SensorOrientationCorrectionPitchEr-

50 Sensor orientation correction roll error(A.5.47) SensorOrientationCorrectionRollEr-

51 Sensor pose angle correction limit yawbe-

52 Sensor pose angle correction limit

53 Sensor pose angle correction limit pitchbe-

54 Sensor pose angle correction limit

55 Sensor pose angle correction limit rollbe-

56 Sensor pose angle correction limit rol-

gin(A.5.48)

gin(A.5.48)

gin(A.5.48)

lend(A.5.48)

yawend(A.5.48)

pitchend(A.5.48)

AUTOSAR AP R21-11

ara com

ara com

ara com

ara com

ara com

ara com

ara com

<span id="page-191-0"></span>**10.4 Supportive Service**

<span id="page-191-1"></span>**10.4.1 SensorPerformanceService Capability Vector**

presence of the optional element, while 0 means absent.

**Bit Reference Singal in ISO23150 Reference Element in SensorPerformance-**

The table below includes the capability bit setting for the optional elements for Sensor-PerformanceService, which also refers to ISO 23150.The Bit setting to 1 means the

**Service**

 Interface ID(A.1.4) [InterfaceId](#page-43-6) Autosar Service Message counter(A.1.6.2) MessageCounter ara com Interface cycle time(A.1.7) InterfaceCycleTime ara com Interface cycle time variation(A.1.8) [InterfaceCycleTimeVariation](#page-43-7) ara com Sensor origin point x error(A.1.23) SensorOriginPointXError ara com Sensor origin point y error(A.1.23) SensorOriginPointYError ara com Sensor origin point z error(A.1.23) SensorOriginPointZError ara com Sensor origin point x x error (A.1.23) SensorOriginPointXXError ara com Sensor origin point x y error (A.1.23) SensorOriginPointXYError ara com Sensor origin point x z error (A.1.23) SensorOriginPointXZError ara com Sensor origin point y x error (A.1.23) SensorOriginPointYXError ara com Sensor origin point y y error (A.1.23) SensorOriginPointYYError ara com Sensor origin point y z error (A.1.23) SensorOriginPointYZError ara com Sensor origin point z x error (A.1.23) SensorOriginPointZXError ara com Sensor origin point z y error (A.1.23) SensorOriginPointZYError ara com Sensor origin point z z error (A.1.23) SensorOriginPointZZError ara com Sensor orientation yaw error(A.1.25) SensorOrientationYawError ara com Sensor orientation pitch error(A.1.25) SensorOrientationPitchError ara com Sensor orientation roll error(A.1.25) SensorOrientationRollError ara com Sensor orientation yaw yaw error (A.1.25) SensorOrientationYawYawError ara com Sensor orientation yaw pitch error (A.1.25) SensorOrientationYawPitchError ara com Sensor orientation yaw roll error (A.1.25) SensorOrientationYawRollError ara com Sensor orientation pitch yaw error (A.1.25) SensorOrientationPitchYawError ara com Sensor orientation pitch pitch error (A.1.25) SensorOrientationPitchPitchError ara com Sensor orientation pitch roll error (A.1.25) SensorOrientationPitchRollError ara com Sensor orientation roll yaw error (A.1.25) SensorOrientationRollYawError ara com Sensor orientation roll pitch error (A.1.25) SensorOrientationRollPitchError ara com Sensor orientation roll roll error (A.1.25) SensorOrientationRollRollError ara com Calibration(Table 48) Calibration 0 Calibration process state(A.5.42) [CalibrationProcessState](#page-56-6) ara com Sensor origin point correction x(A.5.43) SensorOriginPointCorrectionX ara com Sensor origin point correction y(A.5.43) SensorOriginPointCorrectionY ara com Sensor origin point correction z(A.5.43) SensorOriginPointCorrectionZ ara com Sensor origin point correction x error(A.5.44) SensorOriginPointCorrectionXError ara com Sensor origin point correction y error(A.5.44) SensorOriginPointCorrectionYError ara com Sensor origin point correction z error(A.5.44) SensorOriginPointCorrectionZError ara com

192 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

AUTOSAR AP R21-11

**Option**

4

LimitXbegin

LimitYbegin

LimitZbegin

LimitXend

LimitYend

LimitZend

 Sensor orientation correction yaw(A.5.46) SensorOrientationCorrectionYaw ara com Sensor orientation correction pitch(A.5.46) SensorOrientationCorrectionPitch ara com Sensor orientation correction roll(A.5.46) SensorOrientationCorrectionRoll ara com Sensor orientation correction yaw error(A.5.47) SensorOrientationCorrectionYawError ara com

ror

ror

begin

itYawend

Pitchend

begin

lend

 Sensor cluster(Table 48) [SensorCluster](#page-58-6) 0 Tracking motion model(A.1.13) [TrackingMotionModel](#page-45-4) ara com Motion type(A.1.14) [MotionType](#page-45-5) ara com Colour model type(A.1.15) [ColourModelType](#page-45-6) ara com Information ambiguity domain(Table 30) [InformationAmbiguityDomain](#page-59-5) 0 Radial velocity ambiguity domain begin(A.1.16) RadialVelocityAmbiguityDomainBegin ara com Radial velocity ambiguity domain end(A.1.16) RadialVelocityAmbiguityDomainEnd ara com Range ambiguity domain begin(A.1.17) RangeAmbiguityDomainBegin ara com Range ambiguity domain end(A.1.17) RangeAmbiguityDomainEnd ara com Angle azimuth ambiguity domain begin(A.1.18) AngleAzimuthAmbiguityDomainBegin ara com Angle azimuth ambiguity domain end(A.1.18) AngleAzimuthAmbiguityDomainEnd ara com Angle elevation ambiguity domain begin(A.1.19) AngleElevationAmbiguityDomainBegin ara com Angle elevation ambiguity domain end(A.1.19) AngleElevationAmbiguityDomainEnd ara com Interface applicability(A.1.20) [InterfaceApplicability](#page-47-4) ara com Information sensor surrounding(Table 46) [InformationSensorSurrounding](#page-52-6) 0 Vanishing point azimuth error(A.1.27) VanishingPointAzimuthError ara com

Pitchbegin

5

193 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

47 Sensor orientation correction pitch error(A.5.47) SensorOrientationCorrectionPitchEr-

48 Sensor orientation correction roll error(A.5.47) SensorOrientationCorrectionRollEr-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorPoseAngleCorrectionLimitYaw-

SensorPoseAngleCorrectionLim-

SensorPoseAngleCorrectionLimit-

SensorPoseAngleCorrectionLimit-

SensorPoseAngleCorrectionLimitRoll-

SensorPoseAngleCorrectionLimitRol-

**Service**

**Bit Reference Singal in ISO23150 Reference Element in SensorPerformance-**

37 Sensor origin translation correction limit xbe-

38 Sensor origin translation correction limit

39 Sensor origin translation correction limit ybe-

40 Sensor origin translation correction limit

41 Sensor origin translation correction limit zbe-

42 Sensor origin translation correction limit

49 Sensor pose angle correction limit yawbe-

50 Sensor pose angle correction limit

51 Sensor pose angle correction limit pitchbe-

52 Sensor pose angle correction limit

53 Sensor pose angle correction limit rollbe-

54 Sensor pose angle correction limit rol-

gin(A.5.45)

xend(A.5.45)

gin(A.5.45)

yend(A.5.45)

gin(A.5.45)

zend(A.5.45)

gin(A.5.48)

gin(A.5.48)

gin(A.5.48)

lend(A.5.48)

yawend(A.5.48)

pitchend(A.5.48)

AUTOSAR AP R21-11

**Option**

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com

4

MeasurementGridResolutionRadialDis-

RealWorldObjectRecognitionCapabili-

[ReferenceTargetRecognitionCapabili-](#page-146-8)

**Service**

tance

ties

[ties](#page-146-8)

**Table 10.10: Capability Vector of SensorPerformanceService**

The table below includes the capability bit setting for the optional elements for SensorHealthService, which also refers to ISO 23150.The Bit setting to 1 means the pres-

**Bit Reference Singal in ISO23150 Reference Element in SensorHealthService Option**

 Interface ID(A.1.4) [InterfaceId](#page-43-6) Autosar Service Message counter(A.1.6.2) MessageCounter ara com Interface cycle time(A.1.7) InterfaceCycleTime ara com Interface cycle time variation(A.1.8) [InterfaceCycleTimeVariation](#page-43-7) ara com

5

194 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

 Reference target type(A.5.17) [ReferenceTargetType](#page-145-5) ara com Radar cross section reference target(A.5.18) RadarCrossSectionReferenceTarget ara com Reflectivity reference target(A.5.19) ReflectivityReferenceTarget ara com True positive rate(A.5.13) TruePositiveRate ara com Relative radial velocity range begin(A.5.20) RelativeRadialVelocityRangeBegin ara com Relative radial velocity range end(A.5.20) RelativeRadialVelocityRangeEnd ara com Spatial separability radial distance(A.5.22) SpatialSeparabilityRadialDistance ara com Spatial separability azimuth(A.5.22) SpatialSeparabilityAzimuth ara com Spatial separability elevation(A.5.22) SpatialSeparabilityElevation ara com Velocity separability radial distance(A.5.23) VelocitySeparabilityRadialDistance ara com Velocity separability azimuth(A.5.23) VelocitySeparabilityAzimuth ara com Velocity separability elevation(A.5.23) VelocitySeparabilityElevation ara com

80 True positive rate(A.5.13) TruePositiveRate ara com 81 False positive rate(A.5.14) FalsePositiveRate ara com 82 Positive predictive value(A.5.15) PositivePredictiveValue ara com

71 Vanishing point elevation error(A.1.27) VanishingPointElevationError ara com

 Measurement grid resolution azimuth(A.5.3) MeasurementGridResolutionAzimuth ara com Measurement grid resolution elevation(A.5.3) MeasurementGridResolutionElevation ara com Beam divergence azimuth(A.5.4) BeamDivergenceAzimuth ara com Beam divergence elevation(A.5.4) BeamDivergenceElevation ara com Range gain(A.5.5) RangeGain ara com Field of view reduction(Table 46) [FieldOfViewReduction](#page-141-5) 0

**Bit Reference Singal in ISO23150 Reference Element in SensorPerformance-**

72 Measurement grid resolution radial dis-

79 Real world object recognition capabilities (Table

83 Reference target recognition capabilities(Table

<span id="page-193-0"></span>**10.4.2 SensorHealthService Capability Vector**

ence of the optional element, while 0 means absent.

tance(A.5.3)

46)

46)

AUTOSAR AP R21-11

**Option**

ara com

0

0

Calibration(Table 48) Calibration Q This should be

LimitXbegin

LimitYbegin

LimitZbegin

195 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

LimitXend

LimitYend

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

SensorOriginTranslationCorrection-

 Calibration process state(A.5.42) [CalibrationProcessState](#page-56-6) ara com Sensor origin point correction x(A.5.43) SensorOriginPointCorrectionX ara com Sensor origin point correction y(A.5.43) SensorOriginPointCorrectionY ara com Sensor origin point correction z(A.5.43) SensorOriginPointCorrectionZ ara com Sensor origin point correction x error(A.5.44) SensorOriginPointCorrectionXError ara com Sensor origin point correction y error(A.5.44) SensorOriginPointCorrectionYError ara com Sensor origin point correction z error(A.5.44) SensorOriginPointCorrectionZError ara com

Sensor origin translation correction limit xbe-

Sensor origin translation correction limit

Sensor origin translation correction limit ybe-

Sensor origin translation correction limit

Sensor origin translation correction limit zbe-

gin(A.5.45)

xend(A.5.45)

gin(A.5.45)

yend(A.5.45)

gin(A.5.45)

**Bit Reference Singal in ISO23150 Reference Element in SensorHealthService Option** Information vehicle coordinate system(Table 46) InformationVehicleCoordinateSystem 0 Information sensor pose(Table 46) [InformationSensorPose](#page-51-6) 0 Sensor origin point x error(A.1.23) SensorOriginPointXError ara com Sensor origin point y error(A.1.23) SensorOriginPointYError ara com Sensor origin point z error(A.1.23) SensorOriginPointZError ara com Sensor origin point x x error (A.1.23) SensorOriginPointXXError ara com Sensor origin point x y error (A.1.23) SensorOriginPointXYError ara com Sensor origin point x z error (A.1.23) SensorOriginPointXZError ara com Sensor origin point y x error (A.1.23) SensorOriginPointYXError ara com Sensor origin point y y error (A.1.23) SensorOriginPointYYError ara com Sensor origin point y z error (A.1.23) SensorOriginPointYZError ara com Sensor origin point z x error (A.1.23) SensorOriginPointZXError ara com Sensor origin point z y error (A.1.23) SensorOriginPointZYError ara com Sensor origin point z z error (A.1.23) SensorOriginPointZZError ara com Sensor orientation yaw error(A.1.25) SensorOrientationYawError ara com Sensor orientation pitch error(A.1.25) SensorOrientationPitchError ara com Sensor orientation roll error(A.1.25) SensorOrientationRollError ara com Sensor orientation yaw yaw error (A.1.25) SensorOrientationYawYawError ara com Sensor orientation yaw pitch error (A.1.25) SensorOrientationYawPitchError ara com Sensor orientation yaw roll error (A.1.25) SensorOrientationYawRollError ara com Sensor orientation pitch yaw error (A.1.25) SensorOrientationPitchYawError ara com Sensor orientation pitch pitch error (A.1.25) SensorOrientationPitchPitchError ara com Sensor orientation pitch roll error (A.1.25) SensorOrientationPitchRollError ara com Sensor orientation roll yaw error (A.1.25) SensorOrientationRollYawError ara com Sensor orientation roll pitch error (A.1.25) SensorOrientationRollPitchError ara com Sensor orientation roll roll error (A.1.25) SensorOrientationRollRollError ara com

AUTOSAR AP R21-11

in the header or in the body for Sensor Health information

ara com

ara com

ara com

ara com

4

LimitZend

SensorOriginTranslationCorrection-

SensorPoseAngleCorrectionLimitYaw-

SensorPoseAngleCorrectionLim-

SensorPoseAngleCorrectionLimit-

SensorPoseAngleCorrectionLimit-

SensorPoseAngleCorrectionLimitRoll-

SensorPoseAngleCorrectionLimitRol-

**Bit Reference Singal in ISO23150 Reference Element in SensorHealthService Option**

 Sensor orientation correction yaw(A.5.46) SensorOrientationCorrectionYaw ara com Sensor orientation correction pitch(A.5.46) SensorOrientationCorrectionPitch ara com Sensor orientation correction roll(A.5.46) SensorOrientationCorrectionRoll ara com Sensor orientation correction yaw error(A.5.47) SensorOrientationCorrectionYawError ara com

ror

ror

begin

itYawend

Pitchend

begin

lend

 Sensor cluster(Table 48) [SensorCluster](#page-58-6) 0 Information Interface extension(Table 30) [InformationInterfaceExtension](#page-53-7) 0 Tracking motion model(A.1.13) [TrackingMotionModel](#page-45-4) ara com Motion type(A.1.14) [MotionType](#page-45-5) ara com Colour model type(A.1.15) [ColourModelType](#page-45-6) ara com Information ambiguity domain(Table 30) [InformationAmbiguityDomain](#page-59-5) 0 Radial velocity ambiguity domain begin(A.1.16) RadialVelocityAmbiguityDomainBegin ara com Radial velocity ambiguity domain end(A.1.16) RadialVelocityAmbiguityDomainEnd ara com Range ambiguity domain begin(A.1.17) RangeAmbiguityDomainBegin ara com Range ambiguity domain end(A.1.17) RangeAmbiguityDomainEnd ara com Angle azimuth ambiguity domain begin(A.1.18) AngleAzimuthAmbiguityDomainBegin ara com Angle azimuth ambiguity domain end(A.1.18) AngleAzimuthAmbiguityDomainEnd ara com Angle elevation ambiguity domain begin(A.1.19) AngleElevationAmbiguityDomainBegin ara com Angle elevation ambiguity domain end(A.1.19) AngleElevationAmbiguityDomainEnd ara com Interface applicability(A.1.20) [InterfaceApplicability](#page-47-4) ara com Sensor externally disturbed(A.5.33) SensorExternallyDisturbed ara com Sensor transmit power reduced(A.5.34) [SensorTransmitPowerReduced](#page-152-4) ara com Status sensor heating(A.5.35) [StatusSensorHeating](#page-152-5) ara com Status sensor cleaning(A.5.36) [StatusSensorCleaning](#page-153-4) ara com Sensor time sync(A.5.37) [SensorTimeSync](#page-153-5) ara com Sensor time sync offset value(A.5.38) SensorTimeSyncOffsetValue ara com

Pitchbegin

**Table 10.11: Capability Vector of SensorHealthService**

196 of 196 Document ID 912: AUTOSAR\_SWS\_SensorInterfaces

49 Sensor orientation correction pitch error(A.5.47) SensorOrientationCorrectionPitchEr-

50 Sensor orientation correction roll error(A.5.47) SensorOrientationCorrectionRollEr-

44 Sensor origin translation correction limit

51 Sensor pose angle correction limit yawbe-

52 Sensor pose angle correction limit

53 Sensor pose angle correction limit pitchbe-

54 Sensor pose angle correction limit

55 Sensor pose angle correction limit rollbe-

56 Sensor pose angle correction limit rol-

zend(A.5.45)

gin(A.5.48)

gin(A.5.48)

gin(A.5.48)

lend(A.5.48)

yawend(A.5.48)

pitchend(A.5.48)

AUTOSAR AP R21-11

ara com

ara com

ara com

ara com

ara com

ara com

ara com

ara com