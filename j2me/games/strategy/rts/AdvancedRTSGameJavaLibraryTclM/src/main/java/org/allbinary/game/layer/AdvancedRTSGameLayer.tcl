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
# package org.allbinary.game.layer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RTSLayer}

if {[info object isa class ::AdvancedRTSGameLayer]} {
    oo::define ::AdvancedRTSGameLayer superclass ::RTSLayer
} else {
oo::class create ::AdvancedRTSGameLayer {
    superclass ::RTSLayer
}
}

oo::define ::AdvancedRTSGameLayer {
    method initDefaults_AdvancedRTSGameLayer {} {
        my variable shakeListener vibration duration parentLayer waypointBehaviorBase
        set shakeListener {}
        set vibration {}
        set duration 0
        set parentLayer {}
        set waypointBehaviorBase {}
    }
    method initFields_AdvancedRTSGameLayer {} {
        
        
        
        my jset parentLayer [::NullPathFindingLayer::staticGet_NULL_PATH_FINDING_LAYER]
        my jset waypointBehaviorBase [::NullTickable::getInstance]
        return
    }
    
    
    constructor {remoteInfo parentLayer advancedRTSProperties groupInterface rootName name healthInterface rtsFormInput animationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface rectangle x y viewPosition} {
        my initDefaults_AdvancedRTSGameLayer
        next $remoteInfo $groupInterface $rootName $name $healthInterface $rtsFormInput $animationInterfaceFactoryInterface $emptyAnimationInterfaceFactoryInterface $baseAnimationInterfaceFactoryInterface $buildAnimationInterfaceFactoryInterface $verticleBuildAnimationInterfaceFactoryInterface $proceduralAnimationInterfaceFactoryInterface $rectangle $x $y $viewPosition
        my initFields_AdvancedRTSGameLayer
        my setVisible false
        my setWaypointBehavior [::WaypointBehaviorBase new]
        my jset shakeListener [$advancedRTSProperties jget shakeListener]
        my jset vibration [$advancedRTSProperties jget vibration]
        my jset duration [$advancedRTSProperties jget duration]
        my setParentLayer $parentLayer
    }
    

    method updateWaypointBehavior {geographicMapInterface} {
        my [jsupermethod [self class] updateWaypointBehavior] $geographicMapInterface
        [[my getWaypointBehavior] getWaypoint] setAllBinaryGameLayerManager [my jget allBinaryGameLayerManagerP]
    }
    

    method initVisibility {rtsPlayerLayerInterface} {
        set advancedRTSPlayerLayerInterface $rtsPlayerLayerInterface
        if {[expr {[$advancedRTSPlayerLayerInterface isLocalPlayer] || [expr {[$advancedRTSPlayerLayerInterface getGameType] == [[::GameTypeFactory::getInstance] jget BOT]}]}]} {
            my setVisible true
        } else {
            my setVisible false
        }
    }
    

    method construct {rtsPlayerLayerInterface} {
        my [jsupermethod [self class] construct] $rtsPlayerLayerInterface
        my initVisibility $rtsPlayerLayerInterface
        [::BuildingEventHandler::getInstance] addListenerInterface [[my getWaypointBehavior] getWaypoint]
    }
    

    method setDestroyed {destroyed} {
        my [jsupermethod [self class] setDestroyed] $destroyed
        if {[my isDestroyed]} {
            [::BuildingEventHandler::getInstance] removeListener [[my getWaypointBehavior] getWaypoint]
            [::BuildingEventHandler::getInstance] removeListener [self]
            [::DestroyedEventHandler::getInstance] addListener [self]
            [::RTSLayerUtil::getInstance] destroyAndClear [[my getWaypointBehavior] getOwnedWaypointList]
        }
    }
    

    method getParentLayer {} {
        return [my jget parentLayer]
    }
    

    method setParentLayer {parentLayer} {
        my jset parentLayer $parentLayer
    }
    

    method getWaypointBehavior {} {
        return [my jget waypointBehaviorBase]
    }
    

    method setWaypointBehavior {unitWaypointHelper} {
        my jset waypointBehaviorBase $unitWaypointHelper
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
        my variable parentLayer
        if {[expr {$parentLayer ne [::NullPathFindingLayer::staticGet_NULL_PATH_FINDING_LAYER]}]} {
            set parentAdvancedRTSGameLayer $parentLayer
            if {[expr {[$parentAdvancedRTSGameLayer getType] != 1}]} {
                return true
            }
        }
        return false
    }
    

    method isWaypointListEmptyOrOnlyTargets {} {
        if {[expr {[my getType] != 1}]} {
            return true
        }
        return false
    }
    

    method buildingChase {allbinaryLayer cellPosition} {
        set geographicMapCellPosition [my getCurrentGeographicMapCellPosition]
        set buildingDirection [[::GeographicMapDirectionUtil::getInstance] getDirectionFromCellPositionToAdjacentCellPosition $geographicMapCellPosition $cellPosition]
        set angleInfo [[my getRotationAnimationInterface] getAngleInfoP]
        set angle [[::FrameUtil::getInstance] adjustAngleToFrameAngle [jint [expr {[jint [$angleInfo getAngle]] + 90}]]]
        set gameKeyEventFactory [::GameKeyEventFactory::getInstance]
        if {[expr {$buildingDirection eq [[::DirectionFactory::getInstance] jget UP]}]} {
            [my jget rtsLayer2LogHelper] buildingAbove [self]
            if {[expr {[expr {$angle > 180}] && [expr {$angle < 360}]}]} {
                [my jget rtsLayer2LogHelper] buildingChaseLeft [self] $angle
                [my getGameKeyEventList] add [$gameKeyEventFactory getInstanceForKey [self] [::Canvas::staticGet_LEFT]]
                if {[expr {$angle <= 190}]} {
                    return true
                }
            } else {
                [my jget rtsLayer2LogHelper] buildingChaseRight [self] $angle
                [my getGameKeyEventList] add [$gameKeyEventFactory getInstanceForKey [self] [::Canvas::staticGet_RIGHT]]
                if {[expr {$angle >= 170}]} {
                    return true
                }
            }
        } elseif {[expr {$buildingDirection eq [[::DirectionFactory::getInstance] jget DOWN]}]} {
            [my jget rtsLayer2LogHelper] buildingDown [self]
            if {[expr {[expr {$angle > 180}] && [expr {$angle < 360}]}]} {
                [my jget rtsLayer2LogHelper] buildingChaseLeft [self] $angle
                [my getGameKeyEventList] add [$gameKeyEventFactory getInstanceForKey [self] [::Canvas::staticGet_RIGHT]]
                if {[expr {$angle > 315}]} {
                    return true
                }
            } else {
                [my jget rtsLayer2LogHelper] buildingChaseRight [self] $angle
                [my getGameKeyEventList] add [$gameKeyEventFactory getInstanceForKey [self] [::Canvas::staticGet_LEFT]]
                if {[expr {$angle < 45}]} {
                    return true
                }
            }
        } elseif {[expr {$buildingDirection eq [[::DirectionFactory::getInstance] jget LEFT]}]} {
            [my jget rtsLayer2LogHelper] buildingLeft
            if {[expr {[expr {$angle > 90}] && [expr {$angle < 270}]}]} {
                [my jget rtsLayer2LogHelper] buildingChaseDown [self] $angle
                [my getGameKeyEventList] add [$gameKeyEventFactory getInstanceForKey [self] [::Canvas::staticGet_LEFT]]
                if {[expr {$angle < 135}]} {
                    return true
                }
            } else {
                [my jget rtsLayer2LogHelper] buildingChaseUp [self] $angle
                [my getGameKeyEventList] add [$gameKeyEventFactory getInstanceForKey [self] [::Canvas::staticGet_RIGHT]]
                if {[expr {$angle > 45}]} {
                    return true
                }
            }
        } elseif {[expr {$buildingDirection eq [[::DirectionFactory::getInstance] jget RIGHT]}]} {
            [my jget rtsLayer2LogHelper] buildingRight
            if {[expr {[expr {$angle > 90}] && [expr {$angle < 270}]}]} {
                [my jget rtsLayer2LogHelper] buildingChaseDown [self] $angle
                [my getGameKeyEventList] add [$gameKeyEventFactory getInstanceForKey [self] [::Canvas::staticGet_RIGHT]]
                if {[expr {$angle > 225}]} {
                    return true
                }
            } else {
                [my jget rtsLayer2LogHelper] buildingChaseUp [self] $angle
                [my getGameKeyEventList] add [$gameKeyEventFactory getInstanceForKey [self] [::Canvas::staticGet_LEFT]]
                if {[expr {[expr {$angle < 315}] && [expr {$angle > 180}]}]} {
                    return true
                }
            }
        } else {
            return true
        }
        return false
    }
    

    method getSurroundingGeographicMapCellPositionList {} {
        set geographicMapCompositeInterface [my jget allBinaryGameLayerManagerP]
        set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
        [my jget geographicMapCellPositionAreaBase] update $geographicMapInterface
        return [[my jget geographicMapCellPositionAreaBase] getSurroundingGeographicMapCellPositionList]
    }
    

    method setSelected {selected} {
        my [jsupermethod [self class] setSelected] $selected
        if {[my jget debug]} {
            if {$selected} {
                my jset waypointLogHelperP [::WaypointSelectedLogHelper::getInstance]
                my jset waypoint2LogHelperP [::Waypoint2SelectedLogHelper::getInstance]
                my jset waypointRunnableLogHelperP [::WaypointRunnableSelectedLogHelper::getInstance]
            } else {
                my jset waypointLogHelperP [::WaypointLogHelper::getInstance]
                my jset waypoint2LogHelperP [::Waypoint2LogHelper::getInstance]
                my jset waypointRunnableLogHelperP [::WaypointRunnableLogHelper::getInstance]
            }
        }
    }
    

    method onDestroyed {destroyedEvent} {
        try {
            set layerInterface [$destroyedEvent getLayerInterface]
            if {[expr {$layerInterface eq [self]}]} {
                [::DestroyedEventHandler::getInstance] removeListener [self]
                set waypoint [[my getWaypointBehavior] getWaypoint]
                $waypoint reset
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "onDestroyed" $e
        }
    }
}
jregisterclass {org.allbinary.game.layer.AdvancedRTSGameLayer} ::AdvancedRTSGameLayer {::DestroyedEventListenerInterface}

namespace eval ::AdvancedRTSGameLayer {
    proc createSimulated {} {
        set nullAnimationInterfaceFactoryInterface [::NullAnimationFactory::getFactoryInstance]
        set nullIndexedAnimationInterfaceFactoryInterface [::NullIndexedAnimationFactory::getFactoryInstance]
        return [::AdvancedRTSGameLayer new [::RemoteInfo::staticGet_REMOTE_INFO] [::NullPathFindingLayer::staticGet_NULL_PATH_FINDING_LAYER] [::AdvancedRTSProperties::createPropertiesSimulated] [[::GroupFactory::getInstance] jget NULL_GROUP_ARRAY] [[::StringUtil::getInstance] jget EMPTY_STRING] [[::StringUtil::getInstance] jget EMPTY_STRING] [::Health::staticGet_NULL_HEALTH] [::NullRTSFormInputFactory::getInstance] $nullAnimationInterfaceFactoryInterface $nullIndexedAnimationInterfaceFactoryInterface $nullAnimationInterfaceFactoryInterface $nullAnimationInterfaceFactoryInterface $nullIndexedAnimationInterfaceFactoryInterface [::NullIndexedAnimationFactory::getFactoryInstance] [::RectangleFactory::staticGet_SINGLETON] 0 0 [::TileLayerPositionIntoViewPosition new]]
    }
}


