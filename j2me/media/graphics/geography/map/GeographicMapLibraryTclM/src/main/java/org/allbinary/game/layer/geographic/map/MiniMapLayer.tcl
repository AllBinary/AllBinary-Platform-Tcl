#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.game.layer.geographic.map
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryLayer}

if {[info object isa class ::MiniMapLayer]} {
    oo::define ::MiniMapLayer superclass ::AllBinaryLayer
} else {
oo::class create ::MiniMapLayer {
    superclass ::AllBinaryLayer
}
}

oo::define ::MiniMapLayer {
    method initDefaults_MiniMapLayer {} {
        my variable allBinaryTiledLayer geographicMapCellPositionFactory list basicColorList positionList animationInterface
        set allBinaryTiledLayer {}
        set geographicMapCellPositionFactory {}
        set list {}
        set basicColorList {}
        set positionList {}
        set animationInterface {}
    }
    method initFields_MiniMapLayer {} {
        
        
        
        
        
        
        return
    }
    
    constructor {geographicMapInterface viewPosition} {
        my initDefaults_MiniMapLayer
        next [[::StringUtil::getInstance] jget EMPTY_STRING] [::Rectangle new [[::PointFactory::getInstance] createXY 0 [$viewPosition getY]] [[$geographicMapInterface getAllBinaryTiledLayer] getWidth] [[$geographicMapInterface getAllBinaryTiledLayer] getHeight]] $viewPosition
        my jset allBinaryTiledLayer [$geographicMapInterface getAllBinaryTiledLayer]
        my jset geographicMapCellPositionFactory [$geographicMapInterface getGeographicMapCellPositionFactory]
        my jset animationInterface [::CircleFilledAnimation new [[my jget allBinaryTiledLayer] getCellWidth] [[my jget allBinaryTiledLayer] getCellHeight] [[::BasicColorFactory::getInstance] jget WHITE]]
        my jset list [::BasicArrayListD new]
        my jset basicColorList [::BasicArrayListD new]
        my jset positionList [::BasicArrayListD new]
        [::GeographicMapCellPositionEventHandler::getInstance] addListener [self]
        my init
    }
    
    method init {args} {
        if {[llength $args] == 0} {
        [my jget allBinaryTiledLayer] setPosition [my jget x] [my jget y] [my jget z]
            return
        }
        return [next {*}$args]
    }
    

    method onEvent {eventObject} {
        ::ForcedLogUtil::log [[::EventStrings::getInstance] jget PERFORMANCE_MESSAGE] [self]
    }
    

    method onRemoveGeographicMapCellPositionEvent {geographicMapCellPositionEvent} {
        my variable list
        set colorCompositeInterface [$geographicMapCellPositionEvent getSource]
        set index [$list indexOf $colorCompositeInterface]
        if {[expr {$index >= 0}]} {
            $list removeAt $index
            [my jget basicColorList] removeAt $index
            [my jget positionList] removeAt $index
        }
    }
    

    method onGeographicMapCellPositionEvent {geographicMapCellPositionEvent} {
        my variable list basicColorList positionList
        set colorCompositeInterface [$geographicMapCellPositionEvent getSource]
        set layerIndex [expr {-1}]
        set size [$list size]
        set nextColorCompositeInterface {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set nextColorCompositeInterface [$list get $index]
            if {[expr {$nextColorCompositeInterface eq $colorCompositeInterface}]} {
                set layerIndex $index
                break
            }
        }
        set geographicMapCellPosition [[my jget geographicMapCellPositionFactory] getInstance [$geographicMapCellPositionEvent getGeographicMapCellPosition]]
        set point [$geographicMapCellPosition getPoint]
        if {[expr {$layerIndex == [expr {-1}]}]} {
            $list add $colorCompositeInterface
            set basicColor [$colorCompositeInterface getBasicColorP]
            $basicColorList add $basicColor
            $positionList add $point
            set layerIndex [jint [expr {[$basicColorList size] - 1}]]
        } else {
            $positionList set $layerIndex $point
        }
    }
    

    method paintDots {graphics} {
        my variable animationInterface
        set localPositionList [my jget positionList]
        set localBasicColorList [my jget basicColorList]
        set length [$localPositionList size]
        set point {}
        set basicColor {}
        for {set index $length} {[expr {[jpreincr index -1] >= 0}]} {} {
            set point [$localPositionList get $index]
            set basicColor [$localBasicColorList get $index]
            $graphics setColor [junbox $basicColor intValue]
            $animationInterface setBasicColorP $basicColor
            $animationInterface paintXY $graphics [expr {[$point getX] + [my jget x]}] [expr {[$point getY] + [my jget y]}]
        }
    }
    

    method paint {graphics} {
        [my jget allBinaryTiledLayer] paint $graphics
        my paintDots $graphics
    }
}
jregisterclass {org.allbinary.game.layer.geographic.map.MiniMapLayer} ::MiniMapLayer {::GeographicMapCellPositionEventListenerInterface}

namespace eval ::MiniMapLayer {
}


