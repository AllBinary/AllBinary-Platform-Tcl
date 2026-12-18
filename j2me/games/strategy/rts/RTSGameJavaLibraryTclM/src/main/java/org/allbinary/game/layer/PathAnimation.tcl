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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Animation}

if {[info object isa class ::PathAnimation]} {
    oo::define ::PathAnimation superclass ::Animation
} else {
oo::class create ::PathAnimation {
    superclass ::Animation
}
}

oo::define ::PathAnimation {
    method initDefaults_PathAnimation {} {
        my variable logUtil linePathAnimation pathFindingLayer allBinaryGameLayerManagerP startColor middleColor endColor
        set logUtil {}
        set linePathAnimation {}
        set pathFindingLayer {}
        set allBinaryGameLayerManagerP {}
        set startColor {}
        set middleColor {}
        set endColor {}
    }
    method initFields_PathAnimation {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        my jset allBinaryGameLayerManagerP [::AllBinaryGameLayerManager::getNullInstance]
        my jset startColor [[::BasicColorFactory::getInstance] jget RED]
        my jset middleColor [[::BasicColorFactory::getInstance] jget BLUE]
        my jset endColor [[::BasicColorFactory::getInstance] jget GREEN]
        return
    }
    
    constructor {pathFindingLayer linePathAnimation} {
        my initDefaults_PathAnimation
        next
        my initFields_PathAnimation
        my jset pathFindingLayer $pathFindingLayer
        my jset linePathAnimation $linePathAnimation
    }
    

    method setAllBinaryGameLayerManager {allBinaryGameLayerManager} {
        my jset allBinaryGameLayerManagerP $allBinaryGameLayerManager
    }
    

    method nextFrame {} {
    }
    

    method paintXY {graphics x y} {
        try {
            set waypointBehaviorBase [[my jget pathFindingLayer] getWaypointBehavior]
            if {[expr {$waypointBehaviorBase ne {}}]} {
                set geographicMapCellHistory [$waypointBehaviorBase getCurrentGeographicMapCellHistory]
                set list [$geographicMapCellHistory getTracked]
                set size [$list size]
                if {[expr {$size > 0}]} {
                    set geographicMapCompositeInterface [my jget allBinaryGameLayerManagerP]
                    set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
                    set tiledLayer [$geographicMapInterface getAllBinaryTiledLayer]
                    set geographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
                    set nextPoint {}
                    set point {}
                    set start [jint [expr {$size - 2}]]
                    for {set index 0} {[expr {$index < [jint [expr {$size - 1}]]}]} {jpostincr index 1} {
                        if {[expr {$index == $start}]} {
                            my setBasicColorP [my jget startColor]
                            [my jget basicSetColorUtil] setBasicColorP3 $graphics [my getBasicColorP] [my getColor]
                        } elseif {[$geographicMapCellHistory isVisited $geographicMapCellPosition]} {
                            my setBasicColorP [my jget endColor]
                            [my jget basicSetColorUtil] setBasicColorP3 $graphics [my getBasicColorP] [my getColor]
                        } else {
                            my setBasicColorP [my jget middleColor]
                            [my jget basicSetColorUtil] setBasicColorP3 $graphics [my getBasicColorP] [my getColor]
                        }
                        set geographicMapCellPosition [$list get $index]
                        set point [$geographicMapCellPosition getMidPoint]
                        set geographicMapCellPosition [$list get [jint [expr {$index + 1}]]]
                        set nextPoint [$geographicMapCellPosition getMidPoint]
                        [my jget linePathAnimation] paint $graphics $point $nextPoint $tiledLayer
                    }
                }
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] putF "Cleared Target" [self] [[::CanvasStrings::getInstance] jget PAINT]
        }
    }
}
jregisterclass {org.allbinary.game.layer.PathAnimation} ::PathAnimation

namespace eval ::PathAnimation {
}


