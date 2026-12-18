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

if {[info object isa class ::TechRTSFormInput]} {
    oo::define ::TechRTSFormInput superclass ::RTSFormInput
} else {
oo::class create ::TechRTSFormInput {
    superclass ::RTSFormInput
}
}

oo::define ::TechRTSFormInput {
    method initDefaults_TechRTSFormInput {} {
        my variable EVENT noMoneyGameNotificationEvent
        set EVENT {}
        set noMoneyGameNotificationEvent {}
    }
    method initFields_TechRTSFormInput {} {
        my jset EVENT [::AllBinaryEventObject new [self]]
        
        return
    }
    
    constructor {groupInterface} {
        my initDefaults_TechRTSFormInput
        next $groupInterface
        my initFields_TechRTSFormInput
        set basicColorFactory [::BasicColorFactory::getInstance]
        my jset noMoneyGameNotificationEvent [::GameNotificationEvent new [self] [[::RTSGameStrings::getInstance] jget NO_MONEY] [[::SmallIntegerSingletonFactory::getInstance] getAt 2] [$basicColorFactory jget WHITE] [[::BooleanFactory::getInstance] jget FALSE]]
    }
    

    method setAllBinaryGameLayerManager {allBinaryGameLayerManager} {
        my [jsupermethod [self class] setAllBinaryGameLayerManager] $allBinaryGameLayerManager
        set geographicMapCompositeInterface $allBinaryGameLayerManager
        set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
        [my jget noMoneyGameNotificationEvent] setBasicColorP [$geographicMapInterface getForegroundBasicColor]
    }
    

    method processGameSpecific {associatedRtsLayer rtsPlayerLayerInterface layerManager item itemIndex} {
        my [jsupermethod [self class] process] $layerManager
        set commonStrings [::CommonStrings::getInstance]
        set stringMaker [::StringMaker new]
        set technologyRTSInterfaceImageItem $item
        set rtsInterface [$technologyRTSInterfaceImageItem getRtsInterface]
        [my jget logUtil] putF [jstr [[$stringMaker append "isUpgradeable: "] appendboolean [$rtsInterface isUpgradeable]]] [self] [$commonStrings jget PROCESS]
        if {[$rtsInterface isUpgradeable]} {
            set cost [$rtsInterface getUpgradeCost]
            set capital [$rtsPlayerLayerInterface getCapital]
            $stringMaker delete 0 [$stringMaker length]
            [my jget logUtil] putF [jstr [[[$stringMaker appendint $cost] append "<="] appendint [$capital getTotalMoney]]] [self] [$commonStrings jget PROCESS]
            if {[expr {$cost <= [$capital getTotalMoney]}]} {
                $rtsPlayerLayerInterface add [::BuildingSound::getInstance]
                $capital removeMoney $cost
                $rtsInterface upgrade
                $technologyRTSInterfaceImageItem update
                [::TechEventHandler::getInstance] fireEvent [my jget EVENT]
            } else {
                $rtsPlayerLayerInterface add [::ErrorSound::getInstance]
                if {[expr {![$rtsPlayerLayerInterface implmentsArtificialIntelligenceCompositeInterface]}]} {
                    [::GameNotificationEventHandler::getInstance] fireEvent [my jget noMoneyGameNotificationEvent]
                }
            }
        }
    }
}
jregisterclass {org.allbinary.game.input.form.TechRTSFormInput} ::TechRTSFormInput

namespace eval ::TechRTSFormInput {
}


