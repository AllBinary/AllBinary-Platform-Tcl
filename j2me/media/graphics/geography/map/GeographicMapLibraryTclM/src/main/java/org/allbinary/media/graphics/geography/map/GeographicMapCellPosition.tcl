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
# package org.allbinary.media.graphics.geography.map
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CellPosition}

if {[info object isa class ::GeographicMapCellPosition]} {
    oo::define ::GeographicMapCellPosition superclass ::CellPosition
} else {
oo::class create ::GeographicMapCellPosition {
    superclass ::CellPosition
}
}

oo::define ::GeographicMapCellPosition {
    method initDefaults_GeographicMapCellPosition {} {
        my jset point {}
        my jset midPoint {}
    }
    method initFields_GeographicMapCellPosition {} {
        
        
        return
    }
    
    constructor {column row columns rows width height} {
        my initDefaults_GeographicMapCellPosition
        next $column $row $columns $rows
        my initFields_GeographicMapCellPosition
        set x [jint [expr {[my getColumn] * $width}]]
        set y [jint [expr {[my getRow] * $height}]]
        set pointFactory [::PointFactory::getInstance]
        my jset point [$pointFactory createXY $x $y]
        my jset midPoint [$pointFactory createXY [jint [expr {$x + [expr {$width >> 1}]}]] [jint [expr {$y + [expr {$height >> 1}]}]]]
    }
    

    method getPoint {} {
        return [my jget point]
    }
    

    method getMidPoint {} {
        return [my jget midPoint]
    }
    

    method setMidPoint {midPoint} {
        my jset midPoint $midPoint
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.GeographicMapCellPosition} ::GeographicMapCellPosition

namespace eval ::GeographicMapCellPosition {
}


