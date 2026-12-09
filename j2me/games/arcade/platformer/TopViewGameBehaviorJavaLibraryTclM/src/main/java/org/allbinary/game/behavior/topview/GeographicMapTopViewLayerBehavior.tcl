# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.behavior.topview
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TopViewGameLayerBehavior}

if {[info object isa class ::GeographicMapTopViewLayerBehavior]} {
    oo::define ::GeographicMapTopViewLayerBehavior superclass ::TopViewGameLayerBehavior
} else {
oo::class create ::GeographicMapTopViewLayerBehavior {
    superclass ::TopViewGameLayerBehavior
}
}

oo::define ::GeographicMapTopViewLayerBehavior {
    method initDefaults_GeographicMapTopViewLayerBehavior {} {
    }
    method initFields_GeographicMapTopViewLayerBehavior {} {
        return
    }
    
    constructor {maxGravityActionIndex} {
        my initDefaults_GeographicMapTopViewLayerBehavior
        next $maxGravityActionIndex
        my initFields_GeographicMapTopViewLayerBehavior
    }
    

    method getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation {geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer x y} {
        return [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
    }
    

    method getGeographicMapCellPositionIfNotSolidBlockOrOffMap {geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition velocityProperties layer} {
        return [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
    }
    

    method getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap {geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPositionList velocityProperties layer} {
        return [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
    }
    
    method gravity {args} {
        if {[llength $args] == 4} {
            lassign $args velocityProperties geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition
            return
        }
        return [next {*}$args]
    }
    

    method left {geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer} {
    }
    
    method move {args} {
        if {[llength $args] == 6} {
            lassign $args geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer x y
        return false
            return
        }
        return [next {*}$args]
    }
    

    method moveAndLand {geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition velocityProperties layer x y} {
    }
    

    method right {geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer} {
    }
    

    method hasSolidBlock {geographicMapInterfaceArray geographicMapCellTypeArray} {
        set size [$geographicMapInterfaceArray length]
        set basicTopViewGeographicMapCellTypeFactory {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set basicTopViewGeographicMapCellTypeFactory [[$geographicMapInterfaceArray get $index] getGeographicMapCellTypeFactory]
            if {[[$basicTopViewGeographicMapCellTypeFactory jget BLOCK_CELL_TYPE] isType [$geographicMapCellTypeArray get $index]]} {
                return true
            }
        }
        return false
    }
    

    method isOffMap {geographicMapInterfaceArray geographicMapCellTypeArray} {
        set size [$geographicMapInterfaceArray length]
        set basicTopViewGeographicMapCellTypeFactory {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set basicTopViewGeographicMapCellTypeFactory [[$geographicMapInterfaceArray get $index] getGeographicMapCellTypeFactory]
            if {[[$basicTopViewGeographicMapCellTypeFactory jget OFF_MAP_CELL_TYPE] isType [$geographicMapCellTypeArray get $index]]} {
                return true
            }
        }
        return false
    }
}
jregisterclass {org.allbinary.game.behavior.topview.GeographicMapTopViewLayerBehavior} ::GeographicMapTopViewLayerBehavior

namespace eval ::GeographicMapTopViewLayerBehavior {
}


