# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.building
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AdvancedRTSGameLayer}

if {[info object isa class ::BuildingLayer]} {
    oo::define ::BuildingLayer superclass ::AdvancedRTSGameLayer
} else {
oo::class create ::BuildingLayer {
    superclass ::AdvancedRTSGameLayer
}
}

oo::define ::BuildingLayer {
    method initDefaults_BuildingLayer {} {
        my variable buildingLevelCost productivity efficiency efficiencyPerLevel trackingEvent damageFloaters damageFloatersPaintableInterface healthBar pathsHashtable local timeDelayHelper
        set buildingLevelCost 0
        set productivity 0
        set efficiency 0
        set efficiencyPerLevel 0
        set trackingEvent {}
        set damageFloaters {}
        set damageFloatersPaintableInterface {}
        set healthBar {}
        set pathsHashtable {}
        set local false
        set timeDelayHelper {}
    }
    method initFields_BuildingLayer {} {
        
        
        
        
        
        
        
        
        
        
        my jset timeDelayHelper [::TimeDelayHelper new 3000]
        return
    }
    
    
    constructor {remoteInfo buildingPropertiesFactory advancedRTSProperties groupInterface rootName name healthInterface rtsFormInput animationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface rectangle x y} {
        my initDefaults_BuildingLayer
        next $remoteInfo [::NullPathFindingLayer::staticGet_NULL_PATH_FINDING_LAYER] $advancedRTSProperties $groupInterface $rootName $name $healthInterface $rtsFormInput $animationInterfaceFactoryInterface $emptyAnimationInterfaceFactoryInterface $baseAnimationInterfaceFactoryInterface $buildAnimationInterfaceFactoryInterface $verticleBuildAnimationInterfaceFactoryInterface $proceduralAnimationInterfaceFactoryInterface $rectangle $x $y [::TileLayerPositionIntoViewPosition new]
        my initFields_BuildingLayer
        my setCollidableInferface [::CollidableRTSBehavior new true]
        [my getWaypointBehavior] setWaypoint [::Waypoint new [self] [::SelectSound::getInstance]]
        my jset damageFloaters [$buildingPropertiesFactory getDamageFloaters [self]]
        my jset damageFloatersPaintableInterface [$buildingPropertiesFactory jget damageFloatersPaintableInterface]
        my jset healthBar [$buildingPropertiesFactory getHealthBar [self]]
        my jset pathsHashtable [$buildingPropertiesFactory getHashtable]
        my setMaxLevel 30
        my setProductivity 1
        my setEfficiency [my calculateEfficiency]
        my jset efficiencyPerLevel [$buildingPropertiesFactory getEfficiencyPerLevel [self]]
        my jset efficiency [my jget efficiencyPerLevel]
        my generateMoveOutOfBuildAreaPaths
        my jset trackingEvent [$buildingPropertiesFactory getTrackingEvent [self]]
    }
    

    method initVisibility {rtsPlayerLayerInterface} {
        my variable local
        set advancedRTSPlayerLayerInterface $rtsPlayerLayerInterface
        if {[$advancedRTSPlayerLayerInterface isLocalPlayer]} {
            my jset local true
            my addVisibility
        } else {
            my jset local false
        }
        my [jsupermethod [self class] initVisibility] $rtsPlayerLayerInterface
    }
    

    method construct {rtsPlayerLayerInterface} {
        my [jsupermethod [self class] construct] $rtsPlayerLayerInterface
        [::TrackingEventHandler::getInstance] addListenerInterface [self]
    }
    

    method onMovement {trackingEvent} {
        try {
            set layerInterface [$trackingEvent getLayerInterface]
            if {[expr {[[$layerInterface getGroupInterface] get 0] != [[my getGroupInterface] get 0]}]} {
                $layerInterface onMovementFound [my jget trackingEvent]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "onMovement" $e
        }
    }
    

    method processBuiltTick {allBinaryLayerManager} {
        my variable timeDelayHelper
        if {[[my getHealthInterface] isDamaged]} {
            my setAnimationInterface [my jget destroyAnimationInterface]
        }
        if {[expr {![[my getHealthInterface] isAlive]}]} {
            if {[my isReadyForExplosion]} {
                set currentFrame [[my jget destroyAnimationInterface] getFrame]
                set size [jint [expr {[[my jget destroyAnimationInterface] getSize] - 1}]]
                if {[expr {[expr {$currentFrame == $size}] && [expr {![$timeDelayHelper isTimeTNT]}]}]} {
                    if {[expr {![[my getHealthInterface] isAlive]}]} {
                        my setDestroyed true
                    }
                } else {
                    [my jget destroyAnimationInterface] nextFrame
                }
            } else {
                my setAnimationInterface [my jget destroyAnimationInterface]
                [::SecondaryPlayerQueueFactory::getInstance] add [::ExplosionBasicSound::getInstance]
                [my jget shakeListener] onSmallShakeEvent
                [my jget vibration] vibrate [my jget duration] 0 0
                $timeDelayHelper setStartTimeTNT
                my setReadyForExplosion true
            }
        } else {
            my [jsupermethod [self class] processBuiltTick] $allBinaryLayerManager
        }
        [my jget indexedButShouldBeRotationAnimationInterface] nextFrame
    }
    

    method calculateEfficiency {} {
        return [my jget efficiencyPerLevel]
    }
    
    method getCost {args} {
        if {[llength $args] == 0} {
        set total [[::RTSLayerUtil::getInstance] getCostExponential [jint [expr {[my getLevel] * [my getBuildingLevelCost]}]]]
        return [jint $total]
            return
        }
        return [next {*}$args]
    }
    
    method getDowngradeCost {args} {
        if {[llength $args] == 0} {
        set downgradeCost [[::RTSLayerUtil::getInstance] getCostExponential [jint [expr {[jint [expr {[my getLevel] - 1}]] * [my getBuildingLevelCost]}]]]
        [my jget logUtil] putF [string cat "Cost: " [jstr $downgradeCost]] [self] "getDowngradeCost"
        return [jdiv [jint [expr {[jint $downgradeCost] * 9}]] 10]
            return
        }
        return [next {*}$args]
    }
    
    method getUpgradeCost {args} {
        if {[llength $args] == 0} {
        set upgradeCost [[::RTSLayerUtil::getInstance] getCostExponential [jint [expr {[jint [expr {[my getLevel] + 1}]] * [my getBuildingLevelCost]}]]]
        return [jint $upgradeCost]
            return
        }
        return [next {*}$args]
    }
    
    method downgrade {args} {
        if {[llength $args] == 0} {
        my [jsupermethod [self class] downgrade]
        my setProductivity [jint [expr {[my getProductivity] - 1}]]
        my setEfficiency [jint [expr {[my getEfficiency] - [my calculateEfficiency]}]]
        [my getHealthInterface] setMaxHealth [jint [expr {[[my getHealthInterface] getMaxHealth] - [jint [expr {[jint [expr {[my getLevel] + 1}]] * 100}]]}]]
            return
        }
        return [next {*}$args]
    }
    
    method upgrade {args} {
        if {[llength $args] == 0} {
        my [jsupermethod [self class] upgrade]
        my setProductivity [jint [expr {[my getProductivity] + 1}]]
        my setEfficiency [jint [expr {[my getEfficiency] + [my calculateEfficiency]}]]
        [my getHealthInterface] setMaxHealth [jint [expr {[[my getHealthInterface] getMaxHealth] + [jint [expr {[my getLevel] * 100}]]}]]
            return
        }
        return [next {*}$args]
    }
    

    method getBuildingLevelCost {} {
        return [my jget buildingLevelCost]
    }
    

    method setBuildingLevelCost {buildingLevelCost} {
        my jset buildingLevelCost $buildingLevelCost
    }
    

    method getProductivity {} {
        return [my jget productivity]
    }
    

    method setProductivity {productivity} {
        my jset productivity $productivity
    }
    

    method getEfficiency {} {
        return [my jget efficiency]
    }
    

    method setEfficiency {efficiency} {
        my jset efficiency $efficiency
    }
    

    method generateMoveOutOfBuildAreaPaths {} {
        set occupyList [[my jget geographicMapCellPositionAreaBase] getOccupyingGeographicMapCellPositionList]
        set surroundList [[my jget geographicMapCellPositionAreaBase] getSurroundingGeographicMapCellPositionList]
        set NO_DIRECTION [[::DirectionFactory::getInstance] jget NO_DIRECTION]
        set geographicMapDirectionUtil [::GeographicMapDirectionUtil::getInstance]
        set pathsList {}
        set occupyGeographicMapCellPosition {}
        set surroundGeographicMapCellPosition {}
        set list {}
        for {set index2 [jint [expr {[$occupyList size] - 1}]]} {[expr {$index2 >= 0}]} {jpostincr index2 -1} {
            set pathsList [::BasicArrayListD new]
            set occupyGeographicMapCellPosition [$occupyList get $index2]
            for {set index [jint [expr {[$surroundList size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
                set surroundGeographicMapCellPosition [$surroundList get $index]
                if {[expr {[$geographicMapDirectionUtil getEightDirectionFromCellPositionToAdjacentCellPosition $surroundGeographicMapCellPosition $occupyGeographicMapCellPosition] ne $NO_DIRECTION}]} {
                    set list [::BasicArrayListS new 1]
                    $list add $surroundGeographicMapCellPosition
                    $pathsList add $list
                }
            }
            [my jget pathsHashtable] put $occupyGeographicMapCellPosition $pathsList
        }
    }
    

    method getMoveOutOfBuildAreaPath {geographicMapCellPosition} {
        set pathsList [[my jget pathsHashtable] get $geographicMapCellPosition]
        return $pathsList
    }
    

    method getEndGeographicMapCellPositionList {} {
        return [[my jget geographicMapCellPositionAreaBase] getSurroundingGeographicMapCellPositionList]
    }
    

    method shouldHandleStartSameAsEnd {} {
        return false
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        if {[my isVisible]} {
            my [jsupermethod [self class] paint] $graphics
            [my jget damageFloatersPaintableInterface] paint $graphics
            [my jget healthBar] paint $graphics
        }
            return
        }
        return [next {*}$args]
    }
    
    method damage {args} {
        if {[llength $args] == 2} {
            lassign $args damage damageType
        my [jsupermethod [self class] damage] $damage $damageType
        [my jget damageFloaters] add $damage
        if {[expr {$damage > 0}]} {
            [my getHealthInterface] damage $damage
        }
            return
        }
        return [next {*}$args]
    }
    
    method getDamage {args} {
        if {[llength $args] == 1} {
            lassign $args damageType
        return 0
            return
        }
        return [next {*}$args]
    }
    

    method addVisibility {} {
        set geographicMapCellPositionArea [my jget geographicMapCellPositionAreaBase]
        set occupyList [$geographicMapCellPositionArea getOccupyingGeographicMapCellPositionList]
        [::VisibleCellPositionsSingleton::getInstance] addStationaryCellPositions $occupyList
        set surroundList [$geographicMapCellPositionArea getSurroundingGeographicMapCellPositionList]
        [::VisibleCellPositionsSingleton::getInstance] addStationaryCellPositions $surroundList
    }
    

    method removeVisibility {} {
        set occupyList [[my jget geographicMapCellPositionAreaBase] getOccupyingGeographicMapCellPositionList]
        [::VisibleCellPositionsSingleton::getInstance] removeStationaryCellPositions $occupyList
        set surroundList [[my jget geographicMapCellPositionAreaBase] getSurroundingGeographicMapCellPositionList]
        [::VisibleCellPositionsSingleton::getInstance] removeStationaryCellPositions $surroundList
    }
    

    method setDestroyed {destroyed} {
        my [jsupermethod [self class] setDestroyed] $destroyed
        if {[my isDestroyed]} {
            [::DropCellPositionHistory::getInstance] removeAll [self]
            [::TrackingEventHandler::getInstance] removeListener [self]
            if {[my jget local]} {
                my removeVisibility
            }
            if {[expr {![[my getHealthInterface] isAlive]}]} {
                set damage [[my getHealthInterface] getMaxHealth]
                if {[expr {$damage > 10}]} {
                    [::SecondaryPlayerQueueFactory::getInstance] add [::ExplosionBasicSound::getInstance]
                    if {[expr {$damage < 100}]} {
                        [my jget shakeListener] onSmallShakeEvent
                        [my jget vibration] vibrate [my jget duration] 0 0
                    } elseif {[expr {$damage < 1000}]} {
                        [my jget shakeListener] onMediumShakeEvent
                        [my jget vibration] vibrate [expr {[my jget duration] * 2}] 0 0
                    } elseif {[expr {$damage < 3000}]} {
                        [my jget shakeListener] onLargeShakeEvent
                        [my jget vibration] vibrate [expr {[my jget duration] * 4}] 0 0
                    }
                }
            }
        }
    }
    

    method createHudPaintable {} {
        set buildingInfoHudPaintable [::BuildingInfoHudPaintable::getInstance]
        $buildingInfoHudPaintable setBasicColorP [[my jget allBinaryGameLayerManagerP] getForegroundBasicColor]
        $buildingInfoHudPaintable setRtsLayer [self]
        return $buildingInfoHudPaintable
    }
    

    method getHudPaintable {} {
        set buildingInfoHudPaintable [::BuildingInfoHudPaintable::getInstance]
        return $buildingInfoHudPaintable
    }
    

    method getType {} {
        return [::BuildingLayer::getStaticType]
    }
    
    

    method getRotationAnimationInterface {} {
        return [my [jsupermethod [self class] getRotationAnimationInterface]]
    }
    

    method setFrame {index} {
        my [jsupermethod [self class] setFrame] $index
    }
}
jregisterclass {org.allbinary.game.layer.building.BuildingLayer} ::BuildingLayer {::RotationAnimationInterfaceCompositeInterface ::TrackingEventListenerInterface}

namespace eval ::BuildingLayer {
    proc createSimulated {} {
        set nullAnimationInterfaceFactoryInterface [::NullAnimationFactory::getFactoryInstance]
        set nullIndexedAnimationInterfaceFactoryInterface [::NullIndexedAnimationFactory::getFactoryInstance]
        return [::BuildingLayer new [::RemoteInfo::staticGet_REMOTE_INFO] [::SimulatedBuildingPropertiesFactory::getInstance] [::AdvancedRTSProperties::createPropertiesSimulated] [[::GroupFactory::getInstance] jget NULL_GROUP_ARRAY] [[::StringUtil::getInstance] jget EMPTY_STRING] [[::StringUtil::getInstance] jget EMPTY_STRING] [::Health::staticGet_NULL_HEALTH] [::NullRTSFormInputFactory::getInstance] $nullAnimationInterfaceFactoryInterface $nullIndexedAnimationInterfaceFactoryInterface $nullAnimationInterfaceFactoryInterface $nullAnimationInterfaceFactoryInterface $nullIndexedAnimationInterfaceFactoryInterface [::NullIndexedAnimationFactory::getFactoryInstance] [::RectangleFactory::staticGet_SINGLETON] 0 0]
    }
    proc getStaticType {} {
        return 2
    }
}


