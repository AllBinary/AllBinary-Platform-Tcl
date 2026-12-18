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
# package org.allbinary.game.layer.geological.resources
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::WaypointInfoHudPaintable}

if {[info object isa class ::GeologicalResourceInfoHudPaintable]} {
    oo::define ::GeologicalResourceInfoHudPaintable superclass ::WaypointInfoHudPaintable
} else {
oo::class create ::GeologicalResourceInfoHudPaintable {
    superclass ::WaypointInfoHudPaintable
}
}

oo::define ::GeologicalResourceInfoHudPaintable {
    method initDefaults_GeologicalResourceInfoHudPaintable {} {
        my variable keyvalueDrawString fontHeight
        set keyvalueDrawString {}
        set fontHeight 0
    }
    method initFields_GeologicalResourceInfoHudPaintable {} {
        
        my jset fontHeight 0
        return
    }
    
    constructor {} {
        my initDefaults_GeologicalResourceInfoHudPaintable
        next
        my initFields_GeologicalResourceInfoHudPaintable
        my jset keyvalueDrawString [::KeyValueDrawCharArray new [::GeologicalResourceInfoHudPaintable::staticGet_RESOURCES] [my jget textX]]
    }
    

    method updateMeasurement {graphics} {
        my [jsupermethod [self class] updateMeasurement] $graphics
        set font [$graphics getFont]
        my jset fontHeight [jint [expr {2 * [$font getHeight]}]]
    }
    

    method updateSelectionInfo {} {
        my [jsupermethod [self class] updateSelectionInfo]
        set rtsLayer [my jget rtsLayerP]
        set list [[$rtsLayer jget geographicMapCellPositionAreaBase] getOccupyingGeographicMapCellPositionList]
        set total 0
        for {set index [$list size]} {[expr {[jpreincr index -1] >= 0}]} {} {
            set geographicMapCellPosition [$list get $index]
            set total [jint [expr {$total + [[$geographicMapCellPosition getGeologicalResource] getTotal]}]]
        }
        [my jget keyvalueDrawString] update [[my getPrimitiveLongUtil] getCharArray $total] [[my getPrimitiveLongUtil] getCurrentTotalDigits]
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        my [jsupermethod [self class] paint] $graphics
        [my jget keyvalueDrawString] paint $graphics [expr {[my jget y] + [my jget fontHeight]}]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.layer.geological.resources.GeologicalResourceInfoHudPaintable} ::GeologicalResourceInfoHudPaintable

namespace eval ::GeologicalResourceInfoHudPaintable {
    variable RESOURCESValue {}
    variable RESOURCESSet 0
    proc staticGet_RESOURCES {} {
        variable RESOURCESValue
        variable RESOURCESSet
        if {!$RESOURCESSet} {
            set RESOURCESSet 1
            set RESOURCESValue "Resources: "
        }
        return $RESOURCESValue
    }
    proc staticSet_RESOURCES {value} {
        variable RESOURCESValue
        variable RESOURCESSet
        set RESOURCESSet 1
        set RESOURCESValue $value
    }
}


