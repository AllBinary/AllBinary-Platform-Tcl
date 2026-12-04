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
    method initFields_BuildingLayer {} {
        my jset buildingLevelCost 0
        my jset productivity 0
        my jset efficiency 0
        my jset efficiencyPerLevel 0
        my jset trackingEvent {}
        my jset damageFloaters {}
        my jset damageFloatersPaintableInterface {}
        my jset healthBar {}
        my jset pathsHashtable {}
        my jset local false
        my jset timeDelayHelper {}
        my jset buildingLevelCost 0
        my jset productivity 0
        
        
        
        
        
        
        
        my jset local false
        my jset timeDelayHelper [::TimeDelayHelper new 3000]
        return
    }
    
    

    constructor {remoteInfo buildingPropertiesFactory advancedRTSProperties groupInterface rootName name healthInterface rtsFormInput animationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface rectangle x y} {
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
        set advancedRTSPlayerLayerInterface $rtsPlayerLayerInterface
        if {[$advancedRTSPlayerLayerInterface isLocalPlayer]} {
            my jset local true
            my addVisibility
        } else {
            my jset local false
        }
        next $rtsPlayerLayerInterface
    }
    

    method construct {rtsPlayerLayerInterface} {
        next $rtsPlayerLayerInterface
        [::TrackingEventHandler::getInstance] addListenerInterface [self]
    }
    

    method onMovement {trackingEvent} {
        try {
            set layerInterface [$trackingEvent getLayerInterface]
            if {[expr {[[$layerInterface getGroupInterface] get 0] != [[my getGroupInterface] get 0]}]} {
                $layerInterface onMovementFound [my jget trackingEvent]
            }
        } on error {e} {
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "onMovement" $e
        }
    }
    

    method processBuiltTick {allBinaryLayerManager} {
        if {[[my getHealthInterface] isDamaged]} {
            my setAnimationInterface [my jget destroyAnimationInterface]
        }
        if {[expr {![[my getHealthInterface] isAlive]}]} {
            if {[my isReadyForExplosion]} {
                set currentFrame [[my jget destroyAnimationInterface] getFrame]
                set size [expr {[[my jget destroyAnimationInterface] getSize] - 1}]
                if {[expr {[expr {$currentFrame == $size}] && [expr {![[my jget timeDelayHelper] isTimeTNT]}]}]} {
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
                [my jget timeDelayHelper] setStartTimeTNT
                my setReadyForExplosion true
            }
        } else {
            next $allBinaryLayerManager
        }
        [my jget indexedButShouldBeRotationAnimationInterface] nextFrame
    }
    

    method calculateEfficiency {} {
        return [my jget efficiencyPerLevel]
    }
    

    method getCost {} {
        set total [[::RTSLayerUtil::getInstance] getCostExponential ([expr {[my getLevel] * [my getBuildingLevelCost]}])]
        return [jint $total]
    }
    

    method getDowngradeCost {} {
        set downgradeCost [[::RTSLayerUtil::getInstance] getCostExponential ([expr {([expr {[my getLevel] - 1}]) * [my getBuildingLevelCost]}])]
        [my jget logUtil] putF [string cat "Cost: " [jstr $downgradeCost]] [self] "getDowngradeCost"
        return [jdiv [jint [expr {[jint $downgradeCost] * 9}]] 10]
    }
    

    method getUpgradeCost {} {
        set upgradeCost [[::RTSLayerUtil::getInstance] getCostExponential ([expr {([expr {[my getLevel] + 1}]) * [my getBuildingLevelCost]}])]
        return [jint $upgradeCost]
    }
    

    method downgrade {} {
        next
        my setProductivity [jint [expr {[my getProductivity] - 1}]]
        my setEfficiency [jint [expr {[my getEfficiency] - [my calculateEfficiency]}]]
        [my getHealthInterface] setMaxHealth [expr {[[my getHealthInterface] getMaxHealth] - ([expr {([expr {[my getLevel] + 1}]) * 100}])}]
    }
    

    method upgrade {} {
        next
        my setProductivity [jint [expr {[my getProductivity] + 1}]]
        my setEfficiency [jint [expr {[my getEfficiency] + [my calculateEfficiency]}]]
        [my getHealthInterface] setMaxHealth [expr {[[my getHealthInterface] getMaxHealth] + ([expr {[my getLevel] * 100}])}]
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
    

    method paint {graphics} {
        if {[my isVisible]} {
            next $graphics
            [my jget damageFloatersPaintableInterface] paint $graphics
            [my jget healthBar] paint $graphics
        }
    }
    

    method damage {damage damageType} {
        next $damage $damageType
        [my jget damageFloaters] add $damage
        if {[expr {$damage > 0}]} {
            [my getHealthInterface] damage $damage
        }
    }
    

    method getDamage {damageType} {
        return 0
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
        next $destroyed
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
        return [next]
    }
    

    method setFrame {index} {
        next $index
    }
}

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


