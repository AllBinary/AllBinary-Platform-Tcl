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
# package org.allbinary.game.input
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Visitor}

if {[info object isa class ::SelectAdvancedRTSLayerVisitor]} {
    oo::define ::SelectAdvancedRTSLayerVisitor superclass ::Visitor
} else {
oo::class create ::SelectAdvancedRTSLayerVisitor {
    superclass ::Visitor
}
}

oo::define ::SelectAdvancedRTSLayerVisitor {
    method initDefaults_SelectAdvancedRTSLayerVisitor {} {
        my jset selectedRTSLayersPlayerGameInput {}
    }
    method initFields_SelectAdvancedRTSLayerVisitor {} {
        
        return
    }
    
    constructor {selectedRTSLayersPlayerGameInput} {
        my initDefaults_SelectAdvancedRTSLayerVisitor
        next
        my initFields_SelectAdvancedRTSLayerVisitor
        my jset selectedRTSLayersPlayerGameInput $selectedRTSLayersPlayerGameInput
    }
    

    method visit {anyType} {
        set selectedLayer $anyType
        if {[expr {[expr {$selectedLayer ne [::CollidableDestroyableDamageableLayer::getNullInstance]}] && [expr {[$selectedLayer getType] == [::BuildingLayer::getStaticType]}]}]} {
            set rtsGameLayer $selectedLayer
            set assignWaypointsUtil [::AssignWaypointsUtil::getInstance]
            set list [[my jget selectedRTSLayersPlayerGameInput] getSelectedBasicArrayList]
            set currentRTSLayer {}
            set unitLayer {}
            for {set index [jint [expr {[$list size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
                set currentRTSLayer [$list get $index]
                if {[expr {[$currentRTSLayer getType] == [::UnitLayer::getStaticType]}]} {
                    set unitLayer $currentRTSLayer
                    $unitLayer setParentLayer $rtsGameLayer
                    $assignWaypointsUtil set $unitLayer $rtsGameLayer
                }
            }
        }
        return [[::NullUtil::getInstance] jget NULL_OBJECT]
    }
}
jregisterclass {org.allbinary.game.input.SelectAdvancedRTSLayerVisitor} ::SelectAdvancedRTSLayerVisitor

namespace eval ::SelectAdvancedRTSLayerVisitor {
}


