# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.allbinary.game.layer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::MultiPlayerGameLayer}

if {[info object isa class ::RTSLayer]} {
    oo::define ::RTSLayer superclass ::MultiPlayerGameLayer
} else {
oo::class create ::RTSLayer {
    superclass ::MultiPlayerGameLayer
}
}

oo::define ::RTSLayer {
    method initDefaults_RTSLayer {} {
        my jset debug false
        my jset showMoreCaptionStates false
        my jset inputProcessorArray {}
        my jset rtsLayer2LogHelper {}
        my jset waypointLogHelperP {}
        my jset waypoint2LogHelperP {}
        my jset waypointRunnableLogHelperP {}
        my jset rtsFormInput {}
        my jset verticleBuildAnimationInterface {}
        my jset rangeAnimation {}
        my jset initRangeAnimation {}
        my jset sensorRangeAnimation {}
        my jset initSensorRangeAnimation {}
        my jset baseAnimationInterface {}
        my jset buildFrameTimeHelper {}
        my jset buildAnimationInterface {}
        my jset animationInterface {}
        my jset initAnimationInterface {}
        my jset indexedButShouldBeRotationAnimationInterface {}
        my jset emptyAnimationInterface {}
        my jset destroyAnimationInterface {}
        my jset fireTimeHelper {}
        my jset rootName {}
        my jset hashtable {}
        my jset BUILD_VALUE 0
        my jset geographicMapCellPositionAreaBase {}
        my jset healthInterface {}
        my jset level 0
        my jset maxLevel 0
        my jset hackVerticleBuild 0
        my jset slightAngle 0
        my jset percentCompleteP 0
        my jset destroyed false
        my jset selected false
        my jset rtsLayerUtil {}
        my jset layerDistanceUtil {}
    }
    method initFields_RTSLayer {} {
        my jset debug true
        my jset showMoreCaptionStates [my jget debug]
        my jset inputProcessorArray [jarray [[::InputFactory::getInstance] jget MAX] {} {ClassOrInterfaceType}]
        my jset rtsLayer2LogHelper [::RTSLayer2LogHelper::getInstance]
        my jset waypointLogHelperP [::WaypointLogHelper::getInstance]
        my jset waypoint2LogHelperP [::Waypoint2LogHelper::getInstance]
        my jset waypointRunnableLogHelperP [::WaypointRunnableLogHelper::getInstance]
        
        
        
        
        
        
        
        my jset buildFrameTimeHelper [::TimeDelayHelper new 50]
        
        
        
        
        
        
        my jset fireTimeHelper [::TimeDelayHelper new 700]
        
        my jset hashtable [[::StdUtil::getInstance] createHashtable]
        my jset BUILD_VALUE 63
        
        my jset healthInterface [::Health::staticGet_NULL_HEALTH]
        my jset level 1
        my jset maxLevel 1
        my jset hackVerticleBuild [my jget BUILD_VALUE]
        my jset slightAngle 0
        
        my jset destroyed false
        my jset selected false
        my jset rtsLayerUtil [::RTSLayerUtil::getInstance]
        my jset layerDistanceUtil [::LayerDistanceUtil::getInstance]
        return
    }
    
    
    constructor {remoteInfo groupInterface rootName name healthInterface rtsFormInput animationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface rectangle x y viewPosition} {
        my initDefaults_RTSLayer
        next $remoteInfo $groupInterface $name $rectangle $viewPosition
        my initFields_RTSLayer
        my initInputProcessors
        my jset rootName $rootName
        my jset healthInterface $healthInterface
        my jset rtsFormInput $rtsFormInput
        my setPosition $x $y [my jget z]
        my jset verticleBuildAnimationInterface [$verticleBuildAnimationInterfaceFactoryInterface getInstance 0]
        my jset buildAnimationInterface [$buildAnimationInterfaceFactoryInterface getInstance 0]
        my jset baseAnimationInterface [$baseAnimationInterfaceFactoryInterface getInstance 0]
        my jset emptyAnimationInterface [$emptyAnimationInterfaceFactoryInterface getInstance 0]
        my jset indexedButShouldBeRotationAnimationInterface [$animationInterfaceFactoryInterface getInstance 0]
        my jset initAnimationInterface [my jget indexedButShouldBeRotationAnimationInterface]
        my jset destroyAnimationInterface [$proceduralAnimationInterfaceFactoryInterface getInstanceAnimation [my jget indexedButShouldBeRotationAnimationInterface]]
        set animation [[::NullAnimationFactory::getFactoryInstance] getInstance 0]
        my jset rangeAnimation $animation
        my jset initRangeAnimation $animation
        my jset sensorRangeAnimation $animation
        my jset initSensorRangeAnimation $animation
        my jset animationInterface [my jget initAnimationInterface]
        my jset geographicMapCellPositionAreaBase [::GeographicMapCellPositionArea new [self]]
    }
    

    method setAllBinaryGameLayerManager {allBinaryGameLayerManager} {
        my [jsupermethod [self class] setAllBinaryGameLayerManager] $allBinaryGameLayerManager
        set geographicMapCompositeInterface [my jget allBinaryGameLayerManagerP]
        set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
        set tiledLayer [$geographicMapInterface getAllBinaryTiledLayer]
        set viewPosition2 [my getViewPosition]
        $viewPosition2 setTiledLayer $tiledLayer
        my updateWaypointBehavior $geographicMapInterface
    }
    

    method updateWaypointBehavior {geographicMapInterface} {
        [my jget geographicMapCellPositionAreaBase] update $geographicMapInterface
    }
    

    method construct {rtsPlayerLayerInterface} {
        [::ViewPositionEventHandler::getInstance] addListener [self]
        my jset animationInterface [my jget buildAnimationInterface]
        my jset hackVerticleBuild 0
    }
    

    method select {} {
        my jset rangeAnimation [my jget initRangeAnimation]
        my jset sensorRangeAnimation [my jget initSensorRangeAnimation]
        my setSelected true
    }
    

    method deselect {} {
        set animation [[::NullAnimationFactory::getFactoryInstance] getInstance 0]
        my jset rangeAnimation $animation
        my jset sensorRangeAnimation $animation
        my setSelected false
    }
    

    method setSelected {selected} {
        my jset selected $selected
    }
    

    method isSelected {} {
        return [my jget selected]
    }
    

    method getPercentComplete {} {
        return [my jget percentCompleteP]
    }
    

    method getScrollSelectionForm {} {
        return [::ScrollSelectionForm::getNullScrollSelectionForm]
    }
    

    method initInputProcessors {} {
        ::GameInputProcessorUtil::init [my jget inputProcessorArray]
    }
    

    method processBuiltTick {allBinaryLayerManager} {
        my jset animationInterface [my jget indexedButShouldBeRotationAnimationInterface]
    }
    
    method processTick {args} {
        if {[llength $args] == 1} {
            lassign $args allBinaryLayerManager
        try {
            if {[my isCompleted]} {
                my processBuiltTick $allBinaryLayerManager
            } else {
                my build
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "processTick" $e
        }
            return
        }
        return [next {*}$args]
    }
    

    method processInput {layerManager} {
    }
    

    method reload {} {
    }
    

    method onMovement {trackingEvent} {
    }
    

    method onMovementFound {trackingEvent} {
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        my [jsupermethod [self class] paintFirst] $graphics
        set viewPosition [my getViewPosition]
        set viewX [$viewPosition getX]
        set viewY [$viewPosition getY]
        [my getAnimationInterface] paintXY $graphics $viewX $viewY
            return
        }
        return [next {*}$args]
    }
    
    method damage {args} {
        if {[llength $args] == 2} {
            lassign $args damage damageType
            return
        }
        return [next {*}$args]
    }
    

    method getSourceId {} {
        return [::RTSLayer::staticGet_id]
    }
    
    method downgrade {args} {
        if {[llength $args] == 0} {
        [my jget rtsLayerUtil] downgrade [self]
            return
        }
        return [next {*}$args]
    }
    
    method upgrade {args} {
        if {[llength $args] == 0} {
        [my jget rtsLayerUtil] upgrade [self]
            return
        }
        return [next {*}$args]
    }
    

    method isCompleted {} {
        if {[expr {[my jget hackVerticleBuild] < [my jget BUILD_VALUE]}]} {
            return false
        } else {
            return true
        }
    }
    

    method build {} {
        if {[[my jget buildFrameTimeHelper] isTimeTNT]} {
            my jset animationInterface [my jget buildAnimationInterface]
            [my jget verticleBuildAnimationInterface] nextFrame
            my jpostinc hackVerticleBuild 1
        }
        my jset percentCompleteP [jdiv [jint [expr {100 * [my jget hackVerticleBuild]}]] [my jget BUILD_VALUE]]
        [my getHudPaintable] updateInfo
    }
    

    method isSelfUpgradeable {} {
        return true
    }
    
    method getCost {args} {
        if {[llength $args] == 0} {
        return [[my jget rtsLayerUtil] getCost [self]]
            return
        }
        return [next {*}$args]
    }
    
    method getDowngradeCost {args} {
        if {[llength $args] == 0} {
        return [[my jget rtsLayerUtil] getDowngradeCost [self]]
            return
        }
        return [next {*}$args]
    }
    
    method getUpgradeCost {args} {
        if {[llength $args] == 0} {
        return [[my jget rtsLayerUtil] getUpgradeCost [self]]
            return
        }
        return [next {*}$args]
    }
    

    method isUpgradeable {} {
        if {[expr {[my getLevel] < [my getMaxLevel]}]} {
            return true
        } else {
            return false
        }
    }
    

    method isDowngradeable {} {
        if {[expr {[my getLevel] > 1}]} {
            return true
        } else {
            return false
        }
    }
    

    method getLevel {} {
        return [my jget level]
    }
    

    method setLevel {level} {
        my jset level $level
    }
    

    method getVerticleBuildAnimationInterface {} {
        return [my jget verticleBuildAnimationInterface]
    }
    

    method getAnimationInterface {} {
        return [my jget animationInterface]
    }
    

    method setAnimationInterface {animationInterface} {
        my jset animationInterface $animationInterface
    }
    
    method setTarget {args} {
        if {[llength $args] == 1} {
            lassign $args targetGameLayer
        set anotherTargetDistance [[my jget layerDistanceUtil] getDistance [self] $targetGameLayer]
        set waypointBehaviorBase [my getWaypointBehavior]
        $waypointBehaviorBase setTargetWithDistance $targetGameLayer $anotherTargetDistance
            return
        }
        return [next {*}$args]
    }
    

    method createHudPaintable {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getHudPaintable {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getMaxLevel {} {
        return [my jget maxLevel]
    }
    

    method setMaxLevel {maxLevel} {
        my jset maxLevel $maxLevel
    }
    

    method getHealthInterface {} {
        return [my jget healthInterface]
    }
    

    method setHealthInterface {healthInterface} {
        my jset healthInterface $healthInterface
    }
    

    method getRTSFormInput {} {
        return [my jget rtsFormInput]
    }
    

    method isDestroyed {} {
        return [my jget destroyed]
    }
    

    method setDestroyed {destroyed} {
        my jset destroyed $destroyed
        if {[my isDestroyed]} {
            [::DestroyedLayerProcessor::getInstance] add [self]
            [::ViewPositionEventHandler::getInstance] removeListener [self]
        }
    }
    

    method getEndGeographicMapCellPositionList {} {
        return [[my jget geographicMapCellPositionAreaBase] getOccupyingGeographicMapCellPositionList]
    }
    

    method getGeographicMapCellPositionArea {} {
        return [my jget geographicMapCellPositionAreaBase]
    }
    

    method shouldHandleStartSameAsEnd {} {
        return true
    }
    

    method handleCost {ownerLayer} {
    }
    

    method getWaypointBehavior {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getParentLayer {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getRTSLayer2LogHelper {} {
        return [my jget rtsLayer2LogHelper]
    }
    

    method getWaypointLogHelper {} {
        return [my jget waypointLogHelperP]
    }
    

    method getWaypoint2LogHelper {} {
        return [my jget waypoint2LogHelperP]
    }
    

    method getWaypointRunnableLogHelper {} {
        return [my jget waypointRunnableLogHelperP]
    }
    

    method shouldAddWaypointFromBuilding {} {
        return false
    }
    

    method getCaptionAnimationHelper {} {
        ::error [jexception RuntimeException {}]
    }
    

    method isShowMoreCaptionStates {} {
        return [my jget showMoreCaptionStates]
    }
    
    method init {args} {
        if {[llength $args] == 2} {
            lassign $args geographicMapCellHistory geographicMapCellPositionBasicArrayList
            return
        }
        return [next {*}$args]
    }
    

    method getCurrentGeographicMapCellPosition {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getTopLeftGeographicMapCellPosition {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getMoveOutOfBuildAreaPath {geographicMapCellPosition} {
        ::error [jexception RuntimeException {}]
    }
    

    method setClosestGeographicMapCellHistory {pathsList} {
    }
    

    method teleportTo {geographicMapCellPosition} {
    }
    

    method setLoad {resource} {
    }
    

    method getSurroundingGeographicMapCellPositionList {} {
        ::error [jexception RuntimeException {}]
    }
    

    method trackTo {reason} {
    }
    

    method trackToDXY {dx dy} {
    }
    

    method isWaypointListEmptyOrOnlyTargets {} {
        return false
    }
    

    method getTrackingEvent {} {
        ::error [jexception RuntimeException {}]
    }
    

    method buildingChase {allbinaryLayer cellPosition} {
        return false
    }
    

    method allStop {} {
    }
    
    
    
    

    method implmentsTickableInterface {} {
        return true
    }
    

    method implmentsGameInputInterface {} {
        return true
    }
    

    method getRootName {} {
        return [my jget rootName]
    }
    

    method getRotationAnimationInterface {} {
        return [my jget indexedButShouldBeRotationAnimationInterface]
    }
    

    method setFrame {index} {
        [my getRotationAnimationInterface] setFrame $index
    }
    

    method setRotationAnimationInterface {rotationAnimationInterface} {
        my jset indexedButShouldBeRotationAnimationInterface $rotationAnimationInterface
    }
}
jregisterclass {org.allbinary.game.layer.RTSLayer} ::RTSLayer {::TickableInterface ::GameInputInterface ::GameKeyEventSourceInterface ::RTSInterface ::PathFindingLayerInterface}

namespace eval ::RTSLayer {
    variable idValue {}
    variable idSet 0
    proc staticGet_id {} {
        variable idValue
        variable idSet
        if {!$idSet} {
            set idSet 1
            set idValue 0
        }
        return $idValue
    }
    proc staticSet_id {value} {
        variable idValue
        variable idSet
        set idSet 1
        set idValue $value
    }
    variable MAIN_INDEXValue {}
    variable MAIN_INDEXSet 0
    proc staticGet_MAIN_INDEX {} {
        variable MAIN_INDEXValue
        variable MAIN_INDEXSet
        if {!$MAIN_INDEXSet} {
            set MAIN_INDEXSet 1
            set MAIN_INDEXValue 0
        }
        return $MAIN_INDEXValue
    }
    proc staticSet_MAIN_INDEX {value} {
        variable MAIN_INDEXValue
        variable MAIN_INDEXSet
        set MAIN_INDEXSet 1
        set MAIN_INDEXValue $value
    }
    variable SECONDARY_INDEXValue {}
    variable SECONDARY_INDEXSet 0
    proc staticGet_SECONDARY_INDEX {} {
        variable SECONDARY_INDEXValue
        variable SECONDARY_INDEXSet
        if {!$SECONDARY_INDEXSet} {
            set SECONDARY_INDEXSet 1
            set SECONDARY_INDEXValue 1
        }
        return $SECONDARY_INDEXValue
    }
    proc staticSet_SECONDARY_INDEX {value} {
        variable SECONDARY_INDEXValue
        variable SECONDARY_INDEXSet
        set SECONDARY_INDEXSet 1
        set SECONDARY_INDEXValue $value
    }
    proc createSimulatedInstance {remoteInfo} {
        set nullAnimationInterfaceFactoryInterface [::NullAnimationFactory::getFactoryInstance]
        set nullIndexedAnimationInterfaceFactoryInterface [::NullIndexedAnimationFactory::getFactoryInstance]
        return [::RTSLayer new [::RemoteInfo::staticGet_REMOTE_INFO] [[::GroupFactory::getInstance] jget NULL_GROUP_ARRAY] [[::StringUtil::getInstance] jget EMPTY_STRING] [[::StringUtil::getInstance] jget EMPTY_STRING] [::Health::staticGet_NULL_HEALTH] [::NullRTSFormInputFactory::getInstance] $nullAnimationInterfaceFactoryInterface $nullIndexedAnimationInterfaceFactoryInterface $nullAnimationInterfaceFactoryInterface $nullAnimationInterfaceFactoryInterface $nullIndexedAnimationInterfaceFactoryInterface [::NullIndexedAnimationFactory::getFactoryInstance] [::RectangleFactory::staticGet_SINGLETON] 0 0 [::TileLayerPositionIntoViewPosition new]]
    }
    proc getMinStaticType {} {
        return 1
    }
    proc getMaxStaticType {} {
        return 4
    }
    proc isRTSLayer {layerInterface} {
        if {[expr {[expr {[$layerInterface getType] >= [::RTSLayer::getMinStaticType]}] && [expr {[$layerInterface getType] <= [::RTSLayer::getMaxStaticType]}]}]} {
            return true
        }
        return false
    }
}


