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
# package org.allbinary.game.input.form
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RTSFormInput}

if {[info object isa class ::WaypointRTSFormInput]} {
    oo::define ::WaypointRTSFormInput superclass ::RTSFormInput
} else {
oo::class create ::WaypointRTSFormInput {
    superclass ::RTSFormInput
}
}

oo::define ::WaypointRTSFormInput {
    method initDefaults_WaypointRTSFormInput {} {
        my variable WAYPOINT_EVENT dragToSpotGameNotificationEvent spotTakenGameNotificationEvent buildingCollisionGameNotificationEvent roadCollisionGameNotificationEvent newWaypointGameNotificationEvent noMoneyGameNotificationEvent isPrimaryWaypointCreator stickyAssociatedRtsLayer
        set WAYPOINT_EVENT {}
        set dragToSpotGameNotificationEvent {}
        set spotTakenGameNotificationEvent {}
        set buildingCollisionGameNotificationEvent {}
        set roadCollisionGameNotificationEvent {}
        set newWaypointGameNotificationEvent {}
        set noMoneyGameNotificationEvent {}
        set isPrimaryWaypointCreator false
        set stickyAssociatedRtsLayer {}
    }
    method initFields_WaypointRTSFormInput {} {
        my jset WAYPOINT_EVENT [::RTSLayerEvent new [::NullRTSLayer::staticGet_NULL_RTS_LAYER]]
        
        
        
        
        
        
        
        my jset stickyAssociatedRtsLayer [::NullPathFindingLayer::staticGet_NULL_PATH_FINDING_LAYER]
        return
    }
    
    constructor {groupInterface isPrimaryWaypointCreator} {
        my initDefaults_WaypointRTSFormInput
        next $groupInterface
        my initFields_WaypointRTSFormInput
        my jset isPrimaryWaypointCreator $isPrimaryWaypointCreator
        set smallIntegerSingletonFactory [::SmallIntegerSingletonFactory::getInstance]
        set basicColorFactory [::BasicColorFactory::getInstance]
        my jset dragToSpotGameNotificationEvent [::GameNotificationEvent new [self] [[::RTSGameStrings::getInstance] jget DRAG_TO_SPOT] [$smallIntegerSingletonFactory getAt 2] [$basicColorFactory jget WHITE] [[::BooleanFactory::getInstance] jget FALSE]]
        my jset spotTakenGameNotificationEvent [::GameNotificationEvent new [self] [[::RTSGameStrings::getInstance] jget SPOT_TAKEN] [$smallIntegerSingletonFactory getAt 2] [$basicColorFactory jget WHITE] [[::BooleanFactory::getInstance] jget FALSE]]
        my jset buildingCollisionGameNotificationEvent [::GameNotificationEvent new [self] [[::RTSGameStrings::getInstance] jget BUILDING_COLLISION] [$smallIntegerSingletonFactory getAt 2] [$basicColorFactory jget WHITE] [[::BooleanFactory::getInstance] jget FALSE]]
        my jset roadCollisionGameNotificationEvent [::GameNotificationEvent new [self] [[::RTSGameStrings::getInstance] jget ROAD_COLLISION] [$smallIntegerSingletonFactory getAt 2] [$basicColorFactory jget WHITE] [[::BooleanFactory::getInstance] jget FALSE]]
        my jset newWaypointGameNotificationEvent [::GameNotificationEvent new [self] [[::RTSGameStrings::getInstance] jget NEW_WAYPOINT] [$smallIntegerSingletonFactory getAt 2] [$basicColorFactory jget WHITE] [[::BooleanFactory::getInstance] jget FALSE]]
        my jset noMoneyGameNotificationEvent [::GameNotificationEvent new [self] [[::RTSGameStrings::getInstance] jget NO_MONEY] [$smallIntegerSingletonFactory getAt 2] [$basicColorFactory jget WHITE] [[::BooleanFactory::getInstance] jget FALSE]]
    }
    

    method setAllBinaryGameLayerManager {allBinaryGameLayerManager} {
        my [jsupermethod [self class] setAllBinaryGameLayerManager] $allBinaryGameLayerManager
        set geographicMapCompositeInterface $allBinaryGameLayerManager
        set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
        [my jget dragToSpotGameNotificationEvent] setBasicColorP [$geographicMapInterface getForegroundBasicColor]
        [my jget spotTakenGameNotificationEvent] setBasicColorP [$geographicMapInterface getForegroundBasicColor]
        [my jget buildingCollisionGameNotificationEvent] setBasicColorP [$geographicMapInterface getForegroundBasicColor]
        [my jget roadCollisionGameNotificationEvent] setBasicColorP [$geographicMapInterface getForegroundBasicColor]
        [my jget newWaypointGameNotificationEvent] setBasicColorP [$geographicMapInterface getForegroundBasicColor]
        [my jget noMoneyGameNotificationEvent] setBasicColorP [$geographicMapInterface getForegroundBasicColor]
    }
    

    method processAtPoint {associatedRtsLayer rtsPlayerLayerInterface layerManager point} {
        my [jsupermethod [self class] process] $layerManager
        if {[expr {[my isStickyItemSelected] || [expr {$associatedRtsLayer eq [::CollidableDestroyableDamageableLayer::getNullInstance]}]}]} {
            if {[expr {[my isStickyItemSelected] && [expr {$associatedRtsLayer eq [::CollidableDestroyableDamageableLayer::getNullInstance]}]}]} {
                set geographicMapCompositeInterface $layerManager
                set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
                set allBinaryTiledLayer [$geographicMapInterface getAllBinaryTiledLayer]
                set x [jint [expr {[$point getX] + [$allBinaryTiledLayer getXP]}]]
                set y [jint [expr {[$point getY] + [$allBinaryTiledLayer getYP]}]]
                set geographicMapCellPosition [$geographicMapInterface getCellPositionAtXY $x $y]
                my processCellPosition $rtsPlayerLayerInterface $layerManager $geographicMapCellPosition
            } else {
                if {[expr {![$rtsPlayerLayerInterface implmentsArtificialIntelligenceCompositeInterface]}]} {
                    [::GameNotificationEventHandler::getInstance] fireEvent [my jget dragToSpotGameNotificationEvent]
                }
            }
        } else {
            if {[expr {![$rtsPlayerLayerInterface implmentsArtificialIntelligenceCompositeInterface]}]} {
                [::GameNotificationEventHandler::getInstance] fireEvent [my jget spotTakenGameNotificationEvent]
            }
        }
    }
    

    method processCellPosition {rtsPlayerLayerInterface layerManager geographicMapCellPosition} {
        set itemIndex [my getSelectedStickyItemIndex]
        if {[expr {[[my jget newUnconstructedRTSLayerInterfaceArray] get $itemIndex] == [::CollidableDestroyableDamageableLayer::getNullInstance]}]} {
            [my jget newUnconstructedRTSLayerInterfaceArray] set $itemIndex [my getInstance $layerManager [my getSelectedStickyItem] $geographicMapCellPosition]
        } else {
            set cellPoint [$geographicMapCellPosition getPoint]
            set rtsLayer [[my jget newUnconstructedRTSLayerInterfaceArray] get $itemIndex]
            $rtsLayer setPosition [$cellPoint getX] [$cellPoint getY] [$rtsLayer getZP]
            set geographicMapCompositeInterface [$rtsLayer jget allBinaryGameLayerManagerP]
            set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
            [$rtsLayer jget geographicMapCellPositionAreaBase] update $geographicMapInterface
        }
        my attemptBuild $rtsPlayerLayerInterface $layerManager [[my jget newUnconstructedRTSLayerInterfaceArray] get $itemIndex] $itemIndex
    }
    

    method processStickyGameSpecific {associatedRtsLayer rtsPlayerLayerInterface layerManager item index} {
        [my jget logUtil] putF [string cat "Set Sticking Item: " [jstr $item]] [self] "processSticky"
        my setSelectedStickyItem $item
        my setSelectedStickyItemIndex $index
        my setStickyItemSelected true
        my jset stickyAssociatedRtsLayer $associatedRtsLayer
        [my getHashtable] put [::Layer::staticGet_ID] $associatedRtsLayer
    }
    

    method attemptBuild {rtsPlayerLayerInterface layerManager layerInterface itemIndex} {
        [my jget logUtil] putF [string cat "Layer: " [jstr $layerInterface]] [self] "attemptBuild"
        if {[expr {$layerInterface eq {}}]} {
            [my jget logUtil] put "Layer was null" [self] "attemptBuild" [jexception Exception {}]
            return false
        }
        set geographicMapCellPositionArea [$layerInterface jget geographicMapCellPositionAreaBase]
        set list [$geographicMapCellPositionArea getOccupyingGeographicMapCellPositionList]
        if {[expr {[[::DropCellPositionHistory::getInstance] anyCellPositionWithDrop $list] || [[::WaypointCellPositionHistory::getInstance] anyCellPositionWithDrop $list]}]} {
            $rtsPlayerLayerInterface add [::ErrorSound::getInstance]
            if {[expr {![$rtsPlayerLayerInterface implmentsArtificialIntelligenceCompositeInterface]}]} {
                [::GameNotificationEventHandler::getInstance] fireEvent [my jget buildingCollisionGameNotificationEvent]
            }
            return false
        }
        set geographicMapCompositeInterface $layerManager
        set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
        set raceTrackGeographicMapCellTypeFactory [$geographicMapInterface getGeographicMapCellTypeFactory]
        set geographicMapCellType {}
        for {set index [$list size]} {[expr {[jpreincr index -1] >= 0}]} {} {
            set geographicMapCellType [$geographicMapInterface getCellTypeAt [$list get $index]]
            if {[$raceTrackGeographicMapCellTypeFactory isPath $geographicMapCellType]} {
                $rtsPlayerLayerInterface add [::ErrorSound::getInstance]
                if {[expr {![$rtsPlayerLayerInterface implmentsArtificialIntelligenceCompositeInterface]}]} {
                    [::GameNotificationEventHandler::getInstance] fireEvent [my jget roadCollisionGameNotificationEvent]
                }
                return false
            }
        }
        set cost [$layerInterface getCost]
        set capital [$rtsPlayerLayerInterface getCapital]
        set stringBuffer [::StringMaker new]
        $stringBuffer append "Trying to Build: "
        $stringBuffer append [$layerInterface getName]
        $stringBuffer append " for: \$"
        $stringBuffer appendint $cost
        $stringBuffer append " with "
        $stringBuffer appendint [$capital getTotalMoney]
        [my jget logUtil] putF [jstr $stringBuffer] [self] "attemptBuild"
        if {[expr {$cost <= [$capital getTotalMoney]}]} {
            $layerInterface construct $rtsPlayerLayerInterface
            [my jget newUnconstructedRTSLayerInterfaceArray] set $itemIndex [::CollidableDestroyableDamageableLayer::getNullInstance]
            $capital removeMoney $cost
            [::WaypointCellPositionHistory::getInstance] addList $list $layerInterface
            set geographicMapCellPosition [$geographicMapInterface getCellPositionAtXY [$layerInterface getXP] [$layerInterface getYP]]
            set waypointLayer $layerInterface
            my addWayPoint $waypointLayer
            set rtsPlayerGameInput [$rtsPlayerLayerInterface getPlayerGameInput]
            $rtsPlayerGameInput setSelectedRTSLayer $layerInterface $geographicMapCellPosition
            set advancedRTSPlayerLayerInterface $rtsPlayerLayerInterface
            [$advancedRTSPlayerLayerInterface getAdvancedPlayerOwnedRTSLayers] addWaypoint $layerInterface
            $layerManager append $layerInterface
            set waypointAvancedRTSGameLayer $waypointLayer
            $rtsPlayerLayerInterface add [[[$waypointAvancedRTSGameLayer getWaypointBehavior] getWaypoint] getSound]
            if {[expr {![$rtsPlayerLayerInterface implmentsArtificialIntelligenceCompositeInterface]}]} {
                [::GameNotificationEventHandler::getInstance] fireEvent [my jget newWaypointGameNotificationEvent]
            }
            return true
        } else {
            $rtsPlayerLayerInterface add [::ErrorSound::getInstance]
            if {[expr {![$rtsPlayerLayerInterface implmentsArtificialIntelligenceCompositeInterface]}]} {
                [::GameNotificationEventHandler::getInstance] fireEvent [my jget noMoneyGameNotificationEvent]
            }
            return false
        }
    }
    

    method addWayPoint {layerInterface} {
        my variable WAYPOINT_EVENT
        set stickyAssociatedAdvandedRtsLayer [my jget stickyAssociatedRtsLayer]
        set list [[$stickyAssociatedAdvandedRtsLayer getWaypointBehavior] getOwnedWaypointList]
        [::RTSLayerUtil::getInstance] destroyAndClear $list
        $list add $layerInterface
        if {[my jget isPrimaryWaypointCreator]} {
            [::PrimaryWaypointHelper::getInstance] setWaypointLayer $layerInterface
        }
        $WAYPOINT_EVENT setRtsLayer $layerInterface
        [::WaypointEventHandlerFactory::getInstance [[$layerInterface getGroupInterface] get 0]] fireEvent $WAYPOINT_EVENT
    }
}
jregisterclass {org.allbinary.game.input.form.WaypointRTSFormInput} ::WaypointRTSFormInput

namespace eval ::WaypointRTSFormInput {
}


