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
# package org.allbinary.game.layer

if {[info object isa class ::TiledLayerUtil]} {
    oo::define ::TiledLayerUtil superclass ::JObject
} else {
oo::class create ::TiledLayerUtil {
    superclass ::JObject
}
}

oo::define ::TiledLayerUtil {
    method initDefaults_TiledLayerUtil {} {
    }
    method initFields_TiledLayerUtil {} {
        return
    }

    constructor {} {
        my initDefaults_TiledLayerUtil
        next
        my initFields_TiledLayerUtil
    }
    
    

    method keepOnBorderdMapX {terrainTiledLayer x width mapBorderBufferWidth} {
        set newX $x
        set maxRight [jint [expr {[jint [expr {[$terrainTiledLayer getWidth] - $width}]] - $mapBorderBufferWidth}]]
        if {[expr {[jint [expr {$x + $width}]] > $maxRight}]} {
            set newX $maxRight
        }
        if {[expr {$x < $mapBorderBufferWidth}]} {
            set newX $mapBorderBufferWidth
        }
        return $newX
    }
    

    method keepOnBorderdMapY {terrainTiledLayer y height mapBorderBufferHeight} {
        set newY $y
        set maxBottom [jint [expr {[jint [expr {[$terrainTiledLayer getHeight] - $height}]] - $mapBorderBufferHeight}]]
        if {[expr {[jint [expr {$y + $height}]] > $maxBottom}]} {
            set newY $maxBottom
        }
        if {[expr {$y < $mapBorderBufferHeight}]} {
            set newY $mapBorderBufferHeight
        }
        return $newY
    }
    

    method keepOnMapX {terrainTiledLayer x width} {
        set newX $x
        set maxRight [jint [expr {[$terrainTiledLayer getWidth] - $width}]]
        if {[expr {$x >= $maxRight}]} {
            set newX $maxRight
        }
        if {[expr {$x < 0}]} {
            set newX 0
        }
        return $newX
    }
    

    method keepOnMapY {terrainTiledLayer y height} {
        set newY $y
        set maxBottom [jint [expr {[$terrainTiledLayer getHeight] - $height}]]
        if {[expr {$y >= $maxBottom}]} {
            set newY $maxBottom
        }
        if {[expr {$y < 0}]} {
            set newY 0
        }
        return $newY
    }
}
jregisterclass {org.allbinary.game.layer.TiledLayerUtil} ::TiledLayerUtil

namespace eval ::TiledLayerUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TiledLayerUtil new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::TiledLayerUtil::staticGet_instance]
    }
}


