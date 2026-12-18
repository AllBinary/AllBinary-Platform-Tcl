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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RTSFormInput}

if {[info object isa class ::UnitRTSFormInput]} {
    oo::define ::UnitRTSFormInput superclass ::RTSFormInput
} else {
oo::class create ::UnitRTSFormInput {
    superclass ::RTSFormInput
}
}

oo::define ::UnitRTSFormInput {
    method initDefaults_UnitRTSFormInput {} {
        my variable noMoneyGameNotificationEvent newUnitGameNotificationEvent
        set noMoneyGameNotificationEvent {}
        set newUnitGameNotificationEvent {}
    }
    method initFields_UnitRTSFormInput {} {
        
        
        return
    }
    
    constructor {groupInterface} {
        my initDefaults_UnitRTSFormInput
        next $groupInterface
        set smallIntegerSingletonFactory [::SmallIntegerSingletonFactory::getInstance]
        set basicColorFactory [::BasicColorFactory::getInstance]
        my jset noMoneyGameNotificationEvent [::GameNotificationEvent new [self] [[::RTSGameStrings::getInstance] jget NO_MONEY] [$smallIntegerSingletonFactory getAt 2] [$basicColorFactory jget WHITE] [[::BooleanFactory::getInstance] jget FALSE]]
        my jset newUnitGameNotificationEvent [::GameNotificationEvent new [self] [[::RTSGameStrings::getInstance] jget NEW_UNIT] [$smallIntegerSingletonFactory getAt 2] [$basicColorFactory jget WHITE] [[::BooleanFactory::getInstance] jget FALSE]]
        [my getHashtable] put [::WorkWaypoint::staticGet_ID] [$smallIntegerSingletonFactory getAt 50]
    }
    

    method setAllBinaryGameLayerManager {allBinaryGameLayerManager} {
        my [jsupermethod [self class] setAllBinaryGameLayerManager] $allBinaryGameLayerManager
        set geographicMapCompositeInterface $allBinaryGameLayerManager
        set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
        [my jget noMoneyGameNotificationEvent] setBasicColorP [$geographicMapInterface getForegroundBasicColor]
        [my jget newUnitGameNotificationEvent] setBasicColorP [$geographicMapInterface getForegroundBasicColor]
    }
    

    method processGameSpecific {associatedRtsLayer rtsPlayerLayerInterface layerManager item itemIndex} {
        my [jsupermethod [self class] process] $layerManager
        set associatedRtsLayer2 $associatedRtsLayer
        set geographicMapCellPositionArea [$associatedRtsLayer2 jget geographicMapCellPositionAreaBase]
        set geographicMapCellPosition [$geographicMapCellPositionArea getNextSurroundingGeographicMapCellPosition]
        [my getHashtable] put [::Layer::staticGet_ID] $associatedRtsLayer
        [my getHashtable] put [::UnitRTSFormInput::staticGet_DECAL_ID] [$rtsPlayerLayerInterface getDecalBasicColor]
        if {[expr {[[my jget newUnconstructedRTSLayerInterfaceArray] get $itemIndex] == [::CollidableDestroyableDamageableLayer::getNullInstance]}]} {
            [my jget newUnconstructedRTSLayerInterfaceArray] set $itemIndex [my getInstance $layerManager $item $geographicMapCellPosition]
        } else {
            set selectedCellPoint [$geographicMapCellPosition getPoint]
            set positionedLayer [[my jget newUnconstructedRTSLayerInterfaceArray] get $itemIndex]
            $positionedLayer setPosition [$selectedCellPoint getX] [$selectedCellPoint getY] [$positionedLayer getZP]
            set geographicMapCompositeInterface [$positionedLayer jget allBinaryGameLayerManagerP]
            set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
            [$positionedLayer jget geographicMapCellPositionAreaBase] update $geographicMapInterface
        }
        set cellPoint [$geographicMapCellPosition getMidPoint]
        set rtsLayer [[my jget newUnconstructedRTSLayerInterfaceArray] get $itemIndex]
        $rtsLayer setPosition [jint [expr {[$cellPoint getX] - [$rtsLayer getHalfWidth]}]] [jint [expr {[$cellPoint getY] - [$rtsLayer getHalfHeight]}]] [$rtsLayer getZP]
        my attemptBuild $associatedRtsLayer2 $rtsPlayerLayerInterface $layerManager $rtsLayer $itemIndex
    }
    

    method attemptBuild {associatedRtsLayer rtsPlayerLayerInterface layerManager layerInterface itemIndex} {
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
            $rtsPlayerLayerInterface add [::BuildingSound::getInstance]
            $capital removeMoney $cost
            [::AssignWaypointsUtil::getInstance] set $layerInterface $associatedRtsLayer
            $layerManager appendAt $layerInterface [::PlayersSingletonFactory::staticGet_total]
            set advancedRTSPlayerLayerInterface $rtsPlayerLayerInterface
            set advancedPlayerOwnedRTSLayers [$advancedRTSPlayerLayerInterface getAdvancedPlayerOwnedRTSLayers]
            $advancedPlayerOwnedRTSLayers addUnit $layerInterface
            if {[expr {![$rtsPlayerLayerInterface implmentsArtificialIntelligenceCompositeInterface]}]} {
                [::GameNotificationEventHandler::getInstance] fireEvent [my jget newUnitGameNotificationEvent]
            }
        } else {
            $rtsPlayerLayerInterface add [::ErrorSound::getInstance]
            if {[expr {![$rtsPlayerLayerInterface implmentsArtificialIntelligenceCompositeInterface]}]} {
                [::GameNotificationEventHandler::getInstance] fireEvent [my jget noMoneyGameNotificationEvent]
            }
        }
    }
}
jregisterclass {org.allbinary.game.input.form.UnitRTSFormInput} ::UnitRTSFormInput

namespace eval ::UnitRTSFormInput {
    variable DECAL_IDValue {}
    variable DECAL_IDSet 0
    proc staticGet_DECAL_ID {} {
        variable DECAL_IDValue
        variable DECAL_IDSet
        if {!$DECAL_IDSet} {
            set DECAL_IDSet 1
            set DECAL_IDValue [[::SmallIntegerSingletonFactory::getInstance] getAt 23]
        }
        return $DECAL_IDValue
    }
    proc staticSet_DECAL_ID {value} {
        variable DECAL_IDValue
        variable DECAL_IDSet
        set DECAL_IDSet 1
        set DECAL_IDValue $value
    }
}


