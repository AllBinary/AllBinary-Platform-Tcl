# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify
# package org.allbinary.game.input.form
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BuildingRTSFormInput}

if {[info object isa class ::BuildingAdvancedRTSFormInput]} {
    oo::define ::BuildingAdvancedRTSFormInput superclass ::BuildingRTSFormInput
} else {
oo::class create ::BuildingAdvancedRTSFormInput {
    superclass ::BuildingRTSFormInput
}
}

oo::define ::BuildingAdvancedRTSFormInput {
    method initDefaults_BuildingAdvancedRTSFormInput {} {
        my variable atLeastOneHouseGameNotificationEvent BUILD_BUILDING_RTS_LAYER_EVENT
        set atLeastOneHouseGameNotificationEvent {}
        set BUILD_BUILDING_RTS_LAYER_EVENT {}
    }
    method initFields_BuildingAdvancedRTSFormInput {} {
        
        my jset BUILD_BUILDING_RTS_LAYER_EVENT [::RTSLayerEvent new [::NullPathFindingLayer::staticGet_NULL_PATH_FINDING_LAYER]]
        return
    }
    
    constructor {groupInterface isUnitProducer} {
        my initDefaults_BuildingAdvancedRTSFormInput
        next $groupInterface $isUnitProducer
        my initFields_BuildingAdvancedRTSFormInput
        set basicColorFactory [::BasicColorFactory::getInstance]
        my jset atLeastOneHouseGameNotificationEvent [::GameNotificationEvent new [self] "Build At Least One House First" [[::SmallIntegerSingletonFactory::getInstance] getAt 2] [$basicColorFactory jget WHITE] [[::BooleanFactory::getInstance] jget FALSE]]
    }
    

    method setAllBinaryGameLayerManager {allBinaryGameLayerManager} {
        my [jsupermethod [self class] setAllBinaryGameLayerManager] $allBinaryGameLayerManager
        set geographicMapCompositeInterface $allBinaryGameLayerManager
        set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
        [my jget atLeastOneHouseGameNotificationEvent] setBasicColorP [$geographicMapInterface getForegroundBasicColor]
    }
    

    method isPositionBlocked {} {
        if {[expr {[[::DropCellPositionHistory::getInstance] isCellPositionWithDrop [my getSelectedGeographicCellPosition]] || [[::WaypointCellPositionHistory::getInstance] isCellPositionWithDrop [my getSelectedGeographicCellPosition]]}]} {
            return true
        } else {
            return false
        }
    }
    

    method isBuildAttemptValid {rtsPlayerLayerInterface layerInterface} {
        set advancedRTSPlayerLayerInterface $rtsPlayerLayerInterface
        set advancedPlayerOwnedRTSLayers [$advancedRTSPlayerLayerInterface getAdvancedPlayerOwnedRTSLayers]
        set totalHouses [[$advancedPlayerOwnedRTSLayers getHouseList] size]
        if {[expr {[expr {$totalHouses < 1}] && [expr {[[$layerInterface getName] indexOf " House"] < 0}]}]} {
            $rtsPlayerLayerInterface add [::ErrorSound::getInstance]
            if {[expr {![$rtsPlayerLayerInterface implmentsArtificialIntelligenceCompositeInterface]}]} {
                [::GameNotificationEventHandler::getInstance] fireEvent [my jget atLeastOneHouseGameNotificationEvent]
            }
            return false
        }
        return [my [jsupermethod [self class] isBuildAttemptValid] $rtsPlayerLayerInterface $layerInterface]
    }
    
    method add {args} {
        if {[llength $args] == 3} {
            lassign $args rtsPlayerLayerInterface layerManager layerInterface
        my variable BUILD_BUILDING_RTS_LAYER_EVENT
        $BUILD_BUILDING_RTS_LAYER_EVENT setRtsLayer $layerInterface
        [::BuildingEventHandler::getInstance] fireEvent $BUILD_BUILDING_RTS_LAYER_EVENT
        if {[$rtsPlayerLayerInterface isLocalPlayer]} {
            [::LocalPlayerBuildingEventHandler::getInstance] fireEvent $BUILD_BUILDING_RTS_LAYER_EVENT
        }
        my [jsupermethod [self class] add] $rtsPlayerLayerInterface $layerManager $layerInterface
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.input.form.BuildingAdvancedRTSFormInput} ::BuildingAdvancedRTSFormInput

namespace eval ::BuildingAdvancedRTSFormInput {
}


